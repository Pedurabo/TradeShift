import assert from "node:assert/strict";
import test from "node:test";
import { loadBusinessHub } from "./business-hub.server";

const memberships = [{ organizationId: "org-a", role: "BUYER_OWNER" }, { organizationId: "org-b", role: "SUPPLIER_MEMBER" }];
const workspace = { organizationId: "org-b", role: "SUPPLIER_MEMBER", records: [
  { id: "shared-id", organizationId: "org-b", title: "Synthetic supplier record", classification: "CONFIDENTIAL" },
] };
const base = { authorization: "Bearer synthetic-test", apiBaseUrl: "http://localhost:8080", selectedOrganization: null };
const hasStatus = (status: number) => (error: unknown) => error instanceof Response && error.status === status;

test("anonymous, malformed bearer and invalid organisation fail before network access", async () => {
  const fetcher = async () => { assert.fail("Unexpected network call"); };
  for (const authorization of [null, "Basic sample"]) await assert.rejects(loadBusinessHub({ ...base, authorization, fetcher }), hasStatus(401));
  await assert.rejects(loadBusinessHub({ ...base, selectedOrganization: "../org-b", fetcher }), hasStatus(400));
});

test("membership discovery uses current identity and strips extra attributes", async () => {
  const result = await loadBusinessHub({ ...base, fetcher: async (url, init) => {
    assert.equal(String(url), base.apiBaseUrl + "/api/v1/me/organizations");
    assert.equal(new Headers(init?.headers).get("Authorization"), base.authorization);
    assert.equal(init?.cache, "no-store");
    assert.equal(init?.redirect, "error");
    return Response.json(memberships.map((m) => ({ ...m, privateField: "not projected" })));
  } });
  assert.deepEqual(result, { memberships, workspace: null });
});

test("selecting an organisation retrieves only that workspace using the same credential", async () => {
  const paths: string[] = [];
  const result = await loadBusinessHub({ ...base, selectedOrganization: "org-b", fetcher: async (url, init) => {
    paths.push(String(url));
    assert.equal(new Headers(init?.headers).get("Authorization"), base.authorization);
    return Response.json(paths.length === 1 ? memberships : { ...workspace, records: workspace.records.map(r => ({ ...r, privateNote: "not projected" })) });
  } });
  assert.deepEqual(paths, [base.apiBaseUrl + "/api/v1/me/organizations", base.apiBaseUrl + "/api/v1/organizations/org-b/workspace"]);
  assert.deepEqual(result, { memberships, workspace });
});

test("unlisted organisation is rejected without requesting its records", async () => {
  let calls = 0;
  await assert.rejects(loadBusinessHub({ ...base, selectedOrganization: "org-c", fetcher: async () => { calls++; return Response.json(memberships); } }), hasStatus(403));
  assert.equal(calls, 1);
});

test("backend denial after membership discovery is not overridden", async () => {
  let calls = 0;
  await assert.rejects(loadBusinessHub({ ...base, selectedOrganization: "org-b", fetcher: async () => ++calls === 1 ? Response.json(memberships) : new Response("denied", { status: 403 }) }), hasStatus(403));
  assert.equal(calls, 2);
});

test("role change rejects stale context rather than displaying records", async () => {
  let calls = 0;
  await assert.rejects(loadBusinessHub({ ...base, selectedOrganization: "org-b", fetcher: async () => Response.json(++calls === 1 ? memberships : { ...workspace, role: "SUPPLIER_OWNER" }) }), hasStatus(409));
});

test("mismatched workspace or foreign record fails closed", async () => {
  for (const payload of [{ ...workspace, organizationId: "org-a" }, { ...workspace, records: [{ ...workspace.records[0], organizationId: "org-a" }] }, { ...workspace, records: [...workspace.records, ...workspace.records] }]) {
    let calls = 0;
    await assert.rejects(loadBusinessHub({ ...base, selectedOrganization: "org-b", fetcher: async () => Response.json(++calls === 1 ? memberships : payload) }), hasStatus(502));
  }
});

test("successful empty memberships and empty selected workspace stay distinct", async () => {
  assert.deepEqual(await loadBusinessHub({ ...base, fetcher: async () => Response.json([]) }), { memberships: [], workspace: null });
  let calls = 0;
  const result = await loadBusinessHub({ ...base, selectedOrganization: "org-b", fetcher: async () => Response.json(++calls === 1 ? memberships : { ...workspace, records: [] }) });
  assert.deepEqual(result.workspace?.records, []);
});

test("malformed or duplicate membership evidence is rejected", async () => {
  for (const payload of [{ memberships }, [memberships[0], memberships[0]], [{ organizationId: "../bad", role: "BUYER_OWNER" }]]) {
    await assert.rejects(loadBusinessHub({ ...base, fetcher: async () => Response.json(payload) }), hasStatus(502));
  }
});

test("network failure does not masquerade as an empty workspace", async () => {
  await assert.rejects(loadBusinessHub({ ...base, fetcher: async () => { throw new Error("offline"); } }), hasStatus(503));
});
