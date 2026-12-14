import assert from "node:assert/strict";
import test from "node:test";
import { loadWorkspaceRecord } from "./api.server";

test("rejects missing bearer credentials before making an API request", async () => {
  let called = false;
  await assert.rejects(
    loadWorkspaceRecord({
      authorization: null,
      apiBaseUrl: "http://localhost:8080",
      fetcher: async () => {
        called = true;
        return new Response("{}");
      },
    }),
    (error: unknown) => error instanceof Response && error.status === 401,
  );
  assert.equal(called, false);
});

test("forwards bearer credentials and preserves API denial", async () => {
  let forwarded = "";
  await assert.rejects(
    loadWorkspaceRecord({
      authorization: "Bearer synthetic-test-token",
      apiBaseUrl: "http://localhost:8080/",
      fetcher: async (url, init) => {
        assert.equal(String(url), "http://localhost:8080/api/v1/organizations/org-a/records/record-a");
        forwarded = new Headers(init?.headers).get("Authorization") ?? "";
        return new Response("denied", { status: 403 });
      },
    }),
    (error: unknown) => error instanceof Response && error.status === 403,
  );
  assert.equal(forwarded, "Bearer synthetic-test-token");
});

test("returns the shared API record for an authorised caller", async () => {
  const record = await loadWorkspaceRecord({
    authorization: "Bearer synthetic-test-token",
    apiBaseUrl: "http://localhost:8080",
    fetcher: async () =>
      Response.json({
        id: "record-a",
        organizationId: "org-a",
        title: "Synthetic sourcing request",
        classification: "ORGANISATION_CONFIDENTIAL",
      }),
  });
  assert.equal(record.id, "record-a");
  assert.equal(record.organizationId, "org-a");
});
