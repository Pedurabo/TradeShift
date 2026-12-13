# J-03 — Buyer RFQ and supplier quotation walkthrough

**Status:** Detailed working draft for Week 1 product-owner review.  
**Journey:** J-03 — Buyer RFQ and supplier quotation.  
**Related journeys:** J-01 buyer registration, organisation membership and access context; J-02 supplier eligibility and listing publication; J-04 selected-quote reference and purchase-order snapshot.  
**Prepared:** 13 December 2026.

## 1. Outcome and scope

An authorised buyer can prepare and issue a private request for quotation (RFQ) to eligible suppliers, receive distinct supplier quotations, ask and answer clarifications, compare responses and record a sourcing outcome. The journey preserves the original RFQ, invitation history and submitted quote versions so that participants can understand what was requested, offered and decided.

J-03 covers sourcing workflow records and participant communication associated with an RFQ. It does not:
- create a legally binding contract or determine contract formation;
- guarantee supplier availability, product quality, delivery, payment or fulfilment;
- hold funds, provide escrow, lending, trade finance, payment guarantees or custody;
- provide automated customs clearance, freight execution or carrier-grade logistics;
- decide legal enforceability, sanctions compliance or regulatory suitability;
- authorise a public/open RFQ marketplace, unrestricted supplier discovery or automatic supplier selection;
- select payment, identity, messaging, FX, hosting, storage or other technical providers;
- approve implementation, paid provisioning or production deployment.

The approved product baseline already establishes that an RFQ belongs to a buyer organisation, supplier responses belong to the responding supplier organisation, and private commercial information must be limited to authorised participants. Detailed field requirements, invitation model, quote policy and state transitions remain open.

## 2. Actors and organisation context

- **Buyer owner/admin:** manages buyer organisation membership and may perform RFQ actions only within the approved buyer permissions.
- **Buyer member/procurement officer:** prepares RFQs, selects eligible invitees, reviews responses, requests clarifications and records sourcing outcomes within permissions still to be finalised.
- **Supplier owner/admin:** represents the invited supplier organisation and manages supplier-side participation within the approved membership rules.
- **Supplier sales member:** prepares and submits quotations or responds to clarifications only where the final supplier permission model grants that scope.
- **Customer-success/trade-support:** assists or routes support cases within authorised scope; does not gain routine authority to change commercial terms or make a buyer's sourcing decision.
- **Platform administrator:** handles exceptional platform operations; administrative access does not confer routine commercial decision authority.
- **Auditor:** has authorised read-only access to relevant audit evidence.
- **Public visitor / uninvited supplier:** has no access to private RFQ, invitation, quotation or clarification records.

The RFQ is owned by one buyer organisation. Each invitation is directed to a supplier organisation. A supplier quotation is owned by the responding supplier organisation and linked to the RFQ. A buyer's active organisation context must be valid for the requested action. A supplier invited to one RFQ does not gain access to other RFQs or other suppliers' responses.

## 3. Entry conditions and prerequisites

1. The buyer is authenticated and acting in an organisation in which they have approved membership.
2. The buyer organisation has the minimum profile required by D-039 before RFQ creation.
3. The buyer actor has permission to prepare and submit an RFQ; the detailed role/action matrix remains open.
4. The buyer has sufficient information to describe the sourcing requirement, subject to the approved RFQ field policy.
5. Supplier invitees are selected through the approved eligible-supplier route. J-02 supplier review and J-01 public-disclosure rules govern which supplier/profile information may be used.
6. The RFQ's confidentiality, attachment, invitation and response-deadline rules are communicated to participants.
7. The RFQ draft remains private and is not issued until the buyer explicitly submits it, consistent with D-045.
8. No RFQ or quote action may silently change the active buyer/supplier organisation context or transfer records between organisations.

## 4. Baseline journey

### 4.1 Prepare an RFQ draft

1. Buyer opens RFQ creation in the correct buyer organisation context.
2. Buyer enters the sourcing request using the fields approved for the pilot. Candidate fields include title/reference, product or service description, specification, quantity and unit, requested destination, requested delivery date, response deadline, preferred commercial terms, currency expectations and supporting attachments.
3. The platform identifies missing or invalid required information according to the approved field rules.
4. Buyer saves a draft. The draft remains private to the owning buyer organisation and authorised members.
5. Buyer may revise the draft before submission. The saved draft is not visible to suppliers and is not an invitation or issued RFQ.

The candidate fields are not a final mandatory-field list. Units, tolerances, acceptable attachments, destination granularity, deadline constraints and optional commercial terms require product-owner review.

### 4.2 Select suppliers and review invitation scope

1. Buyer selects supplier organisations through the approved pilot discovery/invitation route.
2. The buyer is shown only supplier information permitted for the buyer's context, including public profile and review disclosures governed by D-042.
3. Eligibility is checked against the approved supplier status/category policy. A supplier suspended or otherwise ineligible under the approved policy must not be invited to new commercial participation.
4. Buyer reviews the invitee list and the RFQ information that will be shared.
5. The platform records the intended recipient organisations and the buyer actor responsible for issuing the invitations.

Whether the pilot permits only buyer-selected invitations or a moderated discovery pool is unresolved. No unapproved public or unrestricted RFQ visibility is implied.

### 4.3 Submit and issue the RFQ

1. Buyer explicitly submits the RFQ.
2. The platform records the owning buyer organisation, submitting actor, submitted content/version, submission outcome and timestamp.
3. The RFQ becomes available only to the authorised buyer-side users and supplier organisations that receive valid invitations, subject to the approved invitation state.
4. Each invitation has a traceable recipient, status and issue event.
5. The buyer receives a clear outcome. If submission or invitation delivery is interrupted, the system must not silently create duplicate RFQs or duplicate commercial invitations; the buyer must be able to establish the recorded outcome.
6. Notifications communicate the action and next step without exposing other invitees' identities or private responses unless a separately approved policy explicitly permits disclosure.

The exact invitation statuses, delivery/retry semantics and RFQ edit-after-issue policy remain open. Notification delivery must not be treated as proof that a supplier read or accepted an invitation.

### 4.4 Supplier invitation and participation

1. An invited supplier representative opens the invitation in the correct supplier organisation context.
2. The supplier sees only the RFQ content intended for that invitee, together with the applicable response deadline and participation instructions.
3. The supplier may accept, decline or proceed directly to prepare a response according to the approved participation model.
4. A supplier cannot view competing suppliers' identities, quotations, messages or private response status unless a specific disclosure is explicitly approved.
5. The invitation outcome and supplier actor are recorded.
6. An uninvited supplier, unrelated buyer or public visitor cannot access the RFQ by guessing or reusing an identifier or attachment reference.

Whether acceptance/decline is required before quote preparation, and whether a decline reason is requested, remain product decisions.

### 4.5 Prepare and submit a quotation

1. An authorised supplier representative prepares a response against the RFQ specification.
2. Candidate quote fields include offered product/specification, quantity, unit, unit price, currency, minimum order quantity, lead time, validity period, shipping/delivery basis, exclusions, taxes or other charges where applicable, attachments and supplier notes.
3. The supplier can identify missing required fields before submission.
4. Supplier explicitly submits the quotation.
5. The platform records the supplier organisation, submitting actor, RFQ reference, submitted quote version, submission time and outcome.
6. A submitted quotation is preserved as a distinct version. Later amendments do not silently overwrite what the buyer previously received.
7. The buyer can distinguish draft, submitted, revised, withdrawn or expired states only as those states are approved and implemented.
8. A supplier cannot alter the buyer's RFQ or another supplier's quote.

The field list, tax treatment, unit/currency validation, FX conversion, partial quotes, alternatives and late response rules are unresolved. Original supplier currency and commercial terms must remain visible in any comparison; a converted or normalised value must not replace the source quote.

### 4.6 Clarifications and quote revisions

1. An authorised buyer participant requests clarification linked to the RFQ and, where relevant, a particular supplier quote/version.
2. The clarification is visible only to the intended buyer and supplier participants.
3. The supplier responds within the permitted scope. A response that changes commercial terms is treated according to the approved revision policy rather than silently altering the submitted quotation.
4. If a revised quote is permitted, it creates a new version with a traceable relationship to the previous version.
5. The buyer can identify which version is current for consideration and inspect the preserved history.
6. Clarifications do not expose one supplier's commercial response to competing suppliers.
7. Staff access for support or escalation is limited to an approved purpose and recorded.

Whether clarifications are private one-to-one, buyer-wide, or shared with all invitees; whether all suppliers receive common answers; and what constitutes a material quote revision require product-owner decisions.

### 4.7 Compare responses

1. Buyer reviews quotations received for the RFQ.
2. The comparison view presents the submitted terms accurately and identifies missing, conditional or non-comparable information.
3. The buyer can inspect original currency, quantity, unit, validity, delivery basis, exclusions and quote version.
4. Any optional normalisation (for example, currency conversion or unit conversion) is clearly labelled, retains the source values and does not silently rewrite a supplier's offer.
5. The comparison does not expose supplier-private information to other suppliers or unrelated organisations.
6. The comparison view does not rank or recommend a supplier as objectively best unless a separately approved transparent evaluation method is later specified.

Scoring, automated ranking, weighted evaluation, FX conversion, landed-cost estimation and analytics are not assumed MVP capabilities.

### 4.8 Record a sourcing outcome

1. An authorised buyer records a selection, partial selection, no-award or cancellation outcome as permitted by the approved policy.
2. The record identifies the selected supplier organisation and exact quotation version where a selection is made.
3. The buyer records a rationale at the level approved for the pilot.
4. Supplier-facing notifications communicate only the permitted outcome and do not expose another supplier's confidential quote or internal buyer notes.
5. A selection is a sourcing record and is not represented by the platform as legal contract formation, payment, guaranteed supply or fulfilment.
6. Where a selected quote is used by J-04, the later purchase-order snapshot references the selected quote version without changing that historical quotation.
7. The RFQ and quote history remain accessible to authorised parties under the approved retention and access rules.

Whether a buyer may select multiple suppliers, split quantities, make conditional awards or reopen a closed RFQ is unresolved.

## 5. Candidate records and data touched

Candidate domain records include:
- RFQ draft and submitted RFQ versions;
- buyer organisation and submitting actor references;
- RFQ specification, units, attachments and field validation outcomes;
- supplier eligibility snapshot or decision reference used for invitation;
- invitation recipient, issue event, status and delivery attempt history;
- supplier participation response;
- quotation draft and immutable submitted quote versions;
- quote line items, units, currencies, validity, delivery terms, exclusions and attachments;
- clarification thread, participant scope, messages and linked quote version;
- comparison view inputs and any explicitly labelled derived values;
- buyer sourcing decision, selected supplier and selected quote-version reference;
- audit records for create, edit, submit, invite, access, quote submission/revision, clarification, decision, cancellation and closure.

This is a business-domain inventory for discussion, not a database schema, API contract or implementation design.

## 6. Permission, privacy and trust controls

- Buyer-private RFQs are visible only to authorised members of the owning buyer organisation.
- Supplier invitation access is restricted to the specifically invited supplier organisation and authorised representatives within its approved membership rules.
- Invited suppliers cannot view competing quotations, competing supplier responses or private clarification threads.
- Uninvited suppliers, unrelated buyers and public visitors cannot enumerate RFQs, quote IDs, attachment references or private message content.
- Supplier quote ownership remains with the responding supplier organisation; buyer access does not grant edit authority over the supplier's submitted offer.
- Submitted RFQ and quote versions are preserved; corrections create traceable new versions or explicitly approved amendments.
- Buyer organisation context and supplier organisation context are checked for every protected operation. No silent cross-organisation switching or record transfer is permitted.
- Staff access to commercial records requires a defined support, moderation, security or operational purpose and must be auditable. Administrative privilege alone is not routine sourcing authority.
- Comparison must preserve original commercial values and identify derived values.
- Buyer selection is not a legal or fulfilment guarantee.
- Suspension/unpublication follows D-043: preserve existing RFQs and historical quotations, restrict new participation/relevant new commercial actions, remove unpublished products from public discovery and notify affected buyers.
- Retention, deletion, export, legal hold, data residency and cross-border access require approved privacy/security and legal review.

## 7. Exceptions and alternate paths

| Situation | Required business outcome to resolve |
|---|---|
| Incomplete RFQ draft | Identify missing required information and allow correction; draft remains private and unissued. |
| Buyer changes draft before submission | Save the buyer's latest draft without issuing invitations or exposing the draft. |
| Buyer edits RFQ after invitations | Decide whether edits are allowed, whether a new version is created, how invitees are notified and whether existing quotes remain valid. |
| Submission timeout or retry | Provide an unambiguous outcome where possible; retries must not create duplicate RFQs or invitations. |
| Invitation sent to wrong/ineligible supplier | Define cancellation/correction and notification behaviour; prevent continued access when no valid invitation exists. |
| Supplier declines or does not respond | Define whether invitation expires, can be reissued or remains open; preserve invitation history. |
| Supplier is suspended during an open RFQ | Apply D-043 to new participation while preserving authorised historical RFQ/quotation records; define affected buyer notice and treatment of an existing submitted quote. |
| Supplier submits incomplete or late quote | Define validation, late-response and buyer visibility rules; do not silently alter submission time or status. |
| Supplier withdraws a submitted quote | Define whether and when withdrawal is allowed, buyer notice and historical visibility. |
| Supplier corrects submitted quote | Preserve prior version; define revision window, buyer notice and which version is eligible for selection. |
| Buyer requests clarification | Keep the thread scoped to the intended parties; define whether common answers must be shared with all invitees. |
| Buyer cancels or closes RFQ | Define supplier notification, response cutoff, history retention and reopening rules. |
| Buyer selects no supplier | Preserve the decision and rationale at the approved level; define whether RFQ may be reissued or revised. |
| Buyer makes split/conditional award | Support only if explicitly approved; identify quantities and exact quote versions per award. |
| Buyer membership changes mid-process | Re-evaluate access based on current approved membership and record ownership; do not expose private records to former/unrelated members. |
| Attachment upload/download fails | Preserve clear submission outcome; restrict files to authorised participants and apply approved file-security controls. |
| Notification delivery fails | Keep the underlying business event state authoritative; provide a traceable retry/support route without duplicate commercial actions. |
| Export or retention request | Apply approved access, retention, privacy and legal-hold policy; do not permit unrestricted commercial-data export. |

## 8. Evidence and future acceptance expectations

A future J-03 acceptance package should demonstrate, using synthetic fixtures in an approved non-production environment:
- RFQ drafts are private to the owning buyer organisation and are not issued before explicit submission;
- RFQ ownership and organisation context are enforced on every protected route;
- only intended supplier organisations can access an invitation and the RFQ information shared with them;
- uninvited suppliers and unrelated buyers cannot access RFQs, attachments, quotes or clarification threads;
- suppliers cannot see competitors' quotations or private response status;
- quote submissions and revisions preserve distinct versions and source commercial terms;
- clarification messages remain scoped to the intended participants;
- comparison does not alter source quote values or disclose restricted information;
- the buyer's decision references the exact quote version and is auditable;
- D-043 suspension/unpublication outcomes preserve historical RFQs and quotations while restricting new participation;
- submission retries and notification failures do not create duplicate RFQs, invitations or quotations;
- staff and auditor access follows the approved purpose and read/write boundaries.

These are proposed evidence categories, not executed tests or a declaration that J-03 is complete.

## 9. Open product-owner and specialist questions

### RFQ scope and discovery
1. Is the pilot RFQ model invitation-only, or can a buyer use a moderated discovery pool?
2. Which RFQ fields are mandatory, optional or conditional by pilot category?
3. Which attachment types and size limits are required, and who can view each attachment?
4. Can buyers edit an issued RFQ? If so, what creates a new version and how are invitees and existing quotes treated?
5. Can a buyer cancel, close, reopen or extend an RFQ deadline?

### Invitations and supplier participation
6. Must an invited supplier accept/decline before preparing a quote?
7. What are invitation expiry, reminder, decline and reissue rules?
8. How is supplier eligibility rechecked if a supplier's status changes during the RFQ?
9. What information about other invitees, if any, may be disclosed?

### Quotation rules
10. Which quote fields and commercial terms are required for the pilot?
11. Are partial quotes, alternative offers, multiple currencies, multiple delivery options or split awards in scope?
12. Can a supplier withdraw or revise a submitted quote, and until what event/deadline?
13. How are late, expired, conditional or incomplete quotes represented?
14. Are taxes, shipping, duties or other charges captured as structured fields or free text?

### Clarification, comparison and decision
15. Are clarifications private to one supplier or can a buyer issue a common clarification to all invitees?
16. Which changes count as a new quote version?
17. Is comparison manual only for MVP, or are any normalisation/scoring functions required?
18. What buyer decision outcomes are allowed, and what rationale is recorded or shown to suppliers?
19. Are partial awards, multiple selected suppliers or conditional selection permitted?

### Roles, privacy and operations
20. Which buyer and supplier roles can draft, submit, invite, quote, clarify, revise, compare and decide?
21. Which staff roles may access commercial records for support/security, and how is that access authorised and audited?
22. What export, retention, deletion, legal-hold and cross-border access rules apply? Obtain qualified specialist review.
23. What notification events and delivery-failure handling are required?

### Technical and assurance design
24. What are the approved file-security, attachment scanning, access logging, backup and restore controls?
25. What synthetic fixtures, non-production environment, evidence location and defect-severity rules will be used for acceptance?
26. Which technical providers and architecture choices satisfy the approved requirements? Keep selections open until evaluated.

## 10. Acceptance boundary

J-03 remains a detailed working draft until the product owner resolves the policy questions that determine RFQ visibility, invitation behaviour, quote fields/versioning, clarification scope, comparison and sourcing outcomes. Privacy/security, technical architecture, file handling, operational support and legal/retention reviews must be completed by their accountable owners.

Approval of this walkthrough would establish a business-process baseline only. It would not approve legal terms, create a legal contract, select providers, define a final permission matrix or state machine, approve a budget, authorise implementation or mark J-03 complete.
