import { loadBusinessHub } from "./business-hub.server";
import type { Membership } from "./business-hub.server";

const units = ["UNIT", "PACK", "BOX", "CARTON"];
const currencies = ["USD", "CNY", "UGX"];
const categories = ["HOUSEHOLD_GENERAL_USE", "PACKAGING_OFFICE_SUPPLIES"];
const orgFormat = /^[A-Za-z0-9_-]{1,120}$/;
const draftFormat = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/;
export type DraftFields = { name: string; description: string; originCountry: string; minimumOrderQuantity: number; unit: string; leadTimeDays: number; indicativePrice: string; currency: string };
export type ProductDraft = DraftFields & { id: string; organizationId: string; category: string; status: "DRAFT" | "ARCHIVED"; version: number; updatedAt: string; publicationStatus: "PRIVATE" };
export type CatalogueContext = { organizationId: string; preparationCategory: string; drafts: ProductDraft[] };
type FetchLike = (input: RequestInfo | URL, init?: RequestInit) => Promise<Response>;
type Options = { authorization: string | null; apiBaseUrl: string; selectedOrganization: string | null; fetcher?: FetchLike };
export type Command = { action: "save"; id: string; expectedVersion: number; fields: DraftFields } | { action: "archive"; id: string; expectedVersion: number };
const isObject = (v: unknown): v is Record<string, unknown> => typeof v === "object" && v !== null && !Array.isArray(v);
const allowed = (choices: string[], v: unknown): v is string => typeof v === "string" && choices.includes(v);
function fail(status: number, message: string): never { throw new Response(message, { status }); }
function bearer(v: string | null): string { if (!v || !/^Bearer [^\s]+$/i.test(v)) return fail(401, "Authentication required."); return v; }
function orgId(v: string | null): string { if (!v || !orgFormat.test(v)) return fail(400, "Invalid organisation."); return v; }
function id(v: unknown): string { if (typeof v !== "string" || !draftFormat.test(v)) return fail(400, "Invalid draft reference."); return v; }
function integer(v: unknown, min: number, max: number): number { if (typeof v !== "number" || !Number.isInteger(v) || v < min || v > max) return fail(400, "Invalid numeric field."); return v; }
export function parseFields(v: Record<string, unknown>): DraftFields {
  const name = typeof v.name === "string" ? v.name.trim() : "", description = typeof v.description === "string" ? v.description.trim().replace(/\r\n/g, "\n") : "";
  if (!name.startsWith("Synthetic ") || name.length < 11 || name.length > 120 || /[\u0000-\u001f\u007f-\u009f@]/.test(name) || description.length < 1 || description.length > 1000 || /[\u0000-\u0009\u000b-\u001f\u007f-\u009f@]/.test(description) || typeof v.originCountry !== "string" || !/^[A-Z]{2}$/.test(v.originCountry) || !allowed(units, v.unit) || typeof v.indicativePrice !== "string" || typeof v.currency !== "string") return fail(400, "Invalid synthetic product fields.");
  const price = v.indicativePrice, currency = v.currency;
  if (price === "" ? currency !== "" : !allowed(currencies, currency) || !(currency === "UGX" ? /^\d{1,9}$/ : /^\d{1,9}(\.\d{1,2})?$/).test(price) || !/[1-9]/.test(price)) return fail(400, "Invalid indicative price or currency.");
  return { name, description, originCountry: v.originCountry, minimumOrderQuantity: integer(v.minimumOrderQuantity, 1, 1000000), unit: v.unit, leadTimeDays: integer(v.leadTimeDays, 0, 365), indicativePrice: price, currency };
}
function draftFrom(v: unknown, org: string, category?: string): ProductDraft {
  if (!isObject(v) || v.organizationId !== org || !allowed(categories, v.category) || (category !== undefined && v.category !== category) || (v.status !== "DRAFT" && v.status !== "ARCHIVED") || v.publicationStatus !== "PRIVATE" || typeof v.updatedAt !== "string" || !Number.isFinite(Date.parse(v.updatedAt))) return fail(502, "Invalid private draft response.");
  try { return { ...parseFields(v), id: id(v.id), organizationId: org, category: v.category, status: v.status, version: integer(v.version, 1, 1000001), updatedAt: v.updatedAt, publicationStatus: "PRIVATE" }; } catch { return fail(502, "Invalid private draft response."); }
}
export function catalogueFrom(v: unknown, org: string): CatalogueContext {
  if (!isObject(v) || v.organizationId !== org || !allowed(categories, v.preparationCategory) || !Array.isArray(v.drafts) || v.drafts.length > 100) return fail(502, "Invalid catalogue response.");
  const category = v.preparationCategory, seen = new Set<string>();
  const drafts = v.drafts.map((item: unknown) => { const record = draftFrom(item, org, category); if (seen.has(record.id)) return fail(502, "Duplicate draft reference."); seen.add(record.id); return record; });
  return { organizationId: org, preparationCategory: category, drafts };
}
async function api(options: Options, method: string, suffix = "", body?: object): Promise<unknown> {
  const token = bearer(options.authorization), org = orgId(options.selectedOrganization);
  let response: Response;
  try { response = await (options.fetcher ?? fetch)(options.apiBaseUrl.replace(/\/$/, "") + "/api/v1/organizations/" + encodeURIComponent(org) + "/product-drafts" + suffix, { method, headers: { Authorization: token, Accept: "application/json", ...(body ? { "Content-Type": "application/json" } : {}) }, ...(body ? { body: JSON.stringify(body) } : {}), cache: "no-store", redirect: "error", signal: AbortSignal.timeout(5000) }); } catch { return fail(503, "Catalogue service unavailable; reload before retrying."); }
  if (!response.ok) return fail([400, 401, 403, 404, 409].includes(response.status) ? response.status : 503, "Catalogue request rejected.");
  try { return await response.json(); } catch { return fail(502, "Invalid response; reload before retrying."); }
}
export async function loadProductCatalogue(options: Options): Promise<{ memberships: Membership[]; context: CatalogueContext | null }> {
  bearer(options.authorization);
  if (options.selectedOrganization !== null) orgId(options.selectedOrganization);
  const membership = await loadBusinessHub({ ...options, selectedOrganization: null });
  const memberships = membership.memberships.filter(m => m.role === "SUPPLIER_OWNER");
  if (options.selectedOrganization === null) return { memberships, context: null };
  if (!memberships.some(m => m.organizationId === options.selectedOrganization)) return fail(403, "Active supplier-owner membership required.");
  return { memberships, context: catalogueFrom(await api(options, "GET"), options.selectedOrganization) };
}
export async function parseCatalogueCommand(request: Request): Promise<Command> {
  bearer(request.headers.get("Authorization"));
  if (request.method !== "POST" || request.headers.get("Origin") !== new URL(request.url).origin) return fail(403, "Same-origin command required.");
  if (!request.headers.get("Content-Type")?.toLowerCase().startsWith("application/x-www-form-urlencoded") || Number(request.headers.get("Content-Length") ?? 0) > 16384) return fail(400, "Invalid form request.");
  const raw = await request.text(); if (raw.length > 16384) return fail(400, "Form too large.");
  const fields = new URLSearchParams(raw), action = fields.get("action"), draftId = id(fields.get("id"));
  const common = ["action", "id", "expectedVersion"];
  const expected = action === "save" ? [...common, "name", "description", "originCountry", "minimumOrderQuantity", "unit", "leadTimeDays", "indicativePrice", "currency"] : action === "archive" ? common : [];
  if (!expected.length || Array.from(fields.keys()).length !== expected.length || !expected.every(k => fields.getAll(k).length === 1)) return fail(400, "Invalid command fields.");
  function n(key: string): number { const value = fields.get(key) ?? ""; if (!/^\d{1,7}$/.test(value)) return fail(400, "Invalid numeric input."); return Number(value); }
  const expectedVersion = integer(n("expectedVersion"), action === "archive" ? 1 : 0, 1000000);
  return action === "save" ? { action, id: draftId, expectedVersion, fields: parseFields({ ...Object.fromEntries(fields), minimumOrderQuantity: n("minimumOrderQuantity"), leadTimeDays: n("leadTimeDays") }) } : { action: "archive", id: draftId, expectedVersion };
}
export async function runCatalogueCommand(options: Options, command: Command): Promise<ProductDraft> {
  const draftId = id(command.id), version = integer(command.expectedVersion, command.action === "archive" ? 1 : 0, 1000000), suffix = "/" + draftId;
  const record = draftFrom(command.action === "save" ? await api(options, "PUT", suffix, { expectedVersion: version, ...parseFields(command.fields) }) : await api(options, "POST", suffix + "/archive", { expectedVersion: version }), orgId(options.selectedOrganization));
  if (record.id !== draftId || record.version !== version + 1 || record.status !== (command.action === "save" ? "DRAFT" : "ARCHIVED")) return fail(502, "Unconfirmed command outcome; reload before retrying.");
  return record;
}
