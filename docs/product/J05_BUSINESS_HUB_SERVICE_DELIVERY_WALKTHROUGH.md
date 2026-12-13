# J-05 — Business Hub managed-service delivery walkthrough

**Status:** Detailed working draft for product-owner review; not an approved operating policy.  
**Journey:** J-05 — Business Hub service delivery.  
**Prepared:** 13 December 2026.

## 1. Outcome and boundaries

A customer organisation requests a service delivered by Tradeshift. Tradeshift staff triage the request, clarify scope, issue a versioned quotation, and record an authorised customer decision. If accepted and any separately approved prerequisites are met, Tradeshift staff establish a delivery project with accountable owners, tasks, milestones and deliverables. The customer reviews submitted deliverables, requests changes or records acceptance. The service closes with an auditable outcome and any unresolved matters identified.

This is a managed-service workflow, distinct from the annual software subscription. The planning assumption is that Tradeshift's own team initially delivers the services. An external provider marketplace is deferred.

This journey does not:
- silently bundle separately purchased services into a software subscription;
- establish a payment processor, escrow, wallet, custody or payment-guarantee model;
- authorise lending, trade finance or regulated payment activity;
- make a quotation acceptance a legal conclusion about contract formation;
- imply that a project status proves work quality or external customer acceptance;
- authorise paid provider provisioning, customer commitments, or production deployment.

The commercial catalogue, payment mechanics, tax treatment, service capacity and legal terms remain open.

## 2. Actors and organisation context

- **Customer requester:** authorised member of a customer organisation who submits and tracks a service request.
- **Customer commercial approver:** person authorised by that organisation to accept or decline a service quotation and approve any in-scope commercial change.
- **Customer deliverable reviewer:** authorised person who reviews a submitted deliverable and records acceptance or requested changes.
- **Tradeshift triage/Customer-success staff:** receive, classify, clarify and assign service requests within their staff role.
- **Tradeshift service owner/estimator:** prepares scope, assumptions, exclusions, effort and quotation content within delegated authority.
- **Tradeshift delivery lead/staff:** own project tasks, milestones, delivery evidence and customer communications.
- **Support/escalation owner:** handles complaints, blockers and cases outside the assigned staff member's authority.
- **Platform administrator:** performs exceptional platform configuration/access operations; does not thereby acquire commercial approval authority.
- **Auditor:** authorised read-only access to relevant audit evidence.

Customer organisation membership and active context must be explicit. Staff access is assignment- and purpose-limited. A requester, approver and deliverable reviewer may be different people; the product must not assume they are interchangeable.

## 3. Entry conditions and prerequisites

1. Customer organisation exists and requester has an approved membership/role.
2. Initial managed-service catalogue and exclusions are defined sufficiently to triage requests.
3. Tradeshift staff roles, commercial delegation and delivery ownership are approved.
4. The request form identifies need, desired outcome, context, urgency and relevant dates without requiring unnecessary sensitive data.
5. Quotation fields, currency, tax presentation, validity, revision and approval rules are approved.
6. The USD 200/year minimum annual software subscription planning price remains distinct from separately purchased services; it is not a service quotation price floor.
7. Payment collection, invoicing, deposits, milestones and refunds are unresolved; no payment provider or custody model is assumed.
8. Service capacity and any service-level promises are validated before commitments are made.
9. Data classification, attachment handling, retention, privacy and cross-border access rules are reviewed by accountable specialists.
10. Customer-facing terms and quotation language receive qualified legal/commercial review before real transactions.

## 4. Baseline journey

### 4.1 Customer submits a service request

1. Customer requester enters the correct organisation context.
2. Requester selects a service category, describes the need and intended outcome, and provides relevant context, constraints and desired timing.
3. Requester attaches only information necessary for triage and confirms authority to submit it.
4. The request is saved as a draft until explicitly submitted.
5. Submission records customer organisation, requester, timestamp, request version and confirmation.
6. The requester can see the request's current status and authorised communications.
7. Other customer organisations cannot discover or access the request.

The service categories, mandatory fields, attachment rules, urgency definitions and duplicate detection policy remain open.

### 4.2 Tradeshift triages and clarifies

1. Submitted request enters an authorised triage queue.
2. Triage staff checks completeness, category, scope fit, urgency and potential conflicts.
3. Staff may request clarification, accept for scoping, redirect to another category, decline as out of scope or escalate.
4. Internal notes remain staff-only; customer-visible reasons are separately authored.
5. Assignment and reassignment are recorded with staff actor, reason and time.
6. Triage does not promise availability, price, delivery date or outcome.
7. Out-of-scope requests are closed or redirected with a clear explanation and history.

Triage authority, service capacity checks, response targets and escalation coverage are not yet approved.

### 4.3 Scope and estimate the service

1. An authorised service owner reviews the request and any permitted supporting information.
2. Staff clarifies deliverables, acceptance criteria, assumptions, exclusions, dependencies, customer responsibilities and estimated schedule.
3. Staff identifies whether the request is deliverable by Tradeshift's own team under the initial operating model.
4. If work is outside approved capability or capacity, staff does not imply that an external marketplace provider will be assigned.
5. Material uncertainty is recorded as an assumption, dependency or unresolved question.
6. Any proposed scope change before quotation is versioned and attributable.

No automated feasibility guarantee or AI-generated binding quotation is assumed.

### 4.4 Issue a versioned quotation

A quotation should identify, subject to approved policy:
- customer organisation and quotation reference;
- service request and scope version;
- included deliverables and acceptance criteria;
- exclusions, assumptions and customer dependencies;
- price, currency, applicable tax presentation and any approved payment milestones;
- validity period and expiry;
- proposed schedule/capacity assumptions;
- cancellation, change and dispute terms where legally approved;
- authorised issuer and version.

The customer receives a clear indication that the quotation is an offer for review, not an automatically accepted purchase. Revisions preserve prior versions and identify what changed. Expired or withdrawn quotations cannot be accepted unless an authorised renewal/reissue path is approved.

### 4.5 Customer accepts or declines

1. An authorised customer commercial approver reviews the exact quotation version.
2. Approver records accept or decline; any required comments or reason are captured under approved policy.
3. Acceptance is associated with the customer organisation, acting user, exact quotation version and timestamp.
4. An unauthorised requester cannot accept unless the approved customer role model grants that authority.
5. A revised quotation requires a new explicit decision; acceptance of an earlier version does not silently approve a later one.
6. Declined, expired or withdrawn quotations cannot proceed to delivery.
7. The platform records the decision without asserting a legal conclusion beyond the approved terms and qualified review.

Whether acceptance requires additional signatures, purchase-order reference, payment or other prerequisites remains unresolved.

### 4.6 Create and manage delivery project

After recorded acceptance and any approved prerequisites:
1. Authorised Tradeshift delivery lead creates a project linked to the accepted service request and exact quotation version.
2. Project records scope baseline, deliverables, owners, tasks, milestones, schedule assumptions, dependencies and customer responsibilities.
3. Task owners update progress and record blockers with evidence/references.
4. Staff may reassign work only within approved delivery authority; material changes are auditable.
5. Scope changes are raised as explicit change requests and are not silently absorbed into the original scope.
6. Where a change affects price, timing or deliverables, an authorised revised quotation/change approval is required before the changed work is treated as agreed.
7. Customer sees approved project status and communications, not unrelated internal staff notes.

A task marked complete is a staff-reported state, not proof of customer acceptance.

### 4.7 Submit and review deliverables

1. Delivery staff submits a deliverable linked to the project, task and accepted scope.
2. Submission records version, submitter, date, description and permitted file/link references.
3. Authorised customer reviewer records accept or request changes, with comments tied to the submitted version.
4. A request for changes creates a traceable follow-up task and does not erase the submitted version.
5. A revised deliverable is submitted as a new version; review decisions remain linked to the version reviewed.
6. Only an authorised customer reviewer can record customer acceptance.
7. Deemed acceptance is not assumed; it requires explicit legal/commercial approval before use.
8. If customer review is delayed, the status remains accurately pending or follows a separately approved escalation policy.

### 4.8 Close, pause or cancel

1. Project owner checks agreed deliverables, open tasks, change requests, dependencies and outstanding issues.
2. Customer and Tradeshift records are reconciled; unresolved items remain visible.
3. Closure records completed, partially completed, cancelled, paused or otherwise agreed outcome and authorised actor.
4. Closure does not imply external payment, legal discharge or satisfaction unless the corresponding evidence and approved process exist.
5. Customer may raise a dispute or support case; records remain accessible to authorised parties under retention policy.
6. Reopening or post-closure correction follows an approved process and preserves prior history.

## 5. Candidate records

Service request and versions; customer organisation/membership; triage queue and assignment; clarification; scope statement and version; estimate; quotation and versions; commercial decision; prerequisite status; project; task and owner; milestone; blocker; change request; deliverable and versions; customer review; support/dispute case; closure outcome; audit event; attachment metadata and access history.

This is a business-domain inventory, not a schema.

## 6. Permission, privacy and commercial controls

- Every request, quotation, project, task, deliverable and support case has an owning customer organisation and defined authorised actors.
- Customer users see only their organisation's records; direct-reference, search, export, attachment and notification paths must preserve this boundary.
- Request submission does not grant commercial approval authority.
- Only approved customer approvers may accept quotations or approve in-scope commercial changes.
- Only authorised reviewers may record deliverable acceptance.
- Tradeshift staff access is least-privilege, assignment-scoped and purpose-limited.
- Staff cannot silently change accepted scope, price or customer decisions.
- Quotation and deliverable versions are immutable historical evidence; corrections create new versions.
- Subscription entitlements and separately purchased services are presented and accounted for distinctly.
- No marketplace provider assignment is enabled in the initial model.
- Payment, refund, tax and custody implications remain unresolved and must not be represented as implemented.
- Sensitive attachments and internal notes are not exposed through customer-facing status or notification content.
- Consequential actions are attributable and auditable; auditor access is read-only.

## 7. Exceptions and alternate paths

| Situation | Required outcome |
|---|---|
| Incomplete or duplicate request | Keep clear draft/submission status; identify duplicate or missing information without losing history. |
| Request outside catalogue/capacity | Decline, redirect or escalate under approved authority; do not promise unapproved delivery. |
| Staff conflict or unavailable assignee | Reassign with recorded reason and appropriate access revocation. |
| Scope cannot be estimated | Request clarification or close as unable to quote; do not fabricate price/date. |
| Quotation revised/expired/withdrawn | Preserve versions; prevent acceptance of stale version unless formally reissued. |
| Wrong customer context | Deny access or require explicit switch; never move records between organisations silently. |
| Unauthorised commercial acceptance | Deny action and preserve security/audit evidence. |
| Prerequisite/payment delayed | Apply only an approved hold/cancel policy; no implied payment capability. |
| Scope change after acceptance | Create change request and obtain required revised approval before changed work proceeds. |
| Task blocked or reassigned | Record owner, reason, impact and next action. |
| Deliverable rejected | Preserve submitted version and customer comments; create a follow-up task. |
| Customer review delayed | Keep pending status; no deemed acceptance unless expressly approved. |
| Customer disputes completion | Open/assign case; preserve project and deliverable history. |
| Project paused/cancelled | Record authorised reason, completed work, outstanding items and closure outcome. |
| Attachment access or upload issue | Report accurate status; apply approved file-security and recovery controls. |

## 8. Proposed acceptance evidence

A future J-05 evidence package should demonstrate request ownership and isolation; triage assignment and staff scope; quotation version integrity; customer approval authority; subscription/service separation; project/task ownership; explicit change control; deliverable version/review history; staff and customer access boundaries; auditability; and truthful closure status. Use synthetic data in an approved non-production environment.

These are proposed evidence categories, not executed tests.

## 9. Open product-owner and specialist questions

1. Which managed services are in the launch catalogue, and what is explicitly excluded?
2. Who may request a service, and what minimum organisation/profile requirements apply?
3. Which customer role can approve quotations, changes and deliverables?
4. What quotation format, currency, tax presentation, validity and revision rules apply?
5. What commercial authority and second-person approval thresholds apply to Tradeshift staff?
6. Is payment on-platform, invoiced externally or handled manually? What legal/provider review is required?
7. Are deposits or payment milestones in scope, and what happens if payment is delayed?
8. What service capacity, scheduling and response commitments can be supported?
9. What constitutes deliverable acceptance? Is deemed acceptance explicitly excluded?
10. How are scope changes, cancellations, refunds, disputes and partial completion handled?
11. What customer data/attachments may be submitted, and what retention/access rules apply?
12. How is the annual subscription distinguished in pricing, entitlement and customer communications?

## 10. Acceptance boundary

J-05 remains a working draft until catalogue, commercial delegation, quotation, payment, delivery capacity, change control and acceptance policies are reviewed. Qualified legal, tax, privacy and security specialists must review relevant terms and data handling. Approval of this walkthrough would establish a business-process baseline only; it would not approve prices, payment mechanics, service-level commitments, legal terms, providers, implementation or launch.
