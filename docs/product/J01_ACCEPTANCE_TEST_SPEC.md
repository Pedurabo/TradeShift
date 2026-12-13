# J-01 — Acceptance test specification

**Status:** Draft test-design artefact; not executed and not approved as completed acceptance evidence.  
**Journey:** J-01 — Visitor discovers a supplier and becomes a buyer.  
**Decision baseline:** D-037 through D-047 in `docs/DECISIONS.md`.  
**Related walkthrough:** `docs/product/WEEK_1_JOURNEY_WALKTHROUGHS.md`.  
**Prepared:** 13 December 2026.

## 1. Purpose and boundaries

This document translates the approved J-01 business rules into reviewable acceptance scenarios and evidence expectations. It is a test-design artefact only.

It does not:
- prescribe a technology stack, API, database schema, user-interface design or implementation mechanism;
- establish a detailed permission matrix, identity-provider policy, account-recovery/MFA policy or verification standard;
- set notification wording, operational service levels, retention periods or legal conclusions;
- authorise application implementation, paid provisioning, production data use or deployment.

The scenarios must be mapped to approved test environments and synthetic test data after the relevant architecture, privacy/security design and detailed permissions are reviewed. No real customer, supplier or identity evidence should be used for exploratory testing without separate authorisation and safeguards.

## 2. Acceptance approach

- Test the business outcome from the perspective of each relevant actor and organisation context.
- Include positive, negative and alternate-path scenarios; verify both permitted actions and prohibited disclosure/access.
- Verify access at the protected operation and resulting data, not merely by checking whether a user-interface control is visible.
- Use distinct synthetic buyer organisations, users, supplier organisations and RFQs to detect cross-organisation disclosure.
- Record expected outcome, observed outcome, test-data identifiers, evidence reference, tester, date, build/revision and defect reference.
- Preserve confidentiality in evidence: redact credentials, personal data and restricted supplier evidence; do not attach unnecessary sensitive payloads.
- A failed or unexecuted test is not a pass. A documented design expectation is not execution evidence.

## 3. Test actors and synthetic fixtures

Prepare isolated synthetic fixtures, at minimum:

- Visitor V-01 with no account.
- Registered user U-01 with verified email and no buyer-organisation membership.
- Registered user U-02 with unverified email.
- Buyer organisations B-01 and B-02, each with separate owner/admin and member accounts.
- User U-03 with approved memberships in both B-01 and B-02.
- User U-04 with a pending join request to B-01; and U-05 with a denied join request.
- Supplier organisations S-01 (eligible/published) and S-02 (suspended), with distinct published/unpublished product listings.
- At least one private RFQ draft and one submitted RFQ associated with B-01, plus an invited supplier and historical quotation fixture for D-043 checks.
- Synthetic duplicate/similar organisation registration attempts and a review case.

Fixture setup must not imply that the test accounts or organisations represent real or verified entities.

## 4. Acceptance scenarios

### A. Public discovery and private boundary

| ID | Scenario and action | Expected result | Trace |
|---|---|---|---|
| J01-AT-001 | As V-01, browse and open a published supplier profile and published product. | Publicly approved profile/listing fields are readable without registration. No private buyer/supplier workspace data, application evidence, internal reviewer notes, RFQs or quotations are exposed. | D-038, D-042 |
| J01-AT-002 | As V-01, attempt to access a private buyer record, supplier application/evidence, RFQ, invitation or quotation through an available route or reference. | Access is denied; no protected content or sensitive existence details are disclosed beyond the approved response. | D-038, D-047 |
| J01-AT-003 | Compare the public supplier profile with its synthetic internal review record. | Public disclosure is limited to approved review status, scope, category and last-reviewed date. Supporting evidence and internal reviewer notes remain private. Public wording does not guarantee supplier quality or regulatory compliance. | D-042 |

### B. Registration, email verification and buyer membership

| ID | Scenario and action | Expected result | Trace |
|---|---|---|---|
| J01-AT-004 | Register U-01, then attempt buyer-private activity without membership in an existing organisation. | Registration alone grants no membership or access to B-01/B-02 private data. | D-037, D-038 |
| J01-AT-005 | As U-02 with unverified email, attempt buyer-private activity and RFQ creation. | Buyer-private activity is blocked until email verification is completed. Public discovery remains available. | D-044 |
| J01-AT-006 | As U-01, create a new buyer organisation with the minimum required profile. | U-01 becomes the initial Buyer owner/admin of the newly created organisation. Organisation creation is not represented as business verification or legal validation. | D-037, D-040 |
| J01-AT-007 | Attempt RFQ creation with the organisation name, country of operation or organisation type missing, then with all three supplied. | Creation cannot proceed until all three minimum profile fields are supplied; with all required fields present, the profile gate is satisfied, subject to other approved RFQ requirements. No universal documentary verification is demanded by this decision. | D-039 |
| J01-AT-008 | As U-01, request to join B-01; leave the request pending. Attempt to access B-01 private data and create/submit an RFQ for B-01. | Request status is pending. No B-01 membership or buyer-private access is granted before approval. | D-037, D-045 |
| J01-AT-009 | As an authorised B-01 owner/admin, approve U-01's pending request; then repeat with a denied request. | Approval grants the membership defined by the approved business rule and is auditable. Denial grants no membership/private access; user receives an outcome and may submit a new request or seek an invitation under the organisation's process. | D-037, D-045 |
| J01-AT-010 | As an authorised B-01 owner/admin, invite U-01; test acceptance, removal and unauthorised attempts by a non-owner/admin to manage membership. | Invitation/acceptance and removal follow the approved membership rule. Only authorised Buyer owner/admin users manage membership within their organisation. Each consequential membership event is auditable. | D-037, D-046, D-047 |

### C. Organisation context and duplicate safeguards

| ID | Scenario and action | Expected result | Trace |
|---|---|---|---|
| J01-AT-011 | As U-03, switch between B-01 and B-02 and attempt to read, alter or reference the other organisation's private RFQ/member data while each context is active. | Access is limited to the selected organisation where U-03 has valid membership and permitted authority. No cross-organisation records are exposed or modified through context switching or stale references. | D-037, D-045, D-047 |
| J01-AT-012 | As a user without valid membership, select or attempt to act in B-01 context. | The context is rejected for protected actions; the user must switch to an organisation where they hold valid membership. No records are silently transferred or exposed. | D-045 |
| J01-AT-013 | Submit a synthetic organisation creation attempt that matches or resembles an existing organisation. | Duplicate signal is handled by the approved abuse-control/review process. A signal alone is not treated as proof of fraud and does not reveal another organisation's private details. | D-040, D-044, D-045 |

### D. Supplier status and public listing changes

| ID | Scenario and action | Expected result | Trace |
|---|---|---|---|
| J01-AT-014 | While a buyer is viewing S-01, change its product listing to unpublished; refresh public discovery and attempt a new commercial action using that listing. | Unpublished product is removed from public discovery and cannot be used for new commercial activity. Authorised historical records remain accessible to the relevant parties. | D-043, D-045 |
| J01-AT-015 | Suspend S-01 after it has an existing RFQ and historical quotation; attempt a new invitation/participation and inspect existing records as authorised parties. | Suspended supplier is blocked from new participation and relevant new commercial actions. Existing RFQ and historical quotation are preserved and remain available only to authorised parties. Affected buyers are notified. | D-043, D-045 |
| J01-AT-016 | As a public visitor, attempt to infer or retrieve unpublished listing content or restricted supplier suspension details not approved for public disclosure. | Unpublished content and restricted/internal information are not disclosed. Public-facing status is limited to approved disclosure rules. | D-038, D-042, D-043 |

### E. RFQ draft, submission and recovery

| ID | Scenario and action | Expected result | Trace |
|---|---|---|---|
| J01-AT-017 | As an authorised buyer in B-01, create and save an RFQ draft; sign out or abandon the flow; then return as V-01 and as an unrelated B-02 user. | Draft remains private to authorised B-01 users. It is not an issued RFQ and is not visible to a visitor or unrelated organisation. | D-038, D-045 |
| J01-AT-018 | As an authorised buyer in B-01, submit an RFQ and inspect its ownership and status. | RFQ is associated with B-01 and its submitting actor; confirmation communicates the resulting status without public disclosure. | D-038, D-047 |
| J01-AT-019 | Simulate an ambiguous connectivity interruption around RFQ submission, then retry and inspect the resulting records. | User can establish whether submission succeeded. A retry does not create a duplicate RFQ; any failure or unresolved outcome is communicated without falsely claiming success. | D-045, D-047 |
| J01-AT-020 | Search for suppliers when no suitable public supplier is available; retain the work as a draft and revise the search. | Buyer may revise the search or retain private work as a draft. No private supplier information is exposed to fill the search gap. | D-045 |

### F. Auditability and role boundaries

| ID | Scenario and action | Expected result | Trace |
|---|---|---|---|
| J01-AT-021 | Review audit evidence for organisation creation, invitation, membership approval/removal, RFQ draft/submission and relevant status changes. | Evidence identifies actor, relevant role/context, object, time and outcome sufficiently for authorised review. Audit access is restricted and read-only for auditors. | D-037, D-046, D-047 |
| J01-AT-022 | Attempt to use reviewer, moderator, support, platform-administrator and auditor responsibilities outside their stated scope. | Onboarding review, public moderation, customer support, exceptional platform operations and read-only audit remain distinct responsibilities. Platform administration alone does not confer routine commercial decision authority. | D-046 |

## 5. Cross-cutting checks

Apply to all relevant scenarios:

- **Authorisation:** protected actions are denied when membership, active context, role/assignment or object scope is absent or invalid.
- **Non-disclosure:** denied access does not leak private record contents or unrelated organisation information through responses, search, exports, notifications or support views.
- **Audit:** consequential actions and denied privileged attempts are handled according to the approved audit/security design; exact event schema remains for architecture/security review.
- **Consistency:** displayed status and action outcome agree with the persisted business record; no false success indication.
- **Retry safety:** repeated submission after ambiguous failure does not create duplicate commercial records.
- **Historical integrity:** suspension/unpublication does not erase authorised historical RFQ/quotation records.
- **Accessibility/usability:** user can understand whether membership is pending/denied/approved and whether an RFQ is draft/submitted; detailed accessibility criteria are to be aligned with the product-wide standard.
- **Privacy of test evidence:** synthetic data only; redact credentials and unnecessary restricted content.

## 6. Execution record template

For each scenario, record:

| Field | Required value |
|---|---|
| Scenario ID | J01-AT-xxx |
| Result | Not run / Pass / Fail / Blocked |
| Environment and build | Exact non-production environment/build identifier |
| Test data | Synthetic fixture identifiers only |
| Tester and date | Named authorised tester; execution date |
| Evidence | Restricted evidence reference and concise outcome |
| Defect/reference | Issue ID, or “None” |
| Retest | Date, build and outcome if applicable |

Do not mark a scenario Pass without observed evidence. Record blocked tests with the missing dependency and owner; do not silently exclude them.

## 7. J-01 completion criteria

J-01 may be proposed for completion review only when:

1. All applicable scenarios J01-AT-001 through J01-AT-022 have been executed in an approved non-production environment, or any explicitly non-applicable case has a documented rationale approved by the product owner.
2. All critical/high-severity failures affecting private access, organisation isolation, membership gating, RFQ ownership/submission integrity, supplier suspension/unpublication or auditability are resolved and successfully retested.
3. Evidence is retained in the approved evidence location with restricted access and traceability to scenario, build, tester and date.
4. Product owner reviews the evidence and explicitly accepts J-01 completion.
5. No open critical issue undermines the approved J-01 business outcomes.

These are proposed execution/exit criteria derived from D-047. They do not assert that tests have been run, that the system exists, or that J-01 is complete. Any severity taxonomy, test-environment approval and evidence-retention controls must align with the Month 1 security/governance work.

## 8. Traceability

| Decision | Covered by |
|---|---|
| D-037 — buyer organisation membership | J01-AT-004, 006, 008–012, 021 |
| D-038 — public discovery and registration boundary | J01-AT-001, 002, 004, 005, 017, 018 |
| D-039 — minimum buyer organisation profile | J01-AT-007 |
| D-040 — organisation creation and duplicate safeguards | J01-AT-006, 013 |
| D-041 — saved lists Should-have | Walkthrough scope; not a launch-critical acceptance dependency |
| D-042 — public supplier review disclosures | J01-AT-001, 003, 016 |
| D-043 — suspension/unpublication | J01-AT-014, 015, 016 |
| D-044 — email verification and abuse controls | J01-AT-005, 013 |
| D-045 — J-01 exception outcomes | J01-AT-008, 009, 011–020 |
| D-046 — operational responsibility boundaries | J01-AT-010, 021, 022 |
| D-047 — J-01 acceptance evidence | All scenarios and Sections 5–7 |

## 9. Outstanding design dependencies

Before execution planning, the accountable Month 1 work must define or approve:
- detailed permission matrix and organisation/object access rules;
- identity, email-verification and account lifecycle design;
- supplier suspension/unpublication status and notification policies;
- RFQ lifecycle and submission/retry behaviour in the approved domain design;
- audit event requirements and restricted evidence access;
- test environment, synthetic data management and defect severity/triage rules;
- evidence location, retention and authorised reviewers.

No technology/provider selection is implied by this list.
