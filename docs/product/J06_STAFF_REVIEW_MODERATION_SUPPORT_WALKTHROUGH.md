# J-06 — Staff review, moderation and support walkthrough

**Status:** Detailed working draft for product-owner and operational-owner review.  
**Journey:** J-06 — Staff review, moderation and support.  
**Prepared:** 13 December 2026.

## 1. Outcome and boundaries

Authorised Tradeshift staff receive and act on work only within their approved role, assignment and purpose. Reviewers assess supplier applications/evidence; moderators handle assigned listing, event and content cases; customer-success/trade-support staff handle assigned customer and trade-support cases; platform administrators perform exceptional platform operations; auditors inspect permitted evidence without operational write authority.

The workflow records decisions, reasons, escalations and access to restricted records. Staff roles are distinct from customer/supplier memberships. Possession of an administrator account does not automatically grant routine supplier-review, moderation or commercial decision authority.

This document defines operational intent, not a final permission matrix, HR policy, employment process, legal investigation procedure or technical access-control design. It does not authorise unrestricted staff access, covert monitoring, arbitrary data exports or privileged production operations.

## 2. Roles and responsibility boundaries

- **Onboarding reviewer:** handles supplier applications and evidence within assigned review scope; records outcome and rationale.
- **Moderator:** handles assigned public listing, product, event, content and report cases within approved moderation policy.
- **Customer-success/trade-support:** handles assigned customer support, trade-coordination and escalation cases; accesses only information needed for the case.
- **Platform administrator:** performs approved technical configuration, account/role administration and exceptional operations; does not thereby gain routine commercial decision authority.
- **Auditor:** reads authorised audit evidence, records findings through a separate review process and has no operational approval/write authority.
- **Role/assignment approver:** accountable owner who appoints, reviews, changes or revokes staff roles and assignments; exact governance owner remains open.
- **Escalation owner:** handles cases beyond the first-line staff member's authority.
- **Customer/supplier participants:** submit applications, reports, complaints and responses through their own organisation context; they do not inherit staff privileges.

A person may hold multiple roles only if an approved conflict-of-interest and separation policy permits it. Where duties conflict, reassignment or second-person review is required under the eventual policy.

## 3. Entry conditions and prerequisites

1. Staff identity is established through an approved staff authentication process.
2. Staff role, assignment scope, effective period and authorising owner are recorded.
3. Customer/supplier memberships are separate from staff privileges.
4. Queue categories, assignment rules, escalation owners and case priorities are defined.
5. Role-specific action boundaries and restricted-data access conditions are approved.
6. Privileged administration and emergency/break-glass access policy is defined before enabling such access.
7. Audit event catalogue, access logging, retention, review ownership and tamper-resistance expectations are approved.
8. Privacy, employment, security and legal requirements are reviewed by qualified specialists.
9. Support response targets, moderation coverage and incident escalation commitments are validated before being promised.

## 4. Baseline staff workflow

### 4.1 Staff authentication and authorised context

1. Staff member authenticates using the approved staff identity process.
2. System resolves current staff role, active assignment and any relevant expiry/revocation.
3. Staff selects or enters an authorised work context where multiple queues or functions exist.
4. Staff sees only queues and case summaries within approved role/assignment scope.
5. Staff must not gain access merely because a customer or supplier shared a link or because the staff member has a customer account.
6. Denied access is handled without disclosing the restricted object's existence or contents beyond approved policy.
7. Access to particularly sensitive evidence may require a recorded case purpose or additional approval.

Identity provider, MFA, session duration, device controls and emergency access remain unresolved technical/security decisions.

### 4.2 Queue and assignment handling

1. A case enters a defined queue from a supplier application, listing/event report, customer support request, trade issue or escalation.
2. Queue metadata identifies case category, organisation owner, sensitivity, current status and permitted role.
3. Assignment rules route the case to an eligible staff member.
4. Staff accepts, declines due to conflict, requests reassignment or escalates.
5. Reassignment records prior/new assignee, actor, reason and time; prior access is removed or narrowed when no longer required.
6. Unassigned, overdue or high-risk cases are surfaced to an authorised queue owner under a policy that is still to be defined.
7. Staff cannot browse unrelated cases simply because they are in the same broad queue.

### 4.3 Supplier onboarding review

1. Reviewer opens an assigned supplier application under J-02.
2. Reviewer sees only evidence and organisation data permitted for the assignment.
3. Reviewer records checks performed, missing information, clarification request or proposed outcome.
4. Internal reviewer notes remain distinct from supplier-visible feedback.
5. A reviewer with a conflict declares it and requests reassignment.
6. Approval/rejection or other consequential outcome follows the approved decision authority and any second-person review.
7. Supplier status and evidence history remain attributable and auditable.
8. Reviewer cannot publish product listings merely by approving supplier onboarding; listing moderation is a separate responsibility.

### 4.4 Listing, event and content moderation

1. Moderator opens an assigned case linked to a listing, product, event or report.
2. Moderator reviews content within the case scope and approved moderation policy.
3. Moderator may request edits, restrict, unpublish, restore, escalate or close only where those actions are approved for the role.
4. Supplier-facing reason and internal rationale are separate fields with different access.
5. Moderator preserves the content/action history and records actor, reason and outcome.
6. Supplier appeals or disputes follow an approved review path; the original decision remains in history.
7. Moderation does not confer supplier verification authority, legal enforcement authority or commercial award authority.

### 4.5 Customer-success and trade-support case

1. Customer/supplier submits a support request or authorised staff opens a case from an existing workflow.
2. Case is linked to the relevant organisation and only necessary records.
3. Support staff records purpose, issue category and assigned scope.
4. Staff requests only the minimum additional information required.
5. Access to messages, quotes, documents or supplier evidence requires case-specific authorisation and is logged.
6. Staff may provide guidance, coordinate next steps and record reported status; staff must not silently alter commercial terms, impersonate a party or mark unverified milestones as verified.
7. If case requires reviewer, moderator, legal, security or management authority, staff escalates rather than exceeding role.
8. Customer-visible updates exclude internal notes and unrelated party information.

### 4.6 Privileged administration

1. Platform administrator receives a specific approved administrative task.
2. Administrator records the change/request reference, purpose and required approval.
3. Actions are limited to technical configuration, account/role administration or exceptional platform operations expressly delegated.
4. Where practical, high-impact changes require independent approval or second-person review.
5. Administrator access to customer/supplier content is not routine and requires a separately approved, purpose-bound exception.
6. Changes to roles, access policy, integration settings or security controls are logged with before/after references where appropriate.
7. Administrator cannot use technical privilege to approve supplier quality, moderate content, accept quotations or make customer commercial decisions unless separately assigned and permitted under conflict controls.

### 4.7 Audit review

1. Auditor receives a defined read-only audit scope and review period.
2. Auditor inspects permitted audit records and evidence references without altering source operational records.
3. Auditor records a finding or control exception in a separate review record.
4. Finding is assigned to an accountable remediation owner.
5. Operational staff respond through the remediation workflow; they do not edit or erase the auditor's original finding.
6. Auditor may verify remediation evidence and close the review finding according to the approved audit process.
7. Auditor access and exports are themselves controlled and auditable.

### 4.8 Escalation and closure

1. Staff identifies a case beyond their authority, suspected compromise, privacy complaint, serious moderation issue, conflict or potential legal matter.
2. Staff preserves relevant evidence under the approved process and avoids unnecessary copying or disclosure.
3. Case is escalated to the designated owner/queue with a concise factual summary.
4. Access is limited to the receiving authorised team; previous assignee access is adjusted.
5. Escalation owner records decision, next action and any specialist referral.
6. Closure identifies resolved, declined, withdrawn, referred, partially resolved or unresolved outcome.
7. Reopening and corrections preserve the original case history.

Urgent response times, incident command, regulator/law-enforcement referral and legal hold procedures require specialist-approved policies.

## 5. Candidate records

Staff identity and role assignment; role approval/revocation; queue; case; organisation/object reference; assignment and reassignment; conflict declaration; case purpose; review checklist and decision; moderation action; support interaction; privileged change request and approval; emergency access record if approved; audit event; audit review finding; escalation; remediation task; closure and retention metadata.

This is a business-domain inventory, not an identity, authorisation or audit schema.

## 6. Permission and privacy controls

- Staff identity and role are separate from buyer/supplier membership.
- Every staff action is constrained by role, assignment, object scope and purpose.
- Access is least-privilege, time-bounded where appropriate and removed when assignment/role expires or is revoked.
- Reviewer, moderator, support, administrator and auditor duties remain distinct.
- Internal notes, restricted evidence, customer-visible feedback and public content have separate visibility.
- Sensitive support access to messages, quotations, supplier evidence or trade documents requires an approved case purpose and audit record.
- Staff cannot use support access to impersonate a customer/supplier or alter their commercial decisions.
- Privileged administration does not confer routine commercial or moderation authority.
- Emergency access, if approved, is exceptional, time-limited, independently reviewed and fully logged.
- Auditor is read-only for operational source records; findings are recorded separately.
- Audit logs are protected against unauthorised alteration and access is itself audited.
- Retention, privacy, employment, cross-border access and legal-hold rules require specialist review.

## 7. Exceptions and alternate paths

| Situation | Required outcome |
|---|---|
| Staff role missing/expired/revoked | Deny privileged action; direct to authorised role owner. |
| Assignment absent or expired | Deny case access or require authorised assignment. |
| Conflict of interest | Staff declares conflict; case reassigned; preserve audit trail. |
| Incorrect assignment | Reassign with reason and promptly adjust prior access. |
| Action outside role | Deny action and record security-relevant event; do not reveal protected data. |
| Urgent escalation | Use approved escalation route; do not invent break-glass authority. |
| Support requires sensitive content | Obtain case-specific approval if policy requires; log access and limit scope. |
| Customer/supplier disputes a decision | Route to independent/authorised review; preserve original decision. |
| Administrator requests content access | Require separate purpose-bound approval; technical role alone is insufficient. |
| Auditor requests write action | Deny; route finding/remediation through separate owner. |
| Audit evidence incomplete | Record limitation and escalate; do not fabricate missing history. |
| Suspected unauthorised access | Preserve relevant evidence, restrict access under incident authority and escalate. |
| Retention/legal hold conflict | Follow qualified legal/privacy direction and preserve auditability. |
| Staff departure/role change | Revoke or adjust access promptly; retain required historical attribution. |

## 8. Proposed acceptance evidence

A future J-06 evidence package should demonstrate role/assignment enforcement, customer/staff role separation, conflict reassignment, reviewer/moderator/support boundaries, privileged change approval, emergency access restrictions if enabled, auditor read-only behaviour, sensitive-data access logging, escalation and revocation. Use synthetic staff and customer records in an approved non-production environment.

These are proposed evidence categories, not executed tests.

## 9. Open product-owner and specialist questions

1. Who appoints, approves, reviews and revokes each staff role?
2. What exact permission bundles and case scopes apply to reviewer, moderator, support, administrator and auditor?
3. Which roles can hold multiple responsibilities, and what conflict/separation rules apply?
4. How are queues, priorities, assignment, reassignment and escalation governed?
5. What sensitive content may support staff access, under what case-specific approval?
6. Is emergency/break-glass access needed? Who approves, how long does it last and who reviews it?
7. Which actions require reason codes, second-person approval or management review?
8. What is the audit catalogue, log protection model, retention and review cadence?
9. Who owns remediation of audit findings and security exceptions?
10. What incident, privacy complaint, legal referral and urgent escalation procedures apply?
11. How are staff departure, leave, role changes and access expiry handled?
12. What privacy/employment/legal rules apply to staff access monitoring and cross-border access?

## 10. Acceptance boundary

J-06 remains a working draft until staff governance, permission bundles, assignment/conflict rules, privileged access, audit review and escalation ownership are approved. Specialist security, privacy, employment and legal review is required where relevant. Approval of this walkthrough would establish an operational baseline only; it would not authorise broad staff access, define technical controls, create an HR policy, approve implementation or mark J-06 complete.
