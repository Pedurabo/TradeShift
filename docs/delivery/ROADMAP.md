# Tradeshift — Six-Month Delivery Roadmap and Weekly Plan

**Planning window:** 14 December 2026 – 13 June 2027  
**Pilot-readiness target:** 13 June 2027  
**Status:** Approved planning direction; weekly dates are planning windows, not completion claims.

## 1. Product and delivery guardrails

Deliver one unified platform for SMEs and enterprise customers, with four connected divisions: Business Hub, Global Trade, Tradeshift Live and Trade Services. Public, buyer, supplier, staff and administrator experiences share one identity, organisation and security foundation.

- Android and browser experiences are both required within the six-month scope; neither may be deferred.
- Android direction: Android Studio, Kotlin and Jetpack Compose. PowerShell is the preferred local scripting shell.
- Keep one modular-monolith product and repository. Backend framework, browser framework, database/data-access layer, hosting and identity provider remain open for Month 1 evaluation.
- Tradeshift's own team initially delivers professional services; an open third-party services marketplace is deferred.
- Support annual subscriptions and separately purchased services. USD 200/year is the minimum planning entry price, subject to Month 1 commercial validation.
- MVP exclusions: escrow, wallets/custody, payment guarantees, lending, trade finance, automated customs clearance, carrier-grade logistics, proprietary video, unrestricted supplier onboarding, autonomous AI publishing/purchasing, open provider marketplace and multi-region microservices.
- No paid provisioning, production deployment or external commercial commitment without separate explicit approval.
- A task is complete only with evidence. A gate passes only when every exit criterion is demonstrated and accepted.

## 2. Current execution status — 14 December 2026

Week 1 is in progress; this is a delivery snapshot, not a change to the six-month sequence or a claim that Month 1 is complete.

**Completed and recorded product-policy decisions**
- W1-OD-001 through W1-OD-003: D-048–D-050 — decision accountability, ten-role responsibility boundaries, object ownership and tenant-isolation policy.
- W1-OD-004: D-051/D-052 — Uganda as the sole initial destination market; China as priority supplier-recruitment corridor; priority categories for validation and interim enhanced-review/prohibited-category boundaries. This is not category-opening approval.
- W1-OD-005 through W1-OD-010: D-053–D-058 — supplier evidence, supplier review/public meaning, human listing moderation, staff role lifecycle, sensitive-content access and audit-event governance.
- W1-OD-011 through W1-OD-023: D-059–D-071 — RFQ visibility/lifecycle, quotation integrity, Live event and recording policy, PO snapshots, managed services, service commercial authority/change control, staff queues, notifications, data lifecycle and incident/complaint escalation.
- W1-OD-024 through W1-OD-027: D-072–D-075 — pilot cohort selection framework, six-month re-cost/capacity framework, provider due-diligence framework and legal/company/brand/trade readiness framework.
- The decision records and associated review papers are documented on `main`; approvals establish policy/framework only and do not demonstrate implementation, operational capacity, specialist clearance or acceptance-test execution.

**Evidence and operational work still outstanding**
- W1-OD-004: buyer-demand and supplier-availability research; category-specific evidence matrices; operational-capacity assessment; qualified legal/trade/privacy review; explicit category-opening decision.
- W1-OD-005–010: category evidence procedures, permission/approver matrices, data/field/attachment access design, audit schema/ownership, specialist review and synthetic negative/transition tests.
- W1-OD-011–023: buyer/supplier usability and operational research; RFQ/quote disclosure and lifecycle matrices; Live event playbooks and moderation capacity; recording/consent/data-flow review; service catalogue/costing/capacity; delegation and queue ownership; notification event/recipient and retry tests; data inventory/transfer/retention advice; incident severity, coverage and exercise evidence.
- W1-OD-024–027: actual buyer/supplier discovery and expressions of interest; itemised budget/cash-flow and capacity model; candidate provider evidence, gate results and specialist reviews; qualified company/brand/commercial/privacy/tax/trade advice and scoped readiness sign-offs.
- Across all workstreams: named operational/specialist follow-up owners, prioritised implementation backlog, threat model/security architecture, detailed permission matrix, mapped acceptance-test cases and recorded execution results remain incomplete or unverified.

**Original five-batch workstream:** Batches 1–5 are complete. The Batch 4/5 repository-hygiene and release-engineering work is recorded in the Progress Tracker with PR and CI evidence. Batch 6 was a supplementary preservation/integration verification, not part of the original five-batch plan; it passed with 19/19 preservation hashes matching, `main` at `7dc5ffc747e2f6fc4c05b11e8a773ef434b5a09c`, and a clean working tree. Its 11/0 synthetic harness result is automation regression evidence, not product acceptance. The proposed Batch 7 is withdrawn and is not a roadmap workstream.

**Next planned work — finish Week 1 exit evidence, not a new batch:** confirm named operational/specialist owners and their availability/authority; complete the prioritised, journey-linked backlog and dependency map; assign the open risks and evidence follow-ups; map and execute the acceptance scenarios with controlled synthetic data and recorded reviewers/evidence; then conduct the explicit product-owner Week 1 exit review. The current local profile reports 165 acceptance scenarios as not executed, with execution evidence and reviewer fields blank. The evidence, owner, risk, provider and market/budget/legal registers still contain the gaps recorded in the Progress Tracker.

**Milestone status:** Week 1 and Month 1 are in progress. No monthly milestone or gate is complete. G1 is not passed; all six G1 exit criteria and product-owner acceptance remain required.
## 4. Month 1 — Validation, architecture and delivery control
**14 December 2026 – 13 January 2027**

### Week 1 — Governance, scope and journeys (14–20 December)
Tasks:
- Reconcile repository records after PR #1 merge and confirm CI integration on main.
- Review Vision Board, Product Requirements and this operative roadmap.
- Mark superseded architecture and engineering proposals clearly.
- Confirm responsibilities of all four divisions and map visitor, buyer, supplier, staff, admin and auditor journeys.
- Draft role/permission matrix, including multi-organisation membership and explicit organisation context.
- Confirm MVP inclusions, exclusions, assumptions, dependencies and acceptance language.

Deliverables: reconciled project baseline, MVP scope/exclusions, user journey catalogue, role/permission matrix v1 and prioritised Month 1 backlog.

Acceptance: no competing roadmap or stale governance statement is presented as current; principal user journeys and privileged roles are identified; Android and browser scope remains explicit.

### Week 2 — Security, data and domain architecture (21–27 December)
Tasks:
- Define identity references, organisation membership and organisation types.
- Define tenant ownership and access boundaries for every major business object.
- Separate customer roles from Tradeshift staff/admin privileges.
- Define RBAC/policy evaluation, organisation context and server-side enforcement.
- Classify public, internal, confidential and restricted data.
- Define access classes for supplier evidence, RFQs, quotations, messaging, trade documents and live events.
- Define audit-event requirements and sensitive state transitions.
- Threat-model tenant escape/IDOR, privilege escalation, account/session risks, uploads, abuse, provider callbacks and data exposure.
- Map bounded domains and allowed dependencies.

Deliverables: security/tenancy architecture, data classification register, initial threat model and risk backlog, domain boundary map and core domain invariants.

Acceptance: every private entity has an owner, permitted actors and access policy; staff privilege boundaries and evidence restrictions are explicit; critical threats have owners and mitigations.

### Week 3 — Technology/provider evaluation and market validation (28 December–3 January)
Tasks:
- Compare backend and browser framework options against Android, modular-monolith needs, skills, security, maintainability and delivery time.
- Compare database/persistence and migration approaches.
- Evaluate identity, hosting, object storage, notifications, managed video, payment collection/reference, FX and observability options.
- Assess availability, cross-border processing, security, Uganda suitability, pricing, contracts and exit options.
- Select 2–3 candidate pilot product categories using demand, regulatory risk, shipping complexity and supplier availability.
- Conduct buyer/supplier discovery; record evidence and expressions of interest.
- Validate the initial China supply-corridor hypothesis rather than treating it as guaranteed.

Deliverables: technology decision matrix, provider due-diligence matrix, pilot category rationale and buyer/supplier discovery records.

Acceptance: no framework/provider is treated as selected without a recorded decision; evidence is distinguished from estimates.

### Week 4 — Engineering, legal and commercial readiness (4–10 January)
Tasks:
- Finalise engineering standards, branch/PR policy and issue conventions.
- Verify repository-bootstrap CI on merged main; identify missing application CI without inventing commands.
- Define Android, browser, backend, shared-contract and database build/test requirements.
- Define environment separation, secret ownership, backup/restore, monitoring and incident-response requirements.
- Define API/domain contract approach after architecture decisions.
- Prepare legal review checklist covering brand rights, marketplace terms, privacy/cross-border data, restricted goods, sanctions/export, import requirements, payments and live-content rights.
- Re-cost the earlier USD 5,500 planning baseline against legal, security, video, hosting, acquisition, support and staffing.
- Prepare staffing/capacity, accountable owners, cashflow and delivery risks.

Deliverables: engineering standards/CI update, component build/test matrix, environment/operations requirements, legal/provider risk register, costed budget/staffing/cashflow and G1 evidence pack.

Acceptance: implementation commands and CI jobs are specified only where approved scaffolds/toolchains exist; budget and legal assumptions are explicit.

### Month 1 close — G1 review (11–13 January)
G1 requires:
- Signed-off MVP scope and explicit exclusions.
- Costed plan, accountable owners and capacity assumptions.
- Buyer/supplier discovery evidence and selected pilot categories.
- Legal/provider risk register with owners and mitigations.
- Approved architecture and security design.
- No unresolved critical issue making pilot operation unlawful or unsafe.

G1 remains not passed until every criterion is evidenced and product-owner approval is recorded. Incomplete work carries forward transparently; security/legal work is not compressed to preserve dates.

## 4. Month 2 — Secure platform and role-based workspaces
**14 January – 13 February 2027**
- **Week 5 (14–20 Jan):** establish approved repository/application scaffolds, Android project and browser foundation; backend foundation only after framework approval; verify reproducible local commands and add component CI incrementally.
- **Week 6 (21–27 Jan):** implement selected identity integration, registration/sign-in, organisation creation, invitations and membership lifecycle.
- **Week 7 (28 Jan–3 Feb):** implement organisation context, server-side RBAC, staff/admin separation, tenant-scoped access patterns and cross-tenant negative tests.
- **Week 8 (4–10 Feb):** implement audit and notification foundations, secure upload/file metadata, public site and buyer/supplier/staff/admin workspace skeletons; Business Hub profile, service request and project/task skeleton.
- **G2 review (11–13 Feb).**

G2 requires tenant-isolation tests for implemented entities, denied cross-organisation access, segregated/audited staff privileges, working Android/browser foundations, applicable CI lint/tests/builds and documented backup/environment separation.

## 5. Month 3 — Supplier verification, catalogue and discovery
**14 February – 13 March 2027**
- **Week 9 (14–20 Feb):** supplier application, organisation profile, declared supplier types and onboarding state.
- **Week 10 (21–27 Feb):** restricted evidence upload, reviewer queue, verification checks, scoped decisions, expiry/recheck and status history.
- **Week 11 (28 Feb–6 Mar):** category taxonomy, product drafts, structured specifications, media and moderation.
- **Week 12 (7–10 Mar):** public supplier/product pages, search, filters, saved suppliers/products, reporting and takedown.
- **G3 review (11–13 Mar).**

G3 requires a reviewed supplier listing journey, accurate scope/date verification language, private evidence protection, mobile-usable discovery and tested moderation/takedown.

## 6. Month 4 — Buyer sourcing, RFQs, quotations and messaging
**14 March – 13 April 2027**
- **Week 13 (14–20 Mar):** buyer onboarding, procurement profiles, supplier follows and shortlists.
- **Week 14 (21–27 Mar):** structured RFQs, private attachments, invitations, deadlines and access policies.
- **Week 15 (28 Mar–3 Apr):** supplier responses, immutable/versioned quotations, currency, MOQ, validity, lead time and comparison.
- **Week 16 (4–10 Apr):** clarification, buyer decisions, messaging, notifications, spam/reporting and Business Hub CRM vertical slice.
- **G4 review (11–13 Apr).**

G4 requires end-to-end RFQ-to-quote-to-decision, tenant/privacy tests for RFQs/quotes/messages/attachments, auditable quote versions and functioning abuse/support processes.

## 7. Month 5 — Tradeshift Live, trade coordination and Business Hub
**14 April – 13 May 2027**
- **Week 17 (14–20 Apr):** selected managed video adapter, event proposal/scheduling/approval and access controls.
- **Week 18 (21–27 Apr):** host controls, moderated chat, product cards, RFQ calls-to-action, consent and replay policy.
- **Week 19 (28 Apr–4 May):** purchase-order snapshot from selected quote, trade documents, manual shipment milestones, support and complaints.
- **Week 20 (5–10 May):** Business Hub service requests/quotes, projects, tasks, deliverables, approvals, reporting and staff playbooks.
- **G5 review (11–13 May).**

G5 requires a controlled live demo on supported devices/networks, documented fallback, enforced consent/retention, auditable PO/document access and no unapproved regulated functionality.

## 8. Month 6 — Security, controlled pilot and launch decision
**14 May – 13 June 2027**
- **Week 21 (14–20 May):** security review/remediation for authorisation, IDOR, tenancy, uploads, rate limits, secrets, dependencies, abuse and provider callbacks.
- **Week 22 (21–27 May):** performance/load, accessibility, Android/browser coverage, lower-bandwidth use and failure handling.
- **Week 23 (28 May–3 Jun):** backup restoration, incident rehearsal, monitoring, support/moderation training, legal terms and operating procedures.
- **Week 24 (4–10 Jun):** curated buyer/supplier onboarding, pilot RFQs/live demos, feedback, blocker remediation and readiness report.
- **G6 review (11–13 Jun).**

G6 requires passing critical security/tenant tests, no unmitigated critical/high defect, evidenced restore, named support/moderation/incident owners, accepted pilot onboarding/terms, accurate supplier claims, one complete sourcing journey, one live demo and product-owner approval with legal blockers cleared.

## 9. Cross-cutting workstreams

Run throughout: product validation and pilot recruitment; Business Hub; Global Trade; security/privacy/audit; Android and browser parity; CI and test automation; legal/commercial/provider/budget validation; support, moderation, monitoring and operational readiness.

## 10. Critical path

1. Legal scope and roles → identity/tenancy/RBAC → private workflows.
2. Supplier verification → profile → reviewed listing → discovery.
3. Catalogue → RFQ → quotation versioning → PO snapshot.
4. Approved supplier/listing → live event → product card → RFQ.
5. Provider due diligence/contracts → video, storage, notifications and approved payment integration.
6. Moderation/support → safe pilot.
7. Backup/restore and security evidence → pilot go/no-go.

## 11. Scope priorities and schedule recovery

**Must-have:** tenancy/RBAC, supplier onboarding/review, listings/search, RFQ, quotations, messaging, moderated managed live demo, trade records, support, audit and backup/restore.

**Should-have if capacity permits:** Business Hub CRM/service-project workflows, saved lists, basic analytics, replay and notification automation.

**Could defer:** multilingual UI, deep external integrations, automated freight estimates, advanced ranking, supplier paid ads and multiple payment providers.

**Won't ship in the six-month MVP:** escrow/custody, trade finance, automated customs clearance, proprietary video infrastructure, unrestricted marketplace, autonomous purchasing or legal compliance determinations.

If behind schedule, protect security, supplier verification, RFQ privacy, quote integrity, moderation and restore. Defer advanced analytics, replay, localisation and nonessential integrations. Never compress legal review or tenant-security acceptance to preserve a date.

## 11. Weekly governance and evidence

- Monday: confirm weekly scope, accountable owners, dependencies and blockers.
- Midweek: demonstrate progress and review security impact of changed workflows.
- Friday: record accepted deliverables, test/evidence links, risk changes, spend and decisions.
- Every two weeks: review buyer/supplier discovery and pilot feedback.
- Month end: formal gate review; incomplete criteria remain open.

Each weekly package records planned tasks, owner, status, dependencies, acceptance criteria, evidence links, blockers and decision requests. A week is not complete merely because its dates have elapsed.


## 14 December 2026 — adviser identifier reconciliation closed

The adviser identifier reconciliation is closed as a completed **documentary data-quality task only**. The local closure package was generated and reloaded successfully; its closure record, organisational-research classification, report and integrity manifest were verified. The six source/derived input files used for the closure were unchanged.

- KPMG Uganda is mapped to sourcing-register candidate ADV-004. The original official-source record carried ADV-003; correction COR-ADV-001 is documented in the derived consolidated view. The original official-source CSV remains unchanged.
- PwC Uganda remains ADV-003 and has no official-source finding in this batch.
- SGS Uganda Limited is mapped to ADV-011.
- Bureau Veritas Uganda is mapped to ADV-012.
- The three official-source findings are **organisational research only**. They do not establish individual adviser qualification, vetting, conflict clearance, availability, suitability or appointment.
- No adviser was contacted or appointed; no procurement, spending, GitHub deployment or production change was authorised by this activity.

This closes only the identifier-reconciliation documentary task. W1-EV-001 remains open because ownership/availability/authority confirmation evidence is outstanding. Week 1 and Month 1 remain in progress; Week 1 is not accepted and G1 is not passed. The existing Week 1 exit criteria and six G1 criteria remain unchanged.
