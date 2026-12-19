import assert from "node:assert/strict";
import test from "node:test";
import { catalogueFrom, loadProductCatalogue, parseCatalogueCommand, parseFields, runCatalogueCommand } from "./product-catalogue.server";
const id = "01234567-89ab-4cde-8f01-23456789abcd";
const org = "org-s", category = "PACKAGING_OFFICE_SUPPLIES";
const fields = { name: "Synthetic carton", description: "Sample product", originCountry: "CN", minimumOrderQuantity: 100, unit: "BOX", leadTimeDays: 14, indicativePrice: "12.50", currency: "USD" };
const record = { ...fields, id, organizationId: org, category, status: "DRAFT", version: 1, updatedAt: "2026-12-19T08:00:00Z", publicationStatus: "PRIVATE" };
const context = { organizationId: org, preparationCategory: category, drafts: [record] };
const base = { authorization: "Bearer synthetic", apiBaseUrl: "http://localhost:8080", selectedOrganization: org };
const memberships = [{ organizationId: org, role: "SUPPLIER_OWNER" }, { organizationId: "org-b", role: "BUYER_OWNER" }];
const hasStatus = (status: number) => (error: unknown) => error instanceof Response && error.status === status;
function form(values: Record<string, string>, origin = "http://localhost:3000") { return new Request("http://localhost:3000/product-catalogue?organization=org-s", { method: "POST", headers: { Authorization: base.authorization, Origin: origin, "Content-Type": "application/x-www-form-urlencoded" }, body: new URLSearchParams(values) }); }

test("valid synthetic fields and optional exact decimal price", () => {
  assert.deepEqual(parseFields(fields), fields);
  assert.deepEqual(parseFields({ ...fields, indicativePrice: "", currency: "" }), { ...fields, indicativePrice: "", currency: "" });
  for (const bad of [{ ...fields, name: "Actual company product" }, { ...fields, minimumOrderQuantity: 0 }, { ...fields, leadTimeDays: 366 }, { ...fields, indicativePrice: "0.00" }, { ...fields, currency: "UGX" }, { ...fields, currency: "" }]) assert.throws(() => parseFields(bad), hasStatus(400));
});

test("form rejects cross-origin, extra state fields and invalid numeric values", async () => {
  const data = { action: "archive", id, expectedVersion: "1" };
  await assert.rejects(parseCatalogueCommand(form(data, "https://other.example")), hasStatus(403));
  await assert.rejects(parseCatalogueCommand(form({ ...data, status: "PUBLIC" })), hasStatus(400));
  await assert.rejects(parseCatalogueCommand(form({ ...data, expectedVersion: "1.5" })), hasStatus(400));
});

test("form parses known fields and retains the stable client draft reference", async () => {
  const formFields = Object.fromEntries(Object.entries(fields).map(([key, value]) => [key, String(value)]));
  assert.deepEqual(await parseCatalogueCommand(form({ action: "save", id, expectedVersion: "0", ...formFields })), { action: "save", id, expectedVersion: 0, fields });
  assert.deepEqual(await parseCatalogueCommand(form({ action: "archive", id, expectedVersion: "1" })), { action: "archive", id, expectedVersion: 1 });
});

test("catalogue projection rejects other tenants, duplicates, wrong categories and publication", () => {
  assert.deepEqual(catalogueFrom(context, org), context);
  for (const invalid of [{ ...context, organizationId: "org-x" }, { ...context, drafts: [record, record] }, { ...context, drafts: [{ ...record, organizationId: "org-x" }] }, { ...context, drafts: [{ ...record, category: "HOUSEHOLD_GENERAL_USE" }] }, { ...context, drafts: [{ ...record, publicationStatus: "PUBLIC" }] }]) assert.throws(() => catalogueFrom(invalid, org), hasStatus(502));
});

test("supplier-owner memberships are selected without exposing other roles", async () => {
  const result = await loadProductCatalogue({ ...base, selectedOrganization: null, fetcher: async () => Response.json(memberships) });
  assert.deepEqual(result, { memberships: [memberships[0]], context: null });
  let calls = 0;
  await assert.rejects(loadProductCatalogue({ ...base, selectedOrganization: "org-b", fetcher: async () => { calls++; return Response.json(memberships); } }), hasStatus(403));
  assert.equal(calls, 1);
});

test("selected catalogue read uses bearer, private projection and tenant path", async () => {
  let calls = 0;
  const result = await loadProductCatalogue({ ...base, fetcher: async (url, init) => {
    assert.equal(new Headers(init?.headers).get("authorization"), base.authorization);
    if (++calls === 1) return Response.json(memberships);
    assert.equal(String(url), base.apiBaseUrl + "/api/v1/organizations/org-s/product-drafts");
    assert.equal(init?.cache, "no-store"); assert.equal(init?.redirect, "error");
    return Response.json({ ...context, drafts: [{ ...record, internalField: "not projected" }] });
  } });
  assert.deepEqual(result.context, context);
});

test("save uses stable draft id, expected version and exact JSON projection", async () => {
  const result = await runCatalogueCommand({ ...base, fetcher: async (url, init) => {
    assert.equal(String(url), base.apiBaseUrl + "/api/v1/organizations/org-s/product-drafts/" + id);
    assert.equal(init?.method, "PUT"); assert.equal(init?.redirect, "error");
    assert.deepEqual(JSON.parse(String(init?.body)), { expectedVersion: 0, ...fields });
    return Response.json(record);
  } }, { action: "save", id, expectedVersion: 0, fields });
  assert.deepEqual(result, record);
});

test("archive requires a current version and confirms archived state", async () => {
  const archived = { ...record, version: 2, status: "ARCHIVED" };
  const result = await runCatalogueCommand({ ...base, fetcher: async (url, init) => { assert.equal(String(url), base.apiBaseUrl + "/api/v1/organizations/org-s/product-drafts/" + id + "/archive"); assert.equal(init?.method, "POST"); assert.deepEqual(JSON.parse(String(init?.body)), { expectedVersion: 1 }); return Response.json(archived); } }, { action: "archive", id, expectedVersion: 1 });
  assert.deepEqual(result, archived);
});

test("unexpected version, identity or state never confirms a write", async () => {
  for (const value of [{ ...record, version: 3 }, { ...record, organizationId: "org-x" }, { ...record, status: "ARCHIVED" }, { ...record, publicationStatus: "PUBLIC" }]) await assert.rejects(runCatalogueCommand({ ...base, fetcher: async () => Response.json(value) }, { action: "save", id, expectedVersion: 0, fields }), hasStatus(502));
});

test("denied, disabled, conflicted and uncertain requests never retry automatically", async () => {
  for (const status of [401, 403, 404, 409, 503]) { let calls = 0; await assert.rejects(runCatalogueCommand({ ...base, fetcher: async () => { calls++; return new Response("rejected", { status }); } }, { action: "archive", id, expectedVersion: 1 }), hasStatus(status)); assert.equal(calls, 1); }
  let calls = 0; await assert.rejects(runCatalogueCommand({ ...base, fetcher: async () => { calls++; throw new Error("offline"); } }, { action: "archive", id, expectedVersion: 1 }), hasStatus(503)); assert.equal(calls, 1);
});
