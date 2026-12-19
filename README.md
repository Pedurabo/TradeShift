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
- Final backend/browser/persistence and hosting decisions remain Month 1 work; the D-076 synthetic proof stack is recorded on PR #81 only. Android and browser-based public, buyer, supplier, staff and admin experiences are both required within the six-month release (Decision D-029); do not assume the superseded Next.js/Prisma proposal.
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

**18 December 2026: Month 1 / Week 1 in progress; G1 not passed.** W1-RB-02 journey specification is founder-accepted with carryovers. Main contains repository CI, evidence tooling and architecture drafts. The bounded cross-platform synthetic proof is implemented on [PR #81](https://github.com/Pedurabo/TradeShift/pull/81), unmerged: backend and browser checks passed at the inspected head, while repository validation (runner-version mismatch) and Android (missing AVD) failed. Resume the existing proof via the [roadmap](docs/delivery/ROADMAP.md) and [progress tracker](docs/delivery/PROGRESS_TRACKER.md). This is not application release, provider selection, legal/operational approval or proof of real product acceptance.

All prices, budget figures, delivery dates and commercial forecasts are assumptions pending validation. The earlier USD 5,500 budget is not yet demonstrated to fund the expanded marketplace and live-video scope; a revised costed plan and provider quotations are a Month 1 gate.

Brand/trademark use must not imply affiliation, endorsement or authorisation from another Tradeshift entity without written permission. Legal, tax, data-protection, payments, import/export, consumer-protection and company requirements must be confirmed with qualified professionals and relevant authorities.

Repository: https://github.com/Pedurabo/TradeShift
