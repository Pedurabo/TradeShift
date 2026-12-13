# Week 1 — Detailed user journey walkthroughs

**Status:** Working draft for product-owner walkthrough; not yet accepted as a completed Week 1 deliverable.  
**Planning window:** 14–20 December 2026.  
**Baseline:** `docs/product/WEEK_1_SCOPE_AND_JOURNEYS.md`, approved 13 December 2026.  
**Purpose:** Expand J-01 to J-06 into reviewable operational flows, expose unresolved decisions and identify the evidence needed before implementation planning.

## 1. How to read this document

This is a discovery and governance artefact. It does not authorise implementation, select a technology/provider, establish legal compliance, approve a budget or change the approved MVP boundary.

- **Baseline flow** restates the approved journey in more operational terms.
- **Control** identifies a required business or security outcome, not a selected technical implementation.
- **Open question** requires an explicit product-owner or accountable specialist decision.
- **Proposed follow-up** is a candidate backlog item, not an approved commitment.
- No unconfirmed service-level target, retention period, verification standard, payment flow or legal effect is implied.

Every journey should be reviewed for actor, organisation context, trigger, preconditions, steps, data, permissions, exceptions, audit evidence and completion outcome.

## 2. Shared journey conventions

### 2.1 Actors and contexts

The ten approved baseline roles remain: Visitor; Buyer owner/admin; Buyer member/procurement officer; Supplier owner/admin; Supplier sales member; Onboarding reviewer; Moderator; Customer-success/trade-support staff; Platform administrator; Auditor.

A person may hold memberships or assignments in more than one organisation. Every organisation-scoped action must identify and validate the active organisation context. Staff privileges are separate from customer organisation roles. A role label alone is not proof of access: the relevant membership, assignment, object scope and permitted action must also be checked.

### 2.2 Common object and data classes

| Object/data | Initial sensitivity assumption | Review point |
|---|---|---|
| Published supplier profile and approved product listing | Public | Confirm fields safe for public disclosure |
| Account identity and organisation membership | Confidential | Define visibility and recovery rules |
| Supplier application and supporting evidence | Restricted | Limit access to assigned, authorised review purposes |
| RFQ and invitation list | Confidential/private to authorised buyer and invited suppliers | Confirm precisely which fields are shared with invitees |
| Quotation and quote versions | Confidential/private to quote parties | Preserve version history and decision evidence |
| Messages, reports and support cases | Confidential; may contain restricted content | Define staff access and escalation boundaries |
| Event access details and recordings | Context-dependent; potentially restricted | Define access, consent, retention and replay rules |
| Purchase-order snapshots and trade documents | Confidential/private to parties | Define authorised parties and external legal status |
| Audit events | Restricted operational records | Define read scope, tamper resistance and retention |

These are provisional classification prompts, not a final data-classification register. Week 2 owns formal classification and threat analysis.

### 2.3 Common control expectations

1. Deny private access by default; enforce permissions server-side.
2. Validate active organisation context and object-level access on every protected operation.
3. Do not rely on hidden UI controls as an authorisation boundary.
4. Record consequential actions with actor, role, context, object, time and outcome.
5. Avoid exposing restricted evidence, private commercial terms or unrelated organisation data in search, notifications, exports or support views.
6. Make state changes and their responsible actor understandable to affected users.
7. Provide safe handling for failed, expired, rejected, withdrawn, disputed or escalated workflows.
8. Keep the original commercial record visible when derived information (such as an indicative currency conversion) is shown.

## 3. J-01 — Visitor discovers a supplier and becomes a buyer

**Outcome sought:** A visitor can discover public supplier information, establish a buyer organisation context and initiate a private RFQ without gaining access to another organisation's records.

### Actors and context
- Primary: Visitor, then Buyer owner/admin or Buyer member/procurement officer.
- Other parties: Public supplier profile/listing publisher; invited supplier only after an RFQ invitation is issued.
- Organisation context: A buyer organisation must be selected or established before buyer-private activity is created.

### Entry conditions
- Public catalogue and supplier profiles are available for browsing.
- The visitor has not been granted private buyer or supplier access merely by browsing.
- The buyer-organisation membership rule, registration boundary and minimum pre-RFQ organisation profile are approved as recorded below (D-037 through D-039). Email verification is required before buyer-private activity under D-044.

### Baseline flow
1. Visitor opens public discovery and searches or browses published suppliers/products.
2. Visitor opens a supplier profile and reviews the disclosed supplier type, review status, review scope/date and public product details.
3. Visitor chooses to register or sign in.
4. User creates a buyer organisation or requests/accepts membership in an existing buyer organisation, subject to the approved membership process.
5. User selects the active buyer organisation before starting organisation-scoped work.
6. Buyer proceeds directly to an RFQ; personal saved suppliers/products are Should-have and are not required for the launch-critical MVP (D-041).
7. Buyer enters RFQ details and saves/submits the RFQ according to the RFQ lifecycle defined in J-03.
8. The system confirms the RFQ's organisation owner and current status without exposing it publicly.

### Data and objects touched
Public supplier profile, published product listing, account identity, buyer organisation, membership, active organisation context, saved item (if retained in MVP), RFQ draft/submission.

### Permission and privacy controls
- Visitor reads only fields explicitly approved for public disclosure.
- Registration does not imply membership in any existing organisation.
- Organisation creation/joining and membership changes follow the approved membership rule below and are audited.
- A user with multiple memberships must act within the selected, validated organisation context.
- RFQs and saved private work are not visible to public visitors or unrelated buyer organisations.

### Approved product-owner decision — buyer organisation membership (13 December 2026)

The product owner approved the following rule during the J-01 walkthrough:

1. A user who creates a buyer organisation becomes its initial Buyer owner/admin.
2. A user joining an existing buyer organisation must be invited or have a join request approved by an existing authorised Buyer owner/admin.
3. Registration alone never grants membership in an existing organisation.
4. Buyer owner/admin users may invite members, approve join requests and remove members, within their organisation.
5. Membership creation, approval, invitation and removal are recorded in the audit trail.

This decision establishes a business rule only. It does not select an identity provider, technical implementation, account recovery/MFA policy or detailed permission model. Those remain subject to the relevant Month 1/Week 2 design work.

### Approved product-owner decision — public discovery and registration boundary (13 December 2026)

The product owner approved the following J-01 boundary:

1. Visitors may browse public supplier profiles and published products without an account.
2. An account is required to save suppliers or products to a personal shortlist.
3. Creating or submitting an RFQ requires an account and approved membership in the relevant buyer organisation.
4. Public visitors cannot access private buyer or supplier information.

This is a product/business-rule decision. It does not define the minimum buyer-organisation profile, saved-list MVP priority, technical implementation, identity provider or detailed permission model.


### Approved product-owner decisions — buyer organisation profile, creation and safeguards (13 December 2026)

The product owner approved the following six J-01 resolutions:

1. **Minimum buyer organisation profile (D-039):** Before RFQ creation, require organisation name, country of operation and organisation type. Collect additional details progressively. Do not impose universal documentary verification as a prerequisite through this decision.
2. **Organisation creation (D-040):** Any registered user may create a buyer organisation, subject to duplicate detection and abuse controls. Creation is not proof of business verification or legal validation.
3. **Saved lists (D-041):** Personal saved suppliers/products are Should-have, not launch-critical MVP. Saving, if delivered, requires an account under D-038.
4. **Public supplier review disclosures (D-042):** Display review status, scope, category and last-reviewed date. Keep supporting evidence and internal reviewer notes private. Do not imply a quality or regulatory-compliance guarantee.
5. **Suspension/unpublication (D-043):** Preserve existing RFQs and historical quotations; remove unpublished products from public discovery; prevent suspended suppliers from new participation and relevant new commercial actions; notify affected buyers; retain authorised historical access.
6. **Abuse safeguards (D-044):** Require email verification before buyer-private activity and provide registration/RFQ abuse controls, duplicate organisation detection, reporting and staff review. Thresholds and technical mechanisms remain undecided.

These decisions establish product/business rules only. They do not select technical or verification providers, define implementation or a detailed permission matrix, establish legal verification/compliance, set retention periods or service levels, approve a budget or authorise application implementation, paid provisioning or deployment. Legal and statutory questions remain subject to qualified specialist review.


### Approved exception outcomes — product-owner decision (13 December 2026)

The product owner approved the following J-01 exception outcomes, recorded as D-045:

- **Registration declined:** The visitor remains limited to public discovery and receives no buyer-private access.
- **Membership pending:** The request remains pending; no buyer-private access is granted before approval.
- **Membership denied:** The user is informed of the outcome and may submit a new request or seek an invitation, subject to the organisation's applicable process.
- **Wrong active organisation:** The user must switch to an organisation in which they hold valid membership. Records are never silently transferred or exposed across organisation contexts.
- **Supplier suspension or product unpublication:** Apply D-043; preserve authorised historical records, restrict new participation/actions as applicable, remove unpublished products from public discovery and notify affected buyers.
- **No suitable supplier:** The buyer may revise the search or retain work as a draft. Private supplier information is not exposed to address the search gap.
- **Abandoned RFQ:** A saved draft remains private and is not an issued RFQ until explicitly submitted.
- **Connectivity failure during submission:** Communicate an unambiguous submission outcome where possible. A retry must not create a duplicate RFQ, and the user must be able to establish whether submission succeeded.
- **Duplicate or suspicious organisation:** Refer the signal for review. A duplicate signal alone is not proof of fraud and does not permit disclosure of another organisation's private details.

These outcomes establish business expectations, not technical state machines, implementation details or notification copy.

### Approved operational responsibility boundaries — product-owner decision (13 December 2026)

Recorded as D-046:

- Buyer owner/admin users manage invitations, membership approvals and removals within their organisation.
- Onboarding reviewers own supplier application/review decisions within their assigned scope.
- Moderators own public listing/content moderation.
- Customer-success/trade-support staff handle customer support and escalation within authorised scope.
- Platform administrators handle exceptional platform operations; this role does not itself confer routine commercial decision authority.
- Auditors have authorised read-only access to relevant audit evidence.

These are responsibility boundaries, not a detailed permission matrix, staffing commitment or service-level target.

### Approved J-01 acceptance evidence — product-owner decision (13 December 2026)

Recorded as D-047. Before J-01 can be declared complete, review/test evidence must demonstrate:

1. Public visitors cannot access private buyer or supplier records.
2. Registration alone, and pending or denied membership, do not grant access to an existing buyer organisation's private information.
3. Multiple organisation contexts do not expose records across organisations.
4. Supplier suspension and product unpublication outcomes follow D-043.
5. RFQ draft, submission and retry handling preserve organisation ownership and avoid duplicate submissions.
6. Consequential membership and RFQ actions are auditable.

Evidence must be recorded before the journey is marked complete. J-01 remains in progress until the evidence exists and is reviewed.

### Remaining J-01 design work

- Define detailed technical state transitions, notification wording and operational procedures without changing the approved business outcomes.
- Complete the detailed permission matrix, privacy/security design and acceptance-test specification in the relevant Month 1/Week 2 work.
- Confirm which additional public supplier profile fields are safe and useful to publish.

The draft acceptance-test specification is maintained in `docs/product/J01_ACCEPTANCE_TEST_SPEC.md`; it defines scenarios but has not been executed. These remaining matters do not reopen the approved product decisions D-037 through D-047. Legal/statutory interpretation remains subject to qualified specialist review.

## 4. J-02 — Supplier onboarding and product publication

**Outcome sought:** A supplier can apply and submit evidence privately; authorised staff make a scoped, auditable review decision; only eligible suppliers can submit listings for moderation and publication.

### Actors and context
- Primary: Supplier owner/admin and Onboarding reviewer.
- Additional: Supplier sales member (within granted scope), Moderator and Platform administrator only where separately authorised.
- Organisation context: Supplier application, evidence, profile and listings belong to a supplier organisation; review assignment belongs to an authorised staff context.

### Entry conditions
- Supplier representative has an account and creates or joins a supplier organisation.
- Supplier type and required profile/evidence fields are to be defined.
- Review criteria, acceptable evidence, expiry and re-review policy remain open.

### Baseline flow
1. Supplier representative registers/signs in and creates or joins a supplier organisation.
2. Supplier declares supplier type and supplies the required organisation/profile information.
3. Supplier reviews the application declaration and submits the application.
4. Supplier uploads supporting evidence into restricted storage and associates each item with the application and evidence type.
5. Application enters a review queue and is assigned to an authorised reviewer.
6. Reviewer examines permitted information, records checks actually performed, evidence references, scope, outcome, rationale and review date.
7. Reviewer requests clarification, records approval, or records rejection/other defined outcome.
8. Supplier receives an appropriate status/next-step notification without access to internal-only reviewer notes.
9. If approved and still eligible, supplier representative creates a product listing draft.
10. Authorised moderator reviews the listing and records approve, reject or request-changes outcome.
11. Only an approved listing becomes publicly discoverable. Subsequent material edits may require re-moderation under a policy to be defined.

### Data and objects touched
Supplier organisation, membership, application, declared supplier type, profile fields, restricted evidence files and metadata, review assignment, review decision, internal reviewer notes, supplier-facing decision, product draft, moderation decision and published listing.

### Permission and privacy controls
- Evidence is private by default and limited to assigned reviewers and specifically authorised staff.
- Supplier users can access their own organisation's submitted evidence and supplier-visible status, not internal reviewer notes or other suppliers' applications.
- Reviewer authority is scoped; it does not imply platform-wide administration or listing moderation.
- Moderator authority is distinct from supplier verification authority.
- Rejected, suspended or expired suppliers cannot publish; exact eligibility transitions must be specified.
- Public status must state its scope/date and must not imply a guarantee of quality, solvency, regulatory compliance or fulfilment.
- Evidence access, downloads, decisions and status changes are auditable.

### Exceptions and alternate paths to resolve
- Incomplete application or missing/illegible evidence.
- Reviewer requests more information; supplier submits replacement or additional evidence.
- Conflicting evidence, suspected fraud or a conflict of interest.
- Application rejected, withdrawn, abandoned or duplicated.
- Supplier status expires, is suspended or is appealed.
- Reviewer is unavailable or reassignment is needed.
- Listing rejected, returned for changes, edited after approval or reported after publication.
- Evidence is subject to a deletion, retention hold or legal request.

### Evidence and completion
Evidence should show who submitted the application/evidence, who reviewed it, what was checked, the decision scope/date, any supplier response, moderation outcome and publication status. Supplier review and product moderation are separate outcomes. Completion of supplier review does not itself publish a product.

### Open questions
- Which supplier categories and supplier types are in the pilot?
- What evidence is required for each type, and who approves the standard?
- Are checks performed by Tradeshift staff, third-party providers or both?
- What statuses, expiry periods, re-review triggers and appeal route are required?
- Which reviewer notes are internal-only and which reasons are shared with applicants?
- What is the process for suspected fraud, sanctions concerns or restricted goods?
- Which listing fields require moderation, and which subsequent edits trigger re-review?
- What is the retention/deletion policy for rejected or withdrawn applications and evidence?

## 5. J-03 — Buyer RFQ and supplier quotation

**Outcome sought:** A buyer can invite selected suppliers to a private sourcing request, receive versioned quotations, seek clarification and record a selection decision while preserving confidentiality and quote history.

### Actors and context
- Primary: Buyer owner/admin or Buyer member/procurement officer; invited Supplier owner/admin or Supplier sales member.
- Other: Moderator/support staff only for defined reports or escalations.
- Organisation context: RFQ belongs to one buyer organisation; each supplier response belongs to the responding supplier organisation.

### Entry conditions
- Buyer is authenticated and authorised in the active buyer organisation.
- RFQ creation permissions and required fields are defined.
- Supplier invitation is restricted to eligible suppliers or an approved moderated discovery route.

### Baseline flow
1. Buyer creates an RFQ draft with specification, quantity, destination, requested date and response deadline.
2. Buyer reviews the RFQ for completeness and selects suppliers or an approved discovery route.
3. Buyer submits the RFQ and issues invitations to selected suppliers.
4. Each invited supplier sees only the RFQ information intended for invitees and can accept/decline participation or proceed to prepare a response, as policy allows.
5. Supplier prepares a quotation including currency, unit price, MOQ, validity, lead time, shipping basis, exclusions and notes.
6. Supplier submits the quotation; the platform records a distinct version and submission status.
7. Supplier amendments create a new version rather than silently overwriting a submitted version.
8. Buyer compares received quotations and may request clarification through a controlled conversation linked to the RFQ/quote.
9. Supplier responds or submits a revised quote version.
10. Buyer records a selection, rejection or no-award decision and rationale at the permitted level of detail.
11. Where selected, the chosen quote version may be referenced by a later purchase-order snapshot under J-04.

### Data and objects touched
RFQ, specification/attachments, buyer organisation, invitation list, supplier response, quote and immutable quote versions, clarification thread/messages, comparison view, decision record and selected-version reference.

### Permission and privacy controls
- Only authorised buyer members of the owning buyer organisation and invited supplier members of the relevant supplier organisation may access the private RFQ/quote information.
- Invited suppliers cannot see competing suppliers' quotations or private responses.
- Uninvited suppliers and unrelated buyers cannot enumerate or access RFQ identifiers, attachments, messages or quote data.
- Quote versions, submission timestamps and buyer decision records are preserved and auditable.
- Comparison must not alter the supplier's original quote or hide original currency/terms.
- Staff access to commercial details requires a defined support, moderation or operational purpose and must be audited.
- A buyer selection is not represented by the platform as legal contract formation.

### Exceptions and alternate paths to resolve
- RFQ draft is withdrawn, edited after invitations or closed before deadline.
- Invitation is sent to an ineligible, suspended or incorrect supplier.
- Supplier declines or does not respond by deadline.
- Quote is late, incomplete, withdrawn or expired.
- Supplier submits a correction after a quote was submitted.
- Buyer requests clarification from one or several suppliers.
- Buyer cancels the RFQ, selects no supplier or splits an award.
- Buyer organisation membership changes while RFQ is open.
- A supplier is suspended while participating.
- Attachment upload or notification fails.

### Evidence and completion
Evidence should demonstrate RFQ ownership, invitation recipients, access denial for non-participants, quote version history, clarification history and the buyer's recorded outcome. The journey completes when the buyer records a sourcing decision or closes the RFQ without award. A selected quote is a sourcing record, not a platform guarantee or legal conclusion.

### Open questions
- Which RFQ fields are mandatory, optional or conditionally required?
- Can an RFQ be visible to an approved discovery pool, or is invitation-only the MVP default?
- Can buyers edit an RFQ after invitation; if so, how are suppliers notified and prior versions retained?
- Are partial quotes, alternative offers, multiple currencies and split awards supported in MVP?
- Can suppliers withdraw a submitted quote, and under what conditions?
- What are the exact states and transition rules for RFQs, invitations and quotations?
- What is the permitted staff support access and escalation process for commercial disputes?
- Which quote data is retained after closure, and who can export it?

## 6. J-04 — Product demonstration and trade coordination

**Outcome sought:** An approved supplier can host a moderated, product-linked demonstration; buyers can participate within an access policy and initiate follow-up sourcing. Parties may record subsequent trade coordination without implying that Tradeshift holds funds or guarantees fulfilment.

### Actors and context
- Primary: Supplier representative/host, authorised staff approver/moderator and buyer attendee.
- Additional: Trade-support staff and buyer/supplier members for subsequent records.
- Organisation context: Event is linked to an approved supplier/product; attendance, questions and follow-up records have defined access scopes.

### Entry conditions
- Supplier and linked product meet the required eligibility state.
- Event proposal and approval responsibilities are defined.
- Managed video provider, consent, recording and retention decisions remain open.

### Baseline flow
1. Approved supplier proposes a demonstration linked to a published product, including title, description, schedule and intended audience.
2. Authorised staff reviews the proposal and approves, declines or requests changes.
3. Approved event details are published to the permitted audience.
4. Buyers discover the event and register or join according to its access policy.
5. Host starts the session using the selected managed provider.
6. Moderator manages attendance, questions, reports and conduct under an approved policy.
7. Buyer may open linked product details and initiate an RFQ under J-03.
8. If recording/replay is enabled, participants receive the required notice and consent process; access and retention follow the approved policy.
9. Parties may record a selected quote reference, purchase-order snapshot, trade documents and manually maintained milestones.
10. Trade-support staff may coordinate assigned cases and record status updates, without representing manual milestones as independently verified facts unless evidence supports that claim.

### Data and objects touched
Event proposal, approval, product reference, schedule, audience/access list, provider session reference, attendance, moderation reports/actions, consent records, recording/replay reference if applicable, RFQ, selected quote reference, PO snapshot, trade documents and milestone updates.

### Permission and privacy controls
- Only eligible suppliers can propose events; only authorised staff can approve and moderate them.
- Event access follows the defined audience policy; attendee lists and private event links are not public by default.
- Moderators have only the powers required for event conduct and reporting.
- Recording is off unless explicitly enabled under a reviewed consent, notice and retention policy.
- Provider callbacks and links must not be trusted without validation; detailed technical threat treatment belongs in Week 2.
- RFQ and trade records remain organisation/party-scoped.
- PO snapshots preserve the referenced quote version and do not imply platform custody, payment guarantee or legal contract formation.

### Exceptions and alternate paths to resolve
- Event proposal rejected, withdrawn, rescheduled or cancelled.
- Linked product becomes unpublished or supplier eligibility changes.
- Provider outage, failed join, host disconnection or session interruption.
- Participant misconduct, abuse report or moderator escalation.
- Participant does not consent to recording; recording is disabled or stopped.
- Recording provider fails, replay is unavailable or retention request arises.
- Buyer submits an RFQ during or after the event.
- Parties disagree about a milestone or document status.
- Trade-support case is escalated or closed without resolution.

### Evidence and completion
Evidence should show event approval, eligible access, moderator actions, provider outcome, consent/recording decision and linked RFQ/trade records. Event completion means the session is closed and operational records are captured; it does not certify product claims, supplier performance, shipment, payment or delivery.

### Open questions
- Which events qualify for the pilot and who may propose them?
- Are events public, registered-user-only, invitation-only or configurable by event?
- What moderation coverage and escalation response are required?
- Which video provider and fallback are acceptable after due diligence?
- Is recording in MVP, or should the initial pilot be live-only?
- What consent, notice, access and retention rules apply to recordings and attendee data?
- Which trade documents are stored, who can access them and how are versions handled?
- Which milestones are manually entered, by whom, and what evidence is required to mark them verified?
- What exact meaning and approval process does a PO snapshot have?

## 7. J-05 — Business Hub service delivery

**Outcome sought:** A customer organisation can request a Tradeshift-managed service, review a scoped quotation, approve or decline it, and track delivery through tasks, milestones and deliverables. This is distinct from the annual software subscription.

### Actors and context
- Primary: Customer organisation requester/approver and Customer-success/trade-support staff.
- Additional: Tradeshift staff assigned to quotation, project and delivery tasks; Platform administrator only for approved configuration.
- Organisation context: Request, quote, project and deliverables are scoped to the customer organisation and assigned Tradeshift delivery context.

### Entry conditions
- Customer organisation and authorised requester are established.
- Initial service catalogue and service boundaries are defined.
- Tradeshift-managed delivery is the initial operating model; external provider marketplace is excluded from MVP.

### Baseline flow
1. Customer member submits a service request describing need, scope, desired outcome and relevant dates.
2. Request is assigned to authorised Tradeshift staff for triage.
3. Staff clarifies scope, feasibility, assumptions, exclusions, dependencies and commercial terms.
4. Tradeshift issues a scoped quotation with price, validity and deliverables.
5. Customer-authorised approver accepts or declines the quotation through a recorded action.
6. After acceptance and any separately approved prerequisites, staff creates a project with tasks, owners, milestones and expected deliverables.
7. Staff updates progress and records blockers or scope-change requests.
8. Staff submits deliverables with relevant references or attachments.
9. Customer reviews each deliverable and approves or requests changes with comments.
10. Staff completes agreed changes or records a documented exception.
11. Project and service request are closed with outcome, outstanding items and audit history.

### Data and objects touched
Service request, customer organisation/membership, triage assignment, scope statement, quotation/version, approval/decline, project, tasks, owners, milestones, deliverable files/links, review comments, change request, completion outcome and support case.

### Permission and privacy controls
- Customer users see only their organisation's requests, quotations, projects and deliverables.
- Only authorised customer approvers can accept commercial quotations or approve deliverables.
- Tradeshift staff access is assignment- and purpose-limited.
- Commercial acceptance, scope changes, delivery submissions and approvals are auditable.
- Service purchase is separate from annual software subscription; neither should be silently bundled or represented as the other.
- No external marketplace provider can be assigned through this MVP flow.

### Exceptions and alternate paths to resolve
- Request is incomplete, out of scope, declined or duplicated.
- Quotation expires, is revised or is declined.
- Customer requests a scope change after acceptance.
- Required prerequisite, payment or customer input is delayed (payment mechanics remain undecided).
- Delivery task is blocked or reassigned.
- Deliverable is rejected or change request exceeds agreed scope.
- Customer becomes inactive or disputes completion.
- Project is paused, cancelled or closed with unresolved items.

### Evidence and completion
Evidence should show request ownership, staff assignment, quotation terms/version, authorised commercial decision, project/task ownership, deliverable submission and customer review. Completion requires the agreed delivery outcome or a clearly recorded closure/exception; a platform status alone does not prove external acceptance beyond the recorded authorised action.

### Open questions
- Which managed services are in the launch catalogue and which are excluded?
- Who can request services and who can approve commercial quotations?
- What quote format, validity, taxes, currency and payment milestones are required?
- Is payment collected on-platform, referenced externally or handled manually? No payment provider or custody model is approved.
- How are scope changes priced, approved and versioned?
- What counts as deliverable acceptance, and is deemed acceptance excluded?
- What staff capacity, assignment and escalation model is required?
- How are annual subscription entitlements distinguished from separately purchased services?

## 8. J-06 — Staff review, moderation and support

**Outcome sought:** Staff can perform only their assigned operational duties, record consequential actions and escalate exceptions; auditors can inspect permitted audit records without operational write authority.

### Actors and context
- Primary: Onboarding reviewer, Moderator, Customer-success/trade-support staff, Platform administrator and Auditor.
- Customers/suppliers may submit applications, reports, complaints or responses but do not inherit staff privileges.
- Staff context: Staff identity, assigned role, case/task scope and reason for access must be explicit.

### Entry conditions
- Staff identity and staff-role assignment are approved through a process still to be defined.
- Work queues and assignment rules exist as operational requirements, not yet selected implementation.
- Auditor read scope and privileged-administration policy remain open.

### Baseline flow
1. Staff member authenticates and enters an authorised operational context.
2. Staff views only queues, cases or objects within the staff role and assignment scope.
3. Reviewer handles assigned supplier applications and evidence under J-02.
4. Moderator handles assigned listing/event/content/report cases under the moderation policy.
5. Customer-success/trade-support staff handles assigned customer support and trade-coordination cases.
6. Staff records each consequential action, rationale/outcome and relevant references.
7. If the case exceeds the staff member's authority, the staff member escalates it to a designated role or queue.
8. Platform administrator performs approved configuration or access administration with enhanced audit controls.
9. Auditor reads permitted audit records and records findings through a separate process without changing operational records.
10. Case is resolved, rejected, withdrawn or closed with status and history retained according to policy.

### Data and objects touched
Staff identity/role, assignment, queue, supplier application/evidence, listing/event/report, support case, trade-coordination record, escalation, administrative change, audit event and audit review finding.

### Permission and privacy controls
- Staff permissions are separate from customer organisation roles and cannot be inferred from a customer membership.
- Access is least-privilege, assignment-scoped and purpose-limited.
- Reviewer, moderator, support, administrator and auditor responsibilities remain distinct.
- Auditors have read-only access to permitted records and no operational approval/write powers.
- Privileged access and exceptional access require explicit policy and audit.
- Staff views should avoid unnecessary exposure of unrelated customer or supplier data.
- All sensitive actions and access to restricted evidence/commercial records are logged under a defined policy.

### Exceptions and alternate paths to resolve
- Staff role is missing, expired, suspended or revoked.
- Case is unassigned, incorrectly assigned or assigned to a conflicted reviewer.
- Staff attempts an action outside role or case scope.
- Urgent escalation is needed outside normal coverage.
- Staff member accesses restricted data for a support purpose.
- Customer/supplier disputes a decision or submits a complaint.
- Administrator changes a role, policy or category.
- Auditor identifies a control exception or suspected unauthorised access.
- Audit record is incomplete or retention/legal hold applies.

### Evidence and completion
Evidence should show staff role and assignment, permitted/denied action, action record, escalation path, administrator audit and auditor read-only boundary. Case completion means a permitted outcome or documented escalation/closure exists; it does not mean all disputes are substantively resolved.

### Open questions
- Who appoints, approves, reviews and revokes staff roles?
- What are the precise permission bundles for reviewer, moderator, support, administrator and auditor?
- How are cases assigned, reassigned and conflicts of interest handled?
- Is emergency/break-glass access needed, and what approval/review applies?
- Which staff actions require a reason code or second-person approval?
- Can support staff view message contents, supplier evidence or quote details, and under what case-specific conditions?
- What is the audit review process and who owns remediation?
- What are the retention, export and legal-hold rules for staff cases and audit records?

## 9. Cross-journey dependencies and risk observations

| Dependency | Journeys affected | Why it matters | Required next decision/evidence |
|---|---|---|---|
| Identity and account lifecycle | J-01–J-06 | Authentication, recovery and account status affect every journey | Week 2 identity/security design; provider choice remains Week 3 |
| Organisation membership and active context | J-01, J-03, J-05 | Prevents cross-organisation access and ambiguous ownership | Define membership lifecycle and context invariants |
| Staff identity, roles and assignment | J-02, J-04, J-06 | Protects evidence, moderation and support operations | Define staff governance and permission bundles |
| Tenant/object access policy | All | Private objects require owner, actors and permitted actions | Week 2 object ownership/access matrix and negative tests |
| File storage and evidence handling | J-02–J-05 | Restricted evidence and trade documents need controlled access | Classify data and define storage/scanning/retention requirements |
| Audit and state transitions | All | Decisions, quote versions, moderation and approvals need traceability | Define audit event catalogue and sensitive transitions |
| Notification policy | J-01–J-06 | Notifications can leak private information or use stale access | Define minimum content, recipient validation and delivery failure behaviour |
| Managed video and consent | J-04 | Provider capability and recording rights constrain event scope | Due diligence and consent decision before enabling recording |
| Commercial/legal terms | J-01, J-03–J-05 | Platform records must not imply guarantees or legal conclusions | Specialist legal review; unresolved, not assumed |
| Support and abuse handling | J-02–J-06 | Reports and disputes require assignment and escalation | Define case categories, staff scope and operating model |

## 10. Candidate backlog themes — not yet prioritised or approved

1. Define account, organisation creation, invitation, membership and removal journeys.
2. Create an object ownership and access matrix covering every private object in these journeys.
3. Define supplier application states, evidence standards, reviewer assignment and appeal handling.
4. Define listing moderation states and post-publication change rules.
5. Define RFQ, invitation, quotation and quote-version state machines.
6. Define messaging/reporting and support escalation boundaries.
7. Define event approval, attendance, moderation, consent and provider-failure paths.
8. Define service quotation approval, project change control and deliverable acceptance.
9. Define staff role governance, assignment conflicts, privileged access and audit review.
10. Define notification content and recipient-access revalidation.
11. Identify cross-journey negative access tests, especially unrelated buyer, uninvited supplier and unauthorised staff cases.
12. Validate pilot categories, supplier/buyer operating assumptions and manual service capacity before prioritising features.

Prioritisation, estimates, owners and acceptance criteria are deliberately blank until the product owner reviews the flows and the Month 1 dependencies are understood.

## 11. Product-owner review record

For each journey, record:
- Decision: accept / amend / reject / defer.
- Exact section or step affected.
- Rationale and customer/operational evidence.
- Decision owner and date.
- Impact on scope, role model, privacy, cost, schedule and dependencies.
- Follow-up owner and evidence required.

| Journey | Review status | Amendments / decision reference |
|---|---|---|
| J-01 Visitor-to-buyer | In progress — D-037 to D-044 approved; remaining exception-path review and acceptance evidence outstanding | D-037–D-044 |
| J-02 Supplier onboarding/publication | Awaiting detailed walkthrough | |
| J-03 RFQ and quotation | Awaiting detailed walkthrough | |
| J-04 Demonstration/trade coordination | Awaiting detailed walkthrough | |
| J-05 Business Hub service delivery | Awaiting detailed walkthrough | |
| J-06 Staff review/moderation/support | Awaiting detailed walkthrough | |

## 12. Completion boundary

This document is a structured working draft. It expands the approved baseline without resolving the open questions by assumption. It is not evidence that the six journeys have been product-owner reviewed, that the role/permission matrix is final, that the Month 1 backlog is prioritised, or that Week 1 is complete. No application implementation, technology/provider selection, paid provisioning, legal approval or production deployment is authorised by this document.

Week 1 acceptance still requires product-owner walkthrough and recorded decisions, prioritised backlog/dependencies, reconciled governance records and evidence in the Progress Tracker. G1 remains subject to its separate Month 1 exit criteria.
