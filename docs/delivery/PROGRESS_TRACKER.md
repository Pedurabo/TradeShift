# Delivery Progress Tracker

**Governing documents:** [Vision Board](../product/VISION_BOARD.md), [Development Roadmap](ROADMAP.md), [Product Requirements](../product/PRODUCT_REQUIREMENTS.md), [Decision Register](../DECISIONS.md).  
**Planning window:** 14 December 2026 – 13 June 2027.  
**Target:** controlled pilot readiness by 13 June 2027.  
**Last reviewed:** 13 December 2026.

## Governance rules

1. Review the Vision Board and current Roadmap before each work session.
2. Keep the approved product goal and roadmap sequence intact. Record proposed changes and obtain approval before adopting them.
3. Update this tracker and the relevant project documentation as work progresses; keep `main` as the project record and verify each GitHub commit.
4. A task is complete only when its acceptance evidence is recorded. A milestone or gate is complete only when every exit criterion is evidenced.
5. Never mark a milestone complete because work has merely been planned, files created, or code written.
6. No paid provider provisioning, production deployment, external commitments, or regulated payment custody without explicit approval.

## Current project state

- **Overall:** Planning baseline; application feature development is frozen by D-030. DevOps/CI-CD foundation is the active first workstream.
- **Current stage:** Pre-start handover into Month 1. The formal Month 1 window begins 14 December 2026.
- **Development workflow:** Android Studio primary IDE; Kotlin and Jetpack Compose for the Android direction; PowerShell for local scripts and execution.
- **Architecture decisions still open:** backend framework, persistence/data-access approach and hosting. The six-month release includes Android and the browser-based public, buyer, supplier, staff and admin experiences required by the roadmap (Decision D-029).
- **Superseded direction:** Do not implement the earlier Next.js/React/TypeScript/Prisma proposal by default.
- **Milestones completed:** None.
- **Current gate:** G0/G1 not passed.

## Active workstream — Engineering standards and CI/CD
**Status:** In progress as a planning/design priority; no workflow implemented or executed yet.

| Work item | Status | Required evidence |
|---|---|---|
| Freeze application feature development | Complete | Product-owner instruction; D-030 |
| Inspect existing GitHub Actions configuration | Complete | Current main root inspection found no .github directory/workflows |
| Define engineering standards and branch/PR policy | Draft documented; review/configuration pending | `docs/engineering/ENGINEERING_STANDARDS.md`; branch protection and reviewer controls still need approval/configuration and verification |
| Define CI/CD architecture, quality gates and release controls | Draft documented; review pending | `docs/devops/CI_CD_STRATEGY.md`; no provider or production deployment selected |
| Implement repository-bootstrap pull-request CI | Implemented on feature branch; validation pending | `.github/workflows/repository-ci.yml`, `scripts/ci/validate_repository.py`, and `tests/ci/test_validate_repository.py`; PR run and failure-path evidence still required |
| Implement Android, browser and backend build/test matrix | Blocked pending architecture and application scaffolds | Approved stack decisions and real component build/test commands |
| Configure and verify GitHub branch protection/required checks | Not started | GitHub settings evidence; do not assume protections are enabled |
| Define artifact, staging and production approval controls | Strategy documented; implementation not started | Approved release strategy; protected environments and no production deployment |

## Month 1 — Validate, design and establish foundations
**Dates:** 14 December 2026 – 13 January 2027  
**Status:** Not started (formal window begins 14 December).

| Work item | Status | Required evidence |
|---|---|---|
| Finalise PRD, journeys, role/permission matrix, data classification and threat model | Not started | Reviewed and approved documents |
| Select 2–3 pilot product categories | Not started | Documented selection rationale and risk review |
| Conduct buyer and supplier discovery; obtain anchor-participant expressions of interest | Not started | Interview notes and documented expressions of interest |
| Re-cost budget, staffing/capacity and monthly cash flow | Not started | Costed and reviewed financial plan |
| Assess identity, video, storage, notifications, payments, FX and hosting options | Not started | Provider comparison and due-diligence record; no provider presumed selected |
| Review brand, marketplace, privacy, cross-border data, restricted goods, sanctions/export, import, payments and live-content legal risks | Not started | Legal risk register and professional-review actions |
| Establish repository standards, CI, environments, coding conventions, issue templates and release evidence | Not started | Committed configuration and successful CI evidence |
| Design organisation tenancy, RBAC, audit and core domain contracts | Not started | Reviewed architecture and security design |
| Confirm six-month client-surface scope | Complete | Decision D-029 confirms Android plus browser experiences required by the roadmap |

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
- No CI workflow has yet been implemented or run. No milestone or gate is marked complete.


### 13 December 2026 — Engineering and CI/CD baseline documents created
- Re-reviewed the Vision Board and current six-month Roadmap before continuing the DevOps-first workstream.
- Added `docs/engineering/ENGINEERING_STANDARDS.md` covering repository governance, branching, PR review, commit conventions, architecture boundaries, testing, security, data handling and release discipline.
- Added `docs/devops/CI_CD_STRATEGY.md` defining PR validation, main-branch integration, artifact traceability, staged delivery controls and the implementation sequence.
- Updated README documentation navigation and the active workstream table.
- These documents are initial baselines for product-owner review; branch protection, required checks and CI workflows are not yet configured or operational.
- The first executable workflow must validate the repository as it exists today. Android/browser/backend build jobs remain pending approved architecture and actual application scaffolds.
- No production deployment, paid provisioning, application feature implementation or milestone completion is claimed.


### 13 December 2026 — Repository-bootstrap CI implementation started
- Re-read the Vision Board, current revised Roadmap, Decision Register, Engineering Standards and CI/CD Strategy before implementation.
- Created feature branch `ci/repository-bootstrap` from the verified `main` baseline; application feature freeze remains in force.
- Added a pull-request and main-branch GitHub Actions workflow with explicit read-only permissions, a SHA-pinned checkout action, disabled persisted checkout credentials, concurrency cancellation and a bounded job timeout.
- Added a Python standard-library validator for tracked Markdown local links, workflow security guardrails and selected high-confidence credential/private-key patterns.
- Added unit tests for Markdown target extraction, broken-link detection, action SHA pinning and rejection of the privileged `pull_request_target` trigger. The broken-link test uses a temporary directory so the intentionally invalid sample is not itself committed as a Markdown document.
- Implementation is on the feature branch only. It has not yet passed a GitHub Actions run, branch protection has not been verified, and no CI capability or milestone is marked operational/complete.
