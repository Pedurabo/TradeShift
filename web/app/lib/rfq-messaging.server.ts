import type { Context, RfqView } from "./rfq.server";
import { loadRfqWorkspace } from "./rfq.server";

type FetchLike = (input: RequestInfo | URL, init?: RequestInit) => Promise<Response>;
type Options = { authorization: string | null; apiBaseUrl: string; selectedOrganization: string | null; fetcher?: FetchLike };
export type ThreadRef = { buyerOrganizationId: string; rfqId: string; supplierOrganizationId: string; expectedRfqVersion: number };
export type Message = { id: string; sequence: number; senderOrganizationId: string; body: string; sentAt: string };
export type Thread = { organizationId: string; role: Context["role"]; buyerOrganizationId: string; rfqId: string; supplierOrganizationId: string; rfqVersion: number; canSend: boolean; messages: Message[] };
export type Send = { messageId: string; body: string };
const identifier = /^[A-Za-z0-9_-]{1,120}$/;
const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/;
const obj = (v: unknown): v is Record<string, unknown> => typeof v === "object" && v !== null && !Array.isArray(v);
function fail(status: number, message: string): never { throw new Response(message, { status }); }
function auth(token: string | null): string { return token && /^Bearer [^\s]+$/i.test(token) ? token : fail(401, "Authentication required"); }
function org(v: unknown): string { return typeof v === "string" && identifier.test(v) ? v : fail(400, "Invalid organisation reference"); }
function id(v: unknown): string { return typeof v === "string" && uuid.test(v) ? v : fail(400, "Invalid message or RFQ reference"); }
function syntheticText(v: unknown): string {
  if (typeof v !== "string") return fail(400, "Invalid synthetic clarification");
  const s = v.replace(/\r\n/g, "\n").trim();
  if (s.length < 11 || s.length > 1000 || !s.startsWith("Synthetic ") || /[\u0000-\u0009\u000b-\u001f\u007f-\u009f@]/.test(s)) return fail(400, "Use synthetic clarification text");
  return s;
}
export function threadRef(context: Context, view: RfqView, supplier: string): ThreadRef {
  const r = view.rfq;
  if (r.status !== "ISSUED" || (context.role === "BUYER_OWNER" ? r.buyerOrganizationId !== context.organizationId || !view.invitees.includes(supplier) : supplier !== context.organizationId || view.invitees.length !== 0)) return fail(403, "Conversation unavailable");
  return { buyerOrganizationId: r.buyerOrganizationId, rfqId: r.id, supplierOrganizationId: org(supplier), expectedRfqVersion: r.version };
}
export function threadFrom(raw: unknown, orgId: string, role: Context["role"], ref: ThreadRef): Thread {
  try {
    if (!obj(raw) || raw.organizationId !== orgId || raw.role !== role || raw.buyerOrganizationId !== ref.buyerOrganizationId || raw.rfqId !== ref.rfqId || raw.supplierOrganizationId !== ref.supplierOrganizationId || raw.rfqVersion !== ref.expectedRfqVersion || typeof raw.canSend !== "boolean" || !Array.isArray(raw.messages) || raw.messages.length > 50 || (raw.messages.length === 50 && raw.canSend)) return fail(502, "Invalid conversation context");
    if (ref.buyerOrganizationId === ref.supplierOrganizationId || (role === "BUYER_OWNER" ? orgId !== ref.buyerOrganizationId : orgId !== ref.supplierOrganizationId)) return fail(502, "Invalid participant context");
    const seen = new Set<string>();
    const messages = raw.messages.map((v: unknown, index: number): Message => {
      if (!obj(v) || v.sequence !== index + 1 || typeof v.sentAt !== "string" || !v.sentAt.endsWith("Z") || !Number.isFinite(Date.parse(v.sentAt)) || v.sentAt.length > 35 || (v.senderOrganizationId !== ref.buyerOrganizationId && v.senderOrganizationId !== ref.supplierOrganizationId)) return fail(502, "Invalid message evidence");
      const mid = id(v.id); if (seen.has(mid)) return fail(502, "Duplicate message evidence"); seen.add(mid);
      return { id: mid, sequence: index + 1, senderOrganizationId: v.senderOrganizationId, body: syntheticText(v.body), sentAt: v.sentAt };
    });
    return { organizationId: orgId, role, buyerOrganizationId: ref.buyerOrganizationId, rfqId: ref.rfqId, supplierOrganizationId: ref.supplierOrganizationId, rfqVersion: ref.expectedRfqVersion, canSend: raw.canSend, messages };
  } catch { return fail(502, "Messaging service returned inconsistent conversation evidence"); }
}
async function api(options: Options, ref: ThreadRef, command?: Send): Promise<unknown> {
  const token = auth(options.authorization), selected = org(options.selectedOrganization), rfq = id(ref.rfqId);
  const { buyerOrganizationId, supplierOrganizationId, expectedRfqVersion } = ref;
  const params = new URLSearchParams({ buyerOrganizationId, supplierOrganizationId, expectedRfqVersion: String(expectedRfqVersion) });
  const endpoint = options.apiBaseUrl.replace(/\/$/, "") + "/api/v1/organizations/" + encodeURIComponent(selected) + "/rfq-rehearsals/" + rfq + "/messages";
  let response: Response;
  try { response = await (options.fetcher ?? fetch)(endpoint + (command ? "" : "?" + params), { method: command ? "POST" : "GET", headers: { Authorization: token, Accept: "application/json", ...(command ? { "Content-Type": "application/json" } : {}) }, ...(command ? { body: JSON.stringify({ buyerOrganizationId, supplierOrganizationId, expectedRfqVersion, messageId: id(command.messageId), body: syntheticText(command.body) }) } : {}), cache: "no-store", redirect: "error", signal: AbortSignal.timeout(5000) }); }
  catch (e) { if (e instanceof Response) throw e; return fail(503, "Unconfirmed request outcome; reload before retrying"); }
  if (!response.ok) return fail([400,401,403,404,409].includes(response.status) ? response.status : 503, "Conversation request rejected");
  try { return await response.json(); } catch { return fail(502, "Unconfirmed conversation response"); }
}
export async function selectConversation(options: Options, buyer: string | null, rfq: string | null, peer: string | null) {
  auth(options.authorization); const buyerId = org(buyer), rfqId = id(rfq), selected = org(options.selectedOrganization);
  const { context } = await loadRfqWorkspace(options);
  const view = context?.rfqs.find(v => v.rfq.buyerOrganizationId === buyerId && v.rfq.id === rfqId && v.rfq.status === "ISSUED");
  if (!context || context.organizationId !== selected || !view) return fail(404, "Issued RFQ unavailable");
  const peers = context.role === "BUYER_OWNER" ? view.invitees : [context.organizationId];
  const supplier = peer === null ? (context.role === "SUPPLIER_OWNER" ? context.organizationId : null) : org(peer);
  if (supplier !== null && !peers.includes(supplier)) return fail(403, "Conversation unavailable");
  const ref = supplier === null ? null : threadRef(context, view, supplier);
  return { context, view, peers, ref };
}
export async function loadConversation(options: Options, ref: ThreadRef, role: Context["role"]): Promise<Thread> {
  return threadFrom(await api(options, ref), org(options.selectedOrganization), role, ref);
}
export async function parseMessageForm(request: Request): Promise<Send & { expectedRfqVersion: number }> {
  auth(request.headers.get("Authorization"));
  if (request.method !== "POST" || request.headers.get("Origin") !== new URL(request.url).origin) return fail(403, "Same-origin command required");
  const contentType = request.headers.get("Content-Type")?.split(";")[0].trim().toLowerCase();
  if (contentType !== "application/x-www-form-urlencoded" || Number(request.headers.get("Content-Length") ?? 0) > 12000) return fail(400, "Invalid form request");
  const raw = await request.text(); if (raw.length > 12000) return fail(400, "Form too large");
  const f = new URLSearchParams(raw), keys = ["messageId","body","expectedRfqVersion"];
  if (Array.from(f.keys()).length !== keys.length || !keys.every(k => f.getAll(k).length === 1)) return fail(400, "Invalid form fields");
  const v = f.get("expectedRfqVersion") ?? ""; if (!/^\d{1,7}$/.test(v) || Number(v) < 1 || Number(v) > 1000001) return fail(400, "Invalid issued version");
  return { messageId: id(f.get("messageId")), body: syntheticText(f.get("body")), expectedRfqVersion: Number(v) };
}
export async function sendConversationMessage(options: Options, ref: ThreadRef, role: Context["role"], command: Send): Promise<Thread> {
  const thread = threadFrom(await api(options, ref, command), org(options.selectedOrganization), role, ref);
  const acknowledged = thread.messages.find(m => m.id === command.messageId);
  if (!acknowledged || acknowledged.senderOrganizationId !== thread.organizationId || acknowledged.body !== command.body) return fail(502, "Unconfirmed message outcome; reload before retrying");
  return thread;
}
