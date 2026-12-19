# Delivery Progress Tracker

**Governing documents:** [Vision Board](../product/VISION_BOARD.md), [Development Roadmap](ROADMAP.md), [Product Requirements](../product/PRODUCT_REQUIREMENTS.md), [Decision Register](../DECISIONS.md).  
**Planning window:** 14 December 2026 – 13 June 2027.  
**Target:** controlled pilot readiness by 13 June 2027.  
**Last reviewed:** 19 December 2026 — see Latest verified checkpoint below.  
**Prior merged baseline:** 14 December 2026 — W1-RB-02 founder-accepted with explicit carryovers; PR #77 merged (SHA `63beb04e435003c9c2cec581f8c90dbcc0fdc64c`, CI run `49292854599`). Security/data baseline PR #78 merged (SHA `e6e00df9da247b6b2c28bba7492894cb8fa736ce`, CI passed). Permission matrix and 33-category initial data inventory PR #79 merged (SHA `65ecb060f4229efa25717586d3fb5326f9d8b489`, CI run `49294024762` passed). Original five-batch Week 1 workstream complete; Batch 4/5 repository hygiene and release engineering merged through PRs #70–#73; supplementary Batch 6 preservation/integration verification passed (19/19 SHA-256 matches; clean `main` at `7dc5ffc747e2f6fc4c05b11e8a773ef434b5a09c`). Week 1 and Month 1 remain in progress; G1 is not passed. Batch 7 is withdrawn and is not part of the approved plan. See [Week 1 decision and gate reconciliation](../product/WEEK_1_DECISION_AND_GATE_RECONCILIATION.md).

## Governance rules

1. Review the Vision Board and current Roadmap before each work session.
2. Keep the approved product goal and roadmap sequence intact. Record proposed changes and obtain approval before adopting them.
3. Update this tracker and the relevant project documentation as work progresses; keep `main` as the project record and verify each GitHub commit.
4. A task is complete only when its acceptance evidence is recorded. A milestone or gate is complete only when every exit criterion is evidenced.
5. Never mark a milestone complete because work has merely been planned, files created, or code written.
6. No paid provider provisioning, production deployment, external commitments, or regulated payment custody without explicit approval.

## Latest verified checkpoint — 19 December 2026

**19 December 2026 — founder direction D-078: desktop-first; Android frozen.** Work only on the existing desktop/browser workspace (`web/`) and shared backend (`backend/`). No Android source, dependency, emulator, build, test or deployment work until the founder explicitly resumes it. Preserve the existing Android project and checkpoint. The Android CI job is intentionally disabled rather than marked passed. The six-month product target and full G1 criteria are not declared achieved or silently removed; assess schedule impact when Android is resumed. No final stack/provider or production release is approved.

At published proof head `3da4ada2ec30bc933ef206827451ab676b03ca00`, [Repository CI run 50457465866](https://github.com/Pedurabo/TradeShift/actions/runs/50457465866) passed repository validation, browser tests/typecheck/build and backend/PostgreSQL authorisation tests. Android compilation failed resolving Kotlin Compose plugin `2.5.0`; its runtime and full cross-platform proof remain unverified.

At the desktop-freeze head `61fb53158424898708c80600a1f09ce428c998d1`, [Repository CI 50458697525](https://github.com/Pedurabo/TradeShift/actions/runs/50458697525) and [Desktop and Backend Verification 50458694250](https://github.com/Pedurabo/TradeShift/actions/runs/50458694250) passed applicable desktop/backend checks. Android was skipped. The 165 traceability checks are not real product acceptance.

### Desktop workspace increment — M1-PROOF-04

- Implemented shared desktop navigation and responsive overview, supplier search and category filtering, API-derived counts and distinct empty/unavailable states.
- Implemented organisation/record selectors for authorised requests, isolated error states, credential forwarding, response-identity checks and no-store protected requests. The shared backend remains the authority; no login bypass or simulated authenticated session was added.
- Local Node 24 native-TypeScript execution of the API and catalogue test file passed 15/15 (7 retained and 8 new), with import-extension adaptation in a disposable copy, including actual loopback HTTP against a synthetic test fixture. This is not the Spring runtime, a browser rendering test or a production identity proof.
- No Android, backend source, dependency or production deployment changes in this increment. Full React Router typecheck/build and exact-head CI remain pending at publication.

The desktop workspace increment at `7fb6b76422407ffa832a3909acd20239afd1fa73` subsequently passed [Repository CI 50459384932](https://github.com/Pedurabo/TradeShift/actions/runs/50459384932) and [Desktop and Backend Verification 50459379519](https://github.com/Pedurabo/TradeShift/actions/runs/50459379519). Android remains skipped.

### Business Hub organisation context — M1-PROOF-04

- Added authenticated `GET /api/v1/me/organizations` and `GET /api/v1/organizations/{organizationId}/workspace`. Membership discovery is bound to the JWT subject. Workspace reads use a single active-membership-scoped join; no schema or existing endpoint changes.
- Implemented a desktop Business Hub route, active membership and role display, explicit organisation selection, scoped record counts and links, and separate unauthenticated, denied, empty and unavailable states. Server-side response validation rejects mismatched tenants, duplicate record references and stale roles. Protected responses use no-store.
- Ten new targeted TypeScript tests passed with Node 24 native-TypeScript execution in a disposable import-extension-adapted copy. Eight new Kotlin/Spring MockMvc integration tests are included; their execution and the new exact-head frontend build remain pending CI at publication.
- Read-only synthetic organisation context only. The draft permission matrix is not treated as an approved grant for profile editing, team administration, invitations or commercial actions. No login bypass, new dependencies, Android changes or production deployment.

The Business Hub increment at `85031e42fe75ec16ae33c08696f4723e2436812e` passed [Repository CI 50459763687](https://github.com/Pedurabo/TradeShift/actions/runs/50459763687) and [Desktop and Backend Verification 50459760700](https://github.com/Pedurabo/TradeShift/actions/runs/50459760700); Android was skipped.

### Supplier onboarding synthetic workflow — M1-PROOF-04

- Added a private, feature-gated synthetic application with versioned draft creation/editing and one-way submission to `SUBMITTED_PENDING`. Dedicated proof tables keep applications and events separate from existing public supplier profiles. The database constrains the application states, supplier types, proposed validation categories and event types.
- Narrow authenticated write endpoints require a current `SUPPLIER_OWNER` membership, the expected version and a synthetic name. Membership row locking, optimistic version checks, unique keys and a transactional append-only application event insert protect against stale/repeated commands and partial writes. Browser actions require same-origin form requests and a bearer credential; no automatic retries or status inference on ambiguous outcomes.
- Added desktop organisation selection, draft fields, saved-version submission, private status and explicit evidence limitations. Actual review, sensitive evidence collection, approvals, publication and operational permissions remain disabled. The two proposed categories are validation candidates only; this is not category-opening approval.
- Eleven new TypeScript tests passed in a disposable Node 24 native-TypeScript copy; ten Kotlin/Spring tests were authored, including transaction audit rollback, denial and non-publication. New exact-head typecheck/build, H2/PostgreSQL and backend tests remain pending CI at publication.
- The service defaults to disabled (`tradeshift.proof.supplier-onboarding.enabled=false`); explicitly enable only in a disposable synthetic test environment with valid test JWTs and seeded supplier-owner memberships. No identity-provider bypass, dependency additions, Android changes, production deployment, legal determination or supplier approval.

At onboarding head `3f306d95359dfaf95d3f15cb95df27b6203d6557`, [Desktop and Backend Verification 50460667908](https://github.com/Pedurabo/TradeShift/actions/runs/50460667908) passed. [Repository CI 50460670564](https://github.com/Pedurabo/TradeShift/actions/runs/50460670564) passed repository validation and browser typecheck/tests/build, skipped Android, but the PostgreSQL job stopped before compilation because Maven Central returned HTTP 429 for the existing Spring Boot parent POM. PostgreSQL verification for that head was not completed; dependency versions remain unchanged.

### Private product catalogue preparation — M1-PROOF-04

- Added a feature-gated private synthetic product preparation workspace with organisation selection, searchable draft list, product name/description and specifications, declared origin, MOQ/order unit, lead time, optional exact decimal indicative unit price/currency, versioned save/edit and irreversible archive within the proof.
- Access requires active supplier-owner membership and a submitted synthetic application. The preparation category is derived from the application and is not an approved trading category. This is a rehearsal record, not an eligible listing under FR-020, and no submission for real moderation or publication is available.
- Dedicated product and event tables use tenant-composite keys, state/value constraints, stable UUID draft references, optimistic version checks, scoped membership/application locking and transactional event inserts. Browser commands enforce same-origin form submission and response identity/state/visibility checks; ambiguous outcomes are not automatically retried.
- Ten new TypeScript tests passed in a disposable Node 24 native-TypeScript copy. Nine new Kotlin/Spring integration tests cover scope, edit/archive lifecycle, duplicate/stale commands, non-publication and audit rollback; execution remains pending exact-head CI. Product media, operational product approval, moderation and public product discovery are not implemented by this increment.
- The product preparation service is disabled by default (`tradeshift.proof.catalogue.enabled=false`); enable only in a disposable synthetic test environment with valid test supplier-owner JWTs and submitted synthetic applications. No dependency additions, Android changes or production deployment.

At catalogue head `0e6c7d5136f18ca5439ff5764a7e70becc0d9d25` [Repository CI 50461241144](https://github.com/Pedurabo/TradeShift/actions/runs/50461241144) and [Desktop and Backend Verification 50461244290](https://github.com/Pedurabo/TradeShift/actions/runs/50461244290) passed the desktop browser tests/typecheck/build and applicable repository/traceability jobs. Both backend jobs failed in Kotlin compilation because Spring's `ResponseEntity<T : Any>` requires a non-null generic bound. This increment corrects the helper to `<T : Any>`; confirmation remains pending new CI.

### Invite-only synthetic RFQ and quotation rehearsal — M1-PROOF-04

- Implemented private owner-scoped buyer RFQ drafts with structured quantity/unit, proposed validation category, specifications, destination Uganda and explicit UTC deadline; version-checked issue creates an immutable issued snapshot and distinct fixture invitations atomically.
- Only explicitly seeded active synthetic fixtures in the matching category may be invited. Pending onboarding or private product drafts do not grant eligibility. Supplier projection contains only its issued invitations and own quote versions; buyer projection contains its own RFQ, invitee identifiers and received versions. Membership and fixture status are rechecked, and quote submissions are denied after the deadline.
- Supplier quote submissions are append-only versions tied to the issued RFQ, quantity/unit, exact indicative unit price/currency, lead time, validity and synthetic terms. The buyer can inspect received versions side by side. No automated ranking, FX conversion, award, legal commitment, actual notification, attachments or commercial transaction is implemented.
- Added scoped keys and foreign keys, exact version checks, transactional audit events and same-origin server-side command validation. Nine new TypeScript tests passed in a disposable Node 24 native-TypeScript copy; eight new Kotlin/Spring tests authored. Full new backend and browser execution remain pending exact-head CI.
- Default-disabled feature `tradeshift.proof.rfq.enabled=false`; enable only in disposable synthetic testing with valid JWTs, owner memberships and explicitly seeded `proof_rfq_fixture_supplier` rows. No real supplier/category approval, dependency change, Android change or production deployment.

At RFQ head `cc1092e02b25aaeece260c86a61d952d1bba375d`, [Repository CI 50461875028](https://github.com/Pedurabo/TradeShift/actions/runs/50461875028) passed repository validation and browser typecheck/tests/SSR build; Android skipped. Kotlin compilation failed because Spring JDBC's `queryForList` produced nullable invitation strings. The messaging increment repairs the buyer projection with explicit non-null enforcement; confirmation requires new backend CI.

### Invitation-scoped synthetic clarifications — M1-PROOF-04

- Added one private, append-only clarification history for each exact issued RFQ invitation, with active owner membership, distinct buyer/supplier roles, invitation-version and fixture checks. The transaction serializes sequence allocation through the RFQ lock; composite foreign keys and unique constraints bind messages to the invitation. The actor is recorded privately and never returned in the projection.
- The default-disabled messaging flag additionally requires the RFQ proof flag. Synthetic-only, bounded text (1,000 characters) and maximum 50 messages per thread; new sends close at the RFQ deadline. Exact same actor/organisation/content/message-ID retry is idempotent; conflicting replay is rejected. Revoked fixture or owner membership denies access while retaining stored history. These are proof constraints, not approved live moderation or retention policy.
- Added desktop clarification workspace with role-scoped counterparty selection, message history, same-origin send, no-store credential forwarding, response binding and explicit failure states. No competing supplier IDs or messages are returned to the supplier; no external notification, attachment, provider, real supplier approval or commercial action.
- Ten new targeted TypeScript assertions passed with Node 24 native TypeScript and a temporary extension resolver (local mocked HTTP tests, not a Spring/browser runtime). Seven new Kotlin/Spring MockMvc tests authored to exercise feature gates, isolation, actor projection, idempotency, deadline, revocation, validation and cap. Their execution and full browser typecheck/SSR build are pending exact-head CI at publication. No dependency or Android changes.

**Next:** verify exact-head backend/PostgreSQL and browser checks, then establish rendered desktop-to-Spring runtime using controlled test identities; continue to the scoped buyer decision/quotation comparison rehearsal only after the current access and integrity checks are confirmed. PR #81 remains unmerged; G1 not passed. Android verification is suspended, not passed. The 18 December checkpoint below is historical.

## Historical checkpoint — 18 December 2026

This checkpoint supersedes earlier *current-status* language below, while preserving session history. Review the [Roadmap](ROADMAP.md) and [Vision Board](../product/VISION_BOARD.md) first.

- Main inspected at `b443638351619f1b3e14f8aafc8c3d3f04396e64`; PR #80 technology evaluation merged; [post-merge Repository CI](https://github.com/Pedurabo/TradeShift/actions/runs/49294482075) passed. Main contains design/evidence tooling rather than the app scaffolds.
- [PR #81](https://github.com/Pedurabo/TradeShift/pull/81), `proof/month1-cross-platform-vertical-slice`, inspected head `32eb2f8c003de4ca12ad10f6e59bc22b2c338e15`: unmerged implementation of the founder-approved D-076 bounded synthetic proof. Kotlin/Spring Boot backend, React Router browser, Compose Android, PostgreSQL disposable service, public supplier discovery and tenant-scoped record endpoints. D-076 is on that branch, not yet merged; no final production stack/provider selection.
- [Desktop and Backend Verification run 49389386732](https://github.com/Pedurabo/TradeShift/actions/runs/49389386732) passed (desktop/browser, backend, journey traceability). [Repository CI 49389399255](https://github.com/Pedurabo/TradeShift/actions/runs/49389399255) failed overall despite successful backend/PostgreSQL and browser jobs.
- Repository validation failed with `Unexpected evidence runner version`: workflow expects 1.3.0 while branch script declares 1.4.1. Android verification failed before build/instrumentation when `tradeshift-ci` AVD was not found. The Android code/test source is present; the placeholder API/identity wiring is not an independently verified client-to-API runtime.
- No local machine inspection, new test execution, Android build/instrumentation pass, real product acceptance run, or application merge is claimed by this repository review. Existing CI results apply to the inspected exact head only. The 165 acceptance scenarios remain not executed as recorded in the existing evidence profile; traceability checks are not scenario execution.
- PR #36 and #61 remain open despite later main records covering their historic decision/reconciliation work. Review their actual diffs before disposition; do not merge stale documentation blindly or close them without review.

**Next:** follow M1-PROOF-01 through M1-PROOF-05 in the Roadmap. First inspect and preserve the local/remote checkpoint, then correct the version mismatch and Android AVD setup, capture actual verification and reconcile the remaining technology-evaluation exit criteria. Reuse verified unchanged evidence when possible for local work, but run applicable CI on the final head. Keep PR #81 blocked until the required proof checks pass, independent review is recorded as applicable and acceptance/merge are verified. Complete capacity, specialist review, backlog, risk and evidence tasks where independent. Preserve D-077 founder accountability without implying specialist appointments or independent assurance. W1-RB-02 is accepted, **Week 1 remains unaccepted**, Month 1 in progress and G1 not passed.

**Engineering method:** [professional milestone execution contract](../engineering/PROFESSIONAL_MILESTONE_DELIVERY.md) and [milestone evidence template](../engineering/templates/MILESTONE_EVIDENCE.md). One consolidated PowerShell 5.1-compatible local milestone batch, targeted build/test, verified rollback, resource bounds, redacted proof and source-only PR publication. Runner/CI parity and automated enforcement are planned engineering increments, not claimed implemented by this record.

## Original five-batch workstream — closure

**Status: Complete.** The originally planned five batches are closed. Batch 4 inspection and Batch 5 implementation are detailed below with their PR/CI evidence. The local preservation and integration check called Batch 6 was supplementary verification only; it passed with 19/19 SHA-256 matches against the preservation backup, `main` at `7dc5ffc747e2f6fc4c05b11e8a773ef434b5a09c`, and a clean working tree. Its synthetic harness result (11 passed, 0 failed) validates automation only, not product behaviour or acceptance. No real evidence release was created.

The subsequently proposed Batch 7 was not part of the original five-batch plan and is withdrawn. Do not create further numbered batches. Continue only against the existing Week 1 exit criteria and the approved six-month roadmap.



## Week 1 delivery acceleration — adopted workflow

**Status:** Process improvement implemented in documentation; apply from W1-OD-019 onward. This changes planning and documentation throughput only; it does not relax decision authority, security review, CI, merge controls or gate evidence.

- **Batch by workstream:** Prepare related decision briefs, evidence requests, review papers and tracker changes as a coherent work package. Use the execution plan in [WEEK_1_BATCH_EXECUTION_PLAN.md](WEEK_1_BATCH_EXECUTION_PLAN.md).
- **Parallelise independent work:** Draft and research independent decisions concurrently; sequence work where an earlier decision is a prerequisite. Record dependencies rather than waiting serially without reason.
- **Keep decisions atomic:** Every W1-OD item retains its own recommendation, explicit product-owner outcome, Decision Register ID, evidence requirements and status. A batch or shared PR never implies blanket approval.
- **Use reusable templates:** Start from [DECISION_REVIEW_TEMPLATE.md](../product/templates/DECISION_REVIEW_TEMPLATE.md) for review papers and standard PR/evidence checklists in the workflow guide.
- **Batch repository changes:** Group compatible documentation updates into one branch/PR per work package after the decisions included in that package have each been explicitly approved. Avoid mixing unrelated product decisions or application implementation.
- **Automate only stable repetition:** Reuse templates and existing repository CI first. Add scripts only when a repeated task is deterministic, testable and has clear failure handling; no fragile text-replacement automation or direct writes to protected main.
- **Quality gates remain mandatory:** Exact-head Repository CI must pass; verify PR head SHA and mergeability; squash-merge with expected head SHA; verify merged=true and record the merge SHA. Never bypass checks.
- **Maintain traceability:** Keep drafted, awaiting approval, approved, merged, CI-verified and blocked states distinct. Capture evidence and owners for all remaining prerequisites.

**Existing automation baseline:** .github/workflows/repository-ci.yml runs validator unit tests and validates tracked Markdown links, workflow security and secret hygiene. Extend this only when new automated checks have clear requirements and tests.

## Evidence repository hygiene and release engineering — Batch 4/5

**Status:** Batch 4 inspection and Batch 5 implementation are complete. The local evidence workspace remains preserved; no real evidence release has been created, approved or committed. Week 1 and G1 remain open and not passed.

| Work package | Status | Repository evidence |
|---|---|---|
| Batch 4 — classify and preserve 19 existing evidence files | Complete — inspection only | Source/backup SHA-256 comparison: 19 matched, 0 mismatches; no evidence files or Git settings changed. Classification and dispositions recorded in the 14 Dec 2026 engineering handover. |
| B5-A — canonical CSV templates and schema guidance | Merged; CI passed | [PR #70](https://github.com/Pedurabo/TradeShift/pull/70); merge SHA `e6114097cd74ca7c9892cb6e94c990a052a86493`. Eight header-only templates, schema README and CI schema tests. |
| B5-B — scoped local-workspace ignore policy | Merged; CI passed | [PR #71](https://github.com/Pedurabo/TradeShift/pull/71); merge SHA `4cf9c67fb45959ffad988a2995f50f9bf382e28f`. Root `.gitignore` ignores only `/artifacts/week1-evidence/`. |
| B5-C — canonical-template runner integration and portable provenance | Merged; PR and post-merge CI passed | [PR #72](https://github.com/Pedurabo/TradeShift/pull/72); merge SHA `88d6dfb5e2e8c7bd2559de7d74765b41a5c8a126`. Runner 1.2.0 loads canonical schemas, preserves existing inputs, records source commit, relative paths and SHA-256 hashes. |
| B5-D — controlled evidence-release staging and promotion | Merged; PR and post-merge CI passed | [PR #73](https://github.com/Pedurabo/TradeShift/pull/73); merge SHA `ad589cdb3a6da43e83ae3cedc021f2ec18b42492`. Runner 1.3.0 stages a local unapproved draft, requires human approval/review metadata, validates hashes and refuses overwrite. |
| B5-E — regression and CI coverage | Complete | Exact-head and post-merge Repository CI verify canonical schemas, portable manifest hashes, unapproved/tampered release rejection, synthetic promotion and no-overwrite behaviour. CI uses disposable synthetic fixtures only. |
| B5-F — PR, merge and verification | Complete | PRs #70–#73 merged through reviewed PR workflow; merge SHAs recorded above. This tracker update closes the package record. |

**Evidence-handling boundaries**

- The 19 local files remain in the preserved local workspace and backup; no real input or generated evidence was uploaded or committed by these PRs.
- Do not commit the mutable workspace wholesale. Canonical templates are version-controlled; selected approved evidence releases are a separate, explicit process.
- Release promotion creates a candidate folder under `evidence/releases/week1/<ReleaseId>/`; it does not stage or commit files. A separate PR and human review remain mandatory.
- SHA-256 hashes establish integrity fingerprints only. They do not establish evidence truth, completeness, legal validity, approval or product acceptance.
- Synthetic harness checks and synthetic CI release approvals are not product acceptance evidence or real human approvals.
- No Week 1 exit criterion or G1 criterion is marked complete by this engineering work.

See [Week 1 evidence batch runner](../engineering/WEEK_1_EVIDENCE_BATCH_RUNNER.md) and [controlled evidence release process](../engineering/WEEK_1_EVIDENCE_RELEASES.md).

## Current project state

- **Overall:** Application development is active. Repository-bootstrap CI is merged into main through PR #1; full application CI/CD remains incomplete and will expand alongside the Android, browser and backend foundations.
- **Current stage:** W1-RB-02 six-journey specification/review milestone is founder-accepted with explicit carryovers (PR #77 merged). Week 1 exit evidence remains in progress; Month 1 foundation work is in progress. G1 remains pending and is not passed.
- **Development workflow:** Android Studio primary IDE; Kotlin and Jetpack Compose for the Android direction; PowerShell for local scripts and execution.
- **Architecture decisions still open:** backend framework, persistence/data-access approach and hosting. The six-month release includes Android and the browser-based public, buyer, supplier, staff and admin experiences required by the roadmap (Decision D-029).
- **Superseded direction:** Do not implement the earlier Next.js/React/TypeScript/Prisma proposal by default.
- **Milestones completed:** W1-RB-02 — six-journey specification and review, accepted by founder with explicit carryovers on 14 Dec 2026; acceptance record merged in PR #77. This does not close Week 1 or pass G1.
- **Current gate:** G0/G1 not passed. Week 1 policy decisions are recorded, but Week 1 exit evidence and G1 evidence pack remain incomplete.

## W1-RB-02 — founder acceptance

**Status: Accepted with explicit carryovers.** The founder accepted the six-journey specification and review milestone on 14 December 2026. The acceptance record is merged through [PR #77](https://github.com/Pedurabo/TradeShift/pull/77), merge SHA `63beb04e435003c9c2cec581f8c90dbcc0fdc64c`. Exact-head Repository CI passed (run `49292854599`).

Carryovers remain active: 20 NOT COVERED requirements stay P1; 79 PARTIAL remain partial; 64 COVERED entries remain assessments rather than product execution evidence; 59 additional scenarios remain proposals until incorporated and reviewed; all 165 existing acceptance scenarios remain NOT EXECUTED absent actual run evidence. This acceptance closes W1-RB-02 only. It does not complete Week 1, implement the application, or pass G1.

## Active workstream — Security, data and tenancy design

**Status: Draft baseline prepared; review and evidence pending.** `docs/architecture/SECURITY_DATA_TENANCY_BASELINE.md` consolidates the logical identity/membership model, owner/participant/staff access rules, five approved data classes, initial threat register and acceptance-test execution waves. It is technology-neutral and does not select the backend, browser framework, database, hosting or identity provider. It does not establish retention periods, cross-border transfer approval, named owners or implementation authority.

Next evidence: detailed action/object/field/attachment permission matrix; complete data inventory and flow map; named functional owners; qualified privacy/legal review; assessed threat register; audit event design; and controlled synthetic negative-test execution. No product test is marked passed by this design draft.

## Active work package — Detailed permissions and data inventory

**Status: Draft artefacts merged; specialist/product review and field-level completion pending.** PR #79 merged to main (merge SHA `65ecb060f4229efa25717586d3fb5326f9d8b489`; exact-head Repository CI run `49294024762` passed).
- `docs/architecture/ACTION_OBJECT_PERMISSION_MATRIX.md` — role/action/object matrix across all ten roles, with allow/scoped/deny semantics, state/participant conditions and journey test traceability.
- `docs/architecture/INITIAL_DATA_INVENTORY.md` — 33 initial data categories mapped to the five D-070 classes, owner/subject, access scope and lifecycle dependencies.

These are engineering drafts, not new permission grants, final data inventory, lawful-basis decisions, retention schedules, cross-border approvals or implementation authority. The matrix must be challenged by security and operations. The inventory must be expanded to actual fields, attachments, processors, recipients, locations and lifecycle metadata, then reviewed by qualified privacy/legal advisers.

## Active work package — Technology evaluation

**Status: Recommendation draft prepared; founder decision and proof-of-architecture pending.** `docs/architecture/TECHNOLOGY_EVALUATION.md` evaluates Kotlin/Spring Boot vs Ktor/TypeScript backend candidates, React Router vs Next.js browser candidates, PostgreSQL version strategy, and provider-neutral identity/storage/hosting gates. Current recommendation for a disposable proof: Kotlin/Spring Boot backend, React Router v7 browser, Kotlin/Compose Android, PostgreSQL 18.x. No new stack decision, provider selection, provisioning or implementation authorisation is implied. Complete the bounded proof and record the founder's selection before scaffolding.

## Active workstream — Application foundation
**Status:** Active. Repository-bootstrap CI is integrated into `main` through PR #1. PR #3 established the weekly roadmap and PR #4 hardened the bounded repository validator. Full application CI/CD remains incomplete; component checks will be added as approved application scaffolds are delivered.

| Work item | Status | Required evidence |
|---|---|---|
| Application development freeze | Superseded by D-034 | Product-owner direction recorded 13 Dec 2026 |
| Inspect existing GitHub Actions configuration | Complete | Initial inspection preceded workflow implementation; .github/workflows/repository-ci.yml is now integrated into main |
| Define engineering standards and branch/PR policy | Standards documented; branch protection verified | `docs/engineering/ENGINEERING_STANDARDS.md`; main branch protection independently verified through GitHub CLI |
| Define CI/CD architecture, quality gates and release controls | Draft documented; review pending | `docs/devops/CI_CD_STRATEGY.md`; no provider or production deployment selected |
| Implement repository-bootstrap pull-request CI | Merged and integrated into main | PR #1 merged; merge commit `c49adcbf4f3f081be77d081725004fb7a128add6`; exact PR-head CI run `49135929324` succeeded; local review recorded 22 passing unit tests and repository validation |
| Implement Android, browser and backend build/test matrix | Blocked pending architecture and application scaffolds | Approved stack decisions and real component build/test commands |
| Configure and verify GitHub branch protection/required checks | Configured and independently verified | Strict required checks; `Repository validation`; administrator enforcement; force pushes and branch deletion disabled |
| Define artifact, staging and production approval controls | Strategy documented; implementation not started | Approved release strategy; protected environments and no production deployment |

## Month 1 — Validate, design and establish foundations
**Dates:** 14 December 2026 – 13 January 2027  
**Status:** In progress. The formal Month 1 window has begun; Week 1 decision approvals are not evidence of Month 1 completion or G1 passage.

| Work item | Status | Required evidence |
|---|---|---|
| Finalise PRD, journeys, role/permission matrix, data classification and threat model | Partially complete — J-01–J-06 and the ten-role baseline are approved; detailed permission/approver matrix, data classification and threat model remain outstanding | Reviewed/approved PRD and journeys; detailed permission matrix, data classification, threat model and security design |
| Confirm initial pilot destination market | Complete — D-051 | Uganda approved as sole initial destination market on 14 Dec 2026; China remains priority supplier-recruitment corridor |
| Validate 2–3 pilot product categories | Blocked on evidence and specialist review | Buyer/supplier discovery, documented selection rationale, category-specific evidence/capacity assessment and qualified review; D-052 priorities are validation candidates only and no category is open |
| Conduct buyer and supplier discovery; obtain anchor-participant expressions of interest | Not started | Interview notes and documented expressions of interest |
| Re-cost budget, staffing/capacity and monthly cash flow | Not started | Costed and reviewed financial plan |
| Assess identity, video, storage, notifications, payments, FX and hosting options | Not started | Provider comparison and due-diligence record; no provider presumed selected |
| Review brand, marketplace, privacy, cross-border data, restricted goods, sanctions/export, import, payments and live-content legal risks | Not started | Legal risk register and professional-review actions |
| Establish repository standards, CI, environments, coding conventions, issue templates and release evidence | Partially complete — engineering standards, repository CI, branch protection, canonical evidence templates and controlled-release tooling are merged/verified; environment/secret controls and component CI remain outstanding | Committed configuration, verified controls, approved environment/secret ownership and component CI evidence as scaffolds are approved |
| Design organisation tenancy, RBAC, audit and core domain contracts | Not started | Reviewed architecture and security design |
| Confirm six-month client-surface scope | Complete | Decision D-029 confirms Android plus browser experiences required by the roadmap |

### Month 1 weekly execution plan

| Week | Dates | Focus | Principal deliverables | Status |
|---|---|---|---|---|
| 1 | 14–20 Dec 2026 | Governance, scope and journeys | Reconciled baseline, MVP scope/exclusions, user journeys, role/permission matrix, prioritised backlog | In progress — original five-batch workstream complete; owner confirmations, final backlog/dependency mapping, risk ownership, evidence references, acceptance-test execution and Week 1 exit review remain outstanding |
| 2 | 21–27 Dec 2026 | Security, data and domain architecture | Tenancy/RBAC design, data classification, threat model, domain boundaries and invariants | Planned |
| 3 | 28 Dec–3 Jan 2027 | Technology/provider and market validation | Technology/provider comparison, pilot category rationale, buyer/supplier discovery evidence | Planned |
| 4 | 4–10 Jan 2027 | Engineering, legal and commercial readiness | Engineering/CI update, component test matrix, legal/provider risk register, costed budget and staffing | Planned |
| G1 close | 11–13 Jan 2027 | Formal acceptance | G1 evidence pack and product-owner gate decision | Not passed |

Weekly status rule: planned work is not complete work. Update each row only when deliverables and acceptance evidence are recorded. Detailed task lists and acceptance criteria are in ROADMAP.md.

### Next planned work — complete Week 1 exit evidence

This is continuation of the approved Week 1 roadmap, not a new batch or a change in sequence.

1. **Confirm accountable people:** resolve the 11 owner-role records with named role holders, availability, authority limits, conflict checks, evidence references and due dates. Do not infer appointments.
2. **Close backlog and dependencies:** prioritise the 13 existing backlog items against J-01–J-06 and approved decisions; confirm accountable owner roles, acceptance criteria, dependencies and target windows.
3. **Close risk ownership:** assign accountable owners and dated follow-ups to the 12 open risks; link mitigations and supporting evidence.
4. **Resolve evidence provenance:** source and review the 19 evidence-register requests. The current profile has source, source date, confidence, reviewer, owner and due date blank; do not populate these fields without actual evidence. Market research, budget lines and legal reviews remain header-only. The seven provider-assessment rows still need candidate/source/reviewer and due-diligence evidence; blank is unknown, not pass.
5. **Complete acceptance traceability:** map the 165 scenarios to decisions, roles, tenant/object, expected outcomes, controlled test data and environment; execute the applicable scenarios and record actual results, evidence and reviewer. Current status: 165 not executed; execution evidence and reviewer fields blank. Synthetic harness passes are not product acceptance.
6. **Record Week 1 outcome:** review the exit evidence against [Week 1 decision and gate reconciliation](../product/WEEK_1_DECISION_AND_GATE_RECONCILIATION.md), then record the product-owner accept/defer/rework decision.

Only after the Week 1 exit outcome is recorded should the team advance to **Week 2 — Security, data and domain architecture (21–27 December)** in the approved roadmap. G1 remains a separate Month 1 gate on 11–13 January 2027.

### Gate G1 — Month 1 exit
**Status:** Not passed.

All of the following are required:
- [ ] Signed-off MVP scope and explicit exclusions.
- [ ] Costed plan and named delivery owners.
- [ ] Buyer/supplier pilot evidence and selected categories.
- [ ] Legal/provider risk register with owners and mitigations.
- [ ] Architecture and security design approved.
- [ ] No unresolved critical issue that makes pilot operation unlawful or unsafe.

## Upcoming milestones

| Stage | Planned dates | Status | Exit evidence |
|---|---|---|---|
| Month 2 — Secure platform and role-based workspaces (G2) | 14 Jan–13 Feb 2027 | Not started | Tenant isolation, permission segregation, audit and CI evidence |
| Month 3 — Supplier verification, catalogue and discovery (G3) | 14 Feb–13 Mar 2027 | Not started | Reviewed supplier/listing workflow, privacy and moderation tests |
| Month 4 — Buyer sourcing, RFQs, quotations and messaging (G4) | 14 Mar–13 Apr 2027 | Not started | End-to-end RFQ/quote journey, privacy, versioning and abuse controls |
| Month 5 — Tradeshift Live, trade coordination and Business Hub (G5) | 14 Apr–13 May 2027 | Not started | Managed live-demo proof, consent, PO snapshots and operational playbooks |
| Month 6 — Security, controlled pilot and launch decision (G6) | 14 May–13 Jun 2027 | Not started | Security, restore, support, legal and pilot acceptance evidence |

## Current-state correction — 13 December 2026

This section supersedes historical session-log statements below that PR #1 remains unmerged or that application development remains frozen. Historical entries are retained as an audit trail and must not be read as current status.

- PR #1 merged into `main`: `c49adcbf4f3f081be77d081725004fb7a128add6`; exact PR-head CI run `49135929324` succeeded. Local review recorded 22 passing unit tests, repository validation and `git diff --check`; `actionlint` was unavailable and skipped.
- PR #3 merged the weekly roadmap and governance reconciliation: `0493b2ec8618eed70451e8f3233b225273eed001`.
- PR #4 merged bounded Markdown-link validator hardening: `8a64478c0091aa8fb592899df0662bb34283ef80`.
- GitHub `main` and the local `main` working copy were verified at `8a64478c0091aa8fb592899df0662bb34283ef80` on 13 December 2026; local working tree was clean. The preservation stash remains retained and unapplied.
- D-034 supersedes the D-030 application freeze. Application development may proceed within approved scope; component CI is added as approved scaffolds are delivered.
- Repository-bootstrap CI is implemented and integrated. Full application CI/CD, Android/browser/backend build-test jobs, artifact publication and staged delivery remain incomplete.
- Month 1 formal start is 14 December 2026. As of this review, Month 1 is not started, Week 1 is planned/prepared, and G1 is not passed. Documentation prepared before the start date is not completion evidence.

## Week 1 preparation baseline — 13 December 2026

- Prepared a draft scope, journey catalogue and role matrix for Week 1 review in `docs/product/WEEK_1_SCOPE_AND_JOURNEYS.md`.
- Identified stale current-status wording in this tracker and the original D-009 architecture row; proposed corrections are included in the governance baseline pull request.
- The product owner has directed that Week 1 work is now underway. Week 1 is recorded as **in progress**; pre-prepared documents remain drafts until reviewed and accepted. No Week 1 deliverable or Month 1 gate is marked complete.

## Week 1 baseline approval — 13 December 2026

- Product owner approved the six principal user journeys (J-01 to J-06) and ten-role model in `docs/product/WEEK_1_SCOPE_AND_JOURNEYS.md` as the official Week 1 review baseline.
- The four-division product scope, draft MVP capabilities, explicit exclusions and cross-cutting organisation/access principles are accepted as the starting point for Week 1 governance review.
- Changes remain permitted during review; proposed amendments must be recorded with rationale and decision ownership.
- This approval is a governance baseline only. It does not approve implementation, technology/provider choices, budget, legal positions, paid provisioning or production deployment.
- Week 1 is now **in progress** under the product owner's direction. Baseline approval does not complete the week's deliverables. Month 1 foundation work is in progress; G1 remains pending and not passed.

## Session log

### 13 December 2026 — Local repository connection verified
- Repaired Modify permissions on `D:\\2026 projects\\Tradeshift` after confirming the directory inherited read/execute-only permissions.
- Successfully cloned `https://github.com/Pedurabo/TradeShift.git` into the project folder.
- Verified `origin` fetch/push URLs, current branch `main`, clean working tree synchronized with `origin/main`, and HEAD `0ef21a4` (`Record roadmap-required Android and browser scope`).
- No application implementation, dependency selection, external provisioning or milestone completion claimed.

### 13 December 2026 — Governance and development handover
- Re-read the Vision Board, revised six-month Roadmap, Product Requirements and Decision Register.
- Confirmed Android Studio / Kotlin / Jetpack Compose / PowerShell as the development workflow.
- Confirmed that the old Next.js/Prisma implementation proposal is superseded and must not silently drive implementation.
- Corrected the README so it no longer presents the superseded stack as a locked decision.
- Recorded this tracker as the live milestone/status record.
- No milestone marked complete; no implementation or external provisioning claimed.
- Confirmed from the existing roadmap and recorded as D-029: Android and browser experiences are both in the six-month release; browser portals will not be deferred.

## Change log

| Date | Change | Evidence |
|---|---|---|
| 13 Dec 2026 | Initial progress tracker created; Month 1 correctly recorded as not started and G1 as not passed | This commit and Decision Register D-024–D-028 |
| 13 Dec 2026 | README aligned with Android development direction and unresolved architecture decisions | README commit |
| 13 Dec 2026 | Confirmed Android plus browser client surfaces from the existing Month 2 roadmap; recorded D-029 | Decision Register commit |


### 13 December 2026 — Application development frozen; DevOps/CI-CD prioritised
- Product owner directed that application feature development be frozen while software-engineering practices and the CI/CD pipeline are established.
- Recorded D-030 through D-033: application freeze, DevOps-first integration, GitHub Actions as proposed orchestration, and mandatory quality/security gates.
- Repository inspection found no .github directory or existing GitHub Actions workflow at the current main revision. The repository root currently contains README.md and docs/.
- Android Studio 2026.2.3.6 and its bundled OpenJDK 25.0.4.1 were verified; Android SDK and ADB are present. Local Git trust was configured for the exact project directory; the local status showed an untracked .idea/ directory, which is local IDE metadata and must not be committed by default.
- CI/CD design and implementation are now the active workstream. Application features, paid infrastructure and production deployment remain frozen.
- At this earlier point in the 13 December work session, no CI workflow had yet been implemented or run. Subsequent entries record its implementation and execution. No milestone or gate was marked complete.


### 13 December 2026 — Engineering and CI/CD baseline documents created
- Re-reviewed the Vision Board and current six-month Roadmap before continuing the DevOps-first workstream.
- Added `docs/engineering/ENGINEERING_STANDARDS.md` covering repository governance, branching, PR review, commit conventions, architecture boundaries, testing, security, data handling and release discipline.
- Added `docs/devops/CI_CD_STRATEGY.md` defining PR validation, main-branch integration, artifact traceability, staged delivery controls and the implementation sequence.
- Updated README documentation navigation and the active workstream table.
- At the time these baseline documents were created, branch protection and executable CI were still pending. Subsequent entries record workflow implementation, successful and negative test runs, and verified main-branch protection.
- The first executable workflow must validate the repository as it exists today. Android/browser/backend build jobs remain pending approved architecture and actual application scaffolds.
- No production deployment, paid provisioning, application feature implementation or milestone completion is claimed.


### 13 December 2026 — Repository-bootstrap CI implementation started
- Re-read the Vision Board, current revised Roadmap, Decision Register, Engineering Standards and CI/CD Strategy before implementation.
- Created feature branch `ci/repository-bootstrap` from the verified `main` baseline; application feature freeze remains in force.
- Added a pull-request and main-branch GitHub Actions workflow with explicit read-only permissions, a SHA-pinned checkout action, disabled persisted checkout credentials, concurrency cancellation and a bounded job timeout.
- Added a Python standard-library validator for tracked Markdown local links, workflow security guardrails and selected high-confidence credential/private-key patterns.
- Added unit tests for Markdown target extraction, broken-link detection, action SHA pinning and rejection of the privileged `pull_request_target` trigger. The broken-link test uses a temporary directory so the intentionally invalid sample is not itself committed as a Markdown document.
- PR #1 (https://github.com/Pedurabo/TradeShift/pull/1) triggered GitHub Actions run 49126882550 and passed all steps. After the evidence updates, the latest PR head commit also passed run 49127071010.
- A separate temporary PR #2 introduced a deliberately broken local Markdown link. Run 49126951547 failed specifically at the repository-validation step while its unit tests passed; PR #2 was then closed unmerged. This demonstrates the validator's failure path. (https://github.com/Pedurabo/TradeShift/actions/runs/49126951547)
- Historical observation from the initial connector-based inspection, before branch protection was configured. Superseded on 13 December 2026: main-branch protection was enabled and independently verified through GitHub CLI. See the later CI security hardening and branch protection verification entry.
- At that historical point, the workflow had not been merged. The later branch-protection verification is recorded below; PR integration remains pending.


### 13 December 2026 — Repository CI positive and negative execution evidence
- PR #1: GitHub Actions run `49126882550` completed successfully. Checkout, Python runtime, validator unit tests, and tracked Markdown/workflow-security/secret-hygiene validation all passed.
- PR #2: a separate temporary draft PR introduced a deliberately broken local Markdown link. Run `49126951547` completed with failure at the repository validation step; unit tests passed. The PR was closed without merging, so the invalid document was not introduced into `main`.
- Historical observation from the initial connector-based inspection. The later GitHub CLI verification supersedes this result: strict required status checks, the `Repository validation` context and administrator enforcement are enabled; force pushes and branch deletion are disabled.
- The bootstrap pipeline has demonstrated both success and failure behaviour on pull requests. The main PR remains open and unmerged pending review. Application feature freeze remains in force; no milestone is complete.


### 13 December 2026 — CI evidence documentation revalidated
- Updated the PR branch tracker and CI/CD strategy with the positive and negative workflow execution evidence.
- The documentation update triggered another PR workflow run, `49127071010`, which completed successfully against head commit `b37729f8f1440cdd5d1a0ef4f39b14a496f5f1f7`.
- PR #1 remains open and unmerged pending product-owner review. The CI check is passing on its latest head.


**Final-head validation:** GitHub Actions run `49127220695` completed successfully for final PR head `7de9342f047558f508990c6015c53e536e5f58f0`. All workflow steps passed.


### 13 December 2026 — Final CI branch-head validation
- GitHub Actions run `49127220695` completed successfully for PR #1 head commit `7de9342f047558f508990c6015c53e536e5f58f0`.
- The positive and negative test evidence is now recorded. PR #1 remains open and unmerged for review.

### 13 December 2026 — CI security hardening and branch protection verification

- Extended the repository validator to inspect permission mappings at workflow and job level and reject write permissions, including `id-token: write`.
- Required an explicit top-level permissions mapping with `contents: read`.
- Added detection for fine-grained GitHub personal access token patterns and additional high-confidence credential formats.
- Added regression coverage for permission escalation, missing permissions, exposed workflow secrets, unpinned actions, repository path traversal and credential detection.
- Local verification: 12 unit tests passed. Repository validation passed for 17 Markdown files, 1 workflow file and 20 tracked files.
- `git diff --check` completed successfully. Windows line-ending conversion warnings were informational.
- Main branch protection was independently verified through GitHub CLI: strict required status checks enabled; `Repository validation` required; administrator enforcement enabled; force pushes and branch deletion disabled.
- PR #1 remains open and unmerged. The security-hardening changes and documentation reconciliation are pending commit, push and a fresh GitHub Actions run.
- Markdown validation currently covers inline Markdown links; reference-style Markdown links and HTML links remain outside its implemented coverage.
- No roadmap milestone or gate is marked complete. Application development remains frozen while the DevOps-first workstream continues.

### 13 December 2026 — Fresh CI evidence verified

- Commit `a148d1f0045529a321e64caaea43dcd25de0c700` was confirmed on the remote `ci/repository-bootstrap` branch and as PR #1's head.
- GitHub Actions run `49128912966` completed with conclusion `success` for that exact commit.
- Workflow: `Repository CI`.
- Required PR status check: `Repository validation` — successful.
- GitHub reported zero cancelled, failing, skipped, or pending checks.
- PR #1 remains open and unmerged. No merge was performed.
- This verifies the repository validation workflow and its required-check integration for this feature-branch revision. It does not establish that the full application CI/CD pipeline is complete.
- Application feature development remains frozen pending completion and review of the approved DevOps/CI-CD work.
- No roadmap gate or delivery milestone is marked complete by this evidence alone.

Evidence:
- CI run: https://github.com/Pedurabo/TradeShift/actions/runs/49128912966
- Pull request: https://github.com/Pedurabo/TradeShift/pull/1

### 13 December 2026 — Expanded repository validator hardening (local and remote verification)

- Expanded the repository validator's regression suite from 12 to 22 tests.
- Markdown link extraction now handles nested parentheses and angle-bracket destinations and excludes image destinations.
- Workflow guardrails now test explicit permission mappings, prohibit write permissions, require top-level `contents: read`, reject `pull_request_target`, detect common secret-context expression forms, and require full SHA pins for external actions.
- Secret-pattern scanning now skips detected binary files, reports oversized text files that exceed the 1 MB scan limit, and reports inspection errors rather than silently ignoring unreadable text files.
- Local unit tests: 22 passed.
- Full repository validation passed: 17 Markdown files, 1 workflow file and 20 tracked files inspected.
- `git diff --check` passed. Windows LF-to-CRLF conversion warnings were informational.
- Commit `42e242b6ab0431be5daba688b42a8e441ef18bb3` was pushed to `ci/repository-bootstrap` and verified as PR #1 head. GitHub Actions run `49131173091` completed successfully against that exact commit.
- The workflow permission and Markdown checks remain lightweight pattern-based checks, not full YAML or Markdown parsers. Secret detection is a limited pattern scan, not comprehensive secret scanning.
- Required PR check `Repository CI/Repository validation` passed. PR #1 remains open and unmerged. No roadmap milestone or gate is marked complete. Application feature development remains frozen.

## 13 December 2026 — Application build/test matrix design

- Added `docs/devops/BUILD_TEST_MATRIX.md` defining the planned Android, browser, backend, shared-domain/contracts, database and repository validation matrix.
- Reviewed the authoritative Vision Board and delivery roadmap on `main` before defining the matrix.
- Preserved the six-month Android and browser product scope; neither experience is deferred.
- Preserved the modular-monolith direction and left backend framework and persistence choices for Month 1 approval.
- Documented execution, least-privilege, test isolation, migration safety, artifact and release-control requirements.
- No application scaffold, framework, dependency, build job, deployment workflow or production infrastructure was introduced.
- Existing repository-bootstrap CI remains the only implemented workflow. Application component jobs remain pending real scaffolds and approved toolchains.
- This is a design/documentation deliverable only. It does not complete full application CI/CD, operational readiness, Month 1 or G1. No roadmap gate is marked complete.

### 13 December 2026 — Checkout action update and latest CI verification

- Updated the repository workflow to `actions/checkout` v7.0.1, pinned to full commit SHA `3d3c42e5aac5ba805825da76410c181273ba90b1`.
- The updated action uses the Node.js 24 runtime.
- Local unit tests: 22 passed.
- Repository validation passed: 18 Markdown files, 1 workflow file and 21 tracked files inspected.
- Workflow file ending normalised; `git diff --check` passed.
- Commit `ec9c890110ea97f3f65106d75ca5991c683bf378` passed GitHub Actions run `49133046034` against the exact commit.
- PR #1 remains open and unmerged. No application code or deployment configuration was changed.
- Repository-bootstrap CI is verified; full application CI/CD, Month 1 and G1 remain incomplete.


### 13 December 2026 — CI bootstrap accepted; application development resumed
- Product owner directed that work return to application development rather than continue local CI-validator hardening.
- Recorded D-034, superseding the application-development freeze in D-030.
- Repository-bootstrap workflow evidence: GitHub Actions run 49133552430 completed successfully for PR #1 head commit d0642d4705cc03520f25a669146f23512a64e0bd.
- PR #1 remains open and unmerged; no merge was performed. The workflow is on the PR branch and its integration into main is pending.
- Status boundary: repository-bootstrap CI is established; full application CI/CD is not complete. Android, browser, backend, database/shared-contract checks, trusted artifacts and delivery stages remain to be implemented as the real product foundations are built.
- Application development is now the active workstream. First priority is Month 1 architecture and security design for identity, organisation tenancy, RBAC and audit, while preserving Android and browser client scope.
- No production deployment, paid provider provisioning or production credentials authorised.


### 13 December 2026 — PR #1 merged and weekly roadmap established

- PR #1 was merged into main after explicit product-owner approval.
- Merge commit: c49adcbf4f3f081be77d081725004fb7a128add6.
- Exact PR-head CI run 49135929324 succeeded. Local review verified 22 unit tests, repository validation and git diff check. actionlint was unavailable and was not counted as passed.
- Replaced the competing legacy roadmap with one operative six-month plan containing weekly work packages, dates, deliverables and G1–G6 acceptance criteria.
- Month 1 remains not started; G1 remains not passed. Weekly scheduling is not evidence of completed work.
- No application code, dependency stack, database, hosting provider, paid service or production deployment was selected or changed.


### 13 December 2026 — J-01 walkthrough: buyer organisation membership decision

- Product owner approved the buyer-organisation membership rule for J-01.
- A user who creates a buyer organisation becomes its initial Buyer owner/admin.
- Joining an existing buyer organisation requires an invitation or approval of a join request by an existing authorised Buyer owner/admin; registration alone grants no existing-organisation membership.
- Buyer owner/admin users may invite, approve and remove members within their organisation. Membership creation, invitation, approval and removal must be audited.
- Recorded as decision D-037 and incorporated into `docs/product/WEEK_1_JOURNEY_WALKTHROUGHS.md`.
- J-01 remains in progress: the decision closes the membership-authority question as presented, but other J-01 open questions and exception paths still require review. No Week 1 deliverable or Month 1 gate is declared complete.
- No technology/provider, detailed identity or permission implementation, budget, legal position, application code or deployment was authorised.

### 13 December 2026 — J-01 public discovery and registration boundary approved

- Product owner approved the public discovery and registration boundary: public supplier profiles and published products are browsable without an account; an account is required to save suppliers/products; creating or submitting an RFQ requires an account and approved buyer-organisation membership; public visitors cannot access private buyer or supplier information.
- Recorded as decision D-038 and incorporated into the J-01 walkthrough.
- The account/registration boundary question is closed. Minimum buyer-organisation profile requirements, saved-list MVP priority, eligibility/duplicate checks, public supplier review disclosures and remaining exception/abuse controls remain open.
- J-01 remains in progress. No Week 1 deliverable or Month 1 gate is marked complete.
- This is a business-rule decision only; no identity provider, technical implementation, detailed permission model, budget, legal position, application code or deployment is authorised.


### 13 December 2026 — J-01 remaining product-owner resolutions approved

- Product owner approved all six proposed J-01 resolutions J01-01 through J01-06.
- Recorded D-039: minimum buyer organisation profile is organisation name, country of operation and organisation type before RFQ creation; additional details may be progressive; no universal documentary verification prerequisite is created.
- Recorded D-040: any registered user may create a buyer organisation, subject to duplicate detection and abuse controls; creation is not verification or legal validation.
- Recorded D-041: personal saved suppliers/products are Should-have, not launch-critical MVP; if provided, saving requires an account under D-038.
- Recorded D-042: public supplier review disclosures may include review status, scope, category and last-reviewed date; evidence and internal reviewer notes remain private; disclosures are not guarantees.
- Recorded D-043: preserve existing RFQs and historical quotations on supplier suspension/unpublication; remove unpublished products from public discovery; prevent suspended suppliers from new participation/relevant new commercial actions; notify affected buyers and retain authorised historical access.
- Recorded D-044: require email verification before buyer-private activity and provide registration/RFQ abuse controls, duplicate organisation detection, reporting and staff review. Exact thresholds and technical mechanisms remain undecided.
- Updated the J-01 walkthrough and decision register to reflect these approvals. Remaining J-01 work is limited to detailed exception paths, operational ownership and acceptance evidence; J-01 is not declared complete.
- These are product/business-rule decisions only. No technical/verification provider, implementation, detailed permission matrix, legal verification/compliance, retention period, service level, budget, paid provisioning or deployment is approved. Legal/statutory matters remain subject to qualified specialist review.
- Week 1 has not been marked complete; Month 1 remains not started and G1 remains not passed.

### 13 December 2026 — J-01 exception handling and acceptance decisions approved

- Product owner approved the proposed J-01 exception outcomes, operational responsibility boundaries and acceptance evidence.
- Recorded D-045: pending/denied membership, wrong organisation context, supplier suspension/unpublication, no suitable supplier, abandoned RFQ drafts, failed submission/connectivity and duplicate/suspicious organisation outcomes.
- Recorded D-046: operational responsibility boundaries for Buyer owner/admin, onboarding reviewer, moderator, customer-success/trade-support, platform administrator and auditor roles.
- Recorded D-047: evidence required for public/private access boundaries, membership gating, organisation-context isolation, D-043 enforcement, RFQ ownership/retry integrity and auditability.
- Updated the J-01 walkthrough to replace stale open questions with the approved business outcomes and to clarify that saved lists are Should-have, not launch-critical MVP.
- J-01 remains in progress. No technical implementation, detailed permission matrix, legal determination, service level, budget, paid provisioning or deployment is authorised by these decisions.
- Week 1 begins 14 December 2026; this approval on 13 December is preparation and does not complete the Week 1 deliverable, Month 1 or G1.


### 13 December 2026 — J-01 acceptance-test specification drafted

- Prepared `docs/product/J01_ACCEPTANCE_TEST_SPEC.md` as a reviewable test-design artefact derived from approved decisions D-037 through D-047.
- Defined 22 acceptance scenarios covering public/private boundaries, registration and email verification, organisation membership/context isolation, duplicate safeguards, supplier suspension/unpublication, RFQ draft/submission/retry behaviour, auditability and role boundaries.
- Added synthetic fixture guidance, cross-cutting checks, execution-record template, traceability and proposed J-01 completion criteria.
- Status: draft specification only. No scenarios have been executed; no application implementation, test environment or production data was used or authorised.
- J-01 remains in progress pending architecture/security/permission design, approved non-production test environment, execution evidence, defect resolution and explicit product-owner acceptance.
- PR #10 merged; local `main` synchronised through merge commit `42d3c543ee240dc20da6d0824ae296603f1374e5`. Post-merge CI status is tracked separately and is not assumed from PR-head CI.


### 13 December 2026 — J-02 supplier onboarding walkthrough drafted

- Expanded the J-02 journey into a reviewable supplier onboarding, evidence-review and product-publication walkthrough.
- Clarified the separation between supplier review and product-listing moderation; documented candidate actors, organisation context, baseline flow, records, privacy/role boundaries, exceptions, acceptance-evidence expectations and open product-owner/specialist questions.
- Status: draft only. Supplier categories, evidence standards, verification providers, review outcomes, expiry/appeal policy, publication rules, retention/legal requirements and technical design remain unresolved.
- No supplier verification, legal determination, test execution, application implementation, provider selection, paid provisioning or deployment is claimed or authorised.
- PR #11 (J-01 acceptance-test specification) was merged into main after review (merge commit dd65dcc9e93c90351a6d4b324c3b85c2879278c3). Its acceptance scenarios remain unexecuted; J-01 remains in progress.
- Week 1 begins 14 December 2026. This preparation on 13 December does not complete Week 1, Month 1 or G1.
- PR #12 required reconciliation after PR #11 advanced main. The J-02 walkthrough was reapplied to the updated main baseline while preserving the J-01 acceptance-specification references and progress record.


## Current-state reconciliation — 13 December 2026 (PR #13)

- GitHub `main` was independently verified at merge commit `4942b64229e0fbd7b612ffcde3fc7001afbaebc1`.
- PR #13 merged the reconciled J-02 supplier onboarding/product-publication walkthrough, preserving PR #11's J-01 acceptance-test specification references and progress history.
- PR #12 was closed unmerged as superseded after its branch conflicted with the PR #11 main-branch update. Its J-02 work was carried forward in reconciled form by PR #13; no J-02 content was intentionally discarded.
- The PR #13 head CI run `49149081774` completed successfully. A separate post-merge push run for the merge SHA was not verified; do not infer it from the PR-head result.
- The local working copy was last reported at the earlier PR #10 merge commit. Its fast-forward to the current remote `main` has not yet been confirmed. The preservation stash remains untouched.
- Drafted `docs/product/J02_ACCEPTANCE_TEST_SPEC.md` with 25 scenarios covering supplier privacy/isolation, application ownership, reviewer scope, evidence handling, separate supplier review and listing moderation, publication, D-043 preservation and auditability. Policy-dependent scenarios are explicitly blocked pending approval.
- J-02 walkthrough and acceptance-test specification remain draft artefacts. No supplier checks, test execution, implementation, provider selection, paid provisioning or deployment is claimed.
- Week 1 begins 14 December 2026. This preparation does not mark Week 1, Month 1 or G1 complete.


## Current-state reconciliation — 13 December 2026 (PR #14)

- PR #14 merged the J-02 acceptance-test specification and tracker reconciliation. GitHub `main` was verified at merge commit `0172cb09468e83dd6edd0f6d75b26f4db3088077`.
- The PR-head Repository CI run `49157034284` completed successfully, including the repository validator and Markdown/workflow/secret-hygiene validation. A separate post-merge push workflow run for the merge SHA was not returned; post-merge CI is therefore not claimed.
- `docs/product/J02_ACCEPTANCE_TEST_SPEC.md` contains 25 draft scenarios. Policy-dependent scenarios remain blocked pending product-owner/specialist decisions. No J-02 tests were executed.
- Drafted `docs/product/J03_RFQ_QUOTATION_WALKTHROUGH.md` as the next detailed journey artefact. It covers RFQ draft and issue, invitations, supplier quote versions, clarifications, comparison, sourcing decisions, privacy, exceptions and open policy questions. It is a draft only.
- Linked the detailed J-03 walkthrough from `docs/product/WEEK_1_JOURNEY_WALKTHROUGHS.md`.
- No application implementation, supplier verification, acceptance-test execution, provider selection, paid provisioning or deployment is claimed.
- Week 1 formally begins 14 December 2026. Week 1, Month 1 and G1 remain not started/not passed as of this preparation record.
- Local `main` synchronisation after PR #14 is not confirmed; the preservation stash remains untouched.


## Current-state reconciliation — 13 December 2026 (PR #15)

- PR #15 merged the detailed J-03 buyer RFQ and supplier quotation walkthrough, linked it from the Week 1 journey index and reconciled this tracker. GitHub `main` was verified at merge commit `5688d8eb6a9899e9beddc5b921d9ef6cdd7c0a92`.
- The PR-head Repository CI run `49157320328` completed successfully, including the repository validator and Markdown/workflow/secret-hygiene validation. No separate post-merge push run for the merge SHA was returned; post-merge CI is not claimed.
- J-03 detailed walkthrough remains a working draft. RFQ visibility, field requirements, invitation behaviour, quote revision/withdrawal, clarification scope, comparison and award rules remain open for product-owner review.
- Drafted `docs/product/J03_ACCEPTANCE_TEST_SPEC.md` with 30 scenarios covering RFQ privacy/ownership, invitations, supplier isolation, quote submission/version history, clarifications, comparison, sourcing decisions, D-043 preservation and auditability. Policy-dependent scenarios are explicitly blocked pending decisions. No J-03 tests were executed.
- J-02 acceptance specification remains draft; its 25 scenarios have not been executed. J-02 supplier categories, evidence standards, reviewer policy and publication rules remain open.
- No application implementation, supplier verification, test execution, provider selection, paid provisioning or deployment is claimed.
- Week 1 formally begins 14 December 2026. Week 1, Month 1 and G1 remain not started/not passed as of this preparation record.
- Local `main` synchronisation after PR #15 is not confirmed; the preservation stash remains untouched.


## Current-state reconciliation — 13 December 2026 (PR #16)

- PR #16 merged the J-03 acceptance-test specification and tracker reconciliation. GitHub `main` was verified at merge commit `c1fb9a24cb449487b6db132ffe4a9e4642fdaf56`.
- The PR-head Repository validation check `151218283521` completed successfully in workflow run `49157480076`. No separate post-merge push workflow run for the merge SHA was returned; post-merge CI is not claimed.
- `docs/product/J03_ACCEPTANCE_TEST_SPEC.md` contains 30 draft scenarios. Policy-dependent scenarios remain blocked pending decisions; no J-03 tests were executed.
- Drafted `docs/product/J04_DEMO_TRADE_COORDINATION_WALKTHROUGH.md` covering event proposal/approval, audience access, managed live-session moderation, default-off recording, J-03 sourcing linkage, PO snapshot references, trade documents and milestones.
- Linked the detailed J-04 walkthrough from `docs/product/WEEK_1_JOURNEY_WALKTHROUGHS.md`. J-04 remains a draft; provider selection, recording/consent, moderation and trade-record policies remain open.
- J-02 and J-03 acceptance specifications remain unexecuted drafts. No application implementation, supplier verification, provider selection, paid provisioning or deployment is claimed.
- Week 1 formally begins 14 December 2026. Week 1, Month 1 and G1 remain not started/not passed as of this preparation record.
- Local `main` synchronisation after PR #16 is not confirmed; the preservation stash remains untouched.


## Current-state reconciliation — 13 December 2026 (PR #17)

- PR #17 merged the detailed J-04 product demonstration and trade coordination walkthrough and linked it from the Week 1 journey index. GitHub `main` was verified at merge commit `3ef088280a949261c215d84b0b9214ffca5e7922`.
- PR-head Repository validation and the separate post-merge push workflow run `49157697021` both completed successfully.
- J-04 remains a working draft. Event eligibility, audience access, moderation operations, provider selection, recording/consent, PO snapshot semantics and milestone verification remain unresolved.
- Drafted `docs/product/J04_ACCEPTANCE_TEST_SPEC.md` with 32 scenarios covering proposal/approval, audience access, moderation, default-off recording, J-03 linkage, PO snapshots, trade documents/milestones and auditability. Policy-dependent scenarios remain blocked; no J-04 tests were executed.
- J-02 and J-03 walkthroughs/specifications remain draft artefacts; their acceptance scenarios have not been executed. Product-policy dependencies remain open.
- No application implementation, supplier verification, provider selection/provisioning, live event, recording, paid provisioning or deployment is claimed.
- Week 1 formally begins 14 December 2026. Week 1, Month 1 and G1 remain not started/not passed as of this preparation record.
- Local `main` synchronisation after PR #17 is not confirmed; the preservation stash remains untouched.


## Current-state reconciliation — 13 December 2026 (PR #18 and J-05/J-06 review preparation)

- PR #18 merged `J04_ACCEPTANCE_TEST_SPEC.md` (32 draft scenarios) and tracker reconciliation. GitHub `main` was verified at merge commit `b42fc22feeb234154d8e4cbd8443107d516f4dd5`.
- PR-head Repository validation check `151219366269` in run `49157814447` completed successfully. No separate post-merge push workflow run for the PR #18 merge SHA was returned; post-merge CI is not claimed.
- Added detailed J-05 Business Hub managed-service walkthrough and a 28-scenario draft acceptance specification.
- Added detailed J-06 staff review/moderation/support walkthrough and a 28-scenario draft acceptance specification.
- Added `docs/product/WEEK_1_REVIEW_PACKAGE.md`, consolidating all six journeys, acceptance-specification counts, cross-journey invariants, open product/legal/security/commercial decisions, evidence requirements and Week 1 review agenda.
- Updated `WEEK_1_JOURNEY_WALKTHROUGHS.md` to link J-05/J-06 drafts and correct journey review statuses, including the superseded PR #12 reference for J-02 (reconciled work merged through PR #13).
- J-05/J-06 walkthroughs and acceptance specifications are drafts. No J-05/J-06 tests were executed. The consolidated package is ready for product-owner review but is not evidence that the review occurred.
- Across J-01 through J-06, acceptance specifications contain 22, 25, 30, 32, 28 and 28 proposed scenarios respectively (165 total); none have been executed. Policy-dependent scenarios remain blocked pending recorded decisions.
- No application implementation, provider selection/provisioning, customer service commitment, paid provisioning or production deployment is claimed.
- Week 1 begins 14 December 2026. As this record is dated 13 December, Week 1 and Month 1 have not started and G1 has not passed.
- Local `main` synchronisation after PR #18 is not confirmed; the preservation stash remains untouched.


## Current-state reconciliation — 13 December 2026 (PR #19)

- PR #19 merged the J-05 and J-06 detailed walkthroughs, their acceptance-test specifications, the consolidated `WEEK_1_REVIEW_PACKAGE.md`, journey-index links and this tracker reconciliation. GitHub `main` is verified at merge commit `b82c603c7a761d07c12b99e898336cd5d883ac14`.
- PR-head Repository validation check `151221063586` completed successfully. No separate post-merge push workflow run for the PR #19 merge SHA was returned; post-merge CI is not claimed.
- The six-journey review package records 165 proposed acceptance scenarios: J-01 22, J-02 25, J-03 30, J-04 32, J-05 28 and J-06 28. None have been executed.
- J-05 and J-06 walkthroughs/specifications remain drafts awaiting product-owner and relevant operational/specialist review. Commercial, payment, staff-governance, permission, privacy and legal decisions remain open where identified in the package.
- The consolidated Week 1 review package is ready for review; it does not evidence that the review occurred or that Week 1 exit criteria are met.
- No application implementation, acceptance-test execution, provider selection/provisioning, customer service commitment, paid provisioning or production deployment is claimed.
- Week 1 begins 14 December 2026. As this record is dated 13 December, Week 1 and Month 1 have not started and G1 has not passed.
- Local `main` synchronisation after PR #19 is not confirmed; the preservation stash remains untouched.


## Current-state reconciliation — 13 December 2026 (PR #20)

- PR #20 updated this tracker to reflect the PR #19 merge and the six-journey review package. GitHub `main` is verified at `b8b1aada24e9ee1c83809009dc0cf8474cf5fff7`.
- PR-head Repository validation check `151221344216` in run `49158428735` completed successfully. No separate post-merge push run for the PR #20 merge SHA was returned.
- Corrected the J-02 walkthrough reference in `WEEK_1_REVIEW_PACKAGE.md`: the detailed J-02 walkthrough is section 2 of `WEEK_1_JOURNEY_WALKTHROUGHS.md`, not a separate standalone walkthrough file.
- No change to journey scope, approval status or test-execution status.


## Current-state reconciliation — 13 December 2026 (Week 1 decision preparation)

- PR #21 merged the J-02 reference correction and tracker reconciliation; GitHub `main` was verified at `b401add4c46a13418a6af3344040fdd7982e6523`.
- Prepared `docs/product/WEEK_1_OPEN_DECISION_WORKLIST.md` with 27 prioritised open decision items, proposed accountable roles, specialist contributors, dependencies, review sequence and blocked-work boundaries. W1-OD identifiers are tracking references, not approved Decision Register IDs.
- Linked the worklist from `WEEK_1_REVIEW_PACKAGE.md`.
- Proposed roles are not named appointments. No new decision is approved by this worklist; formal outcomes must be entered in `docs/DECISIONS.md` through the repository review process.
- P0 items focus on accountable decision ownership, organisation/role and object boundaries, pilot category, supplier evidence/review, moderation, staff governance, sensitive-data access and audit evidence.
- P1 items cover RFQ/quotation, live-event and recording policy, PO/milestone semantics, managed-service commercial and delivery rules, operational queues, notifications, data lifecycle and incident escalation.
- P2 items cover pilot participant evidence, budget/capacity re-costing, provider evaluation and legal/company/trade readiness.
- This is decision preparation only. No acceptance tests were executed; no provider was selected or provisioned; no application implementation, customer commitment or deployment is claimed.
- Week 1 starts 14 December 2026; Month 1 and G1 remain not started/not passed.
- Local `main` synchronisation is not confirmed; the preservation stash remains untouched.


## Current-state reconciliation — 13 December 2026 (P0 decision briefs)

- PR #22 merged the 27-item prioritised Week 1 open decision worklist. GitHub `main` was verified at `3a0391dff0c7822faf545a433eaee314e00d7d78`.
- PR #22 PR-head Repository validation passed (run `49160624535`, job `151228405097`); separate post-merge push CI run `49160655767`, job `151228508785`, also completed successfully.
- Prepared `WEEK_1_P0_DECISION_BRIEFS.md` for W1-OD-001 through W1-OD-010. Each brief contains a recommended default, alternatives, rationale, required evidence, dependencies and specialist-review notes.
- The P0 recommendations are not decisions. No new D-ID is assigned and `docs/DECISIONS.md` is not amended by this preparation.
- No named decision owner or specialist has been appointed by the worklist; role labels are proposed accountability suggestions only.
- No acceptance tests were executed, no technical/provider selection or paid provisioning occurred, and no implementation, customer commitment or deployment is claimed.
- Week 1 begins 14 December 2026; Month 1 remains not started and G1 has not passed.
- Local `main` synchronisation remains unverified; the preservation stash remains untouched.


## Current-state reconciliation — 13 December 2026 (P1 decision preparation)

- PR #23 merged P0 decision briefs W1-OD-001–010. GitHub `main` is verified at `113ae32ec99cfa5de8cd1de00ba416c8e69775de`.
- PR #23 PR-head Repository validation passed (run `49160834124`, job `151229083221`). No separate post-merge push workflow run for the PR #23 merge SHA was returned at this review.
- Prepared `WEEK_1_P1_DECISION_BRIEFS.md` for W1-OD-011–023, covering RFQ/quotation rules, Tradeshift Live, PO/milestone semantics, managed services, operations, notifications, data lifecycle and incident handling.
- Linked the P1 briefs from the open decision worklist and consolidated Week 1 review package.
- All P0/P1 briefs remain recommendations. No new Decision Register decisions, named appointments, legal/financial/security determinations or provider selections have been made.
- No acceptance tests were executed, no implementation or paid provisioning occurred, and no customer commitment or production deployment is claimed.
- Week 1 begins 14 December 2026; Month 1 remains not started and G1 has not passed.
- Local `main` synchronisation remains unverified; the preservation stash remains untouched.


## Current-state reconciliation — 13 December 2026 (P2 readiness preparation)

- PR #24 merged P1 decision briefs W1-OD-011–023. GitHub `main` was verified at `6f93d11afbdc8bac186583e0c4dcc97f3f93365c`.
- PR #24 PR-head Repository validation passed (run `49161027166`, job `151229716034`). No separate post-merge push workflow run for the PR #24 merge SHA was returned at this review.
- Prepared `WEEK_1_P2_DECISION_BRIEFS.md` for W1-OD-024–027, covering pilot participant evidence, budget/staffing re-cost, provider due diligence and company/brand/legal/trade readiness.
- Linked P2 briefs from the open decision worklist and consolidated Week 1 review package.
- All 27 W1-OD items now have a proposed decision brief or evidence-planning brief. None has been approved through this work; all remain open pending product-owner and relevant specialist review.
- No acceptance tests were executed, no budget approved, no provider selected/provisioned, no company or brand permission asserted, and no external customer commitment or deployment made.
- Week 1 begins 14 December 2026; Month 1 remains not started and G1 has not passed.
- Local `main` synchronisation remains unverified; the preservation stash remains untouched.


## Week 1 execution — W1-OD-001 accountability review

- Week 1 status corrected to **in progress** following the product owner's direction to begin the Week 1 work now.
- Began W1-OD-001, decision accountability and approval ownership. A dedicated review paper proposes a single product-owner approval authority, delivery coordination, functional/operational owners, specialist advisers and technical recommendation/assurance boundaries.
- W1-OD-001 was **approved as written by the product owner** on 13 December 2026 and recorded as D-048 in `docs/DECISIONS.md`.
- Approval confirms the governance model, not named appointments. Functional/specialist role holders, availability, delegated authority and any spending limits remain to be assigned or confirmed; no company/board appointments or professional delegations are inferred.
- Week 1 documents are being reviewed and accepted as work progresses. Acceptance tests have not been executed merely by preparing their specifications.
- Month 1 foundation work is in progress; G1 remains pending/not passed until its exit evidence is complete and approval is recorded.

### 13 December 2026 — W1-OD-001 approved
- Product owner explicitly approved the accountability and approval-ownership model as written.
- Recorded as D-048 in the Decision Register and linked to the review paper.
- No individual role holders, specialist engagements, spending authority or company appointments were created by this approval.
- Next decision review: W1-OD-002, organisation roles and responsibility matrix.

### 13 December 2026 — W1-OD-002 review preparation
- Prepared `WEEK_1_W1_OD_002_ROLE_RESPONSIBILITY_REVIEW.md` with proposed responsibilities for all ten approved baseline roles, action-level boundaries, context rules, separation-of-duty proposals and six product-owner questions.
- Linked the review paper from the P0 decision brief and open decision worklist.
- W1-OD-002 remains **in review**. The user approved proceeding with the review, not the substantive matrix; no D-ID is assigned and no permissions are approved by this preparation.
- Security review and relevant operational/privacy review remain outstanding. No named staff appointments, implementation permissions, technical access-control design or acceptance-test execution are claimed.


### 13 December 2026 — W1-OD-002 approved
- Product owner explicitly approved the ten-role responsibility matrix as written; recorded as D-049 in `docs/DECISIONS.md`.
- Approval establishes product-level responsibility/context boundaries and separation-of-duty principles. It does not appoint individuals, grant technical permissions, establish legal delegations or authorise implementation.
- Security and relevant operational/privacy/legal review remain required before technical permission design and implementation. Commercial submission/award thresholds, dual-approval controls, emergency access and detailed content-access rules remain open for separate decisions.
- PR #28 merged the review paper; this follow-up records D-049 and reconciles the decision/worklist/tracker status.
- Next decision review: W1-OD-003, object ownership and tenant isolation.

### 14 December 2026 — W1-OD-003 review preparation
- Prepared `WEEK_1_W1_OD_003_OBJECT_OWNERSHIP_TENANT_ISOLATION_REVIEW.md` with a proposed mixed ownership model: organisation-owned private business records by default, explicitly user-owned personal records, and separately assigned case/purpose-scoped staff access.
- The review defines a proposed ownership catalogue for J-01–J-06, cross-tenant access invariants, alternatives, product-owner questions and required security/privacy/domain evidence.
- Linked the review from the P0 decision brief and open decision worklist. W1-OD-003 is **in review**, not approved; no D-ID has been assigned.
- Security, domain/operations and privacy/legal reviews remain pending/required. No technical schema, provider, implementation, customer-data processing or deployment is authorised by this paper.
- Next action: product-owner disposition of the six questions, then specialist review and corresponding decision-record update only if explicitly approved.


### 14 December 2026 — W1-OD-003 approved
- Product owner approved the W1-OD-003 object ownership and tenant isolation recommendations as written; recorded as D-050 in `docs/DECISIONS.md`.
- Approved policy establishes organisation ownership by default for private business records, explicit user ownership for personal records, explicit participant/field scopes for multi-party workflows, and separate case/task/purpose-scoped staff access.
- The decision requires fail-closed organisation context and consistent object-level authorisation across direct IDs, search, attachments, exports, notifications, background jobs, integrations and audit interfaces. Historical access remains conditional on an explicit continuing purpose and separately approved lifecycle rules.
- D-050 is product policy only. Security, domain/operations and privacy/legal review, data-flow/trust-boundary evidence and negative cross-tenant test planning remain required before technical design and implementation. No implementation, customer-data processing or deployment is authorised.
- PR #30 contains the review and decision-record reconciliation; Repository CI run `49164297722` passed for the review branch before the decision-record follow-up changes. Revalidation is required for the updated PR head before merge.
- Next decision review: W1-OD-004, pilot product categories and restricted-category boundaries.

## Week 1 decision review log — 14 December 2026

| Work item | Status | Evidence / next action |
|---|---|---|
| W1-OD-001 | Approved as D-048 | Decision recorded and merged; specialist follow-up remains tracked. |
| W1-OD-002 | Approved as D-049 | Responsibility matrix decision recorded and merged; specialist follow-up remains tracked. |
| W1-OD-003 | Approved as D-050 | Ownership and tenant-isolation policy recorded and merged; specialist review and implementation evidence remain outstanding. |
| W1-OD-004 | Partially decided — D-051 and D-052 | Uganda initial destination market recorded under D-051. D-052 approves two category priorities for validation, basic textiles/apparel as reserve, and interim enhanced-review/prohibited-category baselines. Buyer/supplier evidence, operational assessment and qualified specialist review remain outstanding; no category is open for listings or trading. |
| W1-OD-005 | Approved as D-053 | Product owner approved the risk- and category-based supplier evidence framework with a small common baseline and safeguards for verification claims, controlled alternatives, missing/conflicting evidence, re-review and privacy. Category-specific matrices, qualified legal/trade and privacy review, reviewer procedures, access/audit controls and synthetic test evidence remain outstanding before operational use. No supplier/product/category/listing/transaction is approved. |

W1-OD-004's partial decisions (D-051 and D-052) do not authorise category opening, supplier recruitment commitments, listings, transactions or production changes. The remaining evidence and specialist-review actions stay open; no category may be opened until the stated prerequisites and a further product-owner decision are recorded.

### 14 December 2026 — W1-OD-004 partially decided (D-052)

- Product owner approved non-electrical household/general-use goods and packaging/ordinary business-office supplies as the two priority categories for buyer-demand and supplier-availability validation.
- Basic textiles/apparel are retained as a reserve candidate, not a current priority.
- Product owner approved the enhanced-review and prohibited-category approaches as interim product-policy baselines, subject to qualified specialist review and refinement.
- D-052 records the category priorities and interim boundary baseline; D-051 continues to record Uganda as the sole initial destination market and D-014 the China supplier-recruitment priority.
- W1-OD-004 remains open for buyer-demand evidence, supplier pipeline evidence, category-specific evidence requirements, operational-capacity assessment and qualified legal/trade review.
- No category is authorised for public listings or trading. No individual product/supplier, transaction, customer commitment, paid provisioning or production deployment is approved.
- Week 1 remains in progress; Month 1 remains in progress; G1 has not passed.
- Next: complete evidence and specialist review, then return any required amendments or final category-opening recommendation for product-owner decision.



### 14 December 2026 — W1-OD-005 supplier onboarding evidence review preparation

- Prepared `WEEK_1_W1_OD_005_SUPPLIER_ONBOARDING_EVIDENCE_REVIEW.md` with a proposed risk- and category-based evidence framework and a small common supplier baseline. PR #34 merged the review paper and its worklist/P0-brief links into `main`; PR-head Repository CI run `49169157888` completed successfully.
- The paper covers evidence purpose/applicability, identity and scope matching, source verification, validity, limitations, controlled alternatives, missing/conflicting evidence, re-review triggers, privacy/access controls and required specialist evidence.
- Linked the review from the P0 decision brief and updated the open decision worklist. W1-OD-005 was subsequently approved by the product owner as D-053 on 14 December 2026; the earlier PR #34 merge records the review artefact, while this decision record captures the separate policy approval.
- D-052 priority categories remain validation candidates only. No supplier evidence checklist, supplier approval, category opening, listing, trade activity or legal/compliance determination is authorised.
- Qualified legal/trade and privacy review, category-specific evidence matrix, reviewer procedure and synthetic test cases remain outstanding. W1-OD-006 public supplier-review outcomes and W1-OD-007 listing moderation remain separate decisions.
- Week 1 and Month 1 remain in progress; G1 has not passed. No application implementation, paid provisioning, external commitment or production deployment is claimed.


### 14 December 2026 — Roadmap and Vision Board reconciliation

- Updated the Vision Board and operative Roadmap with the current Week 1 execution position and references to D-048 through D-052.
- Recorded W1-OD-005 initially as a merged review artefact (PR #34); it was subsequently approved as D-053 on 14 December 2026. Specialist and operational follow-ups remain outstanding.
- Explicitly retained Week 1 and Month 1 as in progress and G1 as pending/not passed. No monthly milestone or gate is marked complete because its full exit criteria have not been evidenced and accepted.
- The completed items are discrete governance and product-policy decisions/deliverables, not completion of the Week 1 or Month 1 milestones.
- PR #34 merged at `db6db08623d8fe407e26aaf570f77873d0e10560`; PR-head Repository CI run `49169157888` completed successfully. No separate post-merge push CI result is claimed.


### 14 December 2026 — W1-OD-005 approved (D-053)

- Product owner explicitly approved the risk- and category-based supplier evidence framework with a small common supplier baseline, as written, including safeguards for proportionate requirements, accurate verification claims, controlled alternatives/exceptions, explicit handling of evidence gaps/conflicts, re-review triggers and privacy by default.
- Recorded as D-053 in `docs/DECISIONS.md`; updated the W1-OD-005 review paper, P0 decision brief, open decision worklist and Vision Board to distinguish approved framework policy from the earlier merged review draft.
- Approval is product policy only. It does not approve a supplier, product, category opening, listing, transaction, public badge, technical implementation, paid provisioning or production deployment.
- Before operational use, complete category-specific evidence matrices; qualified Uganda and relevant supplier/source-jurisdiction legal/trade review; privacy review; reviewer procedures; access/audit controls; and synthetic test cases. W1-OD-006 public supplier-review outcomes and W1-OD-007 listing moderation remain separate decisions.
- Week 1 and Month 1 remain in progress; G1 has not passed.


### 14 December 2026 — W1-OD-006 review paper prepared

- Prepared `docs/product/WEEK_1_W1_OD_006_SUPPLIER_REVIEW_OUTCOMES_PUBLIC_MEANING_REVIEW.md` for product-owner review, grounded in D-020, D-042, D-043, D-049, D-050 and D-053 and the J-02 walkthrough.
- Recommendation is a scoped multi-state supplier-review model with a restricted public projection; it distinguishes application workflow from public status, supplier review from listing moderation, and suspension from expiry or rejection.
- The paper proposes neutral scope-limited public wording, privacy-preserving handling of rejected/withdrawn applications, correction/appeal/re-review safeguards, D-043 historical-record protections and explicit specialist/operational evidence requirements.
- This was a recommendation only at preparation time. The product owner subsequently approved the framework as D-054 on 14 December 2026; PR #38 merged the review paper, and this decision record captures the separate policy approval. Existing D-042/D-043 remain in force.
- Week 1 and Month 1 remain in progress; G1 has not passed.


### 14 December 2026 — W1-OD-006 approved (D-054)

- Product owner approved the scoped multi-state supplier-review policy and public-disclosure safeguards, including explicit distinctions among pending, needs information, under review/referred, approved in stated scope, rejected, withdrawn, suspended, expired and appeal/correction/re-review.
- Recorded D-054 in `docs/DECISIONS.md`; updated the approved review paper, P0 decision brief, open decision worklist and Vision Board.
- PR #38 merged the W1-OD-006 review paper and supporting preparation artefacts. PR #38 head Repository CI run `49170019253` completed successfully; merge commit `43ddc63b252c75c144accf4370d473cae8654a10`.
- Approval is product policy only. Qualified Uganda and relevant supplier/source-jurisdiction legal/trade review, privacy review, operational capacity and authority mapping, exact validity periods, appeal windows and service targets, expiry effects, supplier/buyer notifications, transition matrix and synthetic state/transition/access tests remain outstanding before operational use.
- No supplier, product, category opening, listing, transaction, confidential public disclosure, implementation, paid provisioning or production deployment is authorised.
- Week 1 and Month 1 remain in progress; G1 has not passed.


### 14 December 2026 — W1-OD-007 listing moderation review prepared and approved

- Prepared `docs/product/WEEK_1_W1_OD_007_LISTING_MODERATION_POLICY_REVIEW.md` and updated the P0 decision brief and open decision worklist.
- Recommended mandatory pre-publication human moderation for every new listing during the initial controlled pilot; supplier review and listing approval remain separate decisions.
- The paper sets out listing minimum information, D-052 category restrictions, versioned moderation outcomes, material-change re-review, D-043 suspension/history effects, role separation, appeals, privacy and AI-assistance boundaries.
- The product owner approved the recommendation as D-055 on 14 December 2026: mandatory pre-publication human moderation for every new listing during the initial controlled pilot, separate from supplier review. No category, supplier, product, listing or transaction is thereby approved. Qualified legal/trade and privacy review, category evidence matrices, moderation capacity/authority, notices, state-transition procedures, audit/access controls and synthetic tests remain required before operational use.
- PR #39 recorded D-054 and merged at `e12186ee6fffe12c2201899ac33d851d7ede7dc9`; its PR-head Repository CI run `49170192771` completed successfully.
- Week 1 and Month 1 remain in progress; G1 has not passed.
 

### 14 December 2026 — W1-OD-007 approved (D-055)

- PR #40 merged after its current-head Repository CI run `49170387576` completed successfully.
- Merge commit: `cb960db3ad00f900e8756157a085d8d232cc954a`.
- Product owner approved mandatory pre-publication human moderation for every new listing during the initial controlled pilot. Supplier review and listing approval remain separate; material listing changes require re-review; decisions are versioned and attributable; AI remains assistive only.
- D-055 recorded in `docs/DECISIONS.md`; approved review paper, P0 decision brief, open decision worklist, Vision Board and Progress Tracker updated.
- Specialist legal/trade and privacy review, category evidence matrices, moderation capacity and authority, supplier/buyer notices, state-transition procedures, audit/access controls and synthetic acceptance tests remain prerequisites before operational use.
- No category opening, supplier/product/listing/transaction approval, legal determination, implementation, paid provisioning or production deployment is authorised.
- Week 1 and Month 1 remain in progress; G1 has not passed.


### 14 December 2026 — D-055 record merged; W1-OD-008 review prepared

- PR #41 recorded the product owner's approval of W1-OD-007 as D-055 and updated the Decision Register, approved policy paper, P0 brief, open decision worklist, Vision Board and tracker.
- PR #41 merged at `a0a4b0b992c0f573ba2eb1526570ed65200f3256`; its PR-head Repository CI run `49170535321` completed successfully.
- Prepared `docs/product/WEEK_1_W1_OD_008_STAFF_ROLE_LIFECYCLE_REVIEW.md` and updated the P0 decision brief and open decision worklist.
- W1-OD-008 recommends named, purpose-limited, assignment-scoped, time-bounded staff grants; explicit non-self approval; separation of onboarding, moderation, support, platform administration and audit; conflict declarations and recusal; risk-based recertification; prompt revocation; and no emergency/break-glass access by default.
- This is a recommendation only. W1-OD-008 awaits product-owner decision. Role/permission and approver matrices, HR/employment and privacy/security review, review intervals, joiner/mover/leaver procedures, revocation evidence and synthetic tests remain prerequisites before operational use.
- Week 1 and Month 1 remain in progress; G1 has not passed.


### 14 December 2026 — W1-OD-008 approved (D-056)

- Product owner approved the staff role lifecycle and separation-of-duties policy on 14 December 2026.
- D-056 records named, individually attributable, purpose-limited, assignment-scoped and time-bounded staff grants; explicit non-self approval; separation of onboarding review, listing moderation, support, platform administration and audit; independent second-person approval for high-impact privileges/actions; conflict declarations and recusal; risk-based recertification; prompt suspension/revocation with access-path removal verification; fresh approval before reinstatement; and no emergency/break-glass access without a separate decision.
- Approval grants no individual access, appoints no staff and establishes no employment or statutory authority. It does not select technical IAM or authorise implementation, paid provisioning or production deployment.
- Role/permission and approver matrices, joiner/mover/leaver procedures, risk-based intervals and capacity, conflict procedures, HR/employment and privacy/security review, audit procedures, revocation evidence and synthetic acceptance tests remain prerequisites before operational use.
- D-056 is being recorded through PR #42; merge and current-head CI status must be verified before treating the repository record as merged.
- Week 1 and Month 1 remain in progress; G1 has not passed.


### 14 December 2026 — W1-OD-008 approved and merged; W1-OD-009 review prepared

- PR #42 recorded product-owner approval of W1-OD-008 as D-056 and merged to `main` at `749349bc2551a999aebe66bc8df9aa0f30b1c49e`; exact PR-head Repository CI run `49170836236` completed successfully.
- D-056 is now recorded in the Decision Register and linked policy artefacts. The approval does not grant individual access, appoint staff or authorise implementation, paid provisioning or production deployment.
- Prepared `docs/product/WEEK_1_W1_OD_009_STAFF_SENSITIVE_CONTENT_ACCESS_REVIEW.md` and linked it from the P0 decision brief and open decision worklist.
- W1-OD-009 recommends case-linked, purpose-limited, least-privilege staff access; independent approval for defined sensitive classes and exports; strict tenant/party boundaries; auditable access; no impersonation or silent intervention; and access expiry on case closure or assignment end.
- W1-OD-009 awaits product-owner decision. Data classification, record/field/attachment access matrix, qualified privacy/legal and security review, operating procedures, audit monitoring and synthetic negative tests remain prerequisites.
- Week 1 and Month 1 remain in progress; G1 has not passed. No application implementation, paid provisioning, external commitment or production deployment is authorised.


### 14 December 2026 — W1-OD-009 approved as D-057

- Product owner approved the W1-OD-009 staff sensitive-content access policy as D-057 on 14 December 2026.
- The approved baseline requires case-linked, purpose-limited, least-privilege staff access; independent approval for defined sensitive classes, cross-party content, bulk access and downloads/exports; strict tenant/party boundaries; attributable audit; no impersonation or silent intervention; and expiry on case closure, assignment end, eligibility change or approved time limit.
- D-057 is product policy only. It grants no staff access, establishes no lawful basis or statutory retention period, and authorises no external disclosure, technical implementation, paid provisioning or production deployment.
- Data classification, record/field/attachment access matrix, qualified Uganda and relevant cross-border privacy/legal review, security architecture and audit review, staff procedures, monitoring ownership and synthetic negative tests remain prerequisites.
- PR #43's initial review-paper head `e495f424953b57c7af2cbb1bb209fe9e044b01e8` passed Repository CI run `49171133246`. The approval-record updates require a fresh exact-head CI run before merge.
- Week 1 and Month 1 remain in progress; G1 has not passed.


### 14 December 2026 — W1-OD-009 merged as D-057; W1-OD-010 review prepared

- PR #43 merged to `main` at `bf3b078e784eaf077059307d3f62c8aea03bfe91`; exact current PR-head Repository CI run `49171280385` completed successfully.
- D-057 approves case-linked, purpose-limited, least-privilege staff access to sensitive content, with independent approval for defined sensitive classes, cross-party content, bulk access and downloads/exports; strict tenant/party boundaries; attributable audit; no impersonation or silent intervention; and expiry on case closure, assignment end, eligibility change or approved time limit.
- D-057 is product policy only; it grants no staff access and authorises no implementation, external disclosure, paid provisioning or production deployment. Data classification, access matrix, qualified privacy/legal and security review, procedures, monitoring and synthetic tests remain prerequisites.
- Prepared `docs/product/WEEK_1_W1_OD_010_AUDIT_EVENT_CATALOGUE_REVIEW.md` and linked it from the P0 decision brief and open decision worklist.
- W1-OD-010 recommends a central append-only business audit event model, separately governed security telemetry and diagnostics, minimum event envelope, integrity protections, read-only auditor access, and privacy/legal review before retention rules are set. Product-owner decision remains pending.
- Week 1 and Month 1 remain in progress; G1 has not passed. No implementation, paid provisioning, external commitment or production deployment is authorised.


### 14 December 2026 — W1-OD-010 approved as D-058

- Product owner approved the central append-only business audit event model, separate security telemetry and diagnostics, minimum versioned event envelope, integrity protections, segregated access, read-only auditor access, review ownership and incident escalation.
- Audit scope spans identity/membership, supplier review, listing moderation, RFQs/quotations, restricted-content access, Live events, service projects, staff privileges, audit-log access, legal holds, backups/restores and incident actions.
- Sensitive payloads, credentials and secrets must not be copied into audit logs. Retention and legal-hold periods require qualified Uganda and relevant cross-border privacy/legal review.
- D-058 is product policy only. It selects no technology or retention duration and authorises no implementation, paid provisioning or production deployment. Event schema, security architecture, audit access matrix, legal/privacy review, named review ownership, procedures, alert thresholds and synthetic tests remain prerequisites.
- PR #44 merged D-058 to main at `be83144d35080b8b3ddb6d7ddf756dd455711795`; exact-head Repository CI run `49171640549` passed.
- Week 1 and Month 1 remain in progress; G1 has not passed.


### 14 December 2026 — D-058 merged; W1-OD-011 review prepared

- PR #44 recorded D-058 and merged to `main` at `be83144d35080b8b3ddb6d7ddf756dd455711795`; exact current PR-head Repository CI run `49171640549` completed successfully.
- D-058 is now on `main`. It approves the central append-only business audit event model, separately governed security telemetry/diagnostics, minimum event envelope, integrity protections, segregated access, read-only auditor access and privacy/legal-reviewed retention safeguards. It authorises no implementation, paid provisioning or production deployment.
- Prepared `docs/product/WEEK_1_W1_OD_011_RFQ_VISIBILITY_SUPPLIER_ACCESS_REVIEW.md` and linked it from the P1 decision brief and open decision worklist.
- W1-OD-011 recommends buyer-directed invitation-only RFQs for the initial controlled pilot. Public supplier discovery remains separate from private RFQ content; only specifically invited, eligible supplier organisations may access their scoped RFQ. A controlled discovery pool is deferred pending separate approval and evidence.
- W1-OD-011 awaits product-owner decision. Buyer/supplier interviews, supplier availability, eligibility matrix, field-level disclosure matrix, threat/privacy review, operational procedures and synthetic negative tests remain outstanding.
- Week 1 and Month 1 remain in progress; G1 has not passed. No implementation, paid provisioning, external commitment or production deployment is authorised.

### 14 December 2026 — W1-OD-011 approved as D-059

- Product owner approved buyer-directed, invitation-only RFQs for the initial controlled pilot. D-059 is recorded in `docs/DECISIONS.md` and the W1-OD-011 review paper now records the approval.
- Public supplier discovery remains separate from private RFQ content. Only specifically invited, eligible supplier organisations and their authorised representatives may access their scoped RFQ. Competing invitee identities, invitation/response status, quotations and private clarifications are not disclosed. No public/open RFQ pool or supplier self-enrolment in the pilot.
- D-059 opens no category, approves no supplier/RFQ/transaction, makes no legal compliance determination and authorises no implementation, paid provisioning or production deployment.
- Research, supplier availability, eligibility and field-level disclosure matrices, threat/privacy review, operational procedures and synthetic negative tests remain prerequisites. Exact invitation lifecycle and RFQ edit-after-issue rules remain open under W1-OD-012.
- PR #45 recorded D-059 and merged to main at `54d90edab3aff84cbdc2809e74e15cdc34fc0fea`; exact-head Repository CI run `49172052301` passed. Week 1 and Month 1 remain in progress; G1 has not passed.


### 14 December 2026 — W1-OD-012 approved as D-060

- Prepared `docs/product/WEEK_1_W1_OD_012_RFQ_FIELDS_ATTACHMENTS_LIFECYCLE_REVIEW.md` and linked it from the P1 decision brief and open decision worklist.
- Recommendation: structured core RFQ fields with category-specific optional fields; private recipient-scoped attachments; immutable issued versions; material changes through new versions and consistent invitee notification; explicit timezone-aware deadlines/extensions; explicit close/withdrawal; no silent or default late-response acceptance.
- Product owner approved the recommendation as D-060. Structured-core RFQ fields with category-specific optional fields, private recipient-scoped attachments, immutable issued versions, material revision notices, consistent deadline extensions, explicit closure/withdrawal and no silent/default late-response acceptance govern the initial controlled pilot.
- Pilot-category field matrix, buyer/supplier usability, file-handling requirements, field-level disclosure, security/privacy/legal review and synthetic lifecycle tests remain outstanding. No file limits, retention duration, provider or technical architecture selected.
- D-059 is merged to main through PR #45; exact-head Repository CI run `49172052301` passed. Week 1 and Month 1 remain in progress; G1 has not passed.

- D-060 is product policy only; it opens no category, approves no supplier/RFQ/transaction, establishes no lawful basis or legal compliance, and authorises no implementation, paid provisioning or production deployment.

### 14 December 2026 — W1-OD-013 review prepared

- Prepared `docs/product/WEEK_1_W1_OD_013_QUOTATION_INTEGRITY_COMPARISON_REVIEW.md` and linked it from the P1 decision brief and open decision worklist.
- Recommendation: immutable submitted quotation versions tied to exact RFQ versions; supplier-private drafts; explicitly scoped private/common clarifications; supplier-stated currency, units and validity; factual side-by-side comparison without automated ranking/scoring; and explicit selected, partial, no-award or cancelled buyer outcomes.
- Product-owner decision pending. Buyer/supplier samples and usability, finance review, field-level disclosure, legal/privacy/security review, decision-authority rules and synthetic negative tests remain outstanding. No FX provider or conversion policy, retention duration, technical provider or implementation authorised.
- PR #46 merged D-060 to main at `69f62212440299ed17bd962080115d91943b1521`; exact PR-head Repository CI run `49172479118` and post-merge main run `49172547758` passed. Week 1 and Month 1 remain in progress; G1 has not passed.


### 14 December 2026 — W1-OD-013 approved as D-061

- Product owner approved the quotation integrity and comparison recommendation for the initial controlled pilot. D-061 records immutable submitted quotation versions tied to exact RFQ versions; supplier-private drafts; explicitly scoped private/common clarifications; supplier-stated currency, units and validity; factual comparison without automated ranking/scoring; explicit supplier withdrawal; and explicit selected, partial, no-award, cancelled or pending buyer outcomes.
- Preserve prior versions and history; no silent currency conversion, inferred charges, unlike-unit normalisation, competitor disclosure or hidden post-deadline repricing. Split awards require explicit scope/quantity allocation. A sourcing outcome is not a contract, PO or payment instruction.
- Buyer/supplier research and sample quotes, pilot-category field matrix, disclosure controls, finance review, qualified legal/privacy review, security review, decision-authority rules and synthetic negative tests remain prerequisites. No FX provider/conversion policy, retention period or technical architecture selected. No implementation, paid provisioning or production deployment authorised.
- PR #46 merged D-060 at `69f62212440299ed17bd962080115d91943b1521`; PR-head CI `49172479118` and post-merge CI `49172547758` passed. Week 1 and Month 1 remain in progress; G1 has not passed.


### 14 December 2026 — W1-OD-020 approved as D-068

- Product owner approved the hybrid operational queue model: shared intake where appropriate, routed into separate controlled specialist queues for supplier onboarding/review, listing moderation, customer/trade support, Business Hub service delivery and security/privacy escalation.
- Cases may be assigned/reassigned only to staff with the applicable approved role and case scope. Assignment/reassignment actor, reason, time, queue, responsible owner and resulting access changes must be recorded. Priorities, escalation criteria and queue ownership must be defined before operational use; unassigned and high-risk cases must be visible to designated queue owners.
- No response-time SLA may be published or promised until staffing, operating hours, holiday coverage and escalation capacity are validated. Queue routing does not grant content access or authority; D-056/D-057 separation and least-privilege controls remain in force.
- D-068 is product/operating policy only. It appoints no staff and authorises no staffing levels, operating hours, deadlines, SLA, provider selection, implementation, paid provisioning or production deployment. Case taxonomy, capacity/rota, queue ownership, escalation map, relevant specialist review, audit mapping and dry-run evidence remain prerequisites.
- Week 1 and Month 1 remain in progress; G1 has not passed.


### 14 December 2026 — W1-OD-021 approved as D-069

- Product owner approved authenticated in-app notifications with complementary minimal email notifications and deferred push notifications pending preference, device-security and privacy review.
- A versioned event-to-recipient matrix is required. Revalidate organisation membership, role, object-level access, active organisation context and notification eligibility at send time. Generic email/push content must not expose private quotations, supplier evidence, messages, RFQs or support-case details; sensitive details belong in authenticated views.
- Use unique event identifiers, idempotent processing and deduplication so retries cannot create duplicate business actions or contradictory notices. Record delivery attempts, outcomes and failures; delivery does not prove reading, acceptance or action. Bounded retry, terminal-failure handling and reconciliation must be defined before implementation.
- D-069 selects no provider, delivery-time guarantee or retention period and authorises no implementation, paid provisioning or production deployment. Event/recipient matrix, privacy/threat review, membership/revocation tests, failure/retry/deduplication tests, preference/security review and audit mapping remain prerequisites.
- Week 1 and Month 1 remain in progress; G1 has not passed.


### 14 December 2026 — W1-OD-022 approved as D-070

- Product owner approved a classification-first data lifecycle framework with workflow-specific retention schedules.
- Inventory information collected, generated, received, stored and shared. Initial classes: public; organisation-confidential; commercially sensitive; personal data; restricted evidence data. Collect/process only the minimum information needed for a declared approved workflow.
- Record purpose, accountable owner, permitted roles, organisation/participant scope, processing/transfer constraints, retention trigger, archival/deletion rule, backup treatment and authorised legal-hold exception. Preserve least privilege and tenant/participant boundaries.
- No fixed retention periods before qualified legal/privacy review. Treat deletion, archival, backup expiry/restoration and legal holds as distinct but related controls. Require explicit privacy, legal and security assessment and approval before cross-border processing/transfer.
- Data inventory, data-flow/transfer map, privacy impact review, qualified retention advice, security architecture, provider due diligence and backup/deletion lifecycle analysis remain prerequisites. No lawful basis, statutory period, compliance determination, data residency, transfer approval, provider or implementation is authorised.
- Week 1 and Month 1 remain in progress; G1 has not passed.


### 14 December 2026 — W1-OD-023 approved as D-071

- Product owner approved central incident and complaint intake with distinct specialist handling and escalation paths.
- Maintain separate categories for security incidents, privacy complaints/personal-data concerns, buyer/supplier disputes, onboarding/listing moderation appeals, service-delivery complaints and platform availability/operational incidents. Provide a consistent reporting route, case reference and triage; route only to authorised specialist functions.
- Define severity using impact, urgency, affected organisations, data sensitivity, ongoing exposure and business disruption. Every case needs an accountable owner, status, next action and escalation path. High-severity and unassigned cases must be visible to designated operational leadership.
- Preserve relevant evidence and attributable audit history under restricted access and safeguards against ordinary alteration/deletion. Security investigation does not grant unrestricted content access; apply D-056/D-057/D-058. Preserve parties' submissions separately; operational staff do not determine legal liability or silently alter commercial records.
- No public response/resolution promises or regulatory notification periods before qualified legal advice and capacity validation. Taxonomy, severity/escalation matrix, accountable roles/coverage, evidence procedures, specialist review, synthetic exercises and audit mapping remain prerequisites. No staff appointments, SLA, statutory deadline, legal duty, tooling/provider, implementation, paid provisioning or deployment authorised.
- W1-OD-023 P1 product-owner decision is approved; Week 1 and Month 1 remain in progress and G1 has not passed. P1 decision approvals do not substitute for evidence, specialist reviews or gate acceptance.


### 14 December 2026 — W1-OD-024 approved as D-072

- Product owner approved the small, deliberately varied controlled-pilot cohort selection framework.
- Buyers: genuine sourcing need aligned to proposed categories, authority to participate, willingness to test RFQ/quotation workflows and provide structured feedback.
- Suppliers: category fit, onboarding-evidence readiness, ability to respond to realistic RFQs and provide structured quotations, and willingness to participate in moderated demonstrations where relevant.
- Prefer a small number of related categories; stage expansion after an evidence checkpoint. Expressions of interest are separate from binding commercial commitments; participation does not imply verification, endorsement or guaranteed outcomes.
- Define consent, withdrawal, research-note and confidential-business-information handling. Predefine measurable hypotheses for demand, supplier availability/readiness, RFQ/quotation completion, usability/feedback, operational workload, security and support.
- Category/cohort selection remains blocked pending W1-OD-004 category-risk requirements and initial buyer/supplier discovery evidence. Interviews, demand/pipeline, eligibility/risk assessment, expressions of interest, sample workflows, consent/feedback plan and success hypotheses remain evidence requirements.
- Framework approval only: no category, participant, supplier onboarding, commercial commitment or pilot launch approved. No implementation, paid provisioning or production deployment authorised. Week 1/Month 1 remain in progress; G1 has not passed.


### W1-OD-025 status update — 14 December 2026

**Approved as D-073 by the product owner.** Complete a full six-month bottom-up re-cost with three scenarios: minimum controlled pilot, base roadmap and higher-cost/expanded scope. Separate one-time, recurring, usage-variable/per-event, taxes/fees, contingency and FX sensitivity. Map costs to deliverables, months, dependencies, accountable roles, quantities, rates, source/confidence and cash timing. Include legal, privacy/security, identity, infrastructure, managed video/moderation, supplier evidence, QA/devices, support, research and conditional payment/FX costs. Distinguish quotes, estimates and unknowns. Separate cash costs from unpaid founder/team time, shadow labour and salaries; model actual role/skill availability and critical-path capacity. Present options to retain the baseline with validated scope, increase budget, phase scope or secure resources. Scope changes require separate approval and preserve tenant isolation, verification, RFQ/quotation integrity, security and restore controls. Assessment only: no expenditure, budget increase, hiring, contracts, provider selection, paid provisioning, customer commitments or deployment authorised. Week 1/Month 1 remain in progress; G1 has not passed.


### W1-OD-026 status update — 14 December 2026

**Approved as D-074 by the product owner.** Use category-specific mandatory pass/fail gates and evidence-weighted scorecards for identity, hosting, database, storage/backup, managed video/moderation, notifications/email and conditional payments/FX. Mandatory security, privacy, data-location/transfer, legal/contractual, data ownership/access, incident-support, portability/exit and operational requirements cannot be offset by weighted scores. Assess fit, integration, interoperability, reliability, support, maintainability, lock-in, TCO and usage/overage pricing. Compare at least two credible candidates per category where feasible; document exceptions, sources, dates, confidence, vendor claims, unknowns and conflicts. Use synthetic/non-personal data absent separate privacy/security approval. Preserve provider-neutral architecture where proportionate. Require legal/privacy/security/finance/architecture review before selection. Framework only: no provider selection, account, terms acceptance, data submission, contract, expenditure, paid subscription, provisioning, production integration or deployment authorised. Required outputs: category requirements, candidate rationale, mandatory gates, scorecards, due diligence, exit assessment, cost estimates, risks and specialist review. Week 1/Month 1 remain in progress; G1 has not passed.


### W1-OD-027 status update — 14 December 2026

**Approved as D-075 by the product owner.** Apply a legal-readiness and external-commitment control framework. Require qualified Ugandan legal/company-secretarial advice on legal form, ownership, beneficial ownership, governance eligibility, registration and statutory obligations; do not treat the proposed three directors/one secretary as actual appointments or incorporation. Obtain written global Tradeshift brand-owner guidance and required permission before official-entity/affiliate/branch representations. Review customer/supplier/service terms, liability, disclaimers, supplier-review language, quotation/PO semantics, disputes/cancellation and IP. Obtain privacy/security advice on processing, cross-border transfers, recording/consent, retention/deletion, incidents and provider arrangements. Obtain tax advice and category/corridor-specific import/export, restricted-goods, sanctions and export-control review. Maintain a jurisdiction-specific legal-risk register with adviser, evidence, owner, action and deadline; unresolved questions are not compliance conclusions. Require written professional advice and scoped legal-readiness sign-off before relevant external activity. Framework only: no incorporation, appointments, brand permission, final terms, compliance determination, expenditure, public launch, pilot operation or external commercial commitments authorised. Required evidence: professional advice, actual entity records if completed, brand permission, reviewed terms, privacy/security review, tax/trade advice, risk register and sign-off. Week 1/Month 1 remain in progress; G1 has not passed.


## Week 1 decision/evidence reconciliation — 14 December 2026

The product-owner decision register has been reconciled across W1-OD-001–027 against the operative roadmap and progress tracker. All 27 items have an outcome recorded: 26 approved policy/framework decisions and W1-OD-004 partially decided (market and category priorities for validation only). This is a decision-status statement, not a claim that their prerequisites or acceptance criteria are complete. The per-item status, remaining evidence, Week 1 exit checklist and G1 gate matrix are maintained in [WEEK_1_DECISION_AND_GATE_RECONCILIATION.md](../product/WEEK_1_DECISION_AND_GATE_RECONCILIATION.md). Week 1 and Month 1 remain in progress; no gate has passed.


## Week 1 evidence automation — 14 December 2026

**Status:** Merged and CI-verified through [PR #67](https://github.com/Pedurabo/TradeShift/pull/67), merge commit `2819c272a2087d3fe72192b02538d5efd144af4b`.

- One PowerShell entry point creates/preserves owner, evidence, backlog, risk, market, budget, provider and legal input registers; maps J01–J06 acceptance scenarios to decision references; validates the backlog dependency DAG; and generates evidence-gap and G1 reports.
- Repository CI runs the script against disposable synthetic fixtures. The merged exact-head and post-merge runs passed. The fixture parsed 165 acceptance scenarios, passed 8 synthetic governance-harness checks and identified 92 gaps in blank fixture inputs.
- These harness checks are automation regression tests only, not product acceptance tests. The 92 blank-fixture gaps are not a real-world failure count.
- Run locally using the instructions in [WEEK_1_EVIDENCE_BATCH_RUNNER.md](../engineering/WEEK_1_EVIDENCE_BATCH_RUNNER.md). Generated evidence workspace files are local artefacts; preserve and review them before sharing or committing.
- The runner does not invent owner names, market results, quotations, provider approvals or legal advice. It does not authorise category opening, provider selection, spending, provisioning, external commitments or deployment.
- **Week 1 remains in progress; G1 remains not passed.**


## 14 December 2026 — owner confirmation validation defect correction

The Week 1 evidence runner's owner-completion predicate was too permissive: it treated a named person with appointment status Confirmed/Active as fully confirmed without checking availability, conflict-check outcome, evidence reference or due date. This could understate the evidence-gap count.

The correction separates appointment from confirmation completeness. It validates name, authority, availability, conflict check, evidence reference, due date and appointment status. A named Product Owner whose appointment is recorded remains **appointed**, but is reported as **confirmation evidence incomplete** until every requirement is met. The owner register is not silently rewritten or downgraded.

Three synthetic regression cases cover unconfirmed availability, missing conflict check and missing evidence reference. CI now requires 11 total harness checks, including all three owner-validation cases. The corrected gap report is authoritative only after the exact-head CI and post-merge CI pass and the local evidence package is regenerated from the user's preserved CSV inputs. Week 1 remains in progress; G1 remains not passed.


### 14 December 2026 — Evidence repository hygiene and release engineering completed
- Batch 4 classified the 19 preserved local evidence files and confirmed 19/19 SHA-256 matches against the separate preservation backup. The activity remained inspection-only.
- B5-A merged eight canonical header-only Week 1 input templates and schema tests (PR #70).
- B5-B merged the narrow root ignore rule for the mutable local evidence workspace only (PR #71).
- B5-C merged runner 1.2.0 canonical-template loading and portable source/path/hash provenance (PR #72).
- B5-D merged runner 1.3.0 controlled release staging/promotion with explicit approval metadata, hash verification, tamper rejection and no-overwrite controls (PR #73).
- Exact-head and post-merge Repository CI passed for the implementation PRs. The CI release workflow used disposable synthetic fixtures only.
- No real evidence release was created; no local evidence files were changed, uploaded or committed. Week 1 and G1 remain open and not passed.


## 14 December 2026 — adviser identifier reconciliation documentary closure

**Status: CLOSED — COMPLETED DOCUMENTARY TASK.** This closure is limited to reconciliation of adviser candidate identifiers and preservation of the associated research classification. It is not individual adviser due diligence, professional vetting or appointment evidence.

Verified local closure package:
`artifacts/week1-evidence/working/adviser-reconciliation-closure-20261214-110147/`

The package contains:
- `documentary-closure-record.csv`
- `organisational-research-classification.csv`
- `closure-report.md`
- `closure-integrity-manifest.txt`

The user-run verification confirmed four closure artefacts were created; the closure record and three-row classification reloaded with the expected values; the output hashes rechecked; and all six source/derived input files remained unchanged.

| Organisation | Sourcing candidate | Reconciliation outcome | Evidence classification |
|---|---|---|---|
| KPMG Uganda | ADV-004 | Corrected from the original official-source record's ADV-003 identifier; correction COR-ADV-001 | Organisational research only |
| PwC Uganda | ADV-003 | No official-source finding in this batch | No finding in this batch |
| SGS Uganda Limited | ADV-011 | Identifier agrees | Organisational research only |
| Bureau Veritas Uganda | ADV-012 | Identifier agrees | Organisational research only |

The three official-source findings establish only organisation-level presence/programme/service information as recorded in the source research. No individual adviser has been shown to have completed qualification verification, conflict checks, reference checks, availability assessment or suitability review. No adviser was contacted or appointed. No fees, procurement, external commitments or spending were authorised.

**Scope and governance remain unchanged:**
- Adviser identifier reconciliation: CLOSED — documentary task complete.
- W1-EV-001: OPEN — confirmation evidence outstanding.
- Week 1: OPEN — NOT ACCEPTED.
- Month 1: IN PROGRESS.
- G1: NOT PASSED.
- Product Owner approval of the Week 1 exit review: PENDING.

The closure package is a local ignored workspace artefact and is not represented as committed evidence. This repository entry records the verified disposition and local evidence location; it does not promote the local package into a released evidence set. No application implementation, product acceptance test, owner appointment, GitHub deployment or production change resulted from this task.

## W1 acceptance — founder authority and accountability correction (14 December 2026)

**W1-EV-001: Complete — project accountability model recorded.** D-077 records the founder as the sole project decision authority and interim accountable owner across project work unless a delegation is explicitly recorded. Eleven separately appointed people are not a prerequisite and no unappointed operational staff or external advisers are represented as appointed. The canonical runner seed now contains one founder authority record; the runner treats this record according to the D-077 evidence reference and does not require fictional availability, conflict-check or due-date fields for the founder's project authority. Existing populated workspaces remain preserved and are not silently migrated.

**Still open:** operational delivery capacity and workload (W1-EV-009); qualified legal, privacy, tax, trade, security and other independent advice where required (W1-EV-007 and related evidence); risk and backlog evidence; six-journey product acceptance execution. The founder's authority does not establish professional qualification, independent assurance or delivery capacity.

**Acceptance boundary:** W1-EV-001 closes only the project-accountability model. It does not close all Week 1 work, execute any of the 165 product scenarios, approve a pilot, or pass G1. The 11 synthetic governance harness checks remain automation checks only.

Implementation is on proof branch `proof/month1-cross-platform-vertical-slice`, tracked by [PR #81](https://github.com/Pedurabo/TradeShift/pull/81). Exact-head CI for the latest founder-authority correction is queued/pending; do not treat it as verified until the workflow completes successfully.

## M1 proof recovery candidate

The previous proof implementation and historical passing backend/browser
evidence are preserved. Main reconciliation retains D-077 founder
accountability and the existing roadmap.

Repository CI now matches evidence runner 1.4.1. Android CI explicitly
creates and discovers a dedicated AVD before attempting emulator execution.
Additional inactive-membership, composite tenant-key and Compose state
regressions have been implemented.

Candidate compilation and integration must be independently verified.
Compose callback tests do not establish real Android-to-API execution.

The test issuer, token lifecycle, Android-to-API runtime, persistent
audit/redaction, database migration and rollback proof, assigned staff
and stale-context scenarios, portability and final proof exit review
remain outstanding.

No production stack or provider is selected. No real customer records
are authorised. Week 1 and G1 remain open. Integration requires
exact-head CI evidence and explicit review.
