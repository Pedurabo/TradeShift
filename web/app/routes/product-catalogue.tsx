import { useState } from "react";
import { randomUUID } from "node:crypto";
import { Form, Link, isRouteErrorResponse, redirect, useLoaderData, useLocation, useRouteError } from "react-router";
import { loadProductCatalogue, parseCatalogueCommand, runCatalogueCommand } from "../lib/product-catalogue.server";
import type { ProductDraft } from "../lib/product-catalogue.server";
export function meta() { return [{ title: "Product catalogue preparation | TradeShift Uganda" }]; }
export function headers() { return { "Cache-Control": "private, no-store" }; }
function options(request: Request) { return { authorization: request.headers.get("Authorization"), apiBaseUrl: process.env.API_BASE_URL ?? "http://localhost:8080", selectedOrganization: new URL(request.url).searchParams.get("organization") }; }
export async function loader({ request }: { request: Request }) {
  const data = await loadProductCatalogue(options(request));
  const selected = new URL(request.url).searchParams.get("draft");
  const draft = selected ? data.context?.drafts.find(d => d.id === selected) : null;
  if (selected && !draft) throw new Response("Draft unavailable", { status: 404 });
  return { ...data, draft: draft ?? null, newDraftId: randomUUID() };
}
export async function action({ request }: { request: Request }) {
  const context = options(request), command = await parseCatalogueCommand(request);
  const result = await runCatalogueCommand(context, command);
  return redirect("/product-catalogue?" + new URLSearchParams({ organization: result.organizationId, draft: result.id }).toString(), { status: 303, headers: { "Cache-Control": "private, no-store" } });
}
const displayCategory = (value: string) => value === "HOUSEHOLD_GENERAL_USE" ? "Non-electrical household and general-use goods" : "Packaging and ordinary office supplies";
const url = (organization: string, draft?: string) => "/product-catalogue?" + new URLSearchParams(draft ? { organization, draft } : { organization }).toString();

export function ErrorBoundary() {
  const error = useRouteError(), location = useLocation(), status = isRouteErrorResponse(error) ? error.status : 503;
  const messages: Record<number, [string, string]> = {
    400: ["Product input rejected", "Check the synthetic fields and current draft version."], 401: ["Authentication required", "Sign-in with a test supplier-owner identity is required; the browser identity provider is not configured."],
    403: ["Access denied", "The request or active supplier-owner membership was not authorised."], 404: ["Catalogue unavailable", "The synthetic proof is disabled, or the selected draft is unavailable."],
    409: ["Preparation unavailable or changed", "Submit the synthetic onboarding application first. If already submitted, reload the draft list to resolve any stale version or repeated command."],
  };
  const [heading, message] = messages[status] ?? ["Product service unavailable", "The outcome is unconfirmed. Reload the draft list before retrying; no command is automatically resubmitted."];
  return <><header className="page-heading"><div><p className="eyebrow">Global Trade</p><h1>Product catalogue</h1></div></header><section className="panel access-state" role="alert"><span className="access-label">Restricted access · {status}</span><h2>{heading}</h2><p>{message}</p><div className="hub-actions"><Link reloadDocument to={location.pathname + location.search} className="button secondary">Reload status</Link><Link reloadDocument to="/product-catalogue" className="button secondary">Choose organisation</Link><Link reloadDocument to="/supplier-onboarding" className="button secondary">Supplier onboarding</Link></div></section></>;
}

function Editor({ org, draft, newId }: { org: string; draft: ProductDraft | null; newId: string }) {
  const target = url(org, draft?.id), archived = draft?.status === "ARCHIVED";
  return <section className="panel"><div className="panel-heading"><h2>{draft ? "Product details" : "New product draft"}</h2><span className="muted">{draft ? `Version ${draft.version}` : "Private rehearsal"}</span></div>
    {archived && draft ? <div className="onboarding-form"><span className="access-label">Archived · read-only</span><h3>{draft.name}</h3><p>{draft.description}</p><dl className="onboarding-details"><dt>Origin</dt><dd>{draft.originCountry}</dd><dt>Minimum order</dt><dd>{draft.minimumOrderQuantity} {draft.unit}</dd><dt>Lead time</dt><dd>{draft.leadTimeDays} days</dd><dt>Indicative price</dt><dd>{draft.indicativePrice ? `${draft.currency} ${draft.indicativePrice} per ${draft.unit.toLowerCase()}` : "Not declared"}</dd></dl></div> : <Form method="post" action={target} reloadDocument className="onboarding-form" key={draft ? draft.id + ":" + draft.version : newId}>
      <input type="hidden" name="action" value="save"/><input type="hidden" name="id" value={draft?.id ?? newId}/><input type="hidden" name="expectedVersion" value={draft?.version ?? 0}/>
      <label className="field">Synthetic product name<input name="name" required minLength={11} maxLength={120} defaultValue={draft?.name ?? "Synthetic "}/></label>
      <label className="field">Description and specifications<textarea name="description" rows={4} required maxLength={1000} defaultValue={draft?.description ?? ""}/></label>
      <div className="product-field-grid"><label className="field">Declared origin code<input name="originCountry" required pattern="[A-Z]{2}" maxLength={2} defaultValue={draft?.originCountry ?? "CN"}/></label><label className="field">Order unit<select name="unit" defaultValue={draft?.unit ?? "UNIT"}>{["UNIT","PACK","BOX","CARTON"].map(v => <option key={v}>{v}</option>)}</select></label>
      <label className="field">Minimum order quantity<input name="minimumOrderQuantity" type="number" min={1} max={1000000} required defaultValue={draft?.minimumOrderQuantity ?? 1}/></label><label className="field">Lead time (days)<input name="leadTimeDays" type="number" min={0} max={365} required defaultValue={draft?.leadTimeDays ?? 0}/></label>
      <label className="field">Indicative price per order unit (optional)<input name="indicativePrice" inputMode="decimal" maxLength={12} defaultValue={draft?.indicativePrice ?? ""}/></label><label className="field">Currency<select name="currency" defaultValue={draft?.currency ?? ""}><option value="">Not declared</option>{["USD","CNY","UGX"].map(v => <option key={v}>{v}</option>)}</select></label></div><button type="submit" className="button primary">Save private draft</button>
    </Form>}
    {draft && !archived && <Form method="post" action={target} reloadDocument className="onboarding-form product-archive"><input type="hidden" name="action" value="archive"/><input type="hidden" name="id" value={draft.id}/><input type="hidden" name="expectedVersion" value={draft.version}/><p className="muted">Archiving preserves this draft and its history. It cannot be restored in the proof.</p><button type="submit" className="button secondary">Archive draft</button></Form>}
  </section>;
}

export default function ProductCatalogue() {
  const { memberships, context, draft, newDraftId } = useLoaderData<typeof loader>();
  const [search, setSearch] = useState(""), [status, setStatus] = useState("ALL");
  const rows = context?.drafts ?? [], filtered = rows.filter(row => (status === "ALL" || row.status === status) && [row.name, row.description, row.originCountry].some(field => field.toLowerCase().includes(search.trim().toLowerCase())));
  return <><header className="page-heading"><div><p className="eyebrow">Global Trade</p><h1>Product catalogue</h1><p className="muted">Prepare private synthetic product drafts. No actual listing is published.</p></div><Link reloadDocument to="/supplier-onboarding" className="button secondary">Supplier onboarding</Link></header>
    <section className="panel filter-panel"><Form method="get" reloadDocument className="filter-form"><label className="field">Supplier organisation<select name="organization" defaultValue={context?.organizationId ?? ""} required><option value="" disabled>Select supplier-owner membership</option>{memberships.map(m => <option key={m.organizationId} value={m.organizationId}>{m.organizationId}</option>)}</select></label><button className="button secondary" disabled={!memberships.length}>Open catalogue</button></Form></section>
    {!context ? <section className="panel empty-state"><h3>{memberships.length ? "Select an organisation" : "No active supplier-owner membership"}</h3><p>Complete a synthetic onboarding submission to prepare product drafts in this proof.</p></section> : <>
      <section className="metrics"><article className="metric"><span>Private drafts</span><strong>{rows.filter(r => r.status === "DRAFT").length}</strong><small>Not approved or published</small></article><article className="metric"><span>Archived drafts</span><strong>{rows.filter(r => r.status === "ARCHIVED").length}</strong><small>Retained for traceability</small></article><article className="metric hub-context-metric"><span>Preparation category</span><strong>{displayCategory(context.preparationCategory)}</strong><small>Validation candidate only</small></article></section>
      <div className="onboarding-grid"><section className="panel"><div className="panel-heading"><h2>Organisation drafts</h2><Link reloadDocument to={url(context.organizationId)} className="button secondary">New draft</Link></div><div className="onboarding-form"><div className="product-field-grid"><label className="field">Search products<input value={search} onChange={e => setSearch(e.target.value)} placeholder="Name, description, origin"/></label><label className="field">Status<select value={status} onChange={e => setStatus(e.target.value)}><option value="ALL">All</option><option value="DRAFT">Draft</option><option value="ARCHIVED">Archived</option></select></label></div><p className="muted" role="status">{filtered.length} of {rows.length} drafts</p>{!filtered.length ? <p className="muted">No matching product drafts.</p> : filtered.map(row => <Link reloadDocument to={url(context.organizationId, row.id)} key={row.id} className={"product-draft-row" + (draft?.id === row.id ? " selected" : "")}><div><strong>{row.name}</strong><small>{row.originCountry} · MOQ {row.minimumOrderQuantity} {row.unit} · v{row.version}</small></div><span className="access-label">{row.status === "ARCHIVED" ? "Archived" : "Draft"}</span></Link>)}</div></section><Editor org={context.organizationId} draft={draft} newId={newDraftId}/></div>
    </>}
    <p className="muted notice">Synthetic-only preparation. Supplier approval, category opening, evidence/media, moderation, publication and actual commercial quotations are not enabled.</p>
  </>;
}
