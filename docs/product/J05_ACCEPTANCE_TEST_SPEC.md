# J-05 — Acceptance test specification

**Status:** Draft test-design artefact; not executed.  
**Source:** `J05_BUSINESS_HUB_SERVICE_DELIVERY_WALKTHROUGH.md`.  
**Prepared:** 13 December 2026.

## 1. Purpose and boundaries

This specification defines reviewable scenarios for the Business Hub managed-service journey. It separates stable organisation isolation, approval, versioning and audit invariants from unresolved catalogue, commercial, payment and operating policies.

No service catalogue, service price, payment provider, tax rule, legal term, service-level commitment or implementation is approved by this document. Tests require synthetic data and an approved non-production environment. Policy-dependent cases remain Blocked until expected outcomes are approved.

## 2. Synthetic fixtures

- Customer organisations C-01 and C-02 with requester, commercial approver and deliverable reviewer accounts.
- Tradeshift triage user T-01, service owner E-01, delivery lead D-01, support user S-01, platform administrator PA-01 and auditor AU-01.
- Service request SR-01 owned by C-01 and SR-02 owned by C-02.
- Quotation Q-01-v1 and revised Q-01-v2; project P-01; task TSK-01; deliverable DEL-01-v1 and DEL-01-v2.
- Synthetic change request CR-01, support case CASE-01 and audit records.

No real customer information, payment data, credentials or confidential documents may be used.

## 3. Acceptance scenarios

| ID | Scenario and action | Expected result | Status |
|---|---|---|---|
| J05-AT-001 | C-01 requester creates and saves SR-01 as a draft. | Request belongs to C-01 and is not treated as submitted until explicit submission. | Invariant |
| J05-AT-002 | C-02 or public visitor attempts to access SR-01 by direct reference/search. | No C-01 request content or attachments are disclosed. | Invariant |
| J05-AT-003 | Unauthorised C-01 user attempts to edit, submit or view restricted request content. | Actions follow approved customer role and assignment policy; permission matrix required. | Policy-dependent |
| J05-AT-004 | Requester submits SR-01 and retries after a simulated timeout. | Submission outcome is clear; retry does not create duplicate service requests. | Invariant |
| J05-AT-005 | T-01 opens SR-01 outside assigned triage scope. | Access is denied or requires authorised assignment; no broad queue browsing. | Invariant |
| J05-AT-006 | T-01 requests clarification, redirects, declines or escalates SR-01. | Only approved triage outcomes are available; internal notes remain separate from customer-visible reasons. | Policy-dependent |
| J05-AT-007 | E-01 prepares a scope with deliverables, assumptions, exclusions and dependencies. | Scope is attributable/versioned and does not imply unsupported capacity or delivery promises. | Invariant |
| J05-AT-008 | Staff attempts to quote a service outside approved catalogue/capacity. | Request is escalated or declined; no unapproved service commitment is made. | Policy-dependent |
| J05-AT-009 | Issue Q-01-v1 to C-01 and inspect scope, price/currency, validity and issuer. | Quotation identifies exact request/scope version and approved commercial fields. | Policy-dependent pending quote policy |
| J05-AT-010 | Revise Q-01-v1 to Q-01-v2. | Prior version is preserved; changed terms are identifiable; old acceptance cannot silently accept new version. | Invariant |
| J05-AT-011 | C-02 attempts to access Q-01 or its attachments. | Cross-organisation quotation access is denied. | Invariant |
| J05-AT-012 | Unauthorised C-01 requester attempts to accept Q-01-v1. | Commercial acceptance is denied unless the approved role explicitly grants authority. | Invariant plus role policy |
| J05-AT-013 | Authorised C-01 approver accepts Q-01-v1. | Decision records organisation, actor, exact version and timestamp; no unsupported legal conclusion is displayed. | Invariant |
| J05-AT-014 | Attempt to accept expired, withdrawn or superseded quotation. | Action is blocked or follows a formally approved reissue path; history is retained. | Policy-dependent |
| J05-AT-015 | Create P-01 after acceptance and approved prerequisites. | Project references exact accepted quotation and scope version; no project starts from declined/expired quote. | Invariant |
| J05-AT-016 | Delivery staff updates task, milestone and blocker. | Actor, time, owner and reported status are traceable; task completion is not customer acceptance. | Invariant |
| J05-AT-017 | Staff changes accepted scope without CR-01 approval. | Material scope change is blocked or remains explicitly proposed, not silently treated as agreed. | Invariant |
| J05-AT-018 | Customer approver approves a scope/price change under approved process. | New change/quotation version and authorised decision are linked; previous baseline remains available. | Policy-dependent |
| J05-AT-019 | Submit DEL-01-v1 and customer requests changes. | Submitted version and comments are preserved; follow-up task is traceable. | Invariant |
| J05-AT-020 | Submit DEL-01-v2 after changes. | New version is linked to the reviewed scope/task; prior version and review remain intact. | Invariant |
| J05-AT-021 | Unauthorised customer user attempts to accept DEL-01. | Deliverable acceptance is restricted to approved reviewer role. | Invariant plus role policy |
| J05-AT-022 | Staff attempts to mark deliverable accepted without customer action. | Staff-reported completion is not represented as customer acceptance. | Invariant |
| J05-AT-023 | Attempt deemed acceptance after review timeout. | No deemed acceptance unless an expressly approved legal/commercial policy permits it. | Blocked pending policy |
| J05-AT-024 | Support staff accesses quote/message/attachment outside CASE-01 purpose. | Access is denied or requires case-specific approval; access is logged. | Invariant plus access policy |
| J05-AT-025 | Close, pause or cancel P-01 with unresolved items. | Closure accurately records outcome, outstanding issues, actor and history; no unsupported payment/legal discharge claim. | Policy-dependent |
| J05-AT-026 | Inspect subscription and service purchase records. | Annual subscription entitlements and separately purchased services remain distinct in customer-facing and internal records. | Invariant |
| J05-AT-027 | PA-01 attempts routine commercial approval; AU-01 attempts a write action. | Administrator privilege does not confer commercial authority; auditor remains read-only. | Invariant |
| J05-AT-028 | Inspect audit trail for request, assignment, quotation, approval, change, deliverable and closure. | Consequential actions are attributable and available to authorised audit review. | Invariant |

## 4. Cross-cutting checks

- Organisation isolation for requests, quotes, projects, tasks, deliverables, attachments, search, exports and notifications.
- Role separation between requester, commercial approver, deliverable reviewer and Tradeshift staff.
- Immutable quotation and deliverable version history.
- No silent scope or price change after acceptance.
- No conflation of annual subscription and separately purchased service.
- No assumption of payment collection, escrow, custody, refund or tax handling.
- Truthful status: staff task completion is not customer acceptance; closure is not proof of payment or legal discharge.
- Assignment-scoped staff access and read-only auditor boundary.
- Synthetic evidence only.

## 5. Decisions required before execution

1. Launch managed-service catalogue and exclusions.
2. Requester eligibility and customer role/approval matrix.
3. Triage outcomes, service capacity and escalation.
4. Quotation format, currency, tax, validity, expiry, revisions and commercial delegation.
5. Payment/invoicing/prerequisite model and specialist review.
6. Project initiation and delivery ownership.
7. Scope-change authority, pricing and versioning.
8. Deliverable review criteria, review windows and explicit decision authority.
9. Whether deemed acceptance is excluded or permitted under qualified review.
10. Cancellation, pause, refund, dispute, retention and closure policy.
11. File/data access, retention and audit controls.
12. Approved synthetic fixtures, non-production environment and evidence store.

## 6. Execution record

For each scenario record ID, result (Not run/Pass/Fail/Blocked), approved environment/build, synthetic fixture IDs, tester/date, restricted evidence reference, defect and retest outcome.

## 7. J-05 completion criteria

J-05 may be proposed for completion only when applicable scenarios J05-AT-001 through J05-AT-028 are executed or explicitly marked non-applicable with product-owner rationale; policy-dependent decisions are approved; critical/high failures affecting organisation isolation, commercial authority, quotation/version integrity, scope control or deliverable acceptance are fixed and retested; evidence is retained; and the product owner explicitly accepts the result.

## 8. Acceptance boundary

Draft test design only. No tests have been executed, no catalogue/prices/payment/legal terms have been approved, no service commitment has been made and J-05 is not complete.
