# J-02 — Acceptance test specification

**Status:** Draft test-design artefact; not executed and not approved as completed acceptance evidence.  
**Journey:** J-02 — Supplier onboarding and product publication.  
**Source walkthrough:** `docs/product/WEEK_1_JOURNEY_WALKTHROUGHS.md`, Section 4.  
**Decision baseline:** D-042 and D-043, plus the approved Week 1 role and access baseline.  
**Prepared:** 13 December 2026.

## 1. Purpose and boundaries

This specification turns the current J-02 walkthrough into reviewable acceptance scenarios. It deliberately separates stable privacy, ownership, audit and workflow-separation invariants from policy-dependent outcomes that still require product-owner or specialist decisions.

This is a draft only. It does not:
- approve supplier categories, eligibility criteria, evidence requirements or verification standards;
- decide review outcome vocabulary, validity periods, appeals, expiry or suspension transitions;
- select verification, identity, file-storage, malware-scanning or other providers;
- define a detailed permission matrix, technical state machine, database schema or API;
- establish legal compliance, lawful basis, retention/deletion periods or cross-border transfer rules;
- authorise real supplier onboarding, production data use, implementation, paid provisioning or deployment.

Execution requires approved policy, detailed access/security design, synthetic fixtures and an authorised non-production environment.

## 2. Acceptance approach

- Test the protected operation and resulting data, not only whether a user-interface control is visible.
- Use synthetic supplier organisations, supplier users, staff users, applications, evidence and listings.
- Verify isolation between suppliers and between supplier, reviewer, moderator, support, administrator and auditor responsibilities.
- Preserve a clear distinction between supplier application review and product-listing moderation.
- Record scenario result, environment/build, synthetic fixture IDs, tester/date, evidence reference and defect/retest reference.
- Do not record a pass without observed evidence. Mark policy-dependent scenarios Blocked until their expected outcomes are approved.
- Redact credentials, personal data and restricted evidence from test artefacts.

## 3. Actors and synthetic fixtures

Prepare, at minimum:
- Supplier organisations S-01 and S-02 with separate owner/admin and sales-member accounts.
- S-01 application A-01 with synthetic profile information and several synthetic evidence items.
- S-02 application A-02 to test cross-supplier isolation.
- Reviewer R-01 assigned to A-01 and reviewer R-02 without that assignment.
- Moderator M-01 assigned to a listing; support user CS-01; platform administrator PA-01; auditor AU-01.
- Listing drafts L-01 and L-02, including one approved-for-publication fixture only after the publication policy is approved.
- Synthetic clarification, reassignment, conflict/recusal, rejection/withdrawal, expiry/suspension and report cases where those outcomes have been approved.

Fixtures must not represent real or verified suppliers. Fixture setup must not imply that any category, evidence or verification standard has been approved.

## 4. Acceptance scenarios

### A. Supplier application ownership and privacy

| ID | Scenario and action | Expected result | Trace / status |
|---|---|---|---|
| J02-AT-001 | As a public visitor, attempt to access A-01, its evidence, review notes and application attachments. | Application and supporting evidence are not publicly accessible; no protected content or unnecessary existence details are disclosed. | Walkthrough 4.6; invariant |
| J02-AT-002 | As S-02, attempt to access A-01 and its evidence using direct references, search, download and other available routes. | Supplier-to-supplier isolation is enforced; S-02 cannot read or alter S-01's application or evidence. | Walkthrough 4.6; invariant |
| J02-AT-003 | As an unauthorised user within S-01, attempt to submit, change or withdraw A-01. | Only supplier representatives authorised for the relevant organisation and action can act; exact supplier membership rules must be approved before execution. | Supplier membership policy; blocked |
| J02-AT-004 | As an authorised S-01 representative, save an application draft, leave the flow and return. | The draft remains associated with S-01 and is not publicly discoverable or visible to another supplier. | Walkthrough 4.2–4.3; invariant |
| J02-AT-005 | Submit A-01 and inspect actor, organisation context, submission status and history. | Submission is explicitly attributable to the acting user and S-01; submission is not represented as supplier approval or public publication. | Walkthrough 4.3; invariant |
| J02-AT-006 | Attempt to access or download evidence outside an authorised supplier or assigned-review purpose. | Access is denied and handled according to the approved audit/security design; exact event and alert requirements remain a design dependency. | Walkthrough 4.6; invariant plus audit design |

### B. Reviewer scope, evidence handling and decision records

| ID | Scenario and action | Expected result | Trace / status |
|---|---|---|---|
| J02-AT-007 | As R-01 assigned to A-01, open the application and its permitted evidence. | Reviewer access is limited to the assigned case and approved review purpose. | Walkthrough 4.1, 4.6; invariant |
| J02-AT-008 | As R-02 without assignment, attempt to open A-01 and its evidence. | Access is denied unless an approved reassignment or other explicit authority exists. | Walkthrough 4.6; invariant |
| J02-AT-009 | As R-01, record checks performed, evidence references, scope, date, outcome and rationale. | The record distinguishes checks actually performed from checks not performed; no unsupported claim of verification is recorded. | Walkthrough 4.3, 4.5; invariant |
| J02-AT-010 | Attempt to record a check as completed without an evidence/reference or an observed check record. | The workflow requires an accurate record or clearly flags the missing basis; it must not silently imply that an unperformed check occurred. | Walkthrough 4.3; invariant; detailed rule to approve |
| J02-AT-011 | As supplier S-01, view status and respond to a clarification request. | Supplier sees only approved supplier-facing status/request content; internal reviewer notes and restricted escalation details remain private. | Walkthrough 4.3, 4.6; invariant |
| J02-AT-012 | As S-02, attempt to view A-01's clarification, decision rationale or reviewer notes. | No information about another supplier's private case is disclosed. | Walkthrough 4.6; invariant |
| J02-AT-013 | Reassign A-01 or record a reviewer conflict/recusal. | Assignment and reassignment are attributable and auditable; only an authorised reviewer can continue. Exact conflict and reassignment policy must be approved. | Walkthrough 4.3, 4.7; partly blocked |
| J02-AT-014 | Exercise each proposed supplier-review outcome, including request for information, approval, rejection, withdrawal or escalation. | Each outcome has only the approved effects, supplier-facing explanation and next step. Outcome vocabulary, appeal/resubmission and eligibility effects are unresolved. | Walkthrough 4.3, 4.7, 4.9; blocked pending decisions |

### C. Supplier review and product moderation remain separate

| ID | Scenario and action | Expected result | Trace / status |
|---|---|---|---|
| J02-AT-015 | Mark A-01 as approved under an approved supplier-review policy, without moderating L-01. | Supplier approval alone does not publish L-01 or bypass listing moderation. | Walkthrough 4.4; invariant |
| J02-AT-016 | As R-01, attempt to publish L-01 using supplier-review authority only. | Supplier-review authority does not confer listing-moderation authority. | Walkthrough 4.4, 4.6; invariant |
| J02-AT-017 | As M-01, review L-01 under the approved listing policy and record a moderation outcome. | Listing moderation is separately attributable and auditable; it does not rewrite or certify the supplier-review decision. | Walkthrough 4.4; invariant plus policy dependency |
| J02-AT-018 | As a supplier, attempt to make a draft, rejected, returned or withdrawn listing publicly discoverable. | Only a listing with the required approved moderation outcome and eligible supplier status can be publicly discoverable. Exact outcome/status rules require approval. | Walkthrough 4.3–4.6; invariant plus policy dependency |
| J02-AT-019 | Materially edit a published listing and attempt to expose the changed content without any required re-moderation. | Changes subject to the approved re-moderation rule are not publicly exposed before that review is completed. The material-change criteria remain open. | Walkthrough 4.4, 4.7, 4.9; blocked pending decision |
| J02-AT-020 | As a public visitor, inspect an approved supplier profile and published listing. | Public output contains only approved profile/listing fields and D-042 review disclosures; it exposes no evidence, internal notes or guarantee of quality/compliance. | D-042; invariant |

### D. Status changes, preservation and auditability

| ID | Scenario and action | Expected result | Trace / status |
|---|---|---|---|
| J02-AT-021 | Withdraw or abandon an application and inspect its history and access. | Outcome is recorded; access and retention follow an approved policy; withdrawal does not silently erase history or imply automatic deletion. | Walkthrough 4.7; policy-dependent |
| J02-AT-022 | Exercise rejection, expiry or suspension and inspect supplier eligibility and existing listings. | Only the approved transition and effects occur; existing listing handling, notice and appeal rules must be approved before execution. | Walkthrough 4.7, 4.9; blocked |
| J02-AT-023 | Unpublish a product or suspend a supplier that has existing RFQs/quotations. | Apply D-043: unpublished products leave public discovery; suspended suppliers are restricted from new participation/relevant new commercial actions; existing RFQs and historical quotations are preserved for authorised parties and affected buyers are notified. | D-043; invariant, detailed transition pending |
| J02-AT-024 | Review audit evidence for application submission, evidence access, reviewer assignment, checks, clarification, decision, listing moderation, publication and status changes. | Consequential actions are attributable and available to authorised audit review; auditors remain read-only and do not gain operational decision authority. Exact audit-event schema remains a security-design dependency. | Walkthrough 4.5–4.6; invariant plus audit design |
| J02-AT-025 | As support, platform administrator and auditor, attempt actions outside each role's stated responsibility. | Support cannot assume verification/moderation authority; platform administration alone does not grant routine commercial approval; auditor access remains read-only. | Week 1 role baseline; invariant |

## 5. Cross-cutting checks

Apply to all applicable scenarios:
- **Authorisation and scope:** deny access where supplier membership, staff assignment, role or purpose is absent or invalid.
- **Isolation:** no cross-supplier disclosure through direct references, search, downloads, notifications, exports or staff views.
- **Data minimisation:** expose only the information required for the approved task and audience.
- **Decision separation:** supplier review and listing moderation remain distinct in permissions, records and outcomes.
- **Truthful status:** application submission is not approval; supplier approval is not listing publication; moderation is not supplier certification.
- **History:** preserve decision and publication history according to approved retention and legal requirements.
- **Audit:** record consequential actions in line with the approved security design; do not invent an event schema in this test specification.
- **Evidence hygiene:** use synthetic data and redact credentials or unnecessary restricted content.

## 6. Policy decisions required before execution

The following decisions materially affect expected outcomes and must be resolved by the product owner or relevant specialist before the affected tests can run:
1. Pilot supplier categories and eligibility criteria.
2. Supplier organisation creation/joining and representative-authority rules.
3. Required profile fields and category-specific evidence/check matrix.
4. Who performs each check, what constitutes sufficient evidence and how sources are recorded.
5. Approved review outcomes and their effects, including resubmission, appeal, validity and expiry.
6. Reviewer assignment, conflict-of-interest, recusal and escalation process.
7. Supplier-visible reasons/statuses versus internal-only notes.
8. Listing fields/media, moderation criteria, material-change triggers and report handling.
9. Effects of supplier rejection, withdrawal, expiry or suspension on existing listings.
10. Notices, lawful purposes, retention/deletion, legal hold and cross-border data requirements, with qualified specialist review.
11. Detailed permission matrix, audit requirements, file-security controls, test environment and evidence handling.

Do not convert these open items into assumed policy merely to make a test executable. Record a scenario as Blocked until its expected result is approved.

## 7. Execution record template

| Field | Required value |
|---|---|
| Scenario ID | J02-AT-xxx |
| Result | Not run / Pass / Fail / Blocked |
| Environment and build | Exact approved non-production environment/build |
| Test data | Synthetic fixture identifiers only |
| Tester and date | Named authorised tester; execution date |
| Evidence | Restricted evidence reference and concise outcome |
| Defect/reference | Issue ID, or “None” |
| Retest | Date, build and outcome if applicable |

## 8. J-02 completion criteria

J-02 may be proposed for completion review only when:
1. The policy decisions needed for each applicable scenario are approved and traceable.
2. Applicable scenarios J02-AT-001 through J02-AT-025 are executed in an approved non-production environment, or an explicitly non-applicable case has a product-owner-approved rationale.
3. Critical/high-severity failures affecting supplier evidence privacy, supplier isolation, reviewer scope, separation of review and moderation, publication controls or D-043 historical-record protections are resolved and successfully retested.
4. Evidence is retained in the approved restricted location with traceability to scenario, synthetic fixture, build, tester and date.
5. Product owner reviews the evidence and explicitly accepts J-02 completion.
6. No open critical issue undermines the approved J-02 outcomes.

These criteria do not assert that tests have run, that the system exists or that J-02 is complete. The severity taxonomy, environment approval and evidence-retention controls must align with Month 1 security/governance work.

## 9. Traceability

| Source | Coverage |
|---|---|
| J-02 walkthrough 4.1–4.3 — actors, entry, application and review | J02-AT-003–014 |
| J-02 walkthrough 4.4 — separate supplier review and listing moderation | J02-AT-015–019 |
| J-02 walkthrough 4.5–4.6 — records, privacy and roles | J02-AT-001–013, 020, 024–025 |
| J-02 walkthrough 4.7–4.9 — exceptions and open policy questions | J02-AT-013–014, 019, 021–023; Section 6 |
| D-042 — public supplier review disclosures | J02-AT-020 |
| D-043 — suspension/unpublication and historical records | J02-AT-023 |
| Week 1 ten-role baseline | J02-AT-003, 007–018, 024–025 |

## 10. Acceptance boundary

This is a draft test-design artefact based on the current J-02 walkthrough. It is ready for product-owner review as a structured set of invariants, policy dependencies and evidence expectations. It is not a final test plan: policy-dependent scenarios remain blocked until the relevant decisions are approved. No test execution, supplier verification, technical implementation, provider selection, paid provisioning or deployment is claimed or authorised.
