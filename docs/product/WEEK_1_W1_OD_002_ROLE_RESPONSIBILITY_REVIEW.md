# Week 1 — W1-OD-002 organisation roles and responsibility matrix

**Status:** Product-owner approved (D-049); specialist and technical follow-up remains open.  
**Prepared:** 13 December 2026.  
**Decision dependency:** D-048 establishes the approval and specialist-accountability model.  
**Baseline:** `WEEK_1_SCOPE_AND_JOURNEYS.md` ten-role model and D-037–D-047 J-01 business rules.

## 1. Decision to be made

Approve, amend, reject or defer the proposed responsibility boundaries below for the ten baseline roles. This paper defines business responsibility and proposed access boundaries; it is not a technical permission specification, employment appointment, legal delegation or implementation authorisation.

## 2. Governing principles

1. A person’s identity does not itself grant organisation membership or access.
2. Buyer, supplier and staff contexts are distinct. A person who holds more than one role must explicitly select the relevant context; permissions do not flow between contexts.
3. Customer actions require an active, valid organisation membership and must be scoped to that organisation.
4. Staff actions require a staff identity, an assigned function and a case/review/moderation scope where relevant. Customer membership does not grant staff privileges and vice versa.
5. Deny by default. A role grants only the responsibilities explicitly assigned to it; exceptional grants require a recorded approver, purpose, scope and expiry/review.
6. Requesting, approving, reviewing, moderating, administering and auditing are distinct responsibilities. Platform administration is not commercial, verification or moderation authority.
7. Consequential actions must be attributable and auditable. Detailed event fields and retention are W1-OD-010.
8. This matrix is a product-level proposal. Security review must translate approved boundaries into action/object permissions and negative tests before implementation.

## 3. Proposed ten-role responsibility matrix

| Role | Organisation/context | Proposed permitted responsibilities | Explicit exclusions / boundaries |
|---|---|---|---|
| Visitor | Public, unauthenticated | Browse public supplier profiles and published listings; view public event information where published. | No private RFQs, quotations, messages, supplier evidence, buyer/supplier organisation records or staff functions. |
| Buyer owner/admin | One active buyer organisation per action | Manage that buyer organisation’s profile and membership; invite, approve and remove members under D-037; manage organisation-level buyer settings; create/manage RFQs and authorised trade records; view quotations and communicate as an authorised buyer. | No access to another buyer organisation without membership; no supplier evidence/review powers; no staff moderation or platform administration. |
| Buyer member/procurement officer | One active buyer organisation; assigned buyer responsibilities | Prepare and manage RFQs, invite/respond to suppliers, compare quotations, request clarifications and maintain assigned trade records where granted. | No membership administration or organisation settings unless separately granted; no access to unrelated buyer records; cannot approve their own restricted commercial action if a separate approver is required by policy. |
| Supplier owner/admin | One active supplier organisation per action | Manage supplier profile and organisation membership; maintain supplier product drafts and event proposals; respond to commercial workflows as an authorised supplier; view own organisation’s permitted records. | No access to other suppliers’ records or buyer-private information beyond explicitly shared RFQs; cannot approve own supplier verification or moderate own listings. |
| Supplier sales member | One active supplier organisation; assigned RFQs/conversations | Respond to RFQs explicitly available to the supplier organisation; prepare quotations and revisions; manage assigned buyer conversations and permitted event participation. | No supplier membership administration, unrestricted organisation settings, private evidence review, verification decisions or moderation. |
| Onboarding reviewer | Staff context; assigned supplier application/category/case | Inspect only evidence required for assigned review; record checks, scope, rationale and recommendation/outcome within assigned authority; request clarification through approved workflow. | No self-review of own/related supplier; no product-listing moderation by default; no platform-wide access, commercial approval or audit-log alteration. |
| Moderator | Staff context; assigned listing/event/report queue | Review assigned listings, event content and abuse reports; approve, reject, restrict or unpublish within approved policy; record reasons and preserve decision history. | No supplier verification authority by default; no buyer/supplier commercial decisions; no unrestricted access to underlying supplier evidence or unrelated customer content. |
| Customer-success/trade-support staff | Staff context; assigned support/trade case | Handle assigned customer support and trade-coordination cases; view minimum necessary records; coordinate escalations; record case actions and outcomes. | No broad standing access to all customer data; no supplier verification, content moderation, platform configuration or commercial commitment authority unless separately delegated. |
| Platform administrator | Staff context; platform operations | Configure approved platform settings, categories, plans, access-control configuration and operational controls; manage technical platform administration under change control. | No inherent buyer/supplier membership; no routine commercial, supplier-review, moderation or customer-support decision authority; privileged access must be limited, justified and audited. |
| Auditor | Staff context; authorised audit assignment | Read approved audit records and evidence within the assigned audit scope; record findings in a separate audit record; verify control operation. | Read-only; no operational changes, approvals, moderation, supplier review, customer impersonation or alteration of source records/audit events. |

## 4. Proposed action/authority map

Legend: **Yes** = normal responsibility in the stated scope; **Scoped** = only when explicitly assigned/granted; **No** = not part of the role.

| Consequential action | Buyer owner/admin | Buyer member | Supplier owner/admin | Supplier sales | Reviewer | Moderator | Support | Platform admin | Auditor |
|---|---|---|---|---|---|---|---|---|---|
| Manage buyer membership | Yes | No | No | No | No | No | No | No | No |
| Manage supplier membership | No | No | Yes | No | No | No | No | No | No |
| Create/submit buyer RFQ | Yes | Scoped | No | No | No | No | No | No | No |
| Respond to supplier RFQ | No | No | Yes | Scoped | No | No | No | No | No |
| Review supplier evidence | No | No | No | No | Scoped | No | No | No | Read audit trail only |
| Approve public listing | No | No | No | No | No | Scoped | No | No | Read audit trail only |
| Approve/moderate event | No | No | No | No | No | Scoped | No | No | Read audit trail only |
| Handle support case | No | No | No | No | No | No | Scoped | No | Read audit trail only |
| Change platform configuration | No | No | No | No | No | No | No | Scoped | Read audit trail only |
| Inspect audit evidence | Own permitted org activity only | Own permitted org activity only | Own permitted org activity only | Own permitted org activity only | Assigned review records | Assigned moderation records | Assigned case records | Operationally necessary, controlled | Scoped read-only |

**Interpretation:** the table is a responsibility proposal, not a complete permission grant. The precise access to records, fields, attachments, exports, search results, notifications and background jobs must be separately specified and security-reviewed. Staff audit visibility is limited to the staff member’s assigned work; it is not equivalent to auditor access.

## 5. Separation-of-duty proposals

- A supplier must not approve its own verification outcome. A reviewer must disclose conflicts and be reassigned where necessary.
- A supplier must not moderate its own listing. Supplier listing submission and moderator publication decision remain separate.
- A person requesting a controlled commercial service or deliverable should not be the sole approver of that same request/deliverable where a distinct customer approver exists.
- Platform administrators must not use technical privilege to bypass business approval, alter commercial decisions or silently impersonate customers.
- Auditors remain read-only and independent of the operational action being audited.
- High-impact actions requiring dual approval, thresholds and emergency access are not defined here; they require separate risk-based decisions.

## 6. Multi-role and context rules

- A person may hold multiple roles only through explicit membership/assignment records and approved scope.
- Every action must use one explicit active context: public, a specific buyer organisation, a specific supplier organisation or a staff assignment.
- Switching context must not transfer records or inherit permissions. The server must re-check membership, assignment, object scope and action authority on every protected request.
- If the user lacks the required context or scope, deny the action and provide a safe route to switch context or request access without revealing protected information.
- A role change, membership removal, staff departure or assignment closure must trigger prompt access review/revocation. Detailed lifecycle rules are W1-OD-008.
- Any temporary or exceptional access must have a named approver, documented purpose, minimum scope, time limit and independent review. Emergency/break-glass access remains out of scope until separately approved.

## 7. Questions requiring product-owner decision

1. Should buyer owner/admin remain the only baseline role able to manage organisation membership, consistent with D-037? **Recommendation: yes.**
2. Should buyer members be able to create and submit RFQs by default, or should submission require a separate commercial approver? **Recommendation: allow assigned procurement members to prepare; require a separately granted submit/award authority where the organisation chooses that control.**
3. Should supplier owner/admin be able to submit quotations, or should quotation submission be limited to sales members and explicitly delegated admins? **Recommendation: both may act only when the supplier organisation has granted the relevant commercial authority.**
4. Should reviewer, moderator and support roles remain separate by default? **Recommendation: yes; any combination must be explicitly approved with conflict and access review.**
5. Should platform administrators have any default access to customer content? **Recommendation: no; only time-limited, justified operational access where separately approved and audited.**
6. Should an auditor be permitted to inspect content records, or only metadata/audit events unless a scoped audit need is approved? **Recommendation: metadata/events by default; content access requires a documented audit purpose and additional approval.**

## 8. Evidence required before this decision can be accepted

- Product-owner disposition of the six questions above and the ten-role boundaries.
- Security review of role/context separation, privilege escalation, conflict and negative-access scenarios.
- Traceability from each approved responsibility to J-01–J-06 acceptance scenarios.
- A draft action/object/organisation-scope permission matrix suitable for later technical design.
- Confirmation that no role has been treated as a named appointment or employment/board authority.

## 9. Explicit non-decisions

This paper does not appoint staff, assign named individuals, establish professional or legal delegations, approve commercial signing limits, define staff employment terms, select an identity provider, specify implementation technology, authorise development/deployment, or approve customer data access for platform operations. It does not supersede D-037–D-048.

## 10. Review record

| Item | Status |
|---|---|
| Product-owner review | Approved as written, 13 December 2026; D-049 |
| Security specialist review | Pending |
| Operations review | Pending |
| Privacy/legal review | Required where access to personal/supplier evidence is affected |
| Decision Register ID | D-049 |
| Implementation authority | Not granted |
