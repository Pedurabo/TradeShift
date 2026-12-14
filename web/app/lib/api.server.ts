export type WorkspaceRecord = {
  id: string;
  organizationId: string;
  title: string;
  classification: string;
};

type FetchLike = (input: RequestInfo | URL, init?: RequestInit) => Promise<Response>;

export async function loadWorkspaceRecord(options: {
  authorization: string | null;
  apiBaseUrl: string;
  fetcher?: FetchLike;
}): Promise<WorkspaceRecord> {
  if (!options.authorization?.startsWith("Bearer ")) {
    throw new Response("Authentication required", { status: 401 });
  }

  const fetcher = options.fetcher ?? fetch;
  const apiUrl = options.apiBaseUrl.replace(/\/$/, "") +
    "/api/v1/organizations/org-a/records/record-a";
  const response = await fetcher(apiUrl, {
    headers: { Authorization: options.authorization },
  });

  if (!response.ok) {
    const message =
      response.status === 403
        ? "Access denied for the selected organisation."
        : response.status === 404
          ? "The record is not available in this organisation."
          : "The protected API request could not be completed.";
    throw new Response(message, { status: response.status });
  }

  return (await response.json()) as WorkspaceRecord;
}
