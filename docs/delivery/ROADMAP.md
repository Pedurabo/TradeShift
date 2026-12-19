# Tradeshift — Six-Month Delivery Roadmap and Weekly Plan

**Planning window:** 14 December 2026 – 13 June 2027  
**Pilot-readiness target:** 13 June 2027  
**Status:** Approved planning direction; weekly dates are planning windows, not completion claims.

## 1. Product and delivery guardrails

Deliver one unified platform for SMEs and enterprise customers, with four connected divisions: Business Hub, Global Trade, Tradeshift Live and Trade Services. Public, buyer, supplier, staff and administrator experiences share one identity, organisation and security foundation.

- **D-078 (19 December 2026): desktop/browser and backend are the active implementation track; Android is frozen until explicit founder resumption.** D-029 remains the longer-term client-surface target; reassess its schedule when mobile work resumes. No mobile job may count as passed while frozen.
- Android direction: Android Studio, Kotlin and Jetpack Compose. Use the versioned Windows PowerShell 5.1-compatible milestone workflow for local engineering; CI uses equivalent versioned orchestration.
- Keep one modular-monolith product and repository. D-076 records a synthetic-proof stack on PR #81; final stack/data-access selection, hosting and identity/provider decisions remain open for Month 1 evidence and approval.
- Tradeshift's own team initially delivers professional services; an open third-party services marketplace is deferred.
- Support annual subscriptions and separately purchased services. USD 200/year is the minimum planning entry price, subject to Month 1 commercial validation.
- MVP exclusions: escrow, wallets/custody, payment guarantees, lending, trade finance, automated customs clearance, carrier-grade logistics, proprietary video, unrestricted supplier onboarding, autonomous AI publishing/purchasing, open provider marketplace and multi-region microservices.
- No paid provisioning, production deployment or external commercial commitment without separate explicit approval.
- A task is complete only with evidence. A gate passes only when every exit criterion is demonstrated and accepted.

## 2. Current execution status — 19 December 2026

**19 December 2026 — founder direction D-078: desktop-first; Android frozen.** Work only on the existing desktop/browser workspace (`web/`) and shared backend (`backend/`). No Android source, dependency, emulator, build, test or deployment work until the founder explicitly resumes it. Preserve the existing Android project and checkpoint. The Android CI job is intentionally disabled rather than marked passed. The six-month product target and full G1 criteria are not declared achieved or silently removed; assess schedule impact when Android is resumed. No final stack/provider or production release is approved.

At published proof head `3da4ada2ec30bc933ef206827451ab676b03ca00`, [Repository CI run 50457465866](https://github.com/Pedurabo/TradeShift/actions/runs/50457465866) passed repository validation, browser tests/typecheck/build and backend/PostgreSQL authorisation tests. Android compilation failed resolving Kotlin Compose plugin `2.5.0`; its runtime and full cross-platform proof remain unverified.

**Active desktop increment:** invitation-scoped synthetic clarification history extends the existing RFQ/quotation rehearsal. Prior RFQ CI exposed a nullable Kotlin JDBC projection defect; the candidate fixes it and adds targeted isolation/retry tests. Applicable exact-head CI, rendered desktop-to-Spring runtime and gated acceptance remain required. See the [Progress Tracker](PROGRESS_TRACKER.md); no roadmap dates, deployment/provider decisions or mobile scope have changed.

The following 18 December checkpoint is retained as history.

**Main baseline:** `b443638351619f1b3e14f8aafc8c3d3f04396e64` (technology evaluation, PR #80; [main Repository CI passed](https://github.com/Pedurabo/TradeShift/actions/runs/49294482075)). **Active implementation:** [PR #81](https://github.com/Pedurabo/TradeShift/pull/81), branch `proof/month1-cross-platform-vertical-slice`, inspected exact head `32eb2f8c003de4ca12ad10f6e59bc22b2c338e15`; open, unmerged and blocked on verification. Week 1 and Month 1 remain in progress. G1 is not passed.

### Preserve completed work — do not restart

- W1-OD-001–027 have recorded outcomes through D-075: 26 approved policy/framework items and W1-OD-004 partially decided (D-051/D-052). Uganda is the sole initial destination market; China is the first supplier-recruitment corridor, not the exclusive market. Category priorities are for validation, not permission to publish or trade.
- Original five-batch Week 1 workstream complete. Batches 4/5 evidence hygiene and release engineering merged in PRs #70–#73. Supplementary Batch 6 verified 19/19 preservation hashes and an 11/0 synthetic automation harness; not product acceptance. Batch 7 is withdrawn. No real evidence release is claimed.
- Adviser identifier reconciliation closed as a documentary task, not individual adviser vetting or appointment. Main previously recorded W1-EV-001 as open. D-077 on the proof candidate records founder-held project authority only. Capacity, specialist advice and independent assurance remain open.
- W1-RB-02 six-journey specification/review accepted by the founder (PR #77; [acceptance record](W1-RB-02-FOUNDER-ACCEPTANCE.md)). Carryovers remain: 20 P1 NOT COVERED requirements, 79 PARTIAL, 64 COVERED assessments (not runtime passes), 59 proposed additional scenarios and 165 existing acceptance scenarios recorded as not executed.
- Security/data/tenancy draft merged in PR #78; ten-role action/object permission matrix and 33-category initial data inventory merged in PR #79. Field/attachment detail, threat/risk ownership, data flow and specialist review still required. Technology recommendation merged in PR #80.
- The D-076 founder approval **for a bounded synthetic proof only** is recorded on PR #81, not yet integrated into main's Decision Register. The branch implements Kotlin/Spring Boot, React Router v7/TypeScript, Kotlin/Compose Android and disposable PostgreSQL. This is not final production stack or provider selection.

### Exact-head proof evidence

| Evidence at `32eb2f8c` | State | Scope / blocker |
|---|---|---|
| [Desktop and Backend Verification](https://github.com/Pedurabo/TradeShift/actions/runs/49389386732) | Passed | Browser tests/typecheck/build, Kotlin backend tests, six-journey traceability check; not full journey execution |
| [Repository CI](https://github.com/Pedurabo/TradeShift/actions/runs/49389399255) — backend and browser | Passed | PostgreSQL-backed authorisation integration job and browser SSR/typecheck/tests/build |
| [Repository validation](https://github.com/Pedurabo/TradeShift/actions/runs/49389399255/job/152009350993) | Failed | Workflow expects evidence runner 1.3.0, branch declares 1.4.1; review runner changes and version contract before correcting |
| [Android Compose build](https://github.com/Pedurabo/TradeShift/actions/runs/49389399255/job/152009351438) | Failed | Emulator could not find AVD `tradeshift-ci`; boot wait timed out before Android build/instrumentation evidence |
| Proof integration / acceptance | Blocked | No verified Android shared-API runtime, full proof exit evidence, merge, or final stack approval |

### Immediate dependency-ordered development

Follow the [professional milestone execution contract](../engineering/PROFESSIONAL_MILESTONE_DELIVERY.md). These are scoped work items within existing Week 1/Month 1, **not new numbered Week 1 batches or new product scope**. Exact commands and changes must follow inspection of the latest remote and local source.

| Order / work item | Deliverable and acceptance evidence | Dependency |
|---|---|---|
| M1-PROOF-01 — recover and inspect | Completed for the published desktop/backend candidate; remote/local baseline and backups verified. Preserve the recorded evidence. | Existing PR #81 |
| M1-PROOF-02 — restore repository CI | Passed at `3da4ada2`: repository validation and evidence runner contract. Retain evidence; rerun only where required by changed inputs or exact-head checks. | M1-PROOF-01 |
| M1-PROOF-03 — Android verification | FROZEN — preserve source and failed plugin resolution evidence. No Android implementation, build, or emulator work until explicitly resumed. | Founder resumption (D-078) |
| M1-PROOF-04 — desktop/backend proof | Active: use the existing desktop browser workspace and shared API; establish actual desktop-to-API runtime, tenant/role and stale-context checks, PostgreSQL constraints/rollback/migration, audit/redaction, and portability. Record synthetic-only evidence and distinguish mocked tests from live local integration. | M1-PROOF-02 |
| M1-PROOF-05 — proof review | Candidate published; desktop/backend scoped review may proceed. Full integration and final stack approval remain separate and must not be inferred from desktop-only results or skipped Android CI. | M1-PROOF-04; full cross-platform acceptance deferred |

**Concurrent governance track:** continue the existing Week 1 exit checklist without repeating W1-RB-02 or the five-batch workstream. Confirm role holders/authority/availability/conflicts; finish journey-linked backlog/dependencies; assign open risks; gather and review outstanding evidence; map/execute applicable acceptance scenarios as the relevant implementation exists; explicitly record the Week 1 exit decision. Do not invent execution results or treat proof checks as the 165 product scenarios. If a criterion cannot yet be evidenced, record its blocker/carryover for the owner's determination; no implicit gate passage. See the [Progress Tracker](PROGRESS_TRACKER.md) and [Week 1 reconciliation](../product/WEEK_1_DECISION_AND_GATE_RECONCILIATION.md).

**G1 evidence remains open:** market/category demand and supplier availability, capacity and scoped supplier evidence procedures, accountable people, costed budget and staffing, legal/privacy/brand/trade advice, provider due diligence, reviewed architecture/security and unresolved critical risks. Preparation of Week 2/3 design or an authorised isolated proof does not advance the calendar milestone or authorise broader production implementation. Keep the six-month schedule and all six G1 exit criteria unchanged.

## 3. Month 1 — Validation, architecture and delivery control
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

Deliverables: reviewed security/tenancy architecture, field/attachment permission and data-flow/inventory detail, initial threat model and owned risk backlog, domain boundary map and core domain invariants. Extend the merged PR #78/#79 drafts; do not recreate them.

Acceptance: every private entity has an owner, permitted actors and access policy; staff privilege boundaries and evidence restrictions are explicit; critical threats have owners and mitigations.

### Week 3 — Technology/provider evaluation and market validation (28 December–3 January)
Tasks:
- Complete verification of the existing technology comparison and D-076 synthetic proof against Android, modular-monolith needs, skills, security, maintainability and delivery time; resolve missing evidence before final selection.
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
- Reconcile Android, browser, backend, shared-contract and database build/test requirements against the existing proof and tested commands. Move repeatable checks into one versioned PowerShell milestone entry point per bounded work package, with CI parity, pinned dependencies and evidence/rollback.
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

**Capacity-sensitive enhancements:** deeper CRM and reporting, saved-list enhancements, replay and notification automation. The approved core Business Hub customer/service/project/approval journeys remain in the roadmap; any reduction of approved scope requires explicit change control. Recording/replay is off by default under D-063 and requires provider, consent, retention and approval prerequisites.

**Could defer:** multilingual UI, deep external integrations, automated freight estimates, advanced ranking, supplier paid ads and multiple payment providers.

**Won't ship in the six-month MVP:** escrow/custody, trade finance, automated customs clearance, proprietary video infrastructure, unrestricted marketplace, autonomous purchasing or legal compliance determinations.

If behind schedule, protect security, supplier verification, RFQ privacy, quote integrity, moderation and restore. Defer advanced analytics, replay, localisation and nonessential integrations. Never compress legal review or tenant-security acceptance to preserve a date.

## 12. Weekly governance and evidence

- Monday: confirm weekly scope, accountable owners, dependencies and blockers.
- Midweek: demonstrate progress and review security impact of changed workflows.
- Friday: record accepted deliverables, test/evidence links, risk changes, spend and decisions.
- Every two weeks: review buyer/supplier discovery and pilot feedback.
- Month end: formal gate review; incomplete criteria remain open.

Each weekly package records planned tasks, owner, status, dependencies, acceptance criteria, evidence links, blockers and decision requests. Use the [milestone evidence template](../engineering/templates/MILESTONE_EVIDENCE.md) and resource-aware, rollback-capable execution contract. Separate source-reviewed, build-verified, controlled-test, isolated-runtime, integrated and release-accepted evidence; never count one as another. A week is not complete merely because its dates have elapsed.


## 14 December 2026 — adviser identifier reconciliation closed

The adviser identifier reconciliation is closed as a completed **documentary data-quality task only**. The local closure package was generated and reloaded successfully; its closure record, organisational-research classification, report and integrity manifest were verified. The six source/derived input files used for the closure were unchanged.

- KPMG Uganda is mapped to sourcing-register candidate ADV-004. The original official-source record carried ADV-003; correction COR-ADV-001 is documented in the derived consolidated view. The original official-source CSV remains unchanged.
- PwC Uganda remains ADV-003 and has no official-source finding in this batch.
- SGS Uganda Limited is mapped to ADV-011.
- Bureau Veritas Uganda is mapped to ADV-012.
- The three official-source findings are **organisational research only**. They do not establish individual adviser qualification, vetting, conflict clearance, availability, suitability or appointment.
- No adviser was contacted or appointed; no procurement, spending, GitHub deployment or production change was authorised by this activity.

This closes only the identifier-reconciliation documentary task. W1-EV-001 remains open because ownership/availability/authority confirmation evidence is outstanding. Week 1 and Month 1 remain in progress; Week 1 is not accepted and G1 is not passed. The existing Week 1 exit criteria and six G1 criteria remain unchanged.

## Recovery candidate

See [M1 proof recovery](../../proof-of-architecture/RECOVERY.md). Existing milestone and G1 requirements remain unchanged.
