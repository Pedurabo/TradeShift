# Tradeshift Uganda — Decision Register

Status: approved project direction, 13 December 2026.

| ID | Decision | Locked direction |
|---|---|---|
| D-001 | Product identity | Tradeshift Uganda as a digital business-growth hub/platform |
| D-002 | Business model | Hybrid: software platform plus professional services delivered by Tradeshift |
| D-003 | Target market | SMEs and enterprise organisations |
| D-004 | Application delivery | One unified application and codebase with role-appropriate portals |
| D-005 | External providers | Deferred; initial services delivered by Tradeshift's own team |
| D-006 | Commercial model | Annual software subscriptions and individual service purchases; enterprise contracts also supported |
| D-007 | Minimum annual subscription | USD 200 |
| D-008 | Initial development | Primarily in-house |
| D-009 | Architecture | Modular-monolith direction with tenant-aware domain modules; concrete backend, database, data-access and hosting technologies remain subject to Month 1 evaluation and approval |
| D-010 | Initial delivery horizon | Six-month planning target, subject to scope and capacity |
| D-011 | Initial cash budget | USD 5,500 planning baseline, excluding salaries, office rent and major paid campaigns |

## Governance planning decision

Proposed company governance: three directors and one company secretary. This is a proposed governance arrangement, not evidence of incorporation or appointment. Confirm eligibility, qualification, filings, articles, shareholding and statutory requirements with a qualified Ugandan lawyer/company secretary and URSB.

## Deferred decisions

- Final company legal form, shareholding and beneficial ownership.
- Final brand/trademark permission and any relationship with the global Tradeshift brand.
- Final authentication provider and payment providers.
- Final hosting, database and storage vendors.
- Final pricing after customer interviews and willingness-to-pay validation.
- External provider marketplace design and launch timing.
- Final data retention, tax and contractual policies.

## Change control

Any change to a locked decision should be recorded here with date, rationale, impact and approval. Do not silently change commercial or architecture assumptions.


## Global Trade and six-month MVP decisions — 13 December 2026

| ID | Decision | Locked direction |
|---|---|---|
| D-012 | Strategic expansion | Add Global Trade as a core strategic division alongside Business Hub and Tradeshift Services |
| D-013 | Market orientation | Africa-focused buyer experience; globally open supplier participation |
| D-014 | Initial supplier corridor | Prioritise China for initial supplier recruitment, without excluding other countries |
| D-015 | Trade product scope | Supplier directory, evidence-based verification states, product catalogue, RFQs, quotations, buyer-supplier messaging and basic trade records |
| D-016 | Live commerce | Add Tradeshift Live for scheduled product/factory demonstrations tied to product listings |
| D-017 | Streaming architecture | Use a managed video provider behind an adapter; no proprietary video infrastructure in the six-month MVP |
| D-018 | Trade payments | No escrow, wallet, custody of buyer funds, payment guarantee or trade finance in the MVP |
| D-019 | Logistics | Initial directory/referral and manually updated milestones; no guaranteed freight prices or customs automation |
| D-020 | Trust | Supplier verification must state evidence scope/date and is not a guarantee of quality or fulfilment |
| D-021 | Six-month target | Pilot-readiness target 13 June 2027, subject to formal stage gates |
| D-022 | MVP launch | Curated, controlled pilot with selected categories and suppliers before broad public expansion |
| D-023 | Budget review | Earlier USD 5,500 baseline must be re-costed; expanded trade/video/legal/security scope is not yet proven affordable |

## Scope and approval guardrails
- One unified application and codebase remains the architecture decision.
- Buyer and supplier organisation contexts are distinct and server-authorised.
- No paid external provider, production deployment, public supplier commitment or payment custody is authorised merely by this roadmap.
- Category selection, supplier verification standards, legal terms, payment provider, streaming provider and final pricing require evidence and approval.
- The 13 June 2027 date is a target for a controlled MVP pilot, not a promise of a fully mature cross-border marketplace.

## Delivery governance and development workflow — 13 December 2026

| ID | Decision | Locked direction |
|---|---|---|
| D-024 | Governing project source | The Six-Month Vision Board and the current approved Development Roadmap govern all delivery. Review them at the start of every work session before planning or changing implementation. |
| D-025 | Development workflow | Start the implementation from scratch. Android Studio is the primary development IDE; Kotlin and Jetpack Compose are the Android application direction; PowerShell is the scripting and local execution workflow. |
| D-026 | Repository continuity | Keep `Pedurabo/TradeShift` on `main` current as the project record. Commit progress, decisions, evidence, risks, blockers and milestone status as work proceeds; verify each repository update. |
| D-027 | Milestone integrity | A milestone is complete only when every applicable roadmap exit criterion has been met and its evidence recorded in the repository. Otherwise report it accurately as not started, in progress or blocked. |
| D-028 | Scope discipline | Do not silently change the product goal, defer a committed roadmap outcome, substitute unrelated work or alter an approved direction. Record proposed changes and obtain the product owner's approval before adopting them. |

### Additional client-surface decision — 13 December 2026


| D-029 | Six-month client surfaces | Deliver Android access and the browser-based public, buyer, supplier, staff and admin experiences required by the existing Month 2 roadmap. Keep one product/repository and shared backend/domain rules; do not defer browser portals outside the six-month scope. Android Studio remains the primary IDE, with the necessary browser toolchain used within the same repository. |


### Superseded technology direction

The historical D-009 row previously named PostgreSQL and Prisma as if selected. That concrete technology selection is withdrawn: it is not an approved implementation decision. The retained architectural direction is a modular monolith with tenant-aware domain boundaries. Backend framework, database engine, data-access layer, hosting and the exact browser stack remain open for Month 1 evaluation and explicit approval. Do not carry forward the earlier Next.js/React/TypeScript/Prisma proposal by default. D-025 governs the Android Studio/Kotlin/Jetpack Compose/PowerShell development workflow; Android and browser client surfaces remain required by D-029.

### Milestone status discipline

Month 1 (foundation and validation) is the next scheduled stage and begins 14 December 2026. This governance update does not declare any roadmap milestone or exit gate complete. Record completion only after implementation or validation evidence satisfies the corresponding exit gate.



### Engineering freeze and DevOps-first delivery — 13 December 2026

| D-030 | Application development freeze | Pause application feature and product implementation while the engineering standards and CI/CD foundation are designed and established. Only repository governance, engineering standards, automated quality/security checks, and CI/CD work are in scope during this freeze. Resume application implementation only after the product owner approves the engineering foundation and the required CI gates are operational. |
| D-031 | DevOps-first integration strategy | Establish automated continuous integration before application feature development. Use pull-request validation, reproducible builds, automated tests, security/quality checks, artifact traceability and controlled release approvals. Continuous delivery must remain non-production by default; staging and production deployment require separately approved environments, credentials, gates and explicit authorisation. |
| D-032 | CI/CD technology | GitHub Actions is the proposed CI/CD orchestration because the authoritative source is GitHub. Confirm the exact workflow, runners, action versions, build matrix and any additional tooling against the approved Android/browser/backend architecture before implementation. No hosting, backend or deployment provider is selected by this decision. |
| D-033 | Engineering quality gates | No change is eligible for integration unless its applicable formatting/lint, static analysis, type/compile, unit/integration, security and build checks pass. Tests must be repeatable, isolated, and run against controlled test data; secrets must be stored in approved secret stores and never committed. Required status checks and branch protections must be verified in GitHub rather than assumed. |


### Development resumption and CI foundation boundary — 13 December 2026

| D-034 | Resume application development; stage CI/CD alongside implementation | The product owner accepts the repository-bootstrap CI as an initial engineering foundation sufficient to resume application development. This supersedes the application-development freeze in D-030. At the time D-034 was recorded, repository-bootstrap CI was established on PR #1 and awaiting explicit merge approval; PR #1 was subsequently merged into main on 13 December 2026 (merge commit c49adcbf4f3f081be77d081725004fb7a128add6). This is not a declaration that full CI/CD is complete. Add and enforce Android, browser, backend, shared-contract and database checks as their approved architecture and real application scaffolds are delivered. Keep artifact publication, staging and production delivery separately gated; production remains unauthorised without explicit approval. |


### Weekly delivery planning — 13 December 2026

| ID | Area | Decision |
|---|---|---|
| D-035 | Weekly roadmap and delivery cadence | Break the six-month plan into explicit weekly work packages with dates, deliverables, dependencies, acceptance criteria and month-end gates G1–G6. Use Monday planning, midweek demonstration/security review and Friday evidence/risk review. Weekly dates are planning windows, not completion claims. A task or gate is complete only when acceptance evidence is recorded. This operationalises existing scope and does not approve a technology selection, budget change or release. |


### Week 1 governance baseline — 13 December 2026

| ID | Area | Decision |
|---|---|---|
| D-036 | Week 1 baseline reconciliation | Use `docs/product/WEEK_1_SCOPE_AND_JOURNEYS.md` as the draft working baseline for Week 1 review of MVP scope, exclusions, user journeys, role boundaries and acceptance evidence. It is a review artefact, not final product-owner sign-off. No technology/provider selection, budget change, legal determination or milestone completion is implied. Record accepted changes and decisions through the normal repository pull-request process. |



### J-01 buyer organisation membership and registration boundary — 13 December 2026

| ID | Area | Decision |
|---|---|---|
| D-037 | Buyer organisation membership | A user who creates a buyer organisation becomes its initial Buyer owner/admin. A user joining an existing buyer organisation must be invited or have a join request approved by an existing authorised Buyer owner/admin. Registration alone does not grant membership. Buyer owner/admin users may invite, approve and remove members within their organisation. Membership invitations, approvals, creation and removals are auditable. This is a business-rule decision; it does not select an identity provider, account recovery/MFA design, technical implementation or final permission matrix. |
| D-038 | J-01 public discovery and registration boundary | Visitors may browse public supplier profiles and published products without an account. An account is required to save suppliers/products to a personal shortlist. Creating or submitting an RFQ requires an account and approved membership in the relevant buyer organisation. Public visitors cannot access private buyer or supplier information. This does not define minimum buyer-organisation profile fields, saved-list MVP priority, identity provider or technical implementation. |


### J-01 buyer organisation profile, creation, public disclosure and operational safeguards — 13 December 2026

| ID | Area | Decision |
|---|---|---|
| D-039 | Minimum buyer organisation profile | Before creating an RFQ, a buyer organisation must have an organisation name, country of operation and organisation type. Additional profile information may be collected progressively. A universal documentary verification prerequisite is not established by this decision. |
| D-040 | Buyer organisation creation eligibility | Any registered user may create a buyer organisation. Duplicate detection and abuse controls apply. Organisation creation does not, by itself, establish that the organisation is verified or legally validated. |
| D-041 | Saved suppliers and products | Personal saved lists/shortlists are a Should-have capability, not a launch-critical MVP requirement. If provided, saving requires an account in accordance with D-038. |
| D-042 | Public supplier review disclosures | Public supplier profiles may display review status, review scope, category and last-reviewed date. Supporting evidence and internal reviewer notes remain non-public. Public review information must not imply a guarantee of supplier quality or regulatory compliance. |
| D-043 | Supplier suspension and listing unpublication effects | Existing RFQs and historical quotations are preserved. Unpublished products are removed from public discovery. A suspended supplier cannot begin new participation or perform relevant new commercial actions. Affected buyers are notified, and authorised access to historical records is retained. Detailed transition and notification rules remain to be specified. |
| D-044 | Buyer registration and RFQ abuse safeguards | Email verification is required before buyer-private activity. Launch safeguards must include controls for registration/RFQ abuse, duplicate organisation detection, user reporting and staff review. Exact thresholds, mechanisms and operational procedures remain for subsequent design. |

These are product/business-rule decisions only. They do not select identity, verification, messaging or other technical providers; prescribe a technical implementation or detailed permission matrix; establish legal verification or regulatory compliance; approve retention periods, service levels, budget, paid provisioning, application implementation or deployment. Any legal interpretation or statutory requirement remains subject to qualified specialist review.
