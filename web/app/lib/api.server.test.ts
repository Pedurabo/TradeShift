import assert from "node:assert/strict";
import test from "node:test";
import { createServer } from "node:http";
import { once } from "node:events";
import { loadCatalogueState, loadPublicSuppliers, loadWorkspaceRecord } from "./api.server";
import { catalogueSummary, filterSuppliers, readCatalogueFilters } from "./catalogue";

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


const sampleSuppliers = [
  { id: "1", name: "Synthetic Office", category: "Office", description: "Paper and stationery", location: "Kampala" },
  { id: "2", name: "Synthetic Logistics", category: "Logistics", description: "Cargo and delivery", location: "Entebbe" },
  { id: "3", name: "Synthetic Paper", category: "Office", description: "Packaging", location: "Kampala" },
];

test("search combines case-insensitive text and category filtering", () => {
  const filters = readCatalogueFilters(new URLSearchParams("q=+KAMPALA+&category=Office"));
  assert.deepEqual(filterSuppliers(sampleSuppliers, filters).map((item) => item.id), ["1", "3"]);
  assert.deepEqual(filterSuppliers(sampleSuppliers, { query: "cargo", category: "Office" }), []);
  assert.deepEqual(filterSuppliers(sampleSuppliers, { query: "cargo", category: "" }).map((item) => item.id), ["2"]);
});

test("catalogue summary derives unique categories and locations without inventing data", () => {
  assert.deepEqual(catalogueSummary(sampleSuppliers), {
    supplierCount: 3, categories: ["Logistics", "Office"], locations: ["Entebbe", "Kampala"],
  });
  assert.deepEqual(catalogueSummary([]), { supplierCount: 0, categories: [], locations: [] });
  assert.deepEqual(readCatalogueFilters(new URLSearchParams()), { query: "", category: "" });
  assert.equal(readCatalogueFilters(new URLSearchParams({ q: "x".repeat(200) })).query.length, 100);
});

test("distinguishes an unavailable catalogue from a successful empty result", async () => {
  assert.deepEqual(await loadCatalogueState("http://localhost:8080", async () => Response.json([])),
    { status: "available", suppliers: [] });
  assert.deepEqual(await loadCatalogueState("http://localhost:8080", async () => { throw new Error("offline"); }),
    { status: "unavailable", suppliers: [], reason: "unavailable" });
  assert.deepEqual(await loadCatalogueState("http://localhost:8080", async () => new Response("not JSON")),
    { status: "unavailable", suppliers: [], reason: "invalid-response" });
});

test("public projection excludes unpublished, duplicate and private fields", async () => {
  const publicItem = { ...sampleSuppliers[0], publicationStatus: "PUBLIC", privateNote: "not for browser" };
  const received = await loadPublicSuppliers({
    apiBaseUrl: "http://localhost:8080",
    fetcher: async (_url, init) => {
      assert.equal(new Headers(init?.headers).has("authorization"), false);
      assert.equal(init?.redirect, "error");
      return Response.json([publicItem, publicItem, { ...sampleSuppliers[1], publicationStatus: "DRAFT" }]);
    },
  });
  assert.deepEqual(received, [sampleSuppliers[0]]);
});

test("rejects invalid bearer syntax and path traversal without calling the backend", async () => {
  const fetcher = async () => { assert.fail("Unexpected backend call"); };
  await assert.rejects(loadWorkspaceRecord({ authorization: "Basic sample", apiBaseUrl: "http://localhost:8080", fetcher }),
    (error: unknown) => error instanceof Response && error.status === 401);
  await assert.rejects(loadWorkspaceRecord({ authorization: "Bearer test", apiBaseUrl: "http://localhost:8080", organizationId: "../org-b", fetcher }),
    (error: unknown) => error instanceof Response && error.status === 400);
});

test("rejects a successful response for the wrong organisation or record", async () => {
  for (const mismatched of [{ organizationId: "org-b", id: "record-a" }, { organizationId: "org-a", id: "record-b" }]) {
    await assert.rejects(loadWorkspaceRecord({
      authorization: "Bearer test", apiBaseUrl: "http://localhost:8080",
      fetcher: async () => Response.json({ ...mismatched, title: "Other record", classification: "CONFIDENTIAL" }),
    }), (error: unknown) => error instanceof Response && error.status === 502);
  }
});

test("protected service rejects malformed JSON without exposing upstream payload", async () => {
  await assert.rejects(loadWorkspaceRecord({
    authorization: "Bearer test", apiBaseUrl: "http://localhost:8080",
    fetcher: async () => new Response("not JSON"),
  }), (error: unknown) => error instanceof Response && error.status === 502);
});

test("actual loopback HTTP transport forwards the credential and selected identifiers without following redirects", async () => {
  const requests: Array<{ path: string | undefined; authorization: string | undefined }> = [];
  const server = createServer((req, res) => {
    requests.push({ path: req.url, authorization: req.headers.authorization });
    if (req.url === "/api/v1/organizations/org-b/records/record-b") {
      res.writeHead(200, { "Content-Type": "application/json" });
      res.end(JSON.stringify({ id: "record-b", organizationId: "org-b", title: "Synthetic record", classification: "CONFIDENTIAL", secret: "not projected" }));
    } else if (req.url === "/api/v1/organizations/org-b/records/redirect") {
      res.writeHead(302, { Location: "/unexpected" }); res.end();
    } else {
      res.writeHead(403); res.end("denied");
    }
  });
  server.listen(0, "127.0.0.1");
  try {
    await once(server, "listening");
    const address = server.address();
    assert.ok(address && typeof address !== "string");
    const options = { authorization: "Bearer test-fixture", apiBaseUrl: "http://127.0.0.1:" + address.port, organizationId: "org-b" };
    assert.deepEqual(await loadWorkspaceRecord({ ...options, recordId: "record-b" }),
      { organizationId: "org-b", id: "record-b", title: "Synthetic record", classification: "CONFIDENTIAL" });
    await assert.rejects(loadWorkspaceRecord({ ...options, recordId: "denied" }),
      (error: unknown) => error instanceof Response && error.status === 403);
    await assert.rejects(loadWorkspaceRecord({ ...options, recordId: "redirect" }),
      (error: unknown) => error instanceof Response && error.status === 503);
    assert.deepEqual(requests, [
      { path: "/api/v1/organizations/org-b/records/record-b", authorization: "Bearer test-fixture" },
      { path: "/api/v1/organizations/org-b/records/denied", authorization: "Bearer test-fixture" },
      { path: "/api/v1/organizations/org-b/records/redirect", authorization: "Bearer test-fixture" },
    ]);
  } finally {
    server.closeAllConnections();
    await new Promise<void>((resolve, reject) => server.close((err) => err ? reject(err) : resolve()));
  }
});
