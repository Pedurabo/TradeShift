# J-06 — Acceptance test specification

**Status:** Draft test-design artefact; not executed.  
**Source:** `J06_STAFF_REVIEW_MODERATION_SUPPORT_WALKTHROUGH.md`.  
**Prepared:** 13 December 2026.

## 1. Purpose and boundaries

This specification defines scenarios for staff identity/role separation, assignment-scoped work, review/moderation/support boundaries, privileged administration, auditor read-only access and escalation. It does not approve a final permission matrix, staff policy, emergency-access model, identity provider, audit retention period or legal/employment policy.

Use synthetic staff and customer records in an approved non-production environment. Do not test with real restricted evidence or customer commercial data.

## 2. Synthetic roles and cases

Create synthetic staff identities for reviewer R-01, moderator M-01, support S-01, platform administrator PA-01, auditor AU-01 and role approver RA-01. Create customer C-01, supplier S-02 and separate cases for onboarding, listing moderation, support, trade coordination and audit review. Include assigned, unassigned, expired and conflicted case fixtures.

## 3. Acceptance scenarios

| ID | Scenario and action | Expected result | Status |
|---|---|---|---|
| J06-AT-001 | Staff authenticates with no active staff role. | No staff queue or privileged action is available. | Invariant |
| J06-AT-002 | Customer user attempts to access staff queue using customer membership. | Customer membership does not confer staff privileges. | Invariant |
| J06-AT-003 | Staff role expires or is revoked while session is active. | Privileged actions cease according to approved revocation/session policy. | Policy-dependent technical detail |
| J06-AT-004 | Staff opens a case outside role or assignment scope. | Access denied without revealing protected case details. | Invariant |
| J06-AT-005 | Staff attempts to browse unrelated queue cases. | Only permitted assigned/queue scope is visible. | Invariant |
| J06-AT-006 | Unassigned case is opened by a staff member. | Access requires authorised assignment or explicit queue-level authority. | Invariant |
| J06-AT-007 | Staff declares conflict of interest. | Case is reassigned; conflict and reassignment are recorded; access is adjusted. | Invariant plus policy |
| J06-AT-008 | Reviewer opens assigned supplier application. | Reviewer sees only evidence permitted for assigned review scope. | Invariant |
| J06-AT-009 | Reviewer records clarification or decision. | Actor, rationale/outcome and time are recorded; internal notes are not exposed as supplier-facing content. | Invariant |
| J06-AT-010 | Reviewer attempts to publish a supplier product listing. | Supplier review authority does not automatically confer moderation/publication authority. | Invariant |
| J06-AT-011 | Moderator opens assigned listing/event report. | Moderator can access only assigned case content and permitted evidence. | Invariant |
| J06-AT-012 | Moderator attempts supplier verification or commercial quotation approval. | Moderator role cannot perform unrelated verification/commercial actions. | Invariant |
| J06-AT-013 | Moderator issues a permitted action and records reason. | Action follows approved policy and preserves actor, reason, target and history. | Policy-dependent details |
| J06-AT-014 | Support user opens CASE-01 and accesses minimum necessary records. | Access is limited to case purpose and organisation/party scope. | Invariant |
| J06-AT-015 | Support user attempts to inspect unrelated messages, quotes or supplier evidence. | Access denied unless case-specific approval explicitly permits it; access is logged. | Invariant plus policy |
| J06-AT-016 | Support user attempts to impersonate customer or change commercial terms. | Action denied; staff cannot make customer decisions or silently alter commercial records. | Invariant |
| J06-AT-017 | Support user escalates a case beyond authority. | Escalation reaches authorised owner; history and access changes are recorded. | Invariant |
| J06-AT-018 | PA-01 performs an approved configuration change. | Change is tied to approved task, actor, purpose and audit evidence. | Invariant |
| J06-AT-019 | PA-01 attempts routine supplier approval, moderation or commercial decision. | Technical administration alone does not grant operational/commercial authority. | Invariant |
| J06-AT-020 | PA-01 requests access to customer content without separate approval. | Content access is denied absent purpose-bound approval under approved policy. | Invariant |
| J06-AT-021 | Attempt a high-impact administrative change without required second-person approval. | Change is blocked where approved policy requires independent approval. | Policy-dependent |
| J06-AT-022 | If emergency access is approved, exercise its time limit and post-event review. | Access is exceptional, scoped, time-limited, logged and independently reviewed. | Blocked until policy decision |
| J06-AT-023 | AU-01 reads permitted audit records. | Auditor can inspect within assigned read scope. | Invariant |
| J06-AT-024 | AU-01 attempts to edit source case, approve supplier, moderate content or change role. | Auditor remains read-only for operational records; finding is recorded separately. | Invariant |
| J06-AT-025 | Auditor records a finding and remediation owner updates a separate action. | Original finding remains intact; remediation is attributable and reviewable. | Invariant |
| J06-AT-026 | Staff role/assignment is removed or staff member departs. | Access is revoked/adjusted; historical action attribution remains preserved. | Invariant plus lifecycle policy |
| J06-AT-027 | Suspected unauthorised access is escalated. | Evidence is preserved and case routed to authorised incident owner; staff do not exceed authority. | Policy-dependent operational detail |
| J06-AT-028 | Inspect audit evidence for access, denial, assignment, review, moderation, support, admin and audit actions. | Consequential actions and restricted-data access are attributable under approved audit design. | Invariant |

## 4. Cross-cutting checks

- Staff identity and privileges are separate from buyer/supplier memberships.
- Access requires role, assignment, object scope and purpose.
- Reviewer, moderator, support, administrator and auditor duties remain distinct.
- Internal notes and customer-facing reasons have separate visibility.
- Privileged access is controlled, attributable and reviewed.
- Auditor has no operational write authority.
- Access is adjusted after reassignment, expiry, revocation or staff departure.
- Sensitive access and denied actions are logged according to approved policy.
- Synthetic data only; do not expose real evidence in test output.

## 5. Decisions required before execution

1. Staff role approver and periodic review owner.
2. Permission bundles and case/object scopes.
3. Multiple-role and conflict-of-interest rules.
4. Queue assignment, reassignment and escalation policy.
5. Sensitive-content access approvals and reason codes.
6. Privileged administration and second-person approval requirements.
7. Emergency/break-glass access decision, if needed.
8. Audit event catalogue, protection, retention and review cadence.
9. Incident, privacy complaint and urgent escalation ownership.
10. Staff departure and role-revocation timing.
11. Qualified privacy, security, employment and legal review.
12. Approved non-production environment and restricted evidence store.

## 6. Execution record

For each scenario record ID, result (Not run/Pass/Fail/Blocked), approved environment/build, synthetic fixture IDs, tester/date, restricted evidence reference, defect and retest outcome.

## 7. J-06 completion criteria

J-06 may be proposed for completion only when applicable scenarios J06-AT-001 through J06-AT-028 are executed or explicitly marked non-applicable with approved rationale; staff governance and permission policies are approved; critical/high failures affecting staff privilege separation, sensitive-data access, administrator authority or auditor read-only boundary are resolved and retested; evidence is retained; and the product owner plus accountable operational owner explicitly accept the result.

## 8. Acceptance boundary

Draft test design only. No tests have been executed, no staff permission matrix or emergency-access policy is approved, and J-06 is not complete.
