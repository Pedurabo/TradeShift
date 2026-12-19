# Tradeshift Uganda

**Africa-focused Business Growth and Global Trade Platform** — a unified software platform and managed-services business connecting African businesses with digital-growth capabilities, professional services and verified global suppliers.

## Product vision

Make it easier for African businesses to grow, source products internationally and transact with greater confidence—through one connected platform for business operations, supplier discovery, product demonstrations, quotations and trade coordination.

Tradeshift is Africa-focused in its buyer experience and globally open to suppliers. China is the first priority supplier corridor, not the exclusive source market.

## Strategic divisions

1. **Business Hub** — organisation workspaces, CRM, marketing operations, service requests, project delivery, approvals and performance reporting.
2. **Global Trade** — global supplier directory, product catalogues, African buyer discovery, RFQs, quotations and procurement workflows.
3. **Tradeshift Live** — scheduled factory/product demonstrations, live chat, product-linked broadcasts, recorded sessions and virtual exhibitions.
4. **Trade Services** — sourcing assistance, supplier due diligence coordination, documentation guidance and logistics-provider connections.

All divisions belong to one application and codebase, with shared identity, organisations, access control, notifications, audit and administration. Domain boundaries remain explicit.

## Locked product and architecture decisions

- One unified application and repository with public, customer, supplier, staff and administration experiences.
- Hybrid model: software subscriptions plus separately scoped professional and trade services.
- Target customers: African SMEs and enterprise buyers; international manufacturers, wholesalers and exporters as suppliers.
- Initial services delivered by Tradeshift's own team; external service-provider marketplace deferred.
- Annual software subscriptions plus separately purchased services and negotiated enterprise contracts.
- USD 200 minimum annual subscription remains a planning assumption for a bounded Business Hub entry tier; supplier plans and marketplace fees require validation.
- One unified product and repository, with explicit domain boundaries and tenant-aware access.
- Android Studio is the approved primary IDE; Kotlin and Jetpack Compose are the approved Android direction; PowerShell is the local scripting and execution workflow.
- Final backend/browser/persistence and hosting decisions remain Month 1 work; the D-076 synthetic proof stack is recorded on PR #81 only. The browser-based public, buyer, supplier, staff and admin experiences are the active desktop-first scope; Android is frozen under D-078 until explicit founder resumption. D-029's longer-term client-surface target remains recorded, subject to later schedule review. Do not assume the superseded Next.js/Prisma proposal.
- Primarily in-house implementation.
- Six-month MVP target: 13 June 2027, subject to capacity, budget, provider availability and stage gates.
- No production deployment, external provisioning, payment custody or supplier commitments without explicit approval.

## Documentation

### Product and vision
- [Product strategy](docs/product/PRODUCT_STRATEGY.md)
- [Product requirements and MVP scope](docs/product/PRODUCT_REQUIREMENTS.md)
- [Six-month vision board](docs/product/VISION_BOARD.md)

### Architecture
- [Implementation blueprint](docs/architecture/IMPLEMENTATION_BLUEPRINT.md)
- [Domain boundaries](docs/architecture/DOMAIN_BOUNDARIES.md)
- [Initial database design](docs/architecture/DATABASE_DESIGN.md)

### Market and trade
- [Uganda competitor landscape](docs/market/COMPETITOR_LANDSCAPE.md)
- [Market problem and competitive gap analysis](docs/market/MARKET_PROBLEM_AND_COMPETITIVE_GAP_ANALYSIS.md)
- [Global-to-Africa trade strategy](docs/market/GLOBAL_TRADE_MARKET_STRATEGY.md)

### Engineering and DevOps
- [Engineering standards](docs/engineering/ENGINEERING_STANDARDS.md)
- [Professional milestone delivery contract](docs/engineering/PROFESSIONAL_MILESTONE_DELIVERY.md) — PowerShell execution, backups, rollback and evidence
- [AI-assisted engineering, batch delivery and MLOps playbook](docs/engineering/AI_ASSISTED_ENGINEERING_AND_MLOPS.md)
- [CI/CD strategy and implementation plan](docs/devops/CI_CD_STRATEGY.md)

### Delivery and governance
- [Six-month delivery roadmap](docs/delivery/ROADMAP.md)
- [Live delivery progress tracker](docs/delivery/PROGRESS_TRACKER.md)
- [Budget and financial model](docs/business/BUDGET_AND_FINANCIAL_MODEL.md)
- [Governance](docs/governance/GOVERNANCE.md)
- [Decision register](docs/DECISIONS.md)

## Six-month MVP outcome

By 13 June 2027, the target is a controlled pilot-ready platform with:
- secure customer, supplier, staff and administrator workspaces;
- organisation/tenant isolation and audited permissions;
- Business Hub core workflows;
- supplier onboarding and evidence-based verification states;
- searchable supplier and product catalogues;
- RFQ, quotation and buyer-supplier messaging workflows;
- scheduled/live product demonstrations using a managed streaming provider, subject to technical and commercial validation;
- basic purchase-order and trade-document tracking;
- operational reporting, support, tested backups and security acceptance evidence.

Automated escrow, custody of buyer funds, fully automated customs clearance, guaranteed shipping rates, complex trade finance, global-scale streaming infrastructure and a fully open third-party services marketplace are explicitly outside the six-month MVP.

## Current status and assumptions

**19 December 2026 — founder direction D-078: desktop-first; Android frozen.** Work only on the existing desktop/browser workspace (`web/`) and shared backend (`backend/`). No Android source, dependency, emulator, build, test or deployment work until the founder explicitly resumes it. Preserve the existing Android project and checkpoint. The Android CI job is intentionally disabled rather than marked passed. The six-month product target and full G1 criteria are not declared achieved or silently removed; assess schedule impact when Android is resumed. No final stack/provider or production release is approved.

At published proof head `3da4ada2ec30bc933ef206827451ab676b03ca00`, [Repository CI run 50457465866](https://github.com/Pedurabo/TradeShift/actions/runs/50457465866) passed repository validation, browser tests/typecheck/build and backend/PostgreSQL authorisation tests. Android compilation failed resolving Kotlin Compose plugin `2.5.0`; its runtime and full cross-platform proof remain unverified.

M1-PROOF-04 is scoped to desktop and backend. The desktop development preview now includes a shared navigation shell, an API-backed overview, searchable public supplier profiles, and protected workspace access/error states. Business Hub now adds read-only, authenticated organisation discovery and tenant-scoped record selection using the same backend membership model. No new dependencies were added; administrative permissions and profile/team mutations are not yet authorised. The isolated supplier onboarding proof supports private synthetic draft save, versioned submission and transactional event records. It is disabled by default; enable only for disposable synthetic testing with `tradeshift.proof.supplier-onboarding.enabled=true` and a valid test supplier-owner identity. No actual evidence upload, review approval or publication is enabled. Private synthetic product catalogue preparation supports versioned save/edit/archive and searchable organisation drafts. It is also disabled by default; enable only in disposable synthetic testing with `tradeshift.proof.catalogue.enabled=true` and a submitted synthetic onboarding application. Pending status permits rehearsal only, not actual listing eligibility, moderation or publication. The private RFQ/quotation rehearsal adds buyer-owned drafts, explicit fixture invitations, immutable issued versions and supplier-specific quote histories. Enable only in disposable synthetic testing using `tradeshift.proof.rfq.enabled=true`, valid test owner identities and seeded synthetic fixture recipients. No real invitation, award, publication or commercial commitment is made. The private clarification rehearsal is bound to one exact issued RFQ invitation; it stores append-only messages, a private audit actor, deterministic sequence and an idempotent message reference, with a 50-message synthetic limit. Enable only alongside RFQ proof in disposable tests using `tradeshift.proof.rfq-messaging.enabled=true`. Current owner membership and active fixture eligibility are rechecked, competing suppliers cannot read one another’s histories, and new sends stop at the response deadline. No external delivery, attachments, real moderation, notification provider or commercial decision is enabled. Real browser-to-Spring runtime and identity-provider verification remain outstanding. See the [progress tracker](docs/delivery/PROGRESS_TRACKER.md) for evidence and exact-head verification status. PR #81 is unmerged; this is not application release, legal/operational approval or real product acceptance.

All prices, budget figures, delivery dates and commercial forecasts are assumptions pending validation. The earlier USD 5,500 budget is not yet demonstrated to fund the expanded marketplace and live-video scope; a revised costed plan and provider quotations are a Month 1 gate.

Brand/trademark use must not imply affiliation, endorsement or authorisation from another Tradeshift entity without written permission. Legal, tax, data-protection, payments, import/export, consumer-protection and company requirements must be confirmed with qualified professionals and relevant authorities.

Repository: https://github.com/Pedurabo/TradeShift
