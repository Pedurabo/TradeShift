import { Form, Link, isRouteErrorResponse, useLoaderData, useRouteError } from "react-router";
import { loadBusinessHub } from "../lib/business-hub.server";

export function meta() { return [{ title: "Business Hub | TradeShift Uganda" }]; }
export function headers() { return { "Cache-Control": "private, no-store" }; }

export async function loader({ request }: { request: Request }) {
  return loadBusinessHub({
    authorization: request.headers.get("Authorization"),
    apiBaseUrl: process.env.API_BASE_URL ?? "http://localhost:8080",
    selectedOrganization: new URL(request.url).searchParams.get("organization"),
  });
}

function roleLabel(role: string) { return role.toLowerCase().split("_").join(" "); }

export function ErrorBoundary() {
  const error = useRouteError();
  const status = isRouteErrorResponse(error) ? error.status : 503;
  const messages: Record<number, [string, string]> = {
    400: ["Invalid organisation", "Select a valid organisation reference."],
    401: ["Authentication required", "Business Hub requires an authenticated account. The proof identity provider has not yet been configured for regular browser sign-in."],
    403: ["Organisation access denied", "Your current identity does not have active membership in the selected organisation."],
    404: ["Workspace not found", "The selected workspace is unavailable."],
    409: ["Membership context changed", "Your role changed while the workspace was loading. Reload your organisation list."],
  };
  const [title, detail] = messages[status] ?? ["Business Hub unavailable", "The shared API did not return a usable response. No organisation records are displayed."];
  return <>
    <header className="page-heading"><div><p className="eyebrow">Business operations</p><h1>Business Hub</h1></div></header>
    <section role="alert" className="panel access-state">
      <span className="access-label">Restricted access · {status}</span><h2>{title}</h2><p>{detail}</p>
      <div className="hub-actions"><Link reloadDocument to="/business-hub" className="button secondary">Reload organisations</Link><Link to="/suppliers" className="button secondary">Browse public suppliers</Link></div>
    </section>
  </>;
}

export default function BusinessHub() {
  const { memberships, workspace } = useLoaderData<typeof loader>();
  return <>
    <header className="page-heading"><div><p className="eyebrow">Business operations</p><h1>Business Hub</h1><p className="muted">Switch between your active organisations and inspect their authorised records.</p></div><Link reloadDocument to="/business-hub" className="button secondary">Refresh memberships</Link></header>
    <section className="metrics" aria-label="Business Hub summary">
      <article className="metric"><span>Active organisations</span><strong>{memberships.length}</strong><small>Current account memberships</small></article>
      <article className="metric hub-context-metric"><span>Selected organisation</span><strong>{workspace?.organizationId ?? "None"}</strong><small>{workspace ? roleLabel(workspace.role) : "Select an organisation"}</small></article>
      <article className="metric"><span>Accessible records</span><strong>{workspace ? workspace.records.length : "—"}</strong><small>Selected organisation only</small></article>
    </section>
    <section className="panel">
      <div className="panel-heading"><h2>Your organisations</h2><span className="muted">Active memberships only</span></div>
      {memberships.length === 0 ? <div className="empty-state"><h3>No active organisations</h3><p>Your authenticated account currently has no active organisation membership.</p></div> :
        <div className="hub-memberships">{memberships.map((membership) => <article key={membership.organizationId} className={"hub-membership" + (workspace?.organizationId === membership.organizationId ? " selected" : "")}>
          <div><h3>{membership.organizationId}</h3><p className="muted hub-role">{roleLabel(membership.role)}</p></div>
          {workspace?.organizationId === membership.organizationId ? <span className="access-label authorised">Current organisation</span> :
            <Form method="get" reloadDocument><input type="hidden" name="organization" value={membership.organizationId}/><button type="submit" className="button secondary">Open organisation</button></Form>}
        </article>)}</div>}
    </section>
    <section className="panel">
      <div className="panel-heading"><h2>Organisation records</h2>{workspace && <span className="muted">{workspace.organizationId} · {workspace.records.length} records</span>}</div>
      {!workspace ? <div className="empty-state"><h3>Select an organisation</h3><p>Records are displayed only after the shared backend confirms your current membership.</p></div> :
        workspace.records.length === 0 ? <div className="empty-state"><h3>No records in this workspace</h3><p>Your organisation is accessible, but the API returned no records.</p></div> :
        <div className="table-scroll"><table className="supplier-table"><thead><tr><th>Record</th><th>Reference</th><th>Classification</th><th></th></tr></thead><tbody>
        {workspace.records.map((record) => <tr key={record.id}><td><strong>{record.title}</strong></td><td>{record.id}</td><td>{record.classification}</td><td><Link reloadDocument to={"/workspace?" + new URLSearchParams({ organization: workspace.organizationId, record: record.id }).toString()}>Open record</Link></td></tr>)}</tbody></table></div>}
    </section>
    <p className="muted notice">Synthetic demonstration. Membership and records are read-only; profile and member administration require approved role rules and audit controls.</p>
  </>;
}
