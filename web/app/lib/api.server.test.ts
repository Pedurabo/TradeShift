import assert from "node:assert/strict";
import test from "node:test";
import { loadPublicSuppliers, loadWorkspaceRecord } from "./api.server";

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

test("loads and maps only public supplier records", async () => {
  const suppliers = await loadPublicSuppliers({
    apiBaseUrl: "http://localhost:8080/",
    fetcher: async (url, init) => {
      assert.equal(String(url), "http://localhost:8080/api/v1/public/suppliers");
      assert.equal(new Headers(init?.headers).get("Accept"), "application/json");
      return Response.json([
        { id: "s-1", name: "Public supplier", category: "Office", description: "Public listing", location: "Kampala", publicationStatus: "PUBLIC" },
        { id: "s-2", name: "Draft supplier", category: "Office", description: "Not public", location: "Kampala", publicationStatus: "DRAFT" },
      ]);
    },
  });
  assert.deepEqual(suppliers, [{
    id: "s-1",
    name: "Public supplier",
    category: "Office",
    description: "Public listing",
    location: "Kampala",
  }]);
});

test("returns an empty list when the API has no public suppliers", async () => {
  const suppliers = await loadPublicSuppliers({
    apiBaseUrl: "http://localhost:8080",
    fetcher: async () => Response.json([]),
  });
  assert.deepEqual(suppliers, []);
});

test("reports backend unavailability as HTTP 503", async () => {
  await assert.rejects(
    loadPublicSuppliers({
      apiBaseUrl: "http://localhost:8080",
      fetcher: async () => new Response("unavailable", { status: 500 }),
    }),
    (error: unknown) => error instanceof Response && error.status === 503,
  );
});

test("rejects malformed public supplier payloads", async () => {
  await assert.rejects(
    loadPublicSuppliers({
      apiBaseUrl: "http://localhost:8080",
      fetcher: async () => Response.json({ suppliers: [] }),
    }),
    (error: unknown) => error instanceof Response && error.status === 502,
  );
});
