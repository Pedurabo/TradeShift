export type WorkspaceRecord = {
  id: string;
  organizationId: string;
  title: string;
  classification: string;
};

export type PublicSupplier = {
  id: string;
  name: string;
  category: string;
  description: string;
  location: string;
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

export async function loadPublicSuppliers(options: {
  apiBaseUrl: string;
  fetcher?: FetchLike;
}): Promise<PublicSupplier[]> {
  const fetcher = options.fetcher ?? fetch;
  let response: Response;
  try {
    response = await fetcher(
      options.apiBaseUrl.replace(/\/$/, "") + "/api/v1/public/suppliers",
      { headers: { Accept: "application/json" } },
    );
  } catch {
    throw new Response("The supplier catalogue is temporarily unavailable.", { status: 503 });
  }

  if (!response.ok) {
    throw new Response("The supplier catalogue is temporarily unavailable.", { status: 503 });
  }

  const payload: unknown = await response.json();
  if (!Array.isArray(payload)) {
    throw new Response("The supplier catalogue returned an invalid response.", { status: 502 });
  }

  const suppliers: PublicSupplier[] = [];
  for (const item of payload) {
    if (
      typeof item === "object" &&
      item !== null &&
      "publicationStatus" in item &&
      item.publicationStatus === "PUBLIC" &&
      "id" in item && typeof item.id === "string" &&
      "name" in item && typeof item.name === "string" &&
      "category" in item && typeof item.category === "string" &&
      "description" in item && typeof item.description === "string" &&
      "location" in item && typeof item.location === "string"
    ) {
      suppliers.push({
        id: item.id,
        name: item.name,
        category: item.category,
        description: item.description,
        location: item.location,
      });
    }
  }
  return suppliers;
}
