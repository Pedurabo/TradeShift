import { Form, Link, isRouteErrorResponse, useLoaderData, useNavigation, useRouteError } from "react-router";
import { loadWorkspaceRecord } from "../lib/api.server";

export function meta() { return [{ title: "Protected workspace | TradeShift Uganda" }]; }
export function headers() { return { "Cache-Control": "private, no-store" }; }

export async function loader({ request }: { request: Request }) {
  const url = new URL(request.url);
  return loadWorkspaceRecord({
    authorization: request.headers.get("Authorization"),
    apiBaseUrl: process.env.API_BASE_URL ?? "http://localhost:8080",
    organizationId: url.searchParams.get("organization") ?? "org-a",
    recordId: url.searchParams.get("record") ?? "record-a",
  });
}

export function ErrorBoundary() {
  const error = useRouteError();
  const status = isRouteErrorResponse(error) ? error.status : 503;
  const copy: Record<number, { heading: string; description: string }> = {
    400: { heading: "Invalid workspace reference", description: "Organisation and record identifiers must contain only letters, numbers, hyphens or underscores." },
    401: { heading: "Authentication required", description: "The protected workspace requires a valid identity. The identity provider has not been configured for this demonstration." },
    403: { heading: "Access denied", description: "The shared backend has not authorised access to the selected organisation." },
    404: { heading: "Record unavailable", description: "The record is not available in this organisation." },
  };
  const message = copy[status] ?? { heading: "Workspace unavailable", description: "The secure service did not return a usable response. No protected data is displayed." };
  return (
    <><header className="page-heading"><div><p className="eyebrow">Business workspace</p><h1>Protected workspace</h1></div></header>
      <section role="alert" className="panel access-state"><span className="access-label">Restricted access · {status}</span><h2>{message.heading}</h2><p>{message.description}</p><Link to="/suppliers" className="button secondary">Browse public suppliers</Link></section></>
  );
}

export default function Workspace() {
  const record = useLoaderData<typeof loader>();
  const navigation = useNavigation();
  return (
    <>
      <header className="page-heading"><div><p className="eyebrow">Business workspace</p><h1>Organisation workspace</h1><p className="muted">Only records authorised by the shared API are displayed.</p></div></header>
      <section className="panel filter-panel">
        <Form method="get" reloadDocument className="filter-form" key={record.organizationId + "/" + record.id}>
          <label className="field">Organisation<input name="organization" defaultValue={record.organizationId} required maxLength={120} pattern={"[A-Za-z0-9_\\-]+"} /></label>
          <label className="field">Record reference<input name="record" defaultValue={record.id} required maxLength={120} pattern={"[A-Za-z0-9_\\-]+"} /></label>
          <button className="button primary" disabled={navigation.state !== "idle"}>{navigation.state === "idle" ? "Load record" : "Checking access…"}</button>
        </Form>
      </section>
      <section className="panel record-panel"><span className="access-label authorised">Authorised by shared API</span><h2>{record.title}</h2><dl><dt>Organisation</dt><dd>{record.organizationId}</dd><dt>Record reference</dt><dd>{record.id}</dd><dt>Classification</dt><dd>{record.classification}</dd></dl></section>
    </>
  );
}
