import { randomUUID } from "node:crypto";
import { Form, Link, isRouteErrorResponse, redirect, useLoaderData, useLocation, useRouteError } from "react-router";
import { loadConversation, parseMessageForm, selectConversation, sendConversationMessage } from "../lib/rfq-messaging.server";

export function meta() { return [{ title: "Private RFQ clarification | TradeShift Uganda" }]; }
export function headers() { return { "Cache-Control": "private, no-store" }; }
function input(request: Request) {
  const params = new URL(request.url).searchParams;
  return { options: { authorization: request.headers.get("Authorization"), apiBaseUrl: process.env.API_BASE_URL ?? "http://localhost:8080", selectedOrganization: params.get("organization") }, buyer: params.get("buyer"), rfq: params.get("rfq"), peer: params.get("peer") };
}
function link(organization: string, buyer: string, rfq: string, peer?: string) {
  return "/rfq-messages?" + new URLSearchParams(peer ? { organization, buyer, rfq, peer } : { organization, buyer, rfq }).toString();
}
function backLink(organization: string, buyer: string, rfq: string) {
  return "/rfq-workspace?" + new URLSearchParams({ organization, buyer, rfq }).toString();
}
export async function loader({ request }: { request: Request }) {
  const { options, buyer, rfq, peer } = input(request);
  const { context, view, peers, ref } = await selectConversation(options, buyer, rfq, peer);
  const thread = ref ? await loadConversation(options, ref, context.role) : null;
  return { org: context.organizationId, role: context.role, rfq: view.rfq, peers, thread, newId: randomUUID() };
}
export async function action({ request }: { request: Request }) {
  const { options, buyer, rfq, peer } = input(request), command = await parseMessageForm(request);
  const { context, ref } = await selectConversation(options, buyer, rfq, peer);
  if (!ref) throw new Response("Select an authorised invitation", { status: 400 });
  if (command.expectedRfqVersion !== ref.expectedRfqVersion) throw new Response("Issued version changed", { status: 409 });
  await sendConversationMessage(options, ref, context.role, { messageId: command.messageId, body: command.body });
  return redirect(link(context.organizationId, ref.buyerOrganizationId, ref.rfqId, ref.supplierOrganizationId), { status: 303, headers: { "Cache-Control": "private, no-store" } });
}
export function ErrorBoundary() {
  const error = useRouteError(), location = useLocation(), status = isRouteErrorResponse(error) ? error.status : 503;
  const reason: Record<number,string> = {400: "Use synthetic clarification text and a valid invitation.", 401: "Valid test owner authentication is required. Browser sign-in is not yet configured.", 403: "This conversation is not accessible under your current organisation or invitation.", 404: "The issued RFQ or synthetic messaging feature is not available.", 409: "The message could not be accepted. The conversation may be closed or the request may conflict with an earlier submission."};
  return <><header className="page-heading"><div><p className="eyebrow">Global Trade</p><h1>Private RFQ clarification</h1></div></header><section className="panel access-state" role="alert"><span className="access-label">Request rejected · {status}</span><h2>Conversation unavailable</h2><p>{reason[status] ?? "The request outcome is unconfirmed. Reload and inspect history before sending again; no automatic retry is performed."}</p><div className="hub-actions"><Link reloadDocument to={location.pathname + location.search} className="button secondary">Reload conversation</Link><Link reloadDocument to="/rfq-workspace" className="button secondary">Return to RFQs</Link></div></section></>;
}
export default function RfqMessages() {
  const { org, role, rfq, peers, thread, newId } = useLoaderData<typeof loader>();
  const current = thread?.supplierOrganizationId;
  return <><header className="page-heading"><div><p className="eyebrow">Global Trade</p><h1>RFQ clarification</h1><p className="muted">{rfq.title} · Issued version {rfq.version}</p></div><Link reloadDocument className="button secondary" to={backLink(org,rfq.buyerOrganizationId,rfq.id)}>Back to RFQ</Link></header>
    <div className="messaging-grid">
      <section className="panel"><div className="panel-heading"><h2>{role === "BUYER_OWNER" ? "Invited suppliers" : "Buyer conversation"}</h2></div><div className="onboarding-form">
        {peers.length ? peers.map(peer => <Link reloadDocument key={peer} to={link(org,rfq.buyerOrganizationId,rfq.id,peer)} className={"product-draft-row"+(current===peer?" selected":"")}><div><strong>{role === "BUYER_OWNER" ? peer : rfq.buyerOrganizationId}</strong><small>Private clarification</small></div>{current===peer && <span className="access-label authorised">Selected</span>}</Link>) : <p className="muted">No invitations.</p>}
      </div></section>
      {!thread ? <section className="panel empty-state"><h3>Select an invitation</h3><p>Each supplier has its own private conversation with the buyer.</p></section> : <section className="panel"><div className="panel-heading"><div><h2>Conversation with {role === "BUYER_OWNER" ? thread.supplierOrganizationId : thread.buyerOrganizationId}</h2><p className="muted">{thread.messages.length} of 50 messages · synthetic history</p></div><Link reloadDocument className="button secondary" to={link(org,rfq.buyerOrganizationId,rfq.id,thread.supplierOrganizationId)}>Refresh</Link></div>
        <div className="message-history" aria-label="Clarification history">{thread.messages.length ? <ol className="message-list">{thread.messages.map(m => <li key={m.id} className={"message-item"+(m.senderOrganizationId===org?" own":"")}><div className="message-meta"><strong>{m.senderOrganizationId === org ? "Your organisation" : m.senderOrganizationId}</strong><time dateTime={m.sentAt}>{m.sentAt}</time></div><p>{m.body}</p></li>)}</ol> : <p className="muted empty-state">No clarification messages yet.</p>}</div>
        {thread.canSend ? <Form key={newId} method="post" reloadDocument action={link(org,rfq.buyerOrganizationId,rfq.id,thread.supplierOrganizationId)} className="onboarding-form product-archive"><input type="hidden" name="messageId" value={newId}/><input type="hidden" name="expectedRfqVersion" value={thread.rfqVersion}/><label className="field">Synthetic clarification<textarea name="body" required minLength={11} maxLength={1000} rows={4} defaultValue="Synthetic "/></label><p className="muted">Use synthetic test content only. No external messages, attachments or commercial commitments are sent.</p><button type="submit" className="button primary">Send clarification</button></Form> : <div className="onboarding-form product-archive"><p className="muted">The response window has closed or this conversation has reached its synthetic message limit. History remains visible to currently authorised participants.</p></div>}
      </section>}
    </div></>;
}
