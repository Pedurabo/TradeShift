# J-04 — Acceptance test specification

**Status:** Draft test-design artefact; not executed and not approved as completed acceptance evidence.  
**Journey:** J-04 — Product demonstration and trade coordination.  
**Source walkthrough:** `docs/product/J04_DEMO_TRADE_COORDINATION_WALKTHROUGH.md`.  
**Related journeys:** J-02 supplier eligibility/publication; J-03 RFQ/quotation.  
**Prepared:** 13 December 2026.

## 1. Purpose and boundaries

This specification turns the J-04 walkthrough into reviewable acceptance scenarios. It separates stable access, role, audit and truthfulness invariants from policy-dependent event, provider, recording and trade-coordination decisions.

This is a draft only. It does not select or provision a video provider, enable recording/replay, approve consent or retention rules, define a legal PO form, establish a milestone-verification standard, authorise live customer events, execute tests, implement application functionality or approve deployment. Policy-dependent scenarios remain Blocked until expected outcomes are approved.

Execution requires an approved non-production environment, synthetic fixtures, approved role/access design, provider test environment if applicable and qualified privacy/legal review for any recording-related test.

## 2. Synthetic fixtures and test roles

Prepare synthetic records:
- Supplier S-01 with authorised event host and one eligible published product P-01.
- Supplier S-02 and product P-02 for isolation tests.
- Event proposal E-01 linked to S-01/P-01; event E-02 for S-02/P-02.
- Buyer B-01 authorised attendee; buyer B-02 unrelated attendee; public visitor V-01.
- Event approver A-01; moderator M-01; trade-support user TS-01; platform administrator PA-01; read-only auditor AU-01.
- Synthetic RFQ R-01 and selected quote version Q-01-v1 for J-03 linkage.
- Synthetic PO snapshot PO-01, document D-01 and milestone M-01 only after the relevant policies are approved.

Fixtures must not contain real attendee details, supplier evidence, commercial documents or personal data.

## 3. Acceptance scenarios

### A. Proposal eligibility and approval

| ID | Scenario and action | Expected result | Trace / status |
|---|---|---|---|
| J04-AT-001 | As authorised S-01 representative, create E-01 linked to P-01. | Proposal is owned by S-01, linked to its eligible published product and recorded with actor/version. | Walkthrough 4.1; invariant |
| J04-AT-002 | As S-02, attempt to create or alter an event linked to S-01/P-01. | Supplier cannot act on another supplier's event or product. | Walkthrough 2, 4.1; invariant |
| J04-AT-003 | As supplier with an ineligible/suspended status or unpublished linked product, attempt to propose an event. | Eligibility policy is enforced; exact ineligibility outcomes must be approved before execution. | J-02/D-043; policy-dependent |
| J04-AT-004 | Submit an incomplete event proposal. | Required omissions are identified and event is not published or scheduled as approved. Exact required fields remain open. | Walkthrough 4.1; blocked pending policy |
| J04-AT-005 | As unauthorised staff, attempt to approve E-01. | Approval is restricted to authorised event approver scope and recorded. | Walkthrough 4.2, 6; invariant |
| J04-AT-006 | As authorised approver, approve, decline or request changes to E-01. | Only approved outcomes are available; actor, scope, rationale and date are recorded; supplier sees only approved supplier-facing content. | Walkthrough 4.2; policy-dependent details |
| J04-AT-007 | Attempt to publish or create a live room for an unapproved proposal. | No event publication/live session is available before the required approval. | Walkthrough 4.2; invariant |

### B. Audience access and live-session moderation

| ID | Scenario and action | Expected result | Trace / status |
|---|---|---|---|
| J04-AT-008 | Publish an approved event to its approved audience. | Public/event listing contains only fields approved for that audience; private room and attendee data remain protected. | Walkthrough 4.3, 6; invariant |
| J04-AT-009 | As B-01 eligible attendee, register/join E-01. | Access is granted only after the event's approved audience and identity/organisation rules are satisfied. | Walkthrough 4.3; policy-dependent |
| J04-AT-010 | As B-02 unrelated attendee or V-01 public visitor, attempt to use a private E-01 room link. | Private event access is denied; no attendee list, private link or session content is disclosed. | Walkthrough 4.3, 6; invariant |
| J04-AT-011 | As unauthorised user, attempt to join as host or moderator. | Host/moderator privileges require explicit authorised assignment; attendee access does not confer them. | Walkthrough 4.4, 6; invariant |
| J04-AT-012 | As M-01, perform an approved moderation action and inspect its record. | Moderation action is within assigned scope and attributable with reason/time/outcome under approved policy. | Walkthrough 4.4; invariant plus policy |
| J04-AT-013 | As supplier host, attempt to override a moderator action or view restricted reports. | Host cannot bypass moderator authority or access internal moderation records without separate approved permission. | Walkthrough 2, 4.4, 6; invariant |
| J04-AT-014 | Simulate provider outage, host disconnect or failed join. | System communicates the actual event/session state and follows the approved fallback/reschedule route; it does not claim a session completed when it did not. | Walkthrough 4.4, 7; policy-dependent |
| J04-AT-015 | Simulate untrusted or invalid provider callback/session status. | Provider-originated data is not accepted as authoritative without the approved validation controls. | Walkthrough 4.4, 6; technical-design dependency |

### C. Recording and replay safeguards

| ID | Scenario and action | Expected result | Trace / status |
|---|---|---|---|
| J04-AT-016 | Start an event under the default configuration. | Recording is disabled by default; no recording is initiated without explicit approval and required controls. | Walkthrough 4.5, 6; invariant |
| J04-AT-017 | Attempt to enable recording without approved policy/consent configuration. | Recording cannot be enabled; unresolved privacy/legal decisions are not bypassed by a technical toggle. | Walkthrough 4.5; invariant |
| J04-AT-018 | If recording is separately approved, test notice and consent before recording begins. | Participants receive the approved notice and required consent is captured before recording; exact process requires specialist approval. | Walkthrough 4.5; blocked |
| J04-AT-019 | Test participant non-consent or consent withdrawal under an approved recording policy. | The participant outcome and recording behaviour follow the approved policy; no silent recording or unapproved forced participation. | Walkthrough 4.5, 7; blocked |
| J04-AT-020 | Attempt replay access as an attendee outside the approved replay audience. | Replay is restricted to the approved audience and retention window; live attendance does not imply indefinite replay access. | Walkthrough 4.5; blocked pending policy |
| J04-AT-021 | Exercise recording failure, deletion request and legal hold. | Status is represented truthfully and handling follows approved retention/deletion/legal-hold process. | Walkthrough 4.5, 7; blocked |

### D. Sourcing and trade coordination linkage

| ID | Scenario and action | Expected result | Trace / status |
|---|---|---|---|
| J04-AT-022 | As B-01 attendee, open P-01 and initiate RFQ R-01. | RFQ creation uses J-03 buyer membership, privacy, invitation and submission controls; event attendance does not bypass them. | J-03; invariant |
| J04-AT-023 | Create PO-01 referencing selected quote version Q-01-v1. | Snapshot retains exact supplier and quote-version reference; it does not rewrite the source quote or imply payment/custody/legal contract formation. | Walkthrough 4.6–4.7; policy-dependent |
| J04-AT-024 | As unrelated buyer/supplier, attempt to access PO-01, D-01 or trade milestones. | Trade records are accessible only to authorised parties and assigned staff under approved scope. | Walkthrough 4.7, 6; invariant |
| J04-AT-025 | Upload a trade document and then submit a corrected version. | Document history preserves version/actor/time and access remains party-scoped; exact supported file rules require approval. | Walkthrough 4.7; invariant plus file policy |
| J04-AT-026 | As TS-01, record a manual milestone update. | Record identifies submitting actor and reported status; it is not labelled independently verified without approved evidence-backed verification. | Walkthrough 4.7; invariant |
| J04-AT-027 | As a party, dispute or correct a milestone. | Original report/history is not silently overwritten; correction/dispute is traceable under approved process. | Walkthrough 4.7; policy-dependent |
| J04-AT-028 | As TS-01, attempt to alter selected commercial terms or mark an unsupported milestone verified. | Support role cannot silently alter commercial terms or assert unsupported verification. | Walkthrough 4.7, 6; invariant |

### E. Role boundaries, audit and lifecycle

| ID | Scenario and action | Expected result | Trace / status |
|---|---|---|---|
| J04-AT-029 | As PA-01 and AU-01, attempt operational/moderation/commercial write actions. | Platform administration is limited to approved exceptional operations; auditor remains read-only. | Week 1 role baseline; invariant |
| J04-AT-030 | Inspect audit evidence for proposal, approval, publication, access, moderation, recording controls and trade-record changes. | Consequential actions are attributable and available to authorised audit review; exact event schema follows security design. | Walkthrough 5–6; invariant plus audit design |
| J04-AT-031 | Unpublish P-01 or suspend S-01 after E-01 is scheduled. | Event handling follows approved supplier-status policy and D-043; existing RFQ/quotation history is preserved and affected parties receive approved notice. | D-043; policy-dependent transition |
| J04-AT-032 | Close E-01 and inspect event and follow-up records. | Event closure is recorded; it does not certify product claims, supplier performance, shipment, payment or delivery. | Walkthrough 4.4, 4.7; invariant |

## 4. Cross-cutting checks

- **Organisation/party isolation:** test direct identifiers, event links, provider session links, attendee lists, documents, notifications and staff views.
- **Role separation:** supplier host, event approver, moderator, trade-support, platform administrator and auditor have distinct authorised responsibilities.
- **Truthful status:** proposal is not approval; approval is not supplier certification; attendance is not an RFQ; quote selection is not legal contract formation; manual milestone is not independent verification.
- **Recording default:** no recording without explicit approval and required consent/privacy controls.
- **Provider trust:** provider callbacks and session status are validated according to approved technical design.
- **Trade record integrity:** PO snapshots reference exact quote versions; documents/milestones retain actor and history.
- **Evidence hygiene:** synthetic fixtures only; restrict access to logs, recording references and trade documents.

## 5. Decisions required before execution

1. Eligible event categories and supplier/product entry conditions.
2. Event proposal fields, approval outcomes and supplier resubmission/appeal.
3. Public, registered-user, invitation-only or per-event audience model.
4. Host/moderator/approver authority and operational coverage.
5. Provider evaluation, security, availability, privacy, residency, accessibility and commercial criteria.
6. Whether recording/replay is excluded from MVP; if not, qualified approval of lawful basis, notice, consent, withdrawal, access, retention, deletion and legal hold.
7. PO snapshot meaning, author, approver, acknowledgement and legal/commercial status.
8. Trade document types, file constraints, access and version rules.
9. Milestone vocabulary, who may report/verify, evidence standard and dispute handling.
10. Support escalation, synthetic fixtures, non-production environment, audit and evidence controls.

Do not enable a capability or mark a scenario Pass until its policy and expected outcome are approved.

## 6. Execution record template

| Field | Required value |
|---|---|
| Scenario ID | J04-AT-xxx |
| Result | Not run / Pass / Fail / Blocked |
| Environment and build | Exact approved non-production environment/build |
| Test data | Synthetic fixture identifiers only |
| Tester and date | Named authorised tester; execution date |
| Evidence | Restricted evidence reference and concise outcome |
| Defect/reference | Issue ID, or “None” |
| Retest | Date, build and outcome if applicable |

## 7. J-04 completion criteria

J-04 may be proposed for completion review only when:
1. Required event, audience, moderation, provider and trade-record policies are approved and traceable.
2. Applicable scenarios J04-AT-001 through J04-AT-032 are executed in an approved non-production environment, or an explicitly non-applicable case has a product-owner-approved rationale.
3. Critical/high-severity failures affecting event access, role separation, recording safeguards, provider trust, trade-record privacy or D-043 protections are resolved and successfully retested.
4. Evidence is retained in the approved restricted location with scenario, synthetic fixture, build, tester and date traceability.
5. Product owner reviews the evidence and explicitly accepts J-04 completion.
6. No open critical issue undermines the approved J-04 outcomes.

These criteria do not assert that tests have run or that J-04 is complete.

## 8. Traceability

| Source | Coverage |
|---|---|
| J-04 walkthrough 2–3 — actors and prerequisites | J04-AT-001–007 |
| J-04 walkthrough 4.1–4.4 — proposal, approval, audience and live session | J04-AT-001–015 |
| J-04 walkthrough 4.5 — recording and replay | J04-AT-016–021 |
| J-04 walkthrough 4.6–4.7 — sourcing and trade coordination | J04-AT-022–028 |
| J-04 walkthrough 5–7 — records, privacy and exceptions | J04-AT-001–032 |
| D-043 — suspension and historical record protections | J04-AT-031 |
| Week 1 role baseline | J04-AT-005–006, 011–013, 028–030 |

## 9. Acceptance boundary

This is a draft test-design artefact based on the J-04 walkthrough. It is ready for product-owner review as a structured set of invariants, policy dependencies and evidence expectations. It is not an executed test plan. Policy-dependent scenarios remain blocked until approved. No live event, recording, provider provisioning, test execution, application implementation or deployment is claimed or authorised.
