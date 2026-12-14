import { useLoaderData } from "react-router";
import { loadWorkspaceRecord } from "../lib/api.server";

export async function loader({ request }: { request: Request }) {
  return loadWorkspaceRecord({
    authorization: request.headers.get("Authorization"),
    apiBaseUrl: process.env.API_BASE_URL ?? "http://localhost:8080",
  });
}

export default function Workspace() {
  const record = useLoaderData<typeof loader>();

  return (
    <main>
      <h1>Protected workspace proof</h1>
      <p>Organisation: {record.organizationId}</p>
      <h2>{record.title}</h2>
      <p>Classification: {record.classification}</p>
      <p>Access was authorised by the shared backend API.</p>
    </main>
  );
}
