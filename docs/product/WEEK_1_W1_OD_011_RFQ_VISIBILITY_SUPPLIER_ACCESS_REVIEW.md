# W1-OD-011 — RFQ visibility and supplier access review

**Status:** Approved as D-059 by the product owner on 14 December 2026.  
**Prepared:** 14 December 2026.  
**Related decisions:** D-038, D-043, D-050, D-054, D-055, D-057 and D-058.  
**Affected journey:** J-03 — Buyer RFQ and supplier quotation; dependencies J-01 and J-02.

## 1. Decision question

Who may discover, receive, access and respond to a buyer RFQ during the initial controlled pilot, and what information may be disclosed to each supplier?

## 2. Recommended decision

Adopt **buyer-directed, invitation-only RFQs** for the initial controlled pilot:

1. Public visitors may browse eligible public supplier profiles and published listings under D-038 and the scoped disclosures under D-042/D-054. Public discovery does not expose RFQs, buyer requirements, invitations, quotations or clarification threads.
2. An authenticated buyer member with the required permission, acting in the correct buyer organisation context, prepares and explicitly submits an RFQ. The draft remains private to the owning buyer organisation.
3. The buyer selects the supplier organisations to invite from the permitted supplier discovery information. A staff-assisted candidate suggestion may be used as an operational aid only if separately authorised; the buyer remains the actor who chooses and issues each invitation. Staff must not disclose one buyer's RFQ to an uninvited supplier or independently create commercial participation.
4. Before issue, each invitee must satisfy the approved supplier eligibility and category-scope requirements applicable to the pilot. In particular, supplier review status and scope must be current and must not be suspended, expired, rejected or otherwise ineligible under the approved operating rules. D-052 category prerequisites remain binding: no category is opened merely by this decision.
5. Each invitation is addressed to one named supplier organisation. Only authenticated, authorised representatives of that organisation may access the invitation and the RFQ content expressly shared with that invitee, subject to D-050 tenant/object ownership and participant scopes.
6. No public RFQ index, open supplier response pool, anonymous RFQ access, supplier self-enrolment into another buyer's RFQ, or automatic broad distribution is permitted in the initial pilot.
7. A buyer may invite multiple eligible suppliers to the same RFQ, but each supplier sees only its own invitation and the buyer-provided RFQ material. Invitees do not see other invitee identities, invitation status, competing quotations, response status, private clarifications or buyer deliberations.
8. A supplier's participation is limited to the RFQ(s) for which its organisation has a valid invitation. Invitation knowledge or an identifier is not an access credential. Access must be rechecked on every protected operation, including attachment access and downloads.
9. Invitation and RFQ access end or are restricted when an invitation is revoked/withdrawn/expired, the supplier becomes ineligible, membership/authorisation ends, or the RFQ is closed, subject to preserving authorised historical records and D-043 protections. Exact transition and retention rules remain subject to W1-OD-012 and qualified review.

## 3. Alternatives considered

### A. Buyer-directed invitation-only — recommended

Buyer selects each eligible supplier and issues a specific invitation. Private RFQ information is shared only with the buyer organisation and the selected invitee organisations. This offers the clearest confidentiality and access boundary for the first pilot.

### B. Curated staff-assisted supplier pool

Staff identify potential supplier candidates and may provide a shortlist to the buyer, but the buyer still chooses and explicitly invites each supplier. This could be a later operational support pattern; it must not become staff-led disclosure of RFQs or bypass D-056/D-057, D-050 or supplier eligibility controls.

### C. Controlled discovery pool

Eligible suppliers discover RFQ summaries and request access or respond through a moderated pool. This may increase reach but requires additional decisions and evidence: disclosure fields, buyer consent, supplier eligibility, category and geographic scope, moderation capacity, anti-abuse controls, supplier request handling, buyer approval, confidentiality expectations and privacy/security testing. Defer until separately approved.

### D. Public/open RFQ marketplace

Not recommended and excluded from the initial pilot. It would expose buyer sourcing intent and invite uncontrolled access, scraping, solicitation and commercial leakage.

## 4. Information visibility matrix

| Actor | May see | Must not see |
|---|---|---|
| Public visitor | Public supplier profile and published listing disclosures permitted by D-038/D-042/D-054 | RFQ existence/details, buyer identity where private, invitations, quotations, clarification threads, attachments or sourcing decisions |
| Buyer organisation authorised member | Its organisation's RFQ drafts/submissions, invitee list, invitations, submitted quotations and buyer-scoped clarifications/decisions according to role permissions | Other buyer organisations' records; supplier-private drafts; other organisations' unrelated content |
| Invited supplier organisation authorised member | The invitation addressed to its organisation, shared RFQ version/material, its own response and its own clarification thread | Other invitees, competing supplier identities/statuses, competing quotes, other suppliers' clarifications, buyer internal notes or unrelated RFQs |
| Uninvited supplier | Public supplier catalogue/profile information only | Any private RFQ, invitation, attachment, buyer identity/requirements not publicly disclosed, quote or clarification |
| Tradeshift staff | Only the minimum information required for an authorised case/task and approved purpose, under D-056/D-057 | Routine commercial access by virtue of staff/admin role; unrecorded browsing, impersonation or silent intervention |
| Auditor | Read-only audit evidence within explicitly authorised audit scope under D-049/D-058 | Routine ability to view or alter RFQ/quote content; operational decision authority |

## 5. Eligibility and invitation safeguards

- Use the supplier review outcome and category scope governed by D-054 and the category boundaries in D-052. Do not create a generic “verified” guarantee.
- A public profile or listing is not by itself proof that a supplier is eligible for every RFQ. Check the specific category and applicable review scope.
- Recheck eligibility at invitation issue and when the supplier accesses or submits a response. Material eligibility changes must be handled under the approved supplier state and D-043 rules.
- Do not infer eligibility from registration, a supplier's own assertion, prior invitation, or possession of an RFQ identifier.
- Invitation is organisation-specific, attributable and revocable. Only current authorised members of that supplier organisation may act.
- A buyer may not invite a supplier whose status/category is ineligible under approved rules. Any exception requires a separately authorised, documented policy; no informal staff override.
- Do not disclose invitee identities or response activity to competing suppliers. Buyer-facing invitee information remains visible only to authorised buyer members.
- A supplier must not be able to enumerate RFQs, invitees, attachments or other suppliers' quote identifiers through search, guessed IDs, notifications, exports or API paths.

## 6. Invitation lifecycle baseline

The following is a policy baseline for review, not a complete state machine:

- **Draft:** buyer prepares the RFQ privately; no supplier access.
- **Issued:** buyer explicitly submits the RFQ and sends invitations to selected supplier organisations.
- **Invited:** the named supplier organisation has a valid invitation and may access only the shared RFQ scope.
- **Declined:** supplier declines; access to prepare a new response ends, while the invitation record remains in authorised history.
- **Revoked:** buyer withdraws an invitation; further access and new response actions are denied, with historical records preserved as permitted.
- **Expired:** invitation or RFQ response window ends according to a future approved rule; no new response is accepted unless the buyer issues a permitted new invitation/extension.
- **Closed/withdrawn RFQ:** no new participation or submissions; authorised historical access is handled under retention and D-043 rules.

W1-OD-012 must resolve exact expiry, reminders, decline, reissue, revocation, RFQ editing, response deadlines and late submissions. No default number of days is set here.

## 7. Exceptions and abuse controls

- **Wrong invitee:** revoke promptly, stop further access, preserve the audit trail, assess whether content was accessed and follow the incident process; notify affected parties according to approved procedure.
- **Supplier suspended/expired during an RFQ:** apply D-043; prevent new participation as required, preserve historical RFQ/quote records and notify affected buyers. Existing submitted quote treatment needs an explicit operational rule.
- **Buyer membership removed:** re-evaluate access immediately against current membership; preserve organisation ownership and authorised history.
- **Supplier membership removed:** removed members lose access; other currently authorised supplier members may continue only within the organisation's approved rules.
- **Invitation delivery retry:** retries must not create duplicate invitations or broaden recipients.
- **Identifier guessing or unauthorised link forwarding:** deny access unless authenticated organisation membership, valid invitation and object-level scope all pass.
- **Staff support:** require recorded case/task, purpose, named requester, bounded scope and independent approval where D-057 requires it. No staff impersonation.
- **Bulk invitation/export:** apply approved rate/abuse controls and audit; do not expose a supplier directory or RFQ dataset through bulk operations.
- **Supplier asks to join an RFQ:** no self-enrolment in the pilot; buyer may issue a separate explicit invitation if eligibility is satisfied.

## 8. Required evidence before operational use

- Buyer interviews confirming ability to select suitable suppliers from the permitted public catalogue; supplier interviews validating invitation clarity and confidentiality expectations.
- Evidence of realistic supplier availability for the approved pilot categories and corridor, without treating candidate categories as opened.
- Supplier eligibility matrix linked to D-052/D-054, including status changes during open RFQs.
- Field-level RFQ disclosure matrix identifying what each invitee sees, including attachments, metadata, notifications and exports.
- Threat/privacy review covering enumeration, guessed identifiers, link forwarding, cross-tenant access, notification leakage, staff access, bulk discovery and invitation abuse.
- Operational procedure for wrong invitations, supplier suspension/expiry, buyer cancellation, complaints and incident escalation.
- Synthetic negative tests proving public/uninvited suppliers and unrelated buyers cannot access RFQ records, attachments, quotes, invitee lists or clarification threads.
- Qualified privacy/legal review of buyer/supplier notices, purposes, cross-border access and retention; no legal compliance conclusion is made by this paper.

## 9. Approved decision and boundaries

This recommendation does not open any product category, approve a supplier, approve an RFQ or transaction, establish a legal basis, create a contract, appoint staff, select a provider or define a complete invitation state machine. It does not authorise technical implementation, paid provisioning or production deployment.

**Decision:** Approved as D-059 on 14 December 2026. Buyer-directed invitation-only RFQs govern the initial controlled pilot, with the actor visibility boundaries, eligibility checks and deferral of a controlled discovery pool set out above. D-059 is a product-policy decision only. It does not open any product category, approve a supplier, RFQ or transaction, establish a lawful basis or legal compliance, appoint staff, select providers, or authorise implementation, paid provisioning or production deployment. Buyer/supplier research, supplier availability, eligibility and field-level disclosure matrices, threat/privacy review, operational procedures and synthetic negative tests remain prerequisites before operational use. Exact invitation/expiry/reissue, RFQ edit-after-issue, late-response and transition details remain open under W1-OD-012 and specialist review.
