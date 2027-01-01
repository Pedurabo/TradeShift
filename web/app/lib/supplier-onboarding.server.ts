import { loadBusinessHub } from "./business-hub.server";
import type { Membership } from "./business-hub.server";

export const supplierTypes = ["MANUFACTURER", "TRADING_COMPANY", "WHOLESALER", "DISTRIBUTOR", "EXPORTER"] as const;
export const proposedCategories = ["HOUSEHOLD_GENERAL_USE", "PACKAGING_OFFICE_SUPPLIES"] as const;
export type Draft = { displayName: string; countryCode: string; supplierType: string; proposedCategory: string };
export type SupplierApplication = Draft & { organizationId: string; status: "DRAFT" | "SUBMITTED_PENDING"; version: number; updatedAt: string; evidenceStatus: "NOT_ASSESSED"; publicationStatus: "PRIVATE" };
export type OnboardingContext = { organizationId: string; application: SupplierApplication | null };
type FetchLike = (input: RequestInfo | URL, init?: RequestInit) => Promise<Response>;
type Options = { authorization: string | null; apiBaseUrl: string; selectedOrganization: string | null; fetcher?: FetchLike };
const identifier = /^[A-Za-z0-9_-]{1,120}$/;
const isObject = (value: unknown): value is Record<string, unknown> => typeof value === "object" && value !== null && !Array.isArray(value);
const isText = (value: unknown): value is string => typeof value === "string";
const includes = (values: readonly string[], value: unknown): value is string => typeof value === "string" && values.includes(value);
function fail(status: number, message: string): never { throw new Response(message, { status }); }
function bearer(value: string | null): string { if (!value || !/^Bearer [^\s]+$/i.test(value)) return fail(401, "Authentication required."); return value; }
function validOrg(value: string | null): string { if (!value || !identifier.test(value)) return fail(400, "Invalid organisation reference."); return value; }

export function parseDraft(value: Record<string, unknown>): Draft {
  const name = typeof value.displayName === "string" ? value.displayName.trim() : "";
  if (!name.startsWith("Synthetic ") || name.length < 11 || name.length > 120 || /[\u0000-\u001f\u007f-\u009f@]/.test(name) ||
      !isText(value.countryCode) || !/^[A-Z]{2}$/.test(value.countryCode) || !includes(supplierTypes, value.supplierType) || !includes(proposedCategories, value.proposedCategory)) {
    return fail(400, "Invalid synthetic draft fields.");
  }
  return { displayName: name, countryCode: value.countryCode, supplierType: value.supplierType, proposedCategory: value.proposedCategory };
}

function contextFrom(payload: unknown, org: string): OnboardingContext {
  if (!isObject(payload) || payload.organizationId !== org) return fail(502, "Invalid organisation response.");
  if (payload.application === null) return { organizationId: org, application: null };
  const a = payload.application;
  if (!isObject(a) || a.organizationId !== org || (a.status !== "DRAFT" && a.status !== "SUBMITTED_PENDING") ||
    a.evidenceStatus !== "NOT_ASSESSED" || a.publicationStatus !== "PRIVATE" || typeof a.version !== "number" || !Number.isInteger(a.version) || a.version < 1 || a.version > 1_000_001 || !isText(a.updatedAt) || !Number.isFinite(Date.parse(a.updatedAt))) {
    return fail(502, "Invalid application response.");
  }
  let draft: Draft;
  try { draft = parseDraft(a); } catch { return fail(502, "Invalid application response."); }
  return { organizationId: org, application: { ...draft, organizationId: org, status: a.status, version: a.version, updatedAt: a.updatedAt, evidenceStatus: "NOT_ASSESSED", publicationStatus: "PRIVATE" } };
}

async function call(options: Options, method: "GET" | "PUT" | "POST", suffix: string, body?: object): Promise<OnboardingContext> {
  const authorization = bearer(options.authorization), org = validOrg(options.selectedOrganization);
  let response: Response;
  try {
    response = await (options.fetcher ?? fetch)(options.apiBaseUrl.replace(/\/$/, "") + "/api/v1/organizations/" + encodeURIComponent(org) + "/supplier-application" + suffix, {
      method, headers: { Authorization: authorization, Accept: "application/json", ...(body ? { "Content-Type": "application/json" } : {}) },
      ...(body ? { body: JSON.stringify(body) } : {}), cache: "no-store", redirect: "error", signal: AbortSignal.timeout(5000),
    });
  } catch { return fail(503, "Service unavailable. Reload to establish current application status before retrying."); }
  if (!response.ok) return fail([400, 401, 403, 404, 409].includes(response.status) ? response.status : 503, "Application request rejected. Reload before retrying.");
  let payload: unknown;
  try { payload = await response.json(); } catch { return fail(502, "Invalid application response. Reload before retrying."); }
  return contextFrom(payload, org);
}

export async function loadSupplierOnboarding(options: Options): Promise<{ memberships: Membership[]; context: OnboardingContext | null }> {
  bearer(options.authorization);
  if (options.selectedOrganization !== null) validOrg(options.selectedOrganization);
  const result = await loadBusinessHub({ ...options, selectedOrganization: null });
  const memberships = result.memberships.filter(m => m.role === "SUPPLIER_OWNER");
  if (options.selectedOrganization === null) return { memberships, context: null };
  if (!memberships.some(m => m.organizationId === options.selectedOrganization)) return fail(403, "Active supplier-owner membership required.");
  return { memberships, context: await call(options, "GET", "") };
}

export type Command = { action: "save"; expectedVersion: number; draft: Draft } | { action: "submit"; expectedVersion: number };
export async function parseOnboardingCommand(request: Request): Promise<Command> {
  bearer(request.headers.get("Authorization"));
  if (request.method !== "POST" || request.headers.get("Origin") !== new URL(request.url).origin) return fail(403, "Same-origin command required.");
  if (!request.headers.get("Content-Type")?.toLowerCase().startsWith("application/x-www-form-urlencoded")) return fail(400, "Invalid request encoding.");
  const length = Number(request.headers.get("Content-Length") ?? 0);
  if (length > 4096) return fail(400, "Request too large.");
  const raw = await request.text();
  if (raw.length > 4096) return fail(400, "Request too large.");
  const fields = new URLSearchParams(raw);
  const action = fields.get("action"), versionText = fields.get("expectedVersion");
  if (!versionText || !/^\d{1,7}$/.test(versionText)) return fail(400, "Invalid expected version.");
  const expectedVersion = Number(versionText);
  if (expectedVersion > 1_000_000) return fail(400, "Invalid expected version.");
  const allowed = action === "save" ? ["action", "expectedVersion", "displayName", "countryCode", "supplierType", "proposedCategory"] : action === "submit" ? ["action", "expectedVersion"] : [];
  if (!allowed.length || Array.from(fields.keys()).length !== allowed.length || !allowed.every(key => fields.getAll(key).length === 1)) return fail(400, "Invalid command fields.");
  return action === "save" ? { action, expectedVersion, draft: parseDraft(Object.fromEntries(fields)) } : { action: "submit", expectedVersion };
}

export async function runOnboardingCommand(options: Options, command: Command): Promise<OnboardingContext> {
  const { expectedVersion } = command;
  if (!Number.isInteger(expectedVersion) || expectedVersion < 0 || expectedVersion > 1_000_000 || (command.action === "submit" && expectedVersion === 0)) return fail(400, "Invalid expected version.");
  const result = command.action === "save" ? await call(options, "PUT", "/draft", { expectedVersion, ...parseDraft(command.draft) }) : await call(options, "POST", "/submit", { expectedVersion });
  if (!result.application || result.application.version !== expectedVersion + 1 || result.application.status !== (command.action === "save" ? "DRAFT" : "SUBMITTED_PENDING")) return fail(502, "Unconfirmed command outcome. Reload before retrying.");
  return result;
}
