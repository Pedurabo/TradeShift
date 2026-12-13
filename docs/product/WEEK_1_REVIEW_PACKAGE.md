# Week 1 — Consolidated product-owner review package

**Status:** Consolidated review draft; not a declaration of Week 1 completion.  
**Preparation date:** 13 December 2026.  
**Week 1 window:** 14–20 December 2026.  
**Roadmap window:** 14 December 2026 – 13 June 2027.  
**Pilot-readiness target:** 13 June 2027.

## 1. Purpose and decision boundary

This package brings together the six principal customer/operational journeys, their walkthroughs, acceptance-test designs, current approvals, unresolved product decisions and evidence requirements for a structured Week 1 review.

It is a review pack, not a blanket approval. Existing recorded approvals remain limited to the decisions expressly captured in the decision register. Draft walkthroughs and test specifications are not accepted merely because they are merged into GitHub. No application implementation, technology/provider selection, paid provisioning, external commercial commitment or production deployment is authorised by this package.

## 2. Six-journey register

| Journey | Purpose | Walkthrough | Acceptance specification | Current status |
|---|---|---|---|---|
| J-01 Visitor-to-buyer | Public discovery, registration, buyer organisation/membership and RFQ entry | `WEEK_1_JOURNEY_WALKTHROUGHS.md` §1 plus D-037–D-047 | `J01_ACCEPTANCE_TEST_SPEC.md` | Business decisions D-037–D-047 recorded; 22 test scenarios drafted; execution/evidence outstanding |
| J-02 Supplier onboarding/publication | Supplier application, private evidence, review and separate product moderation/publication | `WEEK_1_JOURNEY_WALKTHROUGHS.md` §2 | `J02_ACCEPTANCE_TEST_SPEC.md` | Detailed walkthrough and 25 scenarios drafted; product-policy review and test execution outstanding |
| J-03 RFQ/quotation | Buyer RFQ, supplier invitations, quote versions, clarifications, comparison and sourcing outcome | `J03_RFQ_QUOTATION_WALKTHROUGH.md` | `J03_ACCEPTANCE_TEST_SPEC.md` | Detailed walkthrough and 30 scenarios drafted; policy decisions and test execution outstanding |
| J-04 Demonstration/trade coordination | Approved product demonstration, moderated managed session and trade-record linkage | `J04_DEMO_TRADE_COORDINATION_WALKTHROUGH.md` | `J04_ACCEPTANCE_TEST_SPEC.md` | Detailed walkthrough and 32 scenarios drafted; provider/recording/trade policy decisions and tests outstanding |
| J-05 Business Hub managed services | Separately purchased Tradeshift-delivered services from request through quotation, project and deliverable review | `J05_BUSINESS_HUB_SERVICE_DELIVERY_WALKTHROUGH.md` | `J05_ACCEPTANCE_TEST_SPEC.md` | Draft walkthrough and 28 scenarios prepared for review; commercial/operational policies and tests outstanding |
| J-06 Staff review/moderation/support | Assignment-scoped staff operations, privileged administration and independent audit | `J06_STAFF_REVIEW_MODERATION_SUPPORT_WALKTHROUGH.md` | `J06_ACCEPTANCE_TEST_SPEC.md` | Draft walkthrough and 28 scenarios prepared for review; staff governance/access policies and tests outstanding |

**Important:** The J-01 test specification contains 22 scenarios; J-02 contains 25; J-03 contains 30; J-04 contains 32; J-05 contains 28; J-06 contains 28. These are proposed test designs, not executed test results.

## 3. Cross-journey invariants requiring explicit design and evidence

1. **Identity and organisation context:** customer, supplier and staff identities are distinct; active organisation context is explicit; membership alone does not grant unrelated organisation access.
2. **Tenant/object isolation:** every private object has an owner and permitted actor set; direct references, search, attachments, exports, notifications and staff views enforce the same boundary.
3. **Least privilege and separation of duties:** buyer/supplier roles are separate from staff roles; reviewer, moderator, support, administrator and auditor responsibilities remain distinct.
4. **Version integrity:** RFQs, quotations, service quotations, deliverables, documents and decisions preserve history; a later version never silently rewrites an earlier accepted/submitted version.
5. **Commercial truthfulness:** subscription and separately purchased services are distinct; quote acceptance, supplier selection, PO snapshots and task status do not automatically imply legal contract formation, payment, custody or fulfilment guarantee.
6. **Moderation and evidence privacy:** supplier evidence and internal review notes remain private; public disclosure is limited to approved information; event recording remains off unless separately approved.
7. **Auditability:** consequential access, decisions, assignments, approvals, moderation, commercial actions, administration and exceptions are attributable and reviewable.
8. **Safe failure and retry:** ambiguous submissions, provider failures, upload failures and retries do not silently duplicate or misrepresent outcomes.
9. **Human accountability:** no autonomous supplier approval, commercial award, purchase, milestone verification or public publishing is assumed.
10. **Evidence before completion:** each journey requires executed or justified non-applicable scenarios, defect closure/retest evidence and explicit owner acceptance.

## 4. Open policy decision register for review

The actionable, prioritised decision backlog—with proposed accountable roles, dependencies, review order and explicit blocked work—is maintained in [WEEK_1_OPEN_DECISION_WORKLIST.md](WEEK_1_OPEN_DECISION_WORKLIST.md). Its W1-OD identifiers are tracking references only, not approved Decision Register IDs.

### Product and commercial
- Launch supplier categories, evidence requirements, eligibility and review outcomes (J-02).
- RFQ visibility, required fields, invitation lifecycle, quote revisions/withdrawal, clarification visibility, comparison and award rules (J-03).
- Event categories, audience access, moderation ownership, video provider criteria, recording/replay position, PO snapshot meaning and milestone evidence (J-04).
- Managed-service catalogue, requester/approver authority, quotation/tax/currency/validity rules, service capacity, change control and deliverable acceptance (J-05).
- Subscription/service separation is a standing requirement; the annual software subscription planning minimum is USD 200/year. This is not a price for separately purchased services.

### Identity, security and operations
- Identity/account lifecycle and recovery/MFA.
- Buyer/supplier membership lifecycle and staff role governance.
- Detailed object ownership/access matrix and staff permission bundles.
- Sensitive evidence, file upload, storage, scanning, retention, deletion and legal hold.
- Notification content, recipient revalidation and delivery failure behaviour.
- Audit event catalogue, log protection, retention and review ownership.
- Conflict-of-interest, privileged administration, break-glass access and second-person approval.
- Support/moderation queues, assignment, escalation coverage and incident handling.

### Legal, privacy, finance and provider due diligence
- Qualified review of privacy, data processing, cross-border access, retention and recording/consent.
- Commercial terms, tax, invoicing, payment mechanics, cancellation/refund and legal effect of quotations/PO snapshots.
- Video, identity, storage, notification, payment and other provider evaluation criteria; no provider is selected by this package.
- Service capacity, staffing and operational commitments must be evidenced before being promised.

## 5. Acceptance evidence and gate discipline

For each journey:
- map each scenario to the approved requirement/decision;
- execute in an approved non-production environment using synthetic data;
- record build, tester, date, result and restricted evidence reference;
- mark policy-dependent scenarios Blocked until expected outcomes are approved;
- resolve and retest critical/high-severity failures;
- document non-applicable cases with accountable-owner rationale;
- obtain explicit product-owner acceptance and operational-owner acceptance where applicable.

Week 1 review should produce agreed amendments, named decision owners, prioritised dependencies and a traceable backlog. It does not replace Month 1 technical/security design or G1 evidence.

## 6. Week 1 review agenda and outputs

1. Confirm six journey outcomes, actors, entry conditions and scope boundaries.
2. Review J-02 supplier application/evidence/moderation separation.
3. Review J-03 RFQ confidentiality, quote versioning and award boundaries.
4. Review J-04 audience access, moderation, recording default-off and trade-record semantics.
5. Review J-05 managed-service catalogue, commercial authority and deliverable acceptance.
6. Review J-06 staff role governance, assignment, privileged access and audit independence.
7. Review cross-journey invariants, privacy/security/legal dependencies and operating capacity.
8. Record accept/amend/reject/defer decisions with owner, rationale, date and impact.
9. Prioritise backlog themes and assign owners; estimates remain provisional until dependencies are understood.
10. Identify evidence required for Week 1 exit and Month 1/G1 without prematurely marking either complete.

**Required outputs:** updated decision register; accepted/amended journey baselines; named owners for open decisions; prioritised backlog and dependency map; updated risk register; documented Week 1 evidence and explicit product-owner review outcome.

## 7. Review decision record template

For every proposed decision, record:
- ID and affected journey/cross-journey rule;
- exact question and options considered;
- decision: accept / amend / reject / defer;
- chosen outcome and rationale;
- decision owner and date;
- customer/operational evidence;
- privacy, security, legal, cost and schedule impact;
- dependencies and follow-up owner;
- evidence required before implementation or acceptance.

No blank field should be silently inferred. A deferred decision must identify what work is blocked and the owner/date for review.

## 8. Week 1 and Month 1 status

- Week 1 begins 14 December 2026; this package is prepared on 13 December.
- Week 1 is not yet complete.
- Month 1 has not started; G1 has not passed.
- No journey acceptance tests have been executed.
- No application implementation or production deployment is claimed.
- No backend, browser framework, database/data-access approach, hosting, identity provider or video provider is selected by this package.
- Android and browser experiences remain required within the six-month roadmap.
- Paid provisioning and external commitments require separate explicit approval.

## 9. Completion boundary

This package is ready to support a structured product-owner review. It is not evidence that the review has occurred, that all decisions are approved, that the backlog is prioritised, that acceptance tests passed, that Week 1 is complete or that G1 is passed. Those statuses may change only when the corresponding decisions and evidence are recorded in the repository.
