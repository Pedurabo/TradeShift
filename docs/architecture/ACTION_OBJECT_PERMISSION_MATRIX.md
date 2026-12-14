# Action / Object Permission Matrix — Engineering Draft

**Status:** Draft for security, operations and product-owner review; not approved for implementation.  
**Prepared:** 14 December 2026.  
**Policy basis:** D-049 (ten-role responsibilities), D-050 (ownership/tenant isolation), D-053–D-070 (supplier, listing, trade, staff, audit and data policies).  
**Design parent:** [Security, Data and Tenancy Architecture Baseline](SECURITY_DATA_TENANCY_BASELINE.md).

## 1. Decision model

This matrix translates the approved responsibility boundaries into an initial action/object map. It is deliberately technology-neutral. It does not select a database, API, identity provider or implementation framework.

**Permission notation**

- **A — Allowed within own scope:** normal responsibility, still subject to object ownership, current context, object state and field/attachment restrictions.
- **S — Scoped grant required:** only when the organisation has delegated the action or the staff member has a current assignment, purpose and required approval.
- **D — Denied:** not part of the role's authority. A separate explicit policy/decision is required to change it.

Abbreviations: **V** Visitor; **BO** Buyer owner/admin; **BM** Buyer member/procurement officer; **SO** Supplier owner/admin; **SS** Supplier sales member; **OR** Onboarding reviewer; **M** Moderator; **CS** Customer-success/trade-support; **PA** Platform administrator; **AU** Auditor.

Every **A** and **S** remains subject to deny-by-default enforcement. This table does not grant blanket access to an organisation's entire dataset.

## 2. Customer and public actions

| Action | Object / scope | V | BO | BM | SO | SS | OR | M | CS | PA | AU | Enforcement condition |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| Browse published supplier profile/listing | Approved public projection only | A | A | A | A | A | A | A | A | A | A | Only fields explicitly approved for public release |
| Read unpublished listing or supplier evidence | Restricted supplier object | D | D | D | Own evidence only | D | S | S for assigned moderation fields only | S for assigned case only | D by default | S for authorised audit purpose | No public projection; staff grant is separate and scoped |
| Manage buyer organisation profile | Own buyer organisation | D | A | S | D | D | D | D | S for assigned case | S for technical configuration only | D | Current buyer membership and field-level permission |
| Manage buyer membership/invitations | Own buyer organisation | D | A | D | D | D | D | D | D | D | D | Owner/admin only; changes audited |
| Create/edit buyer RFQ draft | Own buyer organisation | D | A | S | D | D | D | D | D | D | D | Buyer member must be assigned procurement authority |
| Submit RFQ / issue invitations | Buyer-owned RFQ and recipient list | D | A | S | D | D | D | D | D | D | D | Explicit submit/invite authority; exact recipients and disclosure confirmed |
| Read buyer RFQ draft | Buyer owner and authorised buyer members | D | A | S | D | D | D | D | S only for assigned case | D | S for scoped audit metadata | Draft is private; no supplier access before issue |
| Read issued RFQ | Buyer organisation and invited supplier scope | D | A | S | S if invited | S if invited and assigned | D | D | S for assigned case | D | S for scoped audit metadata | Supplier sees only fields/attachments intended for that invitee |
| Submit supplier application/evidence | Own supplier organisation | D | S | D | A | S for delegated evidence tasks | D | D | D | D | D | Supplier representative authority; evidence is private |
| Read/update own supplier profile/listing draft | Own supplier organisation | D | D | D | A | S | D | D | D | D | D | No publication implied; organisation context required |
| Read own application status / clarification | Own supplier application | D | D | D | A | S | D | D | D | D | D | Supplier-facing status only; internal notes excluded |
| Review supplier evidence | Assigned application/case | D | D | D | D | D | S | D | D | D | S for authorised audit evidence | Assignment, purpose, evidence scope and conflict check required |
| Record supplier review outcome | Assigned application and approved decision scope | D | D | D | D | D | S | D | D | D | D | Reviewer cannot self-review; outcome must be attributable |
| Create/submit product listing | Own supplier organisation | D | D | D | A | S | D | D | D | D | D | Submission creates a moderation task, not public publication |
| Approve/reject/unpublish/restore listing | Exact listing version and assigned moderation case | D | D | D | D | D | D | S | D | D | S for audit read only | Human moderator; conflict controls; material edit requires re-review |
| Create supplier quotation/revision | Own supplier quote linked to invited RFQ | D | D | D | A | S | D | D | D | D | D | Only for an RFQ available to the supplier; versioned terms |
| Read submitted quotation | Supplier's own quote or buyer's invited RFQ quote | D | A | S | A for own quote | S for own assigned quote | D | D | S for assigned case | D | S for scoped audit metadata | Competitor quotes remain private |
| Compare quotations | Buyer-owned RFQ and invited supplier responses | D | A | S | D | D | D | D | D | D | S for audit metadata | Buyer role and RFQ scope; preserve original currency/terms |
| Select supplier / record award / create PO snapshot | Buyer-owned RFQ and exact quote version | D | S | S only with explicit commercial approval | D | D | D | D | D | D | D | Separate buyer approval authority; no AI or staff substitution |
| Propose supplier live event | Own supplier organisation/product | D | D | D | A | S | D | D | D | D | D | Supplier eligibility and linked product/event policy |
| Approve event proposal / audience | Exact event and assigned approval scope | D | D | D | D | D | D | S | D | D | S for audit read only | Authorised human approval; no event publication before approval |
| Host or attend event | Approved event and audience | D | D | S if eligible | A as assigned host | S as assigned host/participant | D | S as assigned moderator | D | D | D | Audience and host/moderator grants are separate |
| Moderate event/chat/report | Assigned event moderation case | D | D | D | D | D | D | S | D | D | S for audit read only | Host cannot override moderator authority |
| Create service request | Own customer organisation | D | A | S | D | D | D | D | D | D | D | Customer role and organisation context |
| Prepare/issue service quotation | Assigned service request and approved catalogue/capacity | D | D | D | D | D | D | D | S | D | D | Service staff prepare; commercial issuer/approver must be separately delegated |
| Accept service quotation / scope change | Customer organisation and exact quote/change version | D | A | S only with explicit approval | D | D | D | D | D | D | D | Customer commercial authority; staff cannot accept for customer |
| Update service project/task/deliverable | Assigned project/task | D | S for customer-visible input | S for assigned customer review | D | D | D | D | S | D | D | Delivery staff update; updates are not customer acceptance |
| Accept/reject deliverable | Exact submitted deliverable and accepted scope | D | A | S only if designated approver | D | D | D | D | D | D | D | Customer approver action; no deemed acceptance unless separately approved |
| Read/submit trade documents and milestones | Party-scoped transaction object | D | A | S | A | S | D | D | S for assigned case | D | S for scoped audit | Field/attachment and party scopes apply; staff report is not independent verification |

## 3. Staff, administration and audit actions

| Action | OR | M | CS | PA | AU | Required boundary |
|---|---:|---:|---:|---:|---:|---|
| Open assigned onboarding case | S | D | D | D | D | Assigned supplier/application only |
| Open assigned moderation case | D | S | D | D | D | Assigned listing/event/report only |
| Open assigned support/trade case | D | D | S | D | D | Case purpose and minimum necessary records |
| View/download restricted evidence | S | S only for approved moderation evidence | S only with separate case grant | D by default | S for authorised audit scope | Separate approval for sensitive class, download/export and cross-party content |
| Request exceptional staff content access | S | S | S | S only for an approved operational purpose | D | Request records requester, case, purpose, scope and expiry |
| Approve sensitive staff content access | D if requester | D if requester | D if requester | D by default | S only if separately appointed as independent approver | Independent approver; requester cannot approve own request |
| Assign/reassign staff case | S within authorised review queue | S within moderation queue | S within support queue | S for approved platform workflow | D | Assignment authority and conflicts recorded |
| Perform platform configuration change | D | D | D | S | D | Approved change/task, least privilege and audit |
| Approve supplier, listing, quote, PO or customer deliverable | D except assigned supplier review outcome | D except assigned moderation outcome | D | D | D | Platform administration and support do not confer business decision authority |
| Read audit records | S for assigned review events | S for assigned moderation events | S for assigned support events | S only for operationally necessary metadata | A within audit assignment | All audit searches/views/exports are themselves audited |
| Modify/delete original audit event | D | D | D | D | D | Append-only; correction is a new linked event |
| Impersonate customer/supplier or alter their commercial decision | D | D | D | D | D | Prohibited; no role or technical privilege bypass |

## 4. Cross-cutting policy rules

1. **Object and field scope:** An allowed role can access only the object, fields, attachments and versions needed for that action. A relationship to an RFQ, case or event does not grant access to all related records.
2. **State and version:** Create, submit, approve, publish, suspend, restore, withdraw, accept and close are separate transitions. Each transition validates the current state and exact version.
3. **Membership and assignment:** Membership removal, staff-role revocation, assignment expiry or case closure must invalidate subsequent protected access. Cached client data must not remain a route to protected content.
4. **Search, export and notification:** Apply the same scope before search results, reports, exports, email and push notifications are produced. Recipient eligibility is revalidated at dispatch.
5. **Service identities:** Background jobs and integrations use explicit service identities, narrow scopes and idempotent operations; they do not inherit the last user's permissions.
6. **AI assistance:** AI may assist drafting, summarisation, completeness checks and triage where approved. It cannot approve suppliers/listings/events, select suppliers, accept quotations/deliverables, change commercial terms or exercise staff privileges.
7. **Audit:** Denied sensitive access, approvals, staff grants, object transitions and exports produce appropriately minimised audit events under D-058.
8. **No implicit dual control:** Where an independent approver is required, the requester cannot approve their own request. Specific commercial thresholds and dual-approval rules remain open unless already explicitly approved.

## 5. Acceptance-test traceability

| Control group | Primary scenario anchors | Execution status |
|---|---|---|
| Public/private boundary and membership | J01-AT-001–013 | Not Executed |
| Supplier evidence and review separation | J02-AT-001–014, 024–025 | Not Executed |
| Listing moderation/publication | J02-AT-015–023 | Not Executed |
| RFQ/quotation party and version access | J03-AT-001–030 | Not Executed |
| Event, attendee and moderator separation | J04-AT-001–021, 029–032 | Not Executed |
| Trade records and documents | J04-AT-022–028 | Not Executed |
| Service request, quote and deliverable authority | J05-AT-001–028 | Not Executed |
| Staff access, platform administration and audit | J06-AT-001–028 | Not Executed |

## 6. Review and implementation gates

Before this matrix is treated as approved or implemented:

- security review must challenge every **A** and **S** against direct API, list/search, attachment, export, notification, background-job and cached-session paths;
- operations must confirm actual queue ownership, assignment and escalation responsibilities;
- privacy/legal advisers must review restricted evidence, personal data, retention, notices and cross-border access;
- the product owner must resolve the remaining delegated buyer/supplier commercial actions and independent approval thresholds;
- every matrix row must map to one or more stable requirements and positive/negative acceptance cases;
- implementation must enforce policy server-side and provide repeatable tenant/role negative tests.

**Status: DRAFT MATRIX — REVIEW PENDING. No new permission grant or implementation approval is created by this document.**
