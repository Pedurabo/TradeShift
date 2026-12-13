# J-04 — Product demonstration and trade coordination walkthrough

**Status:** Detailed working draft for Week 1 product-owner review.  
**Journey:** J-04 — Product demonstration and trade coordination.  
**Related journeys:** J-02 supplier eligibility and product publication; J-03 RFQ and quotation; J-05 managed-service support where separately applicable.  
**Prepared:** 13 December 2026.

## 1. Outcome and scope

An eligible supplier can propose a product-linked demonstration for an approved audience. Authorised Tradeshift staff review the proposal and moderate the event. Buyers can discover or join the event under its approved access policy, interact within moderation rules and follow the linked product into J-03 sourcing.

After a sourcing decision, authorised parties may retain a reference to the selected quotation, a purchase-order (PO) snapshot, trade documents and manually maintained milestones. These records support coordination and traceability; they do not mean Tradeshift holds funds, guarantees payment, certifies fulfilment or independently verifies a milestone unless a separate evidence-backed process establishes that fact.

J-04 covers event proposal/approval, participant access, managed live-session operations, moderation and consent/recording policy, and the linkage to sourcing/trade coordination records. It does not:
- build or operate a proprietary video-conferencing network;
- provide escrow, wallet, custody, payment guarantee, lending or trade finance;
- guarantee supplier claims, product quality, shipment, customs clearance, delivery or payment;
- provide carrier-grade logistics, freight execution or automated customs clearance;
- make a buyer's selection a legal contract or determine legal enforceability;
- enable autonomous purchasing or supplier commitments;
- select a video, storage, notification, identity, payment or other technical provider;
- authorise paid provisioning, production deployment or real customer events.

The initial service model remains a managed platform using an external video provider subject to evaluation; no provider has been selected. Recording/replay is not assumed to be enabled in the MVP.

## 2. Actors and organisation context

- **Supplier owner/admin or authorised supplier representative:** proposes an event linked to an eligible supplier and published product, manages permitted event details and hosts the session.
- **Buyer attendee:** discovers or joins an event under its audience policy, views approved product information and may initiate an RFQ through J-03.
- **Event approver:** authorised Tradeshift staff member who reviews the proposal and approves, declines or requests changes within the assigned scope.
- **Moderator:** authorised staff member who manages conduct, participant reports and event interventions under an approved moderation policy.
- **Trade-support staff:** handles assigned support/escalation and may maintain coordination records within authorised scope.
- **Buyer/supplier commercial participants:** access selected quote references, PO snapshots, documents and milestones only where they are authorised parties.
- **Platform administrator:** handles exceptional technical operations; administrative privilege does not confer routine commercial or moderation authority.
- **Auditor:** authorised read-only access to relevant audit evidence.
- **Public visitor / uninvited attendee:** sees only event information intentionally made public and cannot access private event links, attendee details or trade records.

An event is linked to a supplier organisation and one or more approved published products. Event proposal, approval, attendee access, moderation, recording and follow-up trade records have separate scopes. A public event listing does not make its live room, attendee list, questions or private trade records public.

## 3. Entry conditions and prerequisites

1. Supplier organisation and linked product meet the approved eligibility/publication state under J-02.
2. Supplier representative is authorised to act for that supplier organisation.
3. Event category, audience options, required proposal fields and scheduling rules have been approved for the pilot.
4. Authorised approver and moderator responsibilities and escalation routes are defined.
5. A managed video provider has been evaluated and separately approved before any real event is provisioned. Provider selection, contract, data processing, hosting region, security and availability remain open.
6. Participant access rules, conduct policy, notices and privacy requirements are approved.
7. Recording/replay remains disabled unless an explicit product-owner and qualified specialist approval establishes notice, consent, access, retention, deletion and legal requirements.
8. Follow-up sourcing uses J-03. A demo attendance or expression of interest does not create an RFQ, quote, purchase order or contract automatically.
9. Trade-support users are authorised for assigned records; manual milestones are labelled as reported/recorded rather than independently verified unless evidence supports verification.

## 4. Baseline journey

### 4.1 Supplier proposes a demonstration

1. Supplier representative selects an eligible published product and starts an event proposal in the correct supplier organisation context.
2. Supplier provides candidate event details: title, description, product reference, proposed date/time and time zone, expected duration, language, intended audience, capacity and host contact.
3. Supplier identifies the demonstration purpose and any product claims or materials that will be presented, subject to approved content rules.
4. Supplier reviews the proposed public event information and the participant/access conditions.
5. Supplier submits the proposal for staff review. Submission does not publish the event or create a live room.
6. The platform records supplier organisation, submitting actor, event proposal version and submission outcome.

The final mandatory fields, event categories, scheduling limits, capacity and content rules remain product-owner decisions.

### 4.2 Staff reviews and approves the proposal

1. Event proposal enters an authorised review queue.
2. An assigned approver reviews supplier/product eligibility, event description, audience, schedule and content against the approved event policy.
3. Approver records approve, decline or request-changes outcome, scope, rationale and date.
4. If changes are requested, supplier receives an appropriate supplier-visible action without access to internal-only review notes.
5. Only an approved proposal can proceed to event scheduling/publication.
6. Approval of an event is not certification of the supplier's product claims or a guarantee of product quality or performance.
7. Approval and any reassignment/escalation are attributable and auditable.

The approver/moderator role separation, conflict controls, review criteria and supplier appeal route remain open.

### 4.3 Publish event information and manage registration

1. Approved event information is made visible to the audience allowed by the event policy.
2. The event listing exposes only approved public/event fields.
3. A buyer discovers the event and registers or requests access according to the configured audience rule.
4. If access is invitation-only or buyer-account restricted, the platform verifies the participant's identity and applicable organisation context before issuing access.
5. Attendee confirmation includes date/time zone, joining instructions, conduct expectations and recording status.
6. Private joining links and attendee lists are not publicly exposed.
7. Changes to schedule, audience or event details follow an approved update and notification process.

Whether an event is public, registered-user-only, invitation-only or configurable per event remains unresolved.

### 4.4 Host and moderate the live session

1. Authorised supplier host starts the session through the approved managed video provider.
2. Platform grants session access only to the approved host, moderators and eligible attendees.
3. Moderator can manage attendance, questions, participant reports and conduct within the approved moderation policy.
4. Moderation actions and escalations are recorded with actor, time, reason and permitted outcome.
5. Host may demonstrate the approved linked product and answer questions; the platform does not certify statements made during the session.
6. Buyers may open the linked product profile and start a private RFQ under J-03.
7. Session end/closure is recorded. A provider event status or callback is not trusted without the approved validation and security controls.

Provider integration, callback validation, access-token handling, room controls, outage handling and security threat treatment belong in the Month 1/Week 2 technical design and provider evaluation.

### 4.5 Recording, consent and replay

1. Default state is recording disabled.
2. Recording may be enabled only after the product owner and qualified specialists approve the legal/privacy basis, notices, participant consent flow, retention, deletion, access and cross-border processing requirements.
3. If approved, participants receive clear notice before joining and any required consent is recorded in a traceable way.
4. A participant who does not consent is handled according to the approved policy; do not assume forced participation or silently record.
5. Recording start/stop and any consent withdrawal are handled under the approved process.
6. Replay access is restricted to the approved audience; a live-event attendee is not automatically entitled to indefinite replay access.
7. Recording provider failure, deletion request, legal hold and access complaint follow an approved operational process.

No recording or replay capability is assumed for the initial pilot until these decisions are resolved.

### 4.6 Follow up into sourcing

1. Buyer may open the linked published product and initiate an RFQ through J-03.
2. The event record may reference the RFQ for traceability, subject to participant access rules.
3. Supplier quote submissions and buyer selection occur within J-03, not inside the video session.
4. If the buyer selects a quote, authorised parties may reference the exact selected quote version in a later PO snapshot.
5. A PO snapshot records the agreed reference and relevant version at the time it is created; it does not itself establish legal contract formation or cause payment.
6. Event attendance, questions and demonstration material do not automatically create a quote, award or purchase commitment.

### 4.7 Trade coordination records

1. Authorised buyer/supplier participants or assigned trade-support staff create the trade coordination record using the approved workflow.
2. Record references the selected supplier and exact quote version where applicable.
3. PO snapshot, trade documents, milestones and status updates are associated with the relevant buyer/supplier parties and access scope.
4. Document upload and version history preserve who submitted or changed a record and when.
5. Milestones entered manually are labelled as reported/recorded by the submitting actor.
6. A milestone may be labelled verified only where an approved verification process and supporting evidence justify that status.
7. Trade-support staff can coordinate assigned cases and record updates but cannot silently alter commercial terms or represent unsupported statements as independently verified.
8. Parties can raise a correction, dispute or support case under an approved process.
9. Closure records outcome and unresolved issues; it does not assert delivery/payment completion without evidence.

The PO snapshot's meaning, approval process, document types, milestone vocabulary, evidence standards and dispute route remain open for product-owner review.

## 5. Candidate records and data touched

Candidate domain records include:
- event proposal and versions;
- linked supplier organisation and published product references;
- event review assignment, decision and rationale;
- event publication and permitted audience settings;
- registration/access request and attendee list;
- host, moderator and session references;
- managed provider room/session identifiers and validated event status;
- attendance and moderation actions/reports;
- recording notice/consent and replay references if separately approved;
- linked RFQ and selected quotation-version references;
- PO snapshot and approval/acknowledgement references;
- trade document metadata, file versions and access history;
- milestone/status update, submitting actor and supporting evidence reference;
- support case, escalation, correction/dispute and closure record;
- audit events for proposal, approval, publication, access, moderation, recording and trade-record actions.

This is a business-domain inventory, not a database schema or technical provider contract.

## 6. Permission, privacy and trust controls

- Only eligible suppliers can propose events linked to their own permitted products.
- Only authorised staff can approve proposals and perform moderation within assigned scope.
- Public event information is separated from private room links, attendee lists, questions, moderation reports and trade records.
- Access to live sessions follows the approved audience and participant policy; invitation links are not public by default.
- Moderators receive only the powers needed for event conduct and escalation; they do not gain general supplier verification or commercial approval authority.
- Recording remains off unless explicitly approved under the required privacy/legal process; consent, notice and retention controls must be evidenced before enabling it.
- Provider callbacks, webhooks, links and session status are untrusted until validated under the technical security design.
- Supplier/buyer RFQs, quotes and trade records remain organisation/party-scoped under J-01/J-03 access rules.
- A selected quote and PO snapshot preserve references and versions; neither implies custody, payment guarantee, legal contract formation or fulfilment certification.
- Manual milestone updates are not presented as verified external facts without supporting evidence and an approved verification method.
- Staff access to trade records is purpose-limited and auditable; auditor remains read-only.
- Privacy, retention, deletion, legal hold, cross-border processing and data residency require specialist review.

## 7. Exceptions and alternate paths

| Situation | Required business outcome to resolve |
|---|---|
| Proposal incomplete | Return permitted missing fields to supplier; do not publish or create a live session. |
| Proposal declined or withdrawn | Preserve the decision/history and apply approved supplier-facing reason and resubmission policy. |
| Linked product unpublished or supplier suspended | Apply J-02/D-043 eligibility effects; prevent new event activity where required and handle already scheduled events under an approved notice/cancellation policy. |
| Event rescheduled or cancelled | Record actor/reason and notify the permitted audience; define refund/fee handling only if a paid event is later approved. |
| Host unavailable | Define authorised replacement host or cancellation; do not bypass supplier or staff access controls. |
| Provider outage or session interruption | Communicate status, apply approved fallback/restart/reschedule process and retain event record. |
| Attendee cannot join | Provide support within scope without exposing private links or other attendee information. |
| Participant misconduct/report | Moderator applies approved intervention/escalation; record action and preserve relevant evidence under policy. |
| Recording not consented to | Follow approved no-recording/alternate participation rule; never silently record. |
| Recording fails or replay unavailable | Communicate accurately; do not claim a replay exists or was retained if it was not. |
| Consent withdrawn or deletion requested | Apply specialist-approved policy, including legal hold where applicable; do not delete ad hoc or retain indefinitely by default. |
| Buyer starts RFQ during session | Route to J-03; event attendance does not create or submit an RFQ automatically. |
| Selected quote is amended or superseded | PO snapshot must reference the exact quote version approved by the parties; define correction process. |
| Document upload fails or wrong file is supplied | Preserve clear status and version history; restrict file access and apply approved security controls. |
| Milestone disputed | Record disagreement and supporting evidence; do not silently overwrite a party's report or mark it independently verified without basis. |
| Support case unresolved | Escalate or close with an explicit unresolved outcome and authorised owner. |

## 8. Evidence and future acceptance expectations

A future J-04 acceptance package should demonstrate, using synthetic records in an approved non-production environment:
- only eligible supplier representatives can propose events for their own eligible products;
- event proposals require authorised staff approval before publication;
- event audience and join access are enforced; private links and attendee data are not public;
- moderator actions are restricted to authorised scope and are auditable;
- provider session state and callbacks are validated under the approved technical design;
- recording remains disabled unless explicit approvals and consent/notice controls are evidenced;
- any enabled recording/replay is access-controlled and follows approved retention/deletion rules;
- event-to-RFQ linkage does not bypass J-03 buyer membership, supplier invitation or quote privacy controls;
- selected quote/PO snapshot references preserve the exact source version;
- trade documents and milestones are party-scoped and versioned;
- manually entered milestones are not represented as independently verified without evidence;
- staff support and auditor access respect their separate role boundaries.

These are proposed evidence categories, not executed tests or a declaration that J-04 is complete.

## 9. Open product-owner and specialist questions

### Event scope and access
1. Which event types qualify for the pilot, and who may propose them?
2. Are events public, registered-user-only, invitation-only or configurable per event?
3. What event fields, capacity limits, scheduling rules, languages and time zones are required?
4. Can buyers ask questions before, during or after the event, and who can see them?

### Moderation and operations
5. Who approves event proposals and who moderates live sessions?
6. Can one person hold both roles, and what conflict controls are required?
7. What moderation coverage, escalation owner and response expectations are required?
8. What conduct rules, reporting routes, intervention powers and appeal process apply?
9. What are the reschedule, cancellation, host replacement and provider-outage procedures?

### Video provider and recording
10. What security, availability, privacy, residency, accessibility and commercial criteria will be used to evaluate managed video providers?
11. Is recording/replay excluded from MVP, or is there a justified pilot use case?
12. If considered, what lawful basis, notices, consent, withdrawal, access, retention, deletion, legal-hold and cross-border rules apply? Obtain qualified specialist review.
13. Which participant data is shared with the provider, and what contractual safeguards are required?

### Trade coordination
14. What exactly is a PO snapshot, who creates/approves/acknowledges it and what legal/commercial status does it represent?
15. Which trade documents are supported, who can upload/access them and how are versions/corrections handled?
16. Which milestone types are in scope and who may report or verify them?
17. What evidence is required before a milestone can be labelled verified?
18. How are disputes, corrections, delays and unresolved support cases represented?

### Technical and assurance design
19. What callback/webhook, session access, logging and provider failure controls are required?
20. What file-security, storage, backup, evidence and retention controls apply?
21. What synthetic fixtures, approved non-production environment and acceptance evidence location will be used?
22. Which providers and architecture options satisfy the approved requirements? Keep selection open pending evaluation.

## 10. Acceptance boundary

J-04 remains a detailed working draft until the product owner resolves event eligibility, audience/access, moderation ownership, provider evaluation criteria, recording position and trade-coordination record semantics. Privacy/legal, security, provider due diligence, technical architecture and operational procedures must then be completed by their accountable owners.

Approval of this walkthrough would establish a business-process baseline only. It would not select a video provider, enable recording, establish a legal consent standard, approve a PO legal form, certify milestones, approve a budget, authorise implementation or mark J-04 complete.
