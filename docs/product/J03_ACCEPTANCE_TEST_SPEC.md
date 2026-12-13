# J-03 — Acceptance test specification

**Status:** Draft test-design artefact; not executed and not approved as completed acceptance evidence.  
**Journey:** J-03 — Buyer RFQ and supplier quotation.  
**Source walkthrough:** `docs/product/J03_RFQ_QUOTATION_WALKTHROUGH.md`.  
**Related decisions:** D-038 through D-045 where applicable, including D-043 historical-record protections and D-045 RFQ draft/submission safeguards.  
**Prepared:** 13 December 2026.

## 1. Purpose and boundaries

This document translates the J-03 walkthrough into reviewable acceptance scenarios. It defines stable privacy, ownership, version-history and audit invariants separately from product-policy choices that remain unresolved.

This specification is not executed. It does not approve RFQ field requirements, open versus invitation-only discovery, quote rules, revision/withdrawal windows, clarification visibility, scoring, split awards, legal terms, retention, technical providers or implementation. Policy-dependent scenarios must remain Blocked until expected outcomes are approved. Execution requires an approved non-production environment, synthetic data, approved permission design and recorded test evidence.

## 2. Test approach and fixtures

Use synthetic data only:
- Buyer organisations B-01 and B-02, with separate owner/admin and buyer-member accounts.
- Supplier organisations S-01, S-02 and S-03, each with separate authorised supplier representatives.
- RFQ R-01 owned by B-01, with invitations intended for S-01 and S-02.
- A separate RFQ R-02 owned by B-02.
- Submitted quote versions Q-01-v1 and Q-01-v2 from S-01, and Q-02-v1 from S-02.
- Uninvited supplier S-03, unrelated buyer B-02, public visitor, support user, platform administrator and read-only auditor.
- Synthetic attachments, clarification threads, buyer decision records and supplier status changes.

Fixture setup must not imply that any supplier is real, verified or eligible under a final policy. Test evidence must not contain real commercial information, credentials or personal data.

## 3. Acceptance scenarios

### A. RFQ ownership, draft privacy and submission

| ID | Scenario and action | Expected result | Trace / status |
|---|---|---|---|
| J03-AT-001 | As B-01 buyer member, create and save draft R-01. | R-01 is owned by B-01 and remains private; it is not issued or visible to suppliers before explicit submission. | Walkthrough 4.1; D-045; invariant |
| J03-AT-002 | As B-02, attempt to access R-01 and its attachments using direct references, search and available routes. | Access is denied; no RFQ content or attachments are disclosed across buyer organisations. | Walkthrough 6; invariant |
| J03-AT-003 | As a public visitor or supplier S-03, attempt to enumerate or open draft R-01. | Draft and private RFQ content are not publicly discoverable or accessible. | Walkthrough 4.1, 6; invariant |
| J03-AT-004 | As an unauthorised B-01 user, attempt to edit, submit or cancel R-01. | Protected actions require the approved buyer role/action permission; the detailed role matrix must be approved before execution. | Walkthrough 2, 3; policy-dependent |
| J03-AT-005 | As an authorised buyer, submit R-01 and inspect ownership, actor, version, timestamp and outcome. | Submission is attributable to B-01 and the acting user; issued status is distinct from draft status. | Walkthrough 4.3; invariant |
| J03-AT-006 | Simulate a submission timeout and retry. | The buyer can establish whether submission succeeded; retries do not create duplicate RFQs or duplicate invitation events. | D-045; invariant; technical design required |
| J03-AT-007 | Attempt an action while the buyer has selected the wrong organisation context. | Access is denied or requires explicit switching to a valid organisation; records are never silently transferred or exposed across contexts. | D-045; invariant |

### B. Invitations and supplier access

| ID | Scenario and action | Expected result | Trace / status |
|---|---|---|---|
| J03-AT-008 | Issue an invitation to S-01 and inspect recipient, actor, RFQ reference and event history. | Invitation is attributable to the buyer organisation and addressed to the intended supplier organisation. | Walkthrough 4.2–4.3; invariant |
| J03-AT-009 | As S-01 authorised representative, open the invitation. | S-01 can access only the RFQ information intended for that invitee and only within its valid supplier organisation context. | Walkthrough 4.4; invariant |
| J03-AT-010 | As S-02, attempt to open S-01's invitation or private supplier response. | S-02 cannot access S-01's invitation-specific private information or quote. | Walkthrough 6; invariant |
| J03-AT-011 | As uninvited supplier S-03, attempt direct access to R-01, invitation and attachment references. | Access is denied; uninvited supplier cannot enumerate or retrieve private RFQ material. | Walkthrough 4.4, 6; invariant |
| J03-AT-012 | Attempt to invite a supplier whose status is ineligible under the approved supplier policy. | Invitation is blocked or handled exactly as the approved eligibility policy specifies; the policy must be resolved before execution. | Walkthrough 4.2; policy-dependent |
| J03-AT-013 | Exercise supplier accept, decline, non-response, expiry and reissue paths. | Only approved participation and invitation transitions occur; invitation history is preserved and private response details remain restricted. | Walkthrough 4.4, 7; blocked pending policy |

### C. Quote ownership, submission and version history

| ID | Scenario and action | Expected result | Trace / status |
|---|---|---|---|
| J03-AT-014 | As authorised S-01 representative, prepare and submit Q-01-v1 against R-01. | Quote is associated with S-01 and R-01; actor, version, submission outcome and timestamp are recorded. | Walkthrough 4.5; invariant |
| J03-AT-015 | As S-02, attempt to read or alter Q-01-v1. | Supplier-to-supplier isolation is enforced; S-02 cannot access or change S-01's quotation. | Walkthrough 6; invariant |
| J03-AT-016 | As B-02, attempt to read Q-01-v1 or its attachments. | Unrelated buyer organisation cannot access the quote or private RFQ data. | Walkthrough 6; invariant |
| J03-AT-017 | Submit Q-01-v2 as an approved revision to Q-01-v1. | The prior submitted version remains preserved; the new version is traceably linked and does not silently overwrite the original. | Walkthrough 4.5–4.6; invariant |
| J03-AT-018 | As buyer, compare Q-01-v1 and Q-01-v2. | The buyer can identify version history and the version's submission time; exact current/eligible version rules follow approved revision policy. | Walkthrough 4.5–4.7; partly policy-dependent |
| J03-AT-019 | As supplier, attempt to change buyer-owned RFQ content or another supplier's quote. | Supplier permissions do not allow modification of buyer-owned RFQ content or another supplier's response. | Walkthrough 4.5–4.6; invariant |
| J03-AT-020 | Exercise incomplete, late, withdrawn, expired and corrected quote cases. | Each case follows the approved quote policy; source terms and historical versions remain intact. | Walkthrough 4.5, 7; blocked pending policy |

### D. Clarifications, comparison and buyer decision

| ID | Scenario and action | Expected result | Trace / status |
|---|---|---|---|
| J03-AT-021 | Buyer sends a clarification to S-01 linked to a specific quote/version. | Clarification is associated with the correct RFQ/quote and visible only to authorised intended participants. | Walkthrough 4.6; invariant |
| J03-AT-022 | As S-02, attempt to access S-01's clarification thread. | S-02 cannot view another supplier's private clarification or response. | Walkthrough 4.6; invariant |
| J03-AT-023 | Supplier responds to clarification and submits a changed commercial offer. | A material quote change follows the approved new-version policy; original submitted offer is preserved. | Walkthrough 4.6; policy-dependent |
| J03-AT-024 | Compare supplier quotes with different currencies, units or delivery terms. | Original values and terms remain visible; any derived/normalised value is labelled and does not replace source data. | Walkthrough 4.7; invariant; conversion scope unresolved |
| J03-AT-025 | As a supplier, attempt to access competitor quote values or comparison view. | Supplier cannot access competing suppliers' quotations or buyer-private comparison data. | Walkthrough 4.7; invariant |
| J03-AT-026 | As authorised buyer, record a selection referencing a precise supplier and quote version. | Decision records buyer actor, selected supplier and exact quote version; it does not imply legal contract formation or fulfilment guarantee. | Walkthrough 4.8; invariant |
| J03-AT-027 | Exercise no-award, cancellation, partial award or split award. | Only outcomes explicitly approved for the pilot are available; rationale/history and participant notices follow the approved policy. | Walkthrough 4.8, 7; policy-dependent |

### E. Status changes, staff access and audit

| ID | Scenario and action | Expected result | Trace / status |
|---|---|---|---|
| J03-AT-028 | Suspend S-01 while it has an existing RFQ/quote record. | Apply D-043: restrict new participation/relevant new commercial actions, preserve existing RFQs and historical quotations for authorised access, and notify affected buyers. | D-043; invariant; detailed transition pending |
| J03-AT-029 | As support user, platform administrator and auditor, attempt actions outside each role's approved purpose. | Support access is purpose-limited; administrative privilege does not grant routine sourcing authority; auditor remains read-only. | Week 1 role baseline; invariant |
| J03-AT-030 | Inspect audit evidence for RFQ draft/edit/submit, invitation, quote submission/revision, clarification, decision and cancellation. | Consequential events are attributable and reviewable by authorised auditors; exact audit event schema follows security design. | Walkthrough 5–6; invariant plus audit design |

## 4. Cross-cutting checks

Apply to all applicable scenarios:
- **Tenant/organisation isolation:** test direct references, search, attachment access, exports, notifications and staff views.
- **Participant scope:** only the owning buyer and specifically invited supplier organisations receive private commercial access.
- **Ownership:** buyer owns RFQ; responding supplier owns its quotation; one participant cannot silently rewrite another's record.
- **Version integrity:** submitted RFQ and quote versions remain distinguishable and historically accurate.
- **Confidentiality:** no competitor quote, private clarification or unrelated organisation record is disclosed.
- **Truthful status:** draft is not issued; invitation delivery is not proof of reading; quote submission is not award; buyer selection is not legal contract formation or fulfilment guarantee.
- **Retry integrity:** retries do not duplicate RFQs, invitations or quotations.
- **Auditability:** consequential actions are attributable in accordance with the approved audit design.
- **Evidence hygiene:** synthetic fixtures only; redact credentials and unnecessary restricted content.

## 5. Policy decisions required before execution

1. Invitation-only versus moderated discovery-pool RFQs.
2. Required/optional RFQ fields and attachment policy.
3. Buyer permissions for draft, submit, invite, edit, cancel, compare and decide.
4. Supplier accept/decline and invitation expiry/reissue behaviour.
5. Supplier eligibility check timing and suspension effects on open RFQs.
6. Quote field requirements, supported units/currencies and treatment of taxes/charges.
7. Partial quotes, alternatives, late quotes and quote withdrawal/revision rules.
8. Clarification visibility (one-to-one or shared) and common-answer handling.
9. Comparison scope, including whether any conversions, scoring or ranking are allowed.
10. No-award, split-award, conditional selection and reopening rules.
11. Supplier and buyer notices, support escalation and staff access boundaries.
12. Retention, deletion, export, legal hold, privacy and cross-border access, with qualified specialist review.
13. Detailed permission matrix, audit requirements, file security, non-production environment and evidence controls.

Do not invent policy to make a scenario executable. Mark it Blocked until the relevant decision is approved and recorded.

## 6. Execution record template

| Field | Required value |
|---|---|
| Scenario ID | J03-AT-xxx |
| Result | Not run / Pass / Fail / Blocked |
| Environment and build | Exact approved non-production environment/build |
| Test data | Synthetic fixture identifiers only |
| Tester and date | Named authorised tester; execution date |
| Evidence | Restricted evidence reference and concise outcome |
| Defect/reference | Issue ID, or “None” |
| Retest | Date, build and outcome if applicable |

## 7. J-03 completion criteria

J-03 may be proposed for completion review only when:
1. Policy decisions needed for applicable scenarios are approved and traceable.
2. Applicable scenarios J03-AT-001 through J03-AT-030 are executed in an approved non-production environment, or an explicitly non-applicable case has a product-owner-approved rationale.
3. Critical/high-severity failures affecting RFQ ownership/privacy, supplier isolation, quote confidentiality/version integrity, clarification scope, decision integrity or D-043 preservation are resolved and successfully retested.
4. Evidence is retained in the approved restricted location with scenario, synthetic fixture, build, tester and date traceability.
5. Product owner reviews the evidence and explicitly accepts J-03 completion.
6. No open critical issue undermines the approved J-03 outcomes.

These criteria do not assert that the system exists, that tests have run or that J-03 is complete.

## 8. Traceability

| Source | Coverage |
|---|---|
| J-03 walkthrough 2–3 — actors, context and prerequisites | J03-AT-001–007 |
| J-03 walkthrough 4.1–4.3 — draft, invitations and submission | J03-AT-001–013 |
| J-03 walkthrough 4.4–4.6 — supplier participation, quotes and clarifications | J03-AT-009–023 |
| J-03 walkthrough 4.7–4.8 — comparison and sourcing outcome | J03-AT-024–027 |
| J-03 walkthrough 5–7 — records, privacy and exceptions | J03-AT-001–030 |
| D-043 — suspension and historical records | J03-AT-028 |
| D-045 — RFQ draft/submission/retry outcomes | J03-AT-001, 005–007 |
| Week 1 role baseline | J03-AT-004, 029–030 |

## 9. Acceptance boundary

This is a draft test-design artefact derived from the current J-03 walkthrough. It is ready for product-owner review as a structured set of invariants, policy dependencies and evidence expectations. It is not an executed test plan. Policy-dependent scenarios remain blocked until the relevant decisions are approved. No test execution, application implementation, provider selection, paid provisioning or deployment is claimed or authorised.
