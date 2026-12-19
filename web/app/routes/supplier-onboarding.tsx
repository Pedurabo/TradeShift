import { Form, Link, isRouteErrorResponse, redirect, useLoaderData, useLocation, useRouteError } from "react-router";
import { loadSupplierOnboarding, parseOnboardingCommand, runOnboardingCommand } from "../lib/supplier-onboarding.server";

export function meta() { return [{ title: "Supplier onboarding | TradeShift Uganda" }]; }
export function headers() { return { "Cache-Control": "private, no-store" }; }
function options(request: Request) { return { authorization: request.headers.get("Authorization"), apiBaseUrl: process.env.API_BASE_URL ?? "http://localhost:8080", selectedOrganization: new URL(request.url).searchParams.get("organization") }; }
export async function loader({ request }: { request: Request }) { return loadSupplierOnboarding(options(request)); }
export async function action({ request }: { request: Request }) {
  const context = options(request);
  const command = await parseOnboardingCommand(request);
  await runOnboardingCommand(context, command);
  return redirect("/supplier-onboarding?" + new URLSearchParams({ organization: context.selectedOrganization ?? "" }).toString(), { status: 303, headers: { "Cache-Control": "private, no-store" } });
}
const types = [["MANUFACTURER", "Manufacturer / factory"], ["TRADING_COMPANY", "Trading company"], ["WHOLESALER", "Wholesaler"], ["DISTRIBUTOR", "Distributor"], ["EXPORTER", "Exporter"]];
const categories = [["HOUSEHOLD_GENERAL_USE", "Non-electrical household / general-use goods"], ["PACKAGING_OFFICE_SUPPLIES", "Packaging and ordinary office supplies"]];
const label = (choices: string[][], value: string) => choices.find(v => v[0] === value)?.[1] ?? value;

export function ErrorBoundary() {
  const error = useRouteError(), location = useLocation();
  const status = isRouteErrorResponse(error) ? error.status : 503;
  const messages: Record<number, [string, string]> = {
    400: ["Application input rejected", "Use valid synthetic fields and the current application version."],
    401: ["Authentication required", "An authenticated supplier-owner account is required. Browser sign-in integration remains outstanding."],
    403: ["Access denied", "The request or organisation membership was not authorised."],
    404: ["Synthetic onboarding unavailable", "The isolated onboarding proof is disabled or unavailable. It must be explicitly enabled for synthetic testing only."],
    409: ["Application changed", "The version is stale or the application is already submitted. Reload to confirm its status before retrying."],
  };
  const [title, detail] = messages[status] ?? ["Application service unavailable", "The outcome could not be confirmed. Reload the current application before retrying; no automatic resubmission is performed."];
  return <><header className="page-heading"><div><p className="eyebrow">Global Trade</p><h1>Supplier onboarding</h1></div></header><section role="alert" className="panel access-state"><span className="access-label">Restricted access · {status}</span><h2>{title}</h2><p>{detail}</p><div className="hub-actions"><Link reloadDocument to={location.pathname + location.search} className="button secondary">Reload status</Link><Link reloadDocument to="/supplier-onboarding" className="button secondary">Choose organisation</Link></div></section></>;
}

export default function SupplierOnboarding() {
  const { memberships, context } = useLoaderData<typeof loader>();
  const application = context?.application;
  const submitted = application?.status === "SUBMITTED_PENDING";
  return <>
    <header className="page-heading"><div><p className="eyebrow">Global Trade</p><h1>Supplier onboarding</h1><p className="muted">Prepare and submit a private synthetic supplier application.</p></div><Link reloadDocument to="/business-hub" className="button secondary">Business Hub</Link></header>
    <section className="panel filter-panel"><Form method="get" reloadDocument className="filter-form" key={context?.organizationId ?? "none"}><label className="field">Supplier organisation<select name="organization" defaultValue={context?.organizationId ?? ""} required><option value="" disabled>Select active supplier-owner membership</option>{memberships.map(m => <option key={m.organizationId} value={m.organizationId}>{m.organizationId}</option>)}</select></label><button type="submit" className="button secondary" disabled={!memberships.length}>Open application</button></Form></section>
    {memberships.length === 0 ? <section className="panel empty-state"><h3>No active supplier-owner membership</h3><p>Supplier applications are restricted to current supplier-owner accounts in this proof.</p></section> : !context ? <section className="panel empty-state"><h3>Select your organisation</h3><p>Only the selected organisation's own application can be viewed.</p></section> : <>
      <section className="metrics" aria-label="Application status"><article className="metric hub-context-metric"><span>Application state</span><strong>{submitted ? "Submitted — pending" : application ? "Draft" : "Not started"}</strong><small>Version {application?.version ?? 0}</small></article><article className="metric hub-context-metric"><span>Evidence review</span><strong>Not assessed</strong><small>No documents accepted in this proof</small></article><article className="metric hub-context-metric"><span>Public visibility</span><strong>Private</strong><small>No listing or verification granted</small></article></section>
      <div className="onboarding-grid"><section className="panel"><div className="panel-heading"><h2>Supplier application</h2><span className="muted">{context.organizationId}</span></div>
      {submitted && application ? <div className="onboarding-form"><p className="muted">This synthetic submission is pending. Its contents are read-only.</p><dl className="onboarding-details"><dt>Business name</dt><dd>{application.displayName}</dd><dt>Declared country code</dt><dd>{application.countryCode}</dd><dt>Supplier type</dt><dd>{label(types, application.supplierType)}</dd><dt>Proposed category</dt><dd>{label(categories, application.proposedCategory)}</dd></dl></div> : <Form method="post" action={"/supplier-onboarding?" + new URLSearchParams({ organization: context.organizationId }).toString()} reloadDocument className="onboarding-form" key={application?.version ?? 0}>
        <input type="hidden" name="action" value="save"/><input type="hidden" name="expectedVersion" value={application?.version ?? 0}/>
        <label className="field">Synthetic business name<input name="displayName" defaultValue={application?.displayName ?? "Synthetic "} required maxLength={120} minLength={11}/></label>
        <label className="field">Declared country code<input name="countryCode" defaultValue={application?.countryCode ?? "CN"} required maxLength={2} pattern="[A-Z]{2}"/></label>
        <label className="field">Supplier type<select name="supplierType" defaultValue={application?.supplierType ?? "MANUFACTURER"}>{types.map(([value, text]) => <option value={value} key={value}>{text}</option>)}</select></label>
        <label className="field">Proposed category<select name="proposedCategory" defaultValue={application?.proposedCategory ?? "HOUSEHOLD_GENERAL_USE"}>{categories.map(([value, text]) => <option key={value} value={value}>{text}</option>)}</select></label>
        <button className="button primary" type="submit">Save synthetic draft</button>
      </Form>}</section><section className="panel"><div className="panel-heading"><h2>Submission and verification</h2></div><div className="onboarding-form"><p className="muted">Save your draft before submitting. Submission creates a pending synthetic record only; it does not send documents, start a real review or publish a listing.</p>
      {application && <p className="muted">Saved version {application.version} · {application.updatedAt}</p>}
      {!submitted && application ? <Form method="post" action={"/supplier-onboarding?" + new URLSearchParams({ organization: context.organizationId }).toString()} reloadDocument><input type="hidden" name="action" value="submit"/><input type="hidden" name="expectedVersion" value={application.version}/><button className="button primary" type="submit">Submit saved draft</button></Form> : <span className="access-label">{submitted ? "Awaiting future review controls" : "Save a draft to continue"}</span>}
      {submitted && <Link reloadDocument to={"/product-catalogue?" + new URLSearchParams({ organization: context.organizationId }).toString()} className="button secondary">Prepare synthetic product drafts</Link>}
      <h3>Evidence limitations</h3><p className="muted">Document storage, actual evidence checks, authorised reviewer assignment, scope, expiry and publication decisions are not enabled.</p></div></section></div>
    </>}
    <p className="muted notice">Synthetic testing only. Proposed categories are validation candidates, not authorised trading categories. Do not enter real business or personal information.</p>
  </>;
}
