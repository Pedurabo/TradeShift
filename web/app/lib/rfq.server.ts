import { loadBusinessHub } from "./business-hub.server";
import type { Membership } from "./business-hub.server";
export type Rfq = { id: string; buyerOrganizationId: string; title: string; category: string; specification: string; quantity: number; unit: string; destinationCountry: "UG"; deadline: string; status: "DRAFT" | "ISSUED"; version: number };
export type Quote = { buyerOrganizationId: string; rfqId: string; supplierOrganizationId: string; rfqVersion: number; version: number; currency: string; unitPrice: string; quantity: number; unit: string; leadTimeDays: number; validityUntil: string; terms: string; submittedAt: string };
export type RfqView = { rfq: Rfq; invitees: string[]; quotes: Quote[] };
export type Context = { organizationId: string; role: "BUYER_OWNER" | "SUPPLIER_OWNER"; rfqs: RfqView[]; fixtureSuppliers: { organizationId: string; category: string }[] };
type FetchLike = (input: RequestInfo | URL, init?: RequestInit) => Promise<Response>;
type Options = { authorization: string | null; apiBaseUrl: string; selectedOrganization: string | null; fetcher?: FetchLike };
export type Command = { action: "save"; id: string; expectedVersion: number; title: string; category: string; specification: string; quantity: number; unit: string; deadline: string } | { action: "issue"; id: string; expectedVersion: number; invitees: string[] } | { action: "quote"; id: string; buyerOrganizationId: string; expectedRfqVersion: number; expectedQuoteVersion: number; currency: string; unitPrice: string; leadTimeDays: number; validityUntil: string; terms: string };
const categories = ["HOUSEHOLD_GENERAL_USE", "PACKAGING_OFFICE_SUPPLIES"], units = ["UNIT", "PACK", "BOX", "CARTON"], roles = ["BUYER_OWNER", "SUPPLIER_OWNER"];
const obj = (v: unknown): v is Record<string, unknown> => typeof v === "object" && v !== null && !Array.isArray(v);
function fail(status: number, message: string): never { throw new Response(message, { status }); }
function auth(v: string | null): string { if (!v || !/^Bearer [^\s]+$/i.test(v)) return fail(401, "Authentication required"); return v; }
function str(v: unknown, max: number): string { if (typeof v !== "string" || !v.trim() || v.length > max || /[\u0000-\u0009\u000b-\u001f\u007f-\u009f@]/.test(v)) return fail(400, "Invalid synthetic field"); return v.trim(); }
function org(v: unknown): string { if (typeof v !== "string" || !/^[A-Za-z0-9_-]{1,120}$/.test(v)) return fail(400, "Invalid organisation"); return v; }
function id(v: unknown): string { if (typeof v !== "string" || !/^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/.test(v)) return fail(400, "Invalid RFQ reference"); return v; }
function num(v: unknown, min: number, max: number): number { if (typeof v !== "number" || !Number.isInteger(v) || v < min || v > max) return fail(400, "Invalid numeric field"); return v; }
function choice(v: unknown, allowed: readonly string[]): string { if (typeof v !== "string" || !allowed.includes(v)) return fail(400, "Invalid choice"); return v; }
function time(v: unknown): string { if (typeof v !== "string" || !Number.isFinite(Date.parse(v)) || !v.endsWith("Z") || v.length > 35) return fail(400, "Invalid UTC timestamp"); return v; }
function price(v: unknown, c: string): string { if (typeof v !== "string" || !(c === "UGX" ? /^\d{1,9}$/ : /^\d{1,9}(\.\d{1,2})?$/).test(v) || !/[1-9]/.test(v)) return fail(400, "Invalid indicative price"); return v; }
function title(v: unknown): string { const s = str(v, 120); if (!s.startsWith("Synthetic ") || s.length < 11) return fail(400, "Synthetic title required"); return s; }
function projectRfq(v: unknown): Rfq { if (!obj(v) || v.destinationCountry !== "UG" || (v.status !== "DRAFT" && v.status !== "ISSUED")) return fail(502, "Invalid RFQ response"); return { id: id(v.id), buyerOrganizationId: org(v.buyerOrganizationId), title: title(v.title), category: choice(v.category, categories), specification: str(v.specification, 1000), quantity: num(v.quantity, 1, 1000000), unit: choice(v.unit, units), destinationCountry: "UG", deadline: time(v.deadline), status: v.status, version: num(v.version, 1, 1000001) }; }
function projectQuote(v: unknown): Quote { if (!obj(v)) return fail(502, "Invalid quote response"); const currency = choice(v.currency, ["USD", "CNY", "UGX"]); return { buyerOrganizationId: org(v.buyerOrganizationId), rfqId: id(v.rfqId), supplierOrganizationId: org(v.supplierOrganizationId), rfqVersion: num(v.rfqVersion, 1, 1000001), version: num(v.version, 1, 20), currency, unitPrice: price(v.unitPrice, currency), quantity: num(v.quantity, 1, 1000000), unit: choice(v.unit, units), leadTimeDays: num(v.leadTimeDays, 0, 365), validityUntil: time(v.validityUntil), terms: str(v.terms, 1000), submittedAt: time(v.submittedAt) }; }
export function contextFrom(payload: unknown, organization: string, role: string): Context {
  try {
    if (!obj(payload) || payload.organizationId !== organization || payload.role !== role || (role !== "BUYER_OWNER" && role !== "SUPPLIER_OWNER") || !Array.isArray(payload.rfqs) || !Array.isArray(payload.fixtureSuppliers)) return fail(502, "Invalid RFQ context");
    const seen = new Set<string>();
    const rfqs = payload.rfqs.map((v: unknown) => {
      if (!obj(v) || !Array.isArray(v.invitees) || !Array.isArray(v.quotes)) return fail(502, "Invalid RFQ view");
      const rfq = projectRfq(v.rfq), key = rfq.buyerOrganizationId + "/" + rfq.id;
      if (seen.has(key)) return fail(502, "Duplicate RFQ"); seen.add(key);
      const invitees = v.invitees.map(org), quoteKeys = new Set<string>();
      if (invitees.length > 5 || new Set(invitees).size !== invitees.length || (role === "BUYER_OWNER" ? rfq.buyerOrganizationId !== organization : rfq.status !== "ISSUED" || invitees.length !== 0)) return fail(502, "Invalid participant evidence");
      if (rfq.status === "DRAFT" && (invitees.length || v.quotes.length)) return fail(502, "Invalid draft evidence");
      const quotes = v.quotes.map((q: unknown) => { const quote = projectQuote(q), quoteKey = quote.supplierOrganizationId + "/" + quote.version; if (quoteKeys.has(quoteKey) || quote.buyerOrganizationId !== rfq.buyerOrganizationId || quote.rfqId !== rfq.id || quote.rfqVersion !== rfq.version || quote.quantity !== rfq.quantity || quote.unit !== rfq.unit || (role === "SUPPLIER_OWNER" ? quote.supplierOrganizationId !== organization : !invitees.includes(quote.supplierOrganizationId))) return fail(502, "Invalid quote participant evidence"); quoteKeys.add(quoteKey); return quote; });
      return { rfq, invitees, quotes };
    });
    if (role === "SUPPLIER_OWNER" && payload.fixtureSuppliers.length) return fail(502, "Invalid fixture visibility");
    const fixtureSuppliers = payload.fixtureSuppliers.map((f: unknown) => { if (!obj(f) || f.organizationId === organization) return fail(502, "Invalid fixture"); return { organizationId: org(f.organizationId), category: choice(f.category, categories) }; });
    return { organizationId: organization, role, rfqs, fixtureSuppliers };
  } catch { return fail(502, "RFQ service returned inconsistent identity or visibility evidence"); }
}
async function api(options: Options, method: string, suffix = "", body?: object): Promise<unknown> {
  const token = auth(options.authorization), organization = org(options.selectedOrganization);
  let response: Response;
  try { response = await (options.fetcher ?? fetch)(options.apiBaseUrl.replace(/\/$/, "") + "/api/v1/organizations/" + encodeURIComponent(organization) + "/rfq-rehearsals" + suffix, { method, headers: { Authorization: token, Accept: "application/json", ...(body ? { "Content-Type": "application/json" } : {}) }, ...(body ? { body: JSON.stringify(body) } : {}), cache: "no-store", redirect: "error", signal: AbortSignal.timeout(5000) }); } catch { return fail(503, "Unconfirmed request outcome; reload before retrying"); }
  if (!response.ok) return fail([400,401,403,404,409].includes(response.status) ? response.status : 503, "RFQ request rejected");
  try { return await response.json(); } catch { return fail(502, "Invalid response; reload before retrying"); }
}
export async function loadRfqWorkspace(options: Options): Promise<{ memberships: Membership[]; context: Context | null }> {
  auth(options.authorization); if (options.selectedOrganization !== null) org(options.selectedOrganization);
  const result = await loadBusinessHub({ ...options, selectedOrganization: null });
  const memberships = result.memberships.filter(m => roles.includes(m.role));
  if (options.selectedOrganization === null) return { memberships, context: null };
  const member = memberships.find(m => m.organizationId === options.selectedOrganization); if (!member) return fail(403, "Active proof owner membership required");
  return { memberships, context: contextFrom(await api(options, "GET"), member.organizationId, member.role) };
}
export async function parseRfqCommand(request: Request): Promise<Command> {
  auth(request.headers.get("Authorization"));
  if (request.method !== "POST" || request.headers.get("Origin") !== new URL(request.url).origin) return fail(403, "Same-origin command required");
  if (!request.headers.get("Content-Type")?.toLowerCase().startsWith("application/x-www-form-urlencoded") || Number(request.headers.get("Content-Length") ?? 0) > 16384) return fail(400, "Invalid form request");
  const raw = await request.text(); if (raw.length > 16384) return fail(400, "Form too large"); const f = new URLSearchParams(raw), action = f.get("action"), ref = id(f.get("id"));
  const common = ["action", "id"], keys = action === "save" ? [...common,"expectedVersion","title","category","specification","quantity","unit","deadline"] : action === "issue" ? [...common,"expectedVersion","invitees"] : action === "quote" ? [...common,"buyerOrganizationId","expectedRfqVersion","expectedQuoteVersion","currency","unitPrice","leadTimeDays","validityUntil","terms"] : [];
  if (!keys.length || keys.length !== Array.from(f.keys()).length || !keys.every(k => f.getAll(k).length === 1)) return fail(400, "Invalid form fields");
  function n(key: string, min: number, max: number) { const v = f.get(key) ?? ""; if (!/^\d{1,7}$/.test(v)) return fail(400, "Invalid number"); return num(Number(v), min, max); }
  function utc(key: string) { const v = f.get(key) ?? ""; if (!/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}$/.test(v)) return fail(400, "Enter UTC date and time"); const z = v + ":00Z"; const checked = time(z); if (new Date(checked).toISOString().slice(0,16) !== v) return fail(400, "Invalid UTC date"); return checked; }
  if (action === "save") return { action, id: ref, expectedVersion: n("expectedVersion",0,1000000), title: title(f.get("title")), category: choice(f.get("category"),categories), specification: str((f.get("specification") ?? "").replace(/\r\n/g,"\n"),1000), quantity: n("quantity",1,1000000), unit: choice(f.get("unit"),units), deadline: utc("deadline") };
  if (action === "issue") { const invitees = (f.get("invitees") ?? "").split(",").map(v => org(v.trim())); if (invitees.length < 1 || invitees.length > 5 || new Set(invitees).size !== invitees.length) return fail(400, "Invalid invitation list"); return { action, id: ref, expectedVersion: n("expectedVersion",1,1000000), invitees }; }
  const currency = choice(f.get("currency"),["USD","CNY","UGX"]);
  return { action: "quote", id: ref, buyerOrganizationId: org(f.get("buyerOrganizationId")), expectedRfqVersion: n("expectedRfqVersion",1,1000001), expectedQuoteVersion: n("expectedQuoteVersion",0,19), currency, unitPrice: price(f.get("unitPrice"),currency), leadTimeDays: n("leadTimeDays",0,365), validityUntil: utc("validityUntil"), terms: str((f.get("terms") ?? "").replace(/\r\n/g,"\n"),1000) };
}
export async function runRfqCommand(options: Options, command: Command): Promise<Rfq | Quote> {
  const ref = id(command.id), organization = org(options.selectedOrganization), { action, id: _id, ...body } = command;
  const raw = await api(options, action === "save" ? "PUT" : "POST", "/" + ref + (action === "save" ? "" : "/" + action), body);
  try {
    if (command.action === "quote") { const quote = projectQuote(raw); if (quote.rfqId !== ref || quote.buyerOrganizationId !== command.buyerOrganizationId || quote.supplierOrganizationId !== organization || quote.rfqVersion !== command.expectedRfqVersion || quote.version !== command.expectedQuoteVersion + 1) return fail(502,"Unconfirmed quote outcome"); return quote; }
    const r = projectRfq(raw); if (r.id !== ref || r.buyerOrganizationId !== organization || r.version !== command.expectedVersion + 1 || r.status !== (command.action === "save" ? "DRAFT" : "ISSUED")) return fail(502,"Unconfirmed RFQ outcome"); return r;
  } catch { return fail(502,"Unconfirmed command outcome; reload before retrying"); }
}
