import type { WorkspaceRecord } from "./api.server";

export type Membership = { organizationId: string; role: string };
export type OrganisationWorkspace = Membership & { records: WorkspaceRecord[] };
export type BusinessHubData = { memberships: Membership[]; workspace: OrganisationWorkspace | null };
type FetchLike = (input: RequestInfo | URL, init?: RequestInit) => Promise<Response>;
const identifier = /^[A-Za-z0-9_-]{1,120}$/;
const isObject = (value: unknown): value is Record<string, unknown> =>
  typeof value === "object" && value !== null && !Array.isArray(value);
const isIdentifier = (value: unknown): value is string => typeof value === "string" && identifier.test(value);
const isText = (value: unknown): value is string => typeof value === "string" && value.trim().length > 0;

function invalidResponse(): never {
  throw new Response("Invalid response from the organisation service.", { status: 502 });
}

async function readProtectedJson(base: string, path: string, authorization: string, fetcher: FetchLike): Promise<unknown> {
  let response: Response;
  try {
    response = await fetcher(base.replace(/\/$/, "") + path, {
      headers: { Authorization: authorization, Accept: "application/json" },
      cache: "no-store", redirect: "error", signal: AbortSignal.timeout(5000),
    });
  } catch {
    throw new Response("Organisation service unavailable.", { status: 503 });
  }
  if (!response.ok) {
    const status = [401, 403, 404].includes(response.status) ? response.status : 503;
    throw new Response("Organisation request rejected.", { status });
  }
  try { return await response.json(); } catch { return invalidResponse(); }
}

function membershipsFrom(payload: unknown): Membership[] {
  if (!Array.isArray(payload)) return invalidResponse();
  const seen = new Set<string>();
  return payload.map((value: unknown) => {
    if (!isObject(value) || !isIdentifier(value.organizationId) || !isText(value.role) || seen.has(value.organizationId)) {
      return invalidResponse();
    }
    seen.add(value.organizationId);
    return { organizationId: value.organizationId, role: value.role };
  });
}

function workspaceFrom(payload: unknown, membership: Membership): OrganisationWorkspace {
  if (!isObject(payload) || payload.organizationId !== membership.organizationId || !isText(payload.role) || !Array.isArray(payload.records)) {
    return invalidResponse();
  }
  if (payload.role !== membership.role) {
    throw new Response("Membership context changed; reload before continuing.", { status: 409 });
  }
  const seen = new Set<string>();
  const records = payload.records.map((value: unknown) => {
    if (!isObject(value) || value.organizationId !== membership.organizationId || !isIdentifier(value.id) ||
        seen.has(value.id) || !isText(value.title) || !isText(value.classification)) {
      return invalidResponse();
    }
    seen.add(value.id);
    return { id: value.id, organizationId: membership.organizationId, title: value.title, classification: value.classification };
  });
  return { ...membership, records };
}

export async function loadBusinessHub(options: {
  authorization: string | null;
  apiBaseUrl: string;
  selectedOrganization: string | null;
  fetcher?: FetchLike;
}): Promise<BusinessHubData> {
  const { authorization, apiBaseUrl, selectedOrganization, fetcher = fetch } = options;
  if (!authorization || !/^Bearer [^\s]+$/i.test(authorization)) {
    throw new Response("Authentication required.", { status: 401 });
  }
  if (selectedOrganization !== null && !isIdentifier(selectedOrganization)) {
    throw new Response("Invalid organisation reference.", { status: 400 });
  }
  const memberships = membershipsFrom(await readProtectedJson(apiBaseUrl, "/api/v1/me/organizations", authorization, fetcher));
  if (selectedOrganization === null) {
    return { memberships, workspace: null };
  }
  const membership = memberships.find((item) => item.organizationId === selectedOrganization);
  if (!membership) throw new Response("Active organisation membership required.", { status: 403 });
  // Discovery is not an authorization grant. The backend must independently verify
  // current membership again when retrieving the selected organisation's records.
  const workspace = workspaceFrom(await readProtectedJson(apiBaseUrl,
    "/api/v1/organizations/" + encodeURIComponent(selectedOrganization) + "/workspace", authorization, fetcher), membership);
  return { memberships, workspace };
}
