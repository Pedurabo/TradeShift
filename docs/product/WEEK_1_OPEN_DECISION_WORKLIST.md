# Week 1 â€” Open decision worklist and dependency order

**Status:** Proposed decision-preparation register; not an approval record.  
**Prepared:** 13 December 2026.  
**Applies to:** J-01 through J-06 and cross-journey foundations.  
**Source baseline:** `docs/DECISIONS.md` D-001â€“D-053, `WEEK_1_REVIEW_PACKAGE.md`, and the six journey walkthroughs/specifications.

## 1. How to use this register

This worklist turns the open questions in the six journey drafts into reviewable decision items. IDs prefixed `W1-OD` are tracking identifiers only; they are not approved Decision Register IDs and do not amend D-001â€“D-047.

**Proposed owner roles** are recommendations for assigning accountability, not claims that a person has been appointed. The product owner remains the decision authority for product direction. Legal, privacy, security, finance/tax and operational specialists advise within their competence; they do not silently make product decisions.

For each item, record: decision, decision owner, consulted specialists, evidence considered, rationale, affected journeys, risks/cost/schedule impact, dependencies, effective date and follow-up. If deferred, record the blocked work and a review date. Do not turn a draft option or recommendation into a locked decision without explicit approval.

### Priority meanings

- **P0 â€” foundational:** blocks safe journey baselining, permission design, or meaningful acceptance-test execution.
- **P1 â€” journey policy:** blocks a particular workflow or reliable pilot operating model.
- **P2 â€” before pilot commitment:** must be resolved before customer-facing commitments, real data processing or controlled pilot entry.

## 2. Decision worklist

**Live review status:** W1-OD-001–003 are approved as D-048–D-050; W1-OD-004 is partially decided as D-051/D-052 (market and category priorities for validation only; no category opened); W1-OD-005–023 are approved as D-053–D-071; W1-OD-024–027 are approved as D-072–D-075. All decisions retain their specialist, operational, research, architecture and test prerequisites. See [Week 1 decision and gate reconciliation](WEEK_1_DECISION_AND_GATE_RECONCILIATION.md). Week 1/Month 1 remain in progress; G1 is not passed.

| ID | Priority | Decision required | Proposed accountable role | Consulted roles | Main dependency / blocked work |
|---|---|---|---|---|---|
| W1-OD-001 | P0 | Confirm the accountable owners for product decisions, operational policy, security, privacy, legal review and budget/capacity; define who can accept each journey. | Product owner | Delivery lead; relevant specialists | Approved — D-048. Decision-accountability policy recorded; named role assignments, availability, delegation limits and journey acceptance owners remain to be confirmed. |
| W1-OD-002 | P0 | Approve the organisation/role responsibility matrix across buyer, supplier and staff contexts, including who may request, approve, review, moderate, support, administer and audit. | Product owner | Security architect; operations lead; privacy/legal advisers | Approved — D-049. Ten-role responsibility policy recorded; detailed permission/approver matrix, specialist review and synthetic authorization tests remain. |
| W1-OD-003 | P0 | Define the minimum object ownership and isolation rules for organisations, RFQs, quotes, messages, supplier evidence, live events, service requests, projects, deliverables and support cases. | Product owner | Security architect; domain leads | Approved — D-050. Ownership/tenant-isolation policy recorded; domain-specific ownership/access matrix, security architecture and negative tests remain. |
| W1-OD-004 | P0 | Validate the D-052 priority categories, complete category-specific evidence and operational-capacity assessment, and obtain specialist review/refinement of enhanced-review and prohibited-category boundaries before any category is opened. | Product owner | Trade operations; qualified legal/compliance adviser; buyer/supplier research lead; onboarding and moderation leads | Partially decided — D-051/D-052. Uganda destination and category priorities/boundaries recorded for validation only; demand/supply research, category evidence/capacity, specialist review and separate category-opening decision remain. |
| W1-OD-005 | P0 | Approve the supplier onboarding evidence framework: required evidence by category, acceptable alternatives, validity/review dates, missing-evidence outcomes and review escalation. | Product owner | Onboarding lead; legal/compliance adviser; privacy adviser | Approved — D-053. Supplier evidence framework only; category matrices, legal/trade/privacy review, procedures, access/audit controls and tests remain. |
| W1-OD-006 | P0 | Define supplier review outcomes and their exact public meaning, including pending, approved/verified-with-scope, rejected, suspended, expired and appeal/re-review states. | Product owner | Onboarding lead; moderator; legal/compliance adviser | Approved — D-054. Review outcomes/public-meaning policy only; validity/appeal rules, disclosure criteria, specialist review, capacity and transition tests remain. |
| W1-OD-007 | P0 | Approve listing/product moderation rules: publication criteria, prohibited content, edit requests, unpublish/restore authority, reasons and appeal route. | Product owner | Approved — D-055. Human pre-publication moderation policy only; category evidence, legal/privacy review, operational capacity, notices, procedures, audit/access controls and tests remain. | Approved as D-055 on 14 Dec 2026: mandatory pre-publication human review for every initial-pilot listing; separate supplier/listing decisions; versioned moderation; D-052 boundaries; appeals and controlled restoration. Legal/trade and privacy review, category evidence matrices, operational capacity, notices, state-transition procedures, audit/access controls and synthetic tests remain prerequisites. [Approved W1-OD-007 policy](WEEK_1_W1_OD_007_LISTING_MODERATION_POLICY_REVIEW.md).
| W1-OD-008 | P0 | Define staff role assignment, approval, periodic review, expiry/revocation, conflict-of-interest and separation-of-duties rules. | Product owner | Operations lead; security adviser; HR/employment adviser where applicable | Approved — D-056. Staff role lifecycle policy only; named appointments, role/permission and approver matrices, HR/privacy/security review, procedures and tests remain. |
| W1-OD-009 | P0 | Define staff access to sensitive evidence, messages, quotations and trade documents: purpose, case linkage, approvals, logging and access removal. | Product owner | Security architect; privacy adviser; operations lead | Approved — D-057. Sensitive-content access policy only; data classification, field/attachment matrix, legal/privacy/security review, monitoring ownership and negative tests remain. |
| W1-OD-010 | P0 | Approve the audit event catalogue and accountability expectations for membership, supplier review, moderation, RFQ/quote decisions, service approvals, privileged changes and restricted-data access. | Product owner | Security architect; auditor/control adviser; operations lead | Approved — D-058. Audit policy only; event schema, integrity/access design, retention/legal review, ownership, procedures and synthetic tests remain. |
| W1-OD-011 | P1 | Decide RFQ visibility model: invitation-only, controlled discovery pool or another explicitly bounded model; define supplier eligibility and confidentiality. | Product owner | Buyer/supplier research lead; trade operations; privacy/legal adviser | Approved — D-059. Invitation-only RFQ policy; supplier research/eligibility, disclosure matrix, threat/privacy review, operating procedures and negative tests remain. |
| W1-OD-012 | P1 | Approve RFQ required fields, attachments, validity, edit/withdrawal, invitation lifecycle, supplier response and late/withdrawn quote rules. | Product owner | Buyer/supplier research lead; trade operations; privacy/security adviser | Approved — D-060. RFQ fields/version/lifecycle policy; category field matrix, usability, file handling, disclosure, security/privacy/legal review and lifecycle tests remain. |
| W1-OD-013 | P1 | Decide quotation revision, clarification visibility, currency/unit handling, comparison method, scoring/ranking and no-award/split-award outcomes. | Product owner | Trade operations; finance adviser; buyer research lead | Approved — D-061. Quote version/clarification/comparison policy; buyer/supplier research, finance/legal/privacy/security review, disclosure matrix and tests remain. |
| W1-OD-014 | P1 | Define Tradeshift Live event types, proposal/approval authority, audience eligibility, moderation ownership, attendee conduct and incident handling. | Product owner | Live operations lead; security/privacy/legal advisers | Approved — D-062. Live event governance policy; event playbook, audience rules, moderation capacity, privacy/security review and lifecycle tests remain. |
| W1-OD-015 | P1 | Decide recording/replay policy, including default-off position, consent capture, permitted access, retention and deletion. | Product owner | Privacy/legal adviser; security adviser; Live operations | Approved — D-063. Recording/replay default-off policy; consent UX, data-flow, storage/access, retention/deletion, privacy/legal/security review and access tests remain; recording is not authorised. |
| W1-OD-016 | P1 | Define what a PO snapshot represents, who may create/confirm it, how it relates to quotations, and what milestone evidence is required. | Product owner | Trade operations; finance/legal adviser | Approved — D-064. PO snapshot/milestone policy; operational examples, buyer/supplier review, legal/finance wording, evidence matrix, authority rules and tests remain. |
| W1-OD-017 | P1 | Approve the initial Business Hub managed-service catalogue, explicit exclusions, requester eligibility and service-capacity acceptance process. | Product owner | Business Hub/service delivery lead; finance adviser; customer research | Approved — D-065. Curated in-house service catalogue policy; actual catalogue, customer discovery, capacity, costing, ownership and legal/commercial review remain. |
| W1-OD-018 | P1 | Approve quotation authority and fields for separately purchased services: price/currency/tax presentation, validity, revisions, acceptance authority, prerequisites and cancellation. | Product owner | Finance/tax adviser; legal adviser; service delivery lead | Approved — D-066. Service quotation/commercial authority policy; cost model, finance/tax and legal review, delegation matrix and usability review remain. |
| W1-OD-019 | P1 | Define service project initiation, scope-change approval, deliverable review/acceptance, disputes, pause/cancel and closure rules. | Product owner | Service delivery lead; customer-success lead; legal adviser | Approved — D-067. Scope-change/deliverable acceptance policy; service procedures, approver matrix, legal review, sample lifecycle, audit mapping and tests remain. |
| W1-OD-020 | P1 | Define staff queues, assignment/reassignment, case priorities, escalation ownership and support/moderation coverage. | Operations lead (proposed) | Product owner; onboarding/moderation/support leads | Approved — D-068. Queue/assignment/escalation policy; case taxonomy, staffing/rota, queue owners, escalation map, specialist review, audit mapping and dry-run evidence remain. |
| W1-OD-021 | P1 | Define notification events, recipient eligibility, content minimisation, organisation-context checks, delivery failures and retry behaviour. | Product owner | Security/privacy adviser; operations lead | Approved — D-069. Notification/retry policy; event-recipient matrix, privacy/threat review, membership/revocation and retry/deduplication tests, preference/security review remain. |
| W1-OD-022 | P1 | Define data classes, evidence/file categories, permitted collection, access, retention, deletion, legal hold and cross-border handling. | Product owner | Privacy/legal adviser; security architect; operations lead | Approved — D-070. Data lifecycle policy; data inventory, data-flow/transfer map, privacy impact review, retention advice, security architecture and backup/deletion analysis remain. |
| W1-OD-023 | P1 | Define incident, privacy complaint, supplier/customer dispute, urgent escalation and evidence-preservation ownership. | Operations lead (proposed) | Product owner; security/privacy/legal advisers | Approved — D-071. Incident/complaint/dispute policy; taxonomy, severity/escalation matrix, coverage, evidence-preservation procedures, specialist review, exercises and audit mapping remain. |
| W1-OD-024 | P2 | Approve pilot customer/supplier selection criteria, participation expectations, feedback process and expressions-of-interest evidence. | Product owner | Research/market lead; trade operations | Approved — D-072. Cohort selection framework only; interviews, demand/pipeline, eligibility/risk assessment, expressions of interest, sample workflows, consent/feedback plan and success hypotheses remain. No cohort/category selected. |
| W1-OD-025 | P2 | Re-cost the six-month scope, USD 5,500 initial planning baseline, staffing/capacity, professional fees, provider costs and contingency. | Product owner / budget owner | Finance adviser; delivery lead; technical evaluators | Approved — D-073. Re-cost/capacity framework only; itemised three-scenario model, source-backed quotes/estimates, cash flow, FX/contingency and role/skill capacity evidence remain. No budget/spend approved. |
| W1-OD-026 | P2 | Approve provider evaluation criteria and due diligence for identity, video, storage, notifications, payments, FX and hosting; compare options without selecting/provisioning prematurely. | Product owner | Technical lead; security/privacy/legal/finance advisers | Approved — D-074. Provider evaluation framework only; candidate sets, mandatory gate evidence, scorecards, TCO/exit assessment and specialist reviews remain. No provider selected/provisioned. |
| W1-OD-027 | P2 | Resolve company legal form, ownership, brand/trademark permissions, customer/supplier terms, tax and cross-border trade obligations. | Product owner | Qualified Ugandan lawyer/company secretary; tax and trade specialists | Approved — D-075. Legal-readiness/release framework only; qualified legal/company-secretarial, brand, commercial, privacy/security, tax/trade advice, risk register and scoped sign-offs remain. No incorporation, brand permission or launch approved. |

## 3. P0 decision briefs

Detailed option framing and proposed defaults for W1-OD-001 through W1-OD-010 are in [WEEK_1_P0_DECISION_BRIEFS.md](WEEK_1_P0_DECISION_BRIEFS.md). Recommendations are not approved decisions; record the actual outcome in `docs/DECISIONS.md` only after explicit review.

## 4. P1 journey and operating-policy briefs

Detailed proposed defaults and alternatives for W1-OD-011 through W1-OD-023 are in [WEEK_1_P1_DECISION_BRIEFS.md](WEEK_1_P1_DECISION_BRIEFS.md). These are review recommendations only; formal decisions must be recorded separately.

## 5. P2 pilot and readiness briefs

Evidence-planning briefs for W1-OD-024 through W1-OD-027 are in [WEEK_1_P2_DECISION_BRIEFS.md](WEEK_1_P2_DECISION_BRIEFS.md). They do not select pilot participants/categories, approve budget, select providers or make legal determinations.

## 6. Recommended review order

The sequence below is a dependency order, not a promise that every item will be decided in one meeting.

1. **Accountability first:** W1-OD-001. Confirm decision and specialist owners.
2. **Security and organisation boundaries:** W1-OD-002 through W1-OD-003, then W1-OD-008 through W1-OD-010. These establish who can act, on which organisation/object, for what purpose, and what evidence remains.
3. **Pilot product boundary:** W1-OD-004, then W1-OD-005 through W1-OD-007. Category choice informs supplier evidence and moderation policy.
4. **Commercial journeys:** W1-OD-011 through W1-OD-019. Resolve RFQ/quote integrity, live event boundaries and managed-service commercial authority.
5. **Operational controls:** W1-OD-020 through W1-OD-023. Resolve queues, notifications, data lifecycle and escalation.
6. **G1 readiness:** W1-OD-024 through W1-OD-027. Validate pilot demand, affordability, providers and legal readiness.

## 7. What can proceed while decisions remain open

- Continue requirements clarification, journey walkthrough corrections and threat/data-flow discovery.
- Design candidate permission matrices and domain contracts as alternatives clearly labelled **proposed**, with no implementation until reviewed.
- Prepare synthetic fixtures and acceptance-test execution plans; keep policy-dependent scenarios blocked.
- Conduct buyer/supplier discovery and provider research without making commitments or provisioning paid services.
- Draft budget scenarios and staffing/capacity estimates with assumptions visible.
- Improve repository CI and documentation validation within the existing approved engineering workflow.

## 8. What must remain blocked

- Do not expose supplier evidence, customer commercial records or staff case data to broader audiences before access policy and controls are approved.
- Do not issue real RFQs, quotations, service offers, supplier verification claims or customer commitments based only on draft walkthroughs.
- Do not enable recording, paid integrations, payment collection, provider accounts or production services without separate approval.
- Do not execute acceptance scenarios with real customer/supplier data or treat unresolved policy-dependent cases as pass.
- Do not choose a backend, database, browser framework, identity provider, video provider or hosting provider by assumption.

## 9. Decision record and status template

Use one row per item and retain prior decisions rather than overwriting history:

| Field | Required entry |
|---|---|
| Worklist ID / Decision Register ID | W1-OD identifier; add D-ID only after formal approval |
| Status | Open / In review / Decided / Deferred / Rejected |
| Decision | Exact approved outcome or explicit deferral |
| Decision owner | Named accountable person confirmed by the project |
| Contributors | Specialist roles/persons consulted |
| Evidence and rationale | Research, interview, legal/security/financial evidence |
| Impact | Journeys, scope, privacy, security, cost and schedule |
| Dependencies | Prior decisions and blocked work |
| Approval date | Actual date, never inferred |
| Follow-up | Owner, action and review date |

## 10. Week 1 exit evidence

The worklist is useful only when decisions and follow-ups are recorded. Week 1 exit should include:
- an explicit decision owner for every P0 item;
- accepted/amended/deferred outcomes with rationale for the decisions actually reviewed;
- a prioritised backlog linked to the six journeys and cross-cutting invariants;
- named operational and specialist follow-up owners;
- updated risks and dependencies;
- acceptance-test cases mapped to decisions, with blocked cases clearly identified;
- product-owner review outcome and evidence links.

**No completion claim:** creating this worklist does not mean any listed decision has been made, any owner has been appointed, any acceptance test has passed, Week 1 is complete or G1 has passed.



### W1-OD-014 status update — 14 December 2026

**Approved as D-062 by the product owner.** Initial controlled-pilot Tradeshift Live events require a supplier proposal linked to an eligible supplier profile and approved listing; designated event-owner approval of scope, schedule and audience; separation of supplier presenter and Tradeshift moderator; invited/eligible attendance; defined conduct, reporting, removal and escalation procedures; and clear non-endorsement wording. Recording/replay remain off by default under separate W1-OD-015 review. Event operating procedures, audience eligibility, moderation capacity, privacy/security review and synthetic lifecycle tests remain prerequisites. No provider, staffing appointment, service commitment, recording, implementation or deployment is authorised.


### W1-OD-015 status update — 14 December 2026

**Approved as D-063 by the product owner.** Recording/replay remain disabled by default for the initial controlled pilot. No recording starts without prior qualified privacy/legal approval and affirmative consent from all participants whose consent is required. Provide clear purpose/scope/audience notice, visible recording state, refusal/withdrawal path and a usable unrecorded event. If separately approved, replay access is limited to authorised participants and purpose; no automatic publication, public replay links or unrestricted downloads. Storage, access, retention/deletion, participant rights and cross-border processing require review before enablement. Consent UX, data-flow, security, retention/deletion design and access tests remain outstanding. No provider, lawful basis, retention period, implementation or deployment is authorised.


### W1-OD-016 status update — 14 December 2026

**Approved as D-064 by the product owner.** A PO snapshot is a dated record submitted or confirmed by an authorised buyer/supplier representative and linked to the exact RFQ and quotation versions. Capture submitter, organisation/authority context, timestamp, sources and changes; preserve prior snapshots and attributable history. Distinguish buyer-issued, supplier-acknowledged, amended, disputed and cancelled. Milestones are reported, evidence submitted, reviewed, disputed or not confirmed, with reporting party and supporting evidence. No external-verification label without a defined evidence source and authorised review. A PO snapshot does not prove payment, escrow, shipment, customs clearance, legal contract formation or fulfilment. Trade-operations examples, buyer/supplier review, legal/finance wording review, milestone evidence matrix, authority rules and synthetic tests remain prerequisites. No technical schema, ERP/provider, implementation, paid provisioning or deployment is authorised.


### W1-OD-017 status update — 14 December 2026

**Approved as D-065 by the product owner.** The initial controlled pilot uses a short, curated catalogue limited to services the in-house team can evidence it can deliver. Each entry defines customer outcome, scope, exclusions, customer inputs, deliverable examples, dependencies and an accountable internal capacity owner. Confirm capability, availability and feasible delivery plan before accepting any request; catalogue publication or enquiry alone is not a commitment. Requests outside scope/capacity are clarified, declined or deferred. No external marketplace is implied. Software subscriptions remain separate from service purchases. Do not promise dates, service levels or outcomes before confirming scope, resources and dependencies. A specific service catalogue, capacity assessment, customer research, costing, operational ownership and legal/commercial review remain prerequisites. No service, price, staffing appointment, provider, customer engagement, implementation, paid provisioning or deployment is authorised by this policy decision.


### W1-OD-018 status update — 14 December 2026

**Approved as D-066 by the product owner.** Separately purchased services require written, versioned quotations covering scope, deliverables, acceptance criteria, assumptions, exclusions, customer responsibilities, price/currency, tax treatment subject to finance/tax review, validity, schedule assumptions and cancellation/change terms subject to legal review. Acceptance is restricted to a customer user with an explicitly approved commercial-approver role. The USD 200/year software-subscription planning minimum is not a service-price floor. No payment collection or payment-provider support is enabled or implied; automated service pricing is not adopted before validated costing. Cost model, finance/tax review, legal review, delegation-of-authority matrix and customer usability review remain prerequisites. No service, price, tax treatment, payment provider, customer commitment or implementation is approved by this policy decision.


### W1-OD-019 status update — 14 December 2026

**Approved as D-067 by the product owner.** Material service scope, price, timing or deliverable changes require explicit versioned change requests preserving the original accepted scope and quotation. Obtain approval from the authorised customer commercial approver and the appropriate Tradeshift authority before changed work is agreed or commenced. Deliverables are versioned; only an authorised customer reviewer may accept or request changes. Preserve review, rework and dispute history. Deemed acceptance through silence is not adopted without qualified legal review and a further product-owner decision. Closure records delivered, accepted, outstanding, disputed and cancelled items; it does not prove payment or legal discharge. Service procedures, approver/delegation matrices, legal review, sample lifecycle, audit mapping and synthetic tests remain prerequisites. No legal effect, deadlines, thresholds, appointments, payment handling, implementation or deployment is authorised.


### W1-OD-020 status update — 14 December 2026

**Approved as D-068 by the product owner.** Adopt a hybrid operational queue model: shared intake where appropriate, routed into controlled specialist queues for supplier onboarding/review, listing moderation, customer/trade support, Business Hub service delivery and security/privacy escalation. Assign/reassign cases only to staff with the applicable approved role and case scope; record actor, reason, time, queue, owner and resulting access changes. Define priorities, escalation criteria and queue ownership before operational use. Unassigned and high-risk cases must be visible to designated queue owners. Do not promise response-time SLAs until staffing, operating hours, holiday coverage and escalation capacity are validated. Queue routing does not grant content access or authority and must preserve D-056/D-057 separation and least privilege. Case taxonomy, staffing/rota, queue ownership, escalation map, relevant specialist review, audit mapping and dry-run evidence remain prerequisites. No staff appointment, staffing level, operating hour, response deadline, SLA, provider, implementation, paid provisioning or deployment is authorised.


### W1-OD-021 status update — 14 December 2026

**Approved as D-069 by the product owner.** Adopt authenticated in-app notifications with complementary minimal email notifications. Maintain a versioned event-to-recipient matrix. Revalidate organisation membership, role, object-level access, active organisation context and notification eligibility at send time. Generic email/push content must not expose private quotations, supplier evidence, messages, RFQs or support-case details; sensitive details belong in authenticated in-app views. Push notifications are deferred pending preference, device-security and privacy review. Use unique event identifiers, idempotent processing and deduplication so retries cannot create duplicate business actions or contradictory notices. Record delivery attempts, outcomes and failures; delivery is not proof of reading, acceptance or action. Define bounded retry, terminal-failure handling and reconciliation before implementation. Event/recipient matrix, privacy/threat review, membership/revocation tests, failure/retry/deduplication tests, preference/security review and audit mapping remain prerequisites. No provider, delivery guarantee, retention period, implementation, paid provisioning or deployment is authorised.


### W1-OD-022 status update — 14 December 2026

**Approved as D-070 by the product owner.** Adopt a classification-first lifecycle framework with workflow-specific retention schedules. Maintain an inventory of information collected, generated, received, stored and shared. Establish five initial classes: public, organisation-confidential, commercially sensitive, personal data and restricted evidence data. Collect/process only the minimum information necessary for a declared approved workflow; record purpose, accountable owner, permitted roles, organisation/participant scope, processing/transfer constraints, retention trigger, archival/deletion rule, backup treatment and authorised legal-hold exception. Apply least privilege and tenant/participant boundaries. Set no fixed retention periods before qualified legal/privacy review. Treat deletion, archival, backup expiry/restoration and legal holds as related but distinct controls. Require explicit privacy, legal and security assessment and approval before cross-border processing/transfer. Reassess when purpose, data type, jurisdiction, provider or requirements change. Data inventory, data-flow/transfer map, privacy impact review, qualified retention advice, security architecture, provider due diligence and backup/deletion lifecycle analysis remain prerequisites. No lawful basis, statutory retention period, compliance determination, data residency, transfer approval, provider or implementation is authorised.


### W1-OD-023 status update — 14 December 2026

**Approved as D-071 by the product owner.** Adopt central incident and complaint intake with distinct specialist handling and escalation paths. Maintain separate categories for security incidents, privacy complaints/personal-data concerns, buyer/supplier disputes, onboarding/listing moderation appeals, service-delivery complaints and platform availability/operational incidents. Provide a consistent reporting route, case reference and initial triage; route only to authorised specialist functions. Define severity using impact, urgency, affected organisations, data sensitivity, ongoing exposure and business disruption. Every case needs an accountable owner, status, next action and escalation path; high-severity and unassigned cases must be visible to designated operational leadership. Preserve relevant evidence and attributable audit history under restricted access and safeguards against ordinary alteration/deletion. Security investigation does not itself grant unrestricted access to personal or commercial records; apply D-056/D-057/D-058. Preserve disputing parties' submissions/evidence separately; staff must not silently alter commercial records or determine legal liability. Escalate to product leadership, security/privacy specialists and qualified legal advisers as appropriate. Do not promise public response/resolution times or regulatory notification periods before qualified legal advice and operational capacity are established. Taxonomy, severity/escalation matrix, accountable roles/coverage, evidence-preservation procedures, specialist review, synthetic exercises and audit mapping remain prerequisites. No staff appointment, operating hours, SLA, statutory deadline, legal duty, compliance determination, tooling/provider, implementation, paid provisioning or deployment is authorised.


### W1-OD-024 — Approved as D-072 (14 December 2026)

Adopt a small, deliberately varied controlled-pilot cohort selected through documented evidence and predefined success hypotheses. Assess buyers on genuine category-aligned sourcing need, participation authority, willingness to test RFQ/quotation workflows and provide structured feedback. Assess suppliers on category fit, onboarding-evidence readiness, ability to respond to realistic RFQs and provide structured quotations, and willingness to participate in moderated demonstrations where relevant. Prefer a small number of related categories; expand only after an evidence checkpoint. Record expressions of interest separately from binding commercial commitments. Participation does not imply supplier verification, endorsement or guaranteed trading outcomes. Define consent, withdrawal, research-note and confidential-business-information handling. Set measurable hypotheses before recruitment for buyer demand, supplier availability/readiness, RFQ/quotation completion, usability/feedback, operational workload, security and support. Do not select categories or a participant cohort until W1-OD-004 category-risk requirements and initial buyer/supplier discovery evidence are documented. Required evidence: interviews, category demand and supplier pipeline, eligibility/risk assessment, expressions of interest, sample RFQ/quotation scenarios, research consent/feedback plan and success hypotheses. This approves the framework only; no category, participant, supplier onboarding, commercial commitment or pilot launch is approved. No implementation, paid provisioning or production deployment authorised.


### W1-OD-025 status update — 14 December 2026

**Approved as D-073 by the product owner.** Complete a full six-month bottom-up re-cost with three scenarios: minimum controlled pilot, base roadmap and higher-cost/expanded scope. Separate one-time, recurring, usage-variable/per-event, taxes/fees, contingency and FX sensitivity. Map costs to deliverables, months, dependencies, accountable roles, quantities, rates, source/confidence and cash timing. Include legal, privacy/security, identity, infrastructure, managed video/moderation, supplier evidence, QA/devices, support, research and conditional payment/FX costs. Distinguish quotes, estimates and unknowns. Separate cash costs from unpaid founder/team time, shadow labour and salaries; model actual role/skill availability and critical-path capacity. Present options to retain the baseline with validated scope, increase budget, phase scope or secure resources. Scope changes require separate approval and preserve tenant isolation, verification, RFQ/quotation integrity, security and restore controls. Assessment only: no expenditure, budget increase, hiring, contracts, provider selection, paid provisioning, customer commitments or deployment authorised. Week 1/Month 1 remain in progress; G1 has not passed.


### W1-OD-026 status update — 14 December 2026

**Approved as D-074 by the product owner.** Use category-specific mandatory pass/fail gates and evidence-weighted scorecards for identity, hosting, database, storage/backup, managed video/moderation, notifications/email and conditional payments/FX. Mandatory security, privacy, data-location/transfer, legal/contractual, data ownership/access, incident-support, portability/exit and operational requirements cannot be offset by weighted scores. Assess fit, integration, interoperability, reliability, support, maintainability, lock-in, TCO and usage/overage pricing. Compare at least two credible candidates per category where feasible; document exceptions, sources, dates, confidence, vendor claims, unknowns and conflicts. Use synthetic/non-personal data absent separate privacy/security approval. Preserve provider-neutral architecture where proportionate. Require legal/privacy/security/finance/architecture review before selection. Framework only: no provider selection, account, terms acceptance, data submission, contract, expenditure, paid subscription, provisioning, production integration or deployment authorised. Required outputs: category requirements, candidate rationale, mandatory gates, scorecards, due diligence, exit assessment, cost estimates, risks and specialist review. Week 1/Month 1 remain in progress; G1 has not passed.


### W1-OD-027 status update — 14 December 2026

**Approved as D-075 by the product owner.** Apply a legal-readiness and external-commitment control framework. Require qualified Ugandan legal/company-secretarial advice on legal form, ownership, beneficial ownership, governance eligibility, registration and statutory obligations; do not treat the proposed three directors/one secretary as actual appointments or incorporation. Obtain written global Tradeshift brand-owner guidance and required permission before official-entity/affiliate/branch representations. Review customer/supplier/service terms, liability, disclaimers, supplier-review language, quotation/PO semantics, disputes/cancellation and IP. Obtain privacy/security advice on processing, cross-border transfers, recording/consent, retention/deletion, incidents and provider arrangements. Obtain tax advice and category/corridor-specific import/export, restricted-goods, sanctions and export-control review. Maintain a jurisdiction-specific legal-risk register with adviser, evidence, owner, action and deadline; unresolved questions are not compliance conclusions. Require written professional advice and scoped legal-readiness sign-off before relevant external activity. Framework only: no incorporation, appointments, brand permission, final terms, compliance determination, expenditure, public launch, pilot operation or external commercial commitments authorised. Required evidence: professional advice, actual entity records if completed, brand permission, reviewed terms, privacy/security review, tax/trade advice, risk register and sign-off. Week 1/Month 1 remain in progress; G1 has not passed.
