import assert from "node:assert/strict";
import test from "node:test";
import { loadSupplierOnboarding, parseOnboardingCommand, runOnboardingCommand, parseDraft } from "./supplier-onboarding.server";

const draft = { displayName: "Synthetic Factory", countryCode: "CN", supplierType: "MANUFACTURER", proposedCategory: "PACKAGING_OFFICE_SUPPLIES" };
const application = { ...draft, organizationId: "org-s", status: "DRAFT", version: 1, updatedAt: "2026-12-19T08:00:00Z", evidenceStatus: "NOT_ASSESSED", publicationStatus: "PRIVATE" };
const context = { organizationId: "org-s", application };
const base = { authorization: "Bearer synthetic-test", apiBaseUrl: "http://localhost:8080", selectedOrganization: "org-s" };
const memberships = [{ organizationId: "org-s", role: "SUPPLIER_OWNER" }, { organizationId: "org-b", role: "BUYER_OWNER" }];
const hasStatus = (status: number) => (error: unknown) => error instanceof Response && error.status === status;
const request = (fields: Record<string, string>, origin = "http://localhost:3000", authorization = "Bearer synthetic-test") => new Request("http://localhost:3000/supplier-onboarding?organization=org-s", { method: "POST", headers: { Origin: origin, Authorization: authorization, "Content-Type": "application/x-www-form-urlencoded" }, body: new URLSearchParams(fields) });

test("synthetic draft validation rejects real names, invalid categories and injected alternatives", () => {
  assert.deepEqual(parseDraft(draft), draft);
  for (const value of [{ ...draft, displayName: "Real Company" }, { ...draft, displayName: "Synthetic test@example.com" }, { ...draft, proposedCategory: "OTHER" }, { ...draft, countryCode: "China" }]) assert.throws(() => parseDraft(value), hasStatus(400));
});

test("browser command requires same origin and valid bearer", async () => {
  await assert.rejects(parseOnboardingCommand(request({ action: "submit", expectedVersion: "1" }, "https://other.example")), hasStatus(403));
  await assert.rejects(parseOnboardingCommand(request({ action: "submit", expectedVersion: "1" }, "http://localhost:3000", "Basic no")), hasStatus(401));
});

test("browser command rejects extra fields and invalid versions", async () => {
  await assert.rejects(parseOnboardingCommand(request({ action: "submit", expectedVersion: "1", status: "APPROVED" })), hasStatus(400));
  await assert.rejects(parseOnboardingCommand(request({ action: "submit", expectedVersion: "1.5" })), hasStatus(400));
});

test("browser command parses exactly the expected fields", async () => {
  assert.deepEqual(await parseOnboardingCommand(request({ action: "save", expectedVersion: "0", ...draft })), { action: "save", expectedVersion: 0, draft });
  assert.deepEqual(await parseOnboardingCommand(request({ action: "submit", expectedVersion: "1" })), { action: "submit", expectedVersion: 1 });
});

test("membership discovery excludes nonowner roles", async () => {
  const result = await loadSupplierOnboarding({ ...base, selectedOrganization: null, fetcher: async () => Response.json(memberships) });
  assert.deepEqual(result, { memberships: [memberships[0]], context: null });
  let calls = 0;
  await assert.rejects(loadSupplierOnboarding({ ...base, selectedOrganization: "org-b", fetcher: async () => { calls++; return Response.json(memberships); } }), hasStatus(403));
  assert.equal(calls, 1);
});

test("authenticated application read preserves private scope and projects known fields only", async () => {
  let calls = 0;
  const data = await loadSupplierOnboarding({ ...base, fetcher: async (_url, init) => {
    assert.equal(new Headers(init?.headers).get("authorization"), base.authorization);
    return Response.json(++calls === 1 ? memberships : { ...context, application: { ...application, internalNote: "not forwarded" } });
  } });
  assert.deepEqual(data.context, context);
});

test("save sends exact scoped method, body and no redirect", async () => {
  const result = await runOnboardingCommand({ ...base, fetcher: async (url, init) => {
    assert.equal(String(url), base.apiBaseUrl + "/api/v1/organizations/org-s/supplier-application/draft");
    assert.equal(init?.method, "PUT"); assert.equal(init?.cache, "no-store"); assert.equal(init?.redirect, "error");
    assert.equal(new Headers(init?.headers).get("authorization"), base.authorization);
    assert.deepEqual(JSON.parse(String(init?.body)), { expectedVersion: 0, ...draft });
    return Response.json(context);
  } }, { action: "save", expectedVersion: 0, draft });
  assert.deepEqual(result, context);
});

test("submission sends saved version and accepts only pending private status", async () => {
  const pending = { ...context, application: { ...application, status: "SUBMITTED_PENDING", version: 2 } };
  const result = await runOnboardingCommand({ ...base, fetcher: async (url, init) => {
    assert.equal(String(url), base.apiBaseUrl + "/api/v1/organizations/org-s/supplier-application/submit");
    assert.equal(init?.method, "POST"); assert.deepEqual(JSON.parse(String(init?.body)), { expectedVersion: 1 });
    return Response.json(pending);
  } }, { action: "submit", expectedVersion: 1 });
  assert.deepEqual(result, pending);
});

test("foreign tenant, public or approved state, and unexpected version all fail closed", async () => {
  for (const payload of [{ ...context, organizationId: "org-x" }, { ...context, application: { ...application, organizationId: "org-x" } }, { ...context, application: { ...application, publicationStatus: "PUBLIC" } }, { ...context, application: { ...application, status: "APPROVED" } }, { ...context, application: { ...application, version: 3 } }]) await assert.rejects(runOnboardingCommand({ ...base, fetcher: async () => Response.json(payload) }, { action: "save", expectedVersion: 0, draft }), hasStatus(502));
});

test("denials, disabled proof and conflicts are not retried", async () => {
  for (const status of [401, 403, 404, 409]) {
    let calls = 0;
    await assert.rejects(runOnboardingCommand({ ...base, fetcher: async () => { calls++; return new Response("rejected", { status }); } }, { action: "submit", expectedVersion: 1 }), hasStatus(status));
    assert.equal(calls, 1);
  }
});

test("unconfirmed transport failure is not automatically retried", async () => {
  let calls = 0;
  await assert.rejects(runOnboardingCommand({ ...base, fetcher: async () => { calls++; throw new Error("network"); } }, { action: "save", expectedVersion: 0, draft }), hasStatus(503));
  assert.equal(calls, 1);
});
