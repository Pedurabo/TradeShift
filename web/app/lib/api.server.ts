import type { PublicSupplier } from "./catalogue";
export type { PublicSupplier } from "./catalogue";

export type WorkspaceRecord = {
  id: string;
  organizationId: string;
  title: string;
  classification: string;
};

type FetchLike = (input: RequestInfo | URL, init?: RequestInit) => Promise<Response>;
const identifier = /^[A-Za-z0-9_-]{1,120}$/;

function objectPayload(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

export async function loadWorkspaceRecord(options: {
  authorization: string | null;
  apiBaseUrl: string;
  organizationId?: string;
  recordId?: string;
  fetcher?: FetchLike;
}): Promise<WorkspaceRecord> {
  // Only an authenticated upstream caller may supply the bearer credential.
  if (!options.authorization || !/^Bearer [^\s]+$/i.test(options.authorization)) {
    throw new Response("Authentication required", { status: 401 });
  }

  const organizationId = options.organizationId ?? "org-a";
  const recordId = options.recordId ?? "record-a";
  if (!identifier.test(organizationId) || !identifier.test(recordId)) {
    throw new Response("Invalid workspace reference.", { status: 400 });
  }

  const fetcher = options.fetcher ?? fetch;
  const apiUrl = options.apiBaseUrl.replace(/\/$/, "") +
    "/api/v1/organizations/" + encodeURIComponent(organizationId) + "/records/" + encodeURIComponent(recordId);
  let response: Response;
  try {
    response = await fetcher(apiUrl, {
      headers: { Authorization: options.authorization, Accept: "application/json" },
      redirect: "error",
      cache: "no-store",
      signal: AbortSignal.timeout(5000),
    });
  } catch {
    throw new Response("The protected service is temporarily unavailable.", { status: 503 });
  }

  if (!response.ok) {
    const errors: Record<number, string> = {
      401: "Authentication required.",
      403: "Access denied for the selected organisation.",
      404: "The record is not available in this organisation.",
    };
    throw new Response(errors[response.status] ?? "The protected service is temporarily unavailable.",
      { status: errors[response.status] ? response.status : 503 });
  }
  let payload: unknown;
  try { payload = await response.json(); } catch {
    throw new Response("Invalid response from the protected service.", { status: 502 });
  }
  if (!objectPayload(payload) || payload.id !== recordId || payload.organizationId !== organizationId ||
      typeof payload.title !== "string" || typeof payload.classification !== "string") {
    throw new Response("Invalid response from the protected service.", { status: 502 });
  }
  return { id: recordId, organizationId, title: payload.title, classification: payload.classification };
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
      { headers: { Accept: "application/json" }, redirect: "error", cache: "no-store", signal: AbortSignal.timeout(5000) },
    );
  } catch {
    throw new Response("The supplier catalogue is temporarily unavailable.", { status: 503 });
  }

  if (!response.ok) {
    throw new Response("The supplier catalogue is temporarily unavailable.", { status: 503 });
  }

  let payload: unknown;
  try { payload = await response.json(); } catch {
    throw new Response("The supplier catalogue returned an invalid response.", { status: 502 });
  }
  if (!Array.isArray(payload)) {
    throw new Response("The supplier catalogue returned an invalid response.", { status: 502 });
  }

  const suppliers: PublicSupplier[] = [];
  const knownIds = new Set<string>();
  for (const item of payload) {
    if (
      objectPayload(item) && item.publicationStatus === "PUBLIC" &&
      typeof item.id === "string" && item.id.length > 0 && !knownIds.has(item.id) &&
      typeof item.name === "string" &&
      typeof item.category === "string" &&
      typeof item.description === "string" &&
      typeof item.location === "string"
    ) {
      knownIds.add(item.id);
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

export async function loadCatalogueState(apiBaseUrl: string, fetcher?: FetchLike): Promise<
  { status: "available"; suppliers: PublicSupplier[] } |
  { status: "unavailable"; suppliers: []; reason: "unavailable" | "invalid-response" }
> {
  try {
    return { status: "available", suppliers: await loadPublicSuppliers({ apiBaseUrl, fetcher }) };
  } catch (error) {
    return { status: "unavailable", suppliers: [],
      reason: error instanceof Response && error.status === 502 ? "invalid-response" : "unavailable" };
  }
}
