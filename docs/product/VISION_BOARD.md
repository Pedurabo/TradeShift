# Tradeshift — Six-Month Vision Board

**Planning window:** 14 December 2026 – 13 June 2027  
**Reviewed:** 18 December 2026; targets are conditional on evidence and gates.  
**North Star:** Make Tradeshift a trusted Africa-focused business and trade platform connecting African buyers with global suppliers while helping businesses manage growth and service delivery.

## 1. Vision

African businesses should be able to discover trustworthy global suppliers, understand products through live demonstrations, compare structured quotations, coordinate trade and manage their own business growth in one connected digital workspace.

Launch sequence: Uganda is the sole initial destination market; China is the first supplier-recruitment corridor. Expansion to other African markets and global supplier corridors follows evidence and explicit approval. No category is open for trade yet.

Tradeshift is:
- Africa-focused for buyer experience, support, localisation and market access.
- Globally open to legitimate manufacturers, wholesalers and exporters.
- A software platform supported by professional services.
- A facilitator of discovery and coordination, not a bank, customs authority, freight carrier or guarantor.

## 2. Strategic pillars

| Pillar | Intended outcome | Six-month proof |
|---|---|---|
| Business Hub | SMEs and enterprises manage customers, services, projects and growth | Pilot organisations complete core workflows |
| Global Trade | African buyers discover international suppliers and products | Supplier directory, catalogue, RFQs and quotations operate end-to-end |
| Tradeshift Live | Buyers see product demonstrations and interact with suppliers | Scheduled managed-provider live event with product links and moderated chat; replay only if D-063 consent, retention, provider and approval conditions are met |
| Trade Services | Buyers receive practical sourcing and trade coordination support | Staff can manage support cases, checklists and shipment milestones |
| Trust & Governance | Users understand who they are dealing with and what checks were performed | Evidence-based supplier status, audit trail, reporting and complaint intake |

## 3. Target users and value

### African buyers
Importers, wholesalers, retailers, SMEs, distributors, construction firms and enterprise procurement teams. They need supplier discovery, product information, comparable quotations, clear minimum order quantities, communication and visibility into trade progress.

### Global suppliers
Manufacturers, factories, wholesalers, trading companies and exporters. They need credible exposure to African markets, product catalogue management, RFQ handling, scheduled demonstrations and lead management.

### Tradeshift staff
Operations, supplier onboarding, moderation, customer success, trade support and account management teams. They need review queues, clear permissions, auditability and operational dashboards.

## 4. Product experience principles

1. Mobile-first on constrained connections, with both native Android and browser experiences within the six-month scope (D-029). Shared API and server-side authorisation remain authoritative.
2. English-first launch; design for later French, Arabic and Portuguese localisation.
3. Show original quote currency; conversions are indicative and timestamped.
4. Disclose sponsored placements and commercial relationships.
5. Make supplier type visible: manufacturer, trading company, wholesaler or distributor.
6. Explain verification scope and date; never imply a guarantee.
7. Keep the buyer in control of RFQs, quote comparison and purchase decisions.
8. Human approval for publishing, commercial commitments and consequential AI suggestions.
9. Keep private RFQs, quotes, messages and documents private to authorised parties.
10. Use specialist providers for video, payments and logistics rather than recreating regulated infrastructure.

## 5. Six-month outcomes and key results

Targets below are internal planning targets, not market forecasts. Re-baseline after Month 1 capacity and budget review.

### Product delivery
- 100% of critical tenant-isolation and access-control tests pass.
- One end-to-end buyer RFQ → supplier quotation → buyer decision workflow passes acceptance.
- One scheduled live demonstration completes using a managed provider.
- All launch-critical flows have monitored error handling and support ownership.
- Backup restoration is successfully demonstrated before pilot launch.

### Pilot readiness
- At least 5 African buyer organisations complete guided pilot onboarding.
- At least 10 supplier organisations are onboarded with their declared supplier type and documented review status.
- At least 50 product listings pass publication checks.
- At least 3 live demonstrations are scheduled or delivered during the pilot period.
- At least 10 RFQs are created and supplier responses are measured.
- At least 80% of pilot users can complete their core task without staff intervention after onboarding.

These are stretch targets, not promises. Supplier and buyer acquisition depends on partnerships, budget and outreach capacity.

## 6. Six-month release vision

| Month | Theme | Demonstrable result |
|---|---|---|
| 1 | Validate and secure foundations | PRD, costed scope, legal/provider gates, tenancy and identity design, evidenced synthetic cross-platform proof |
| 2 | Build core workspaces | Customer, supplier, staff and admin workflows |
| 3 | Launch discovery and catalogue internally | Supplier profiles, verification queue, categories and searchable listings |
| 4 | Connect buyers and suppliers | RFQs, quotation versions, messaging and buyer shortlists |
| 5 | Demonstrate products and coordinate trade | Tradeshift Live pilot, purchase-order records, documents and milestones |
| 6 | Prove readiness with controlled pilot | Security, restore, moderation, support, analytics and pilot acceptance |

## 7. Explicit six-month non-goals

- Escrow, wallets, custody of buyer money or payment guarantees.
- Tradeshift-issued trade credit, lending, insurance or trade finance.
- Automated customs clearance, tariff determination or legal import advice.
- Guaranteed freight pricing or carrier-grade shipment tracking without contracted integrations.
- Proprietary global video infrastructure.
- Unrestricted public supplier onboarding without moderation.
- Fully open third-party professional-services marketplace.
- Multi-region microservices architecture.
- Fully autonomous AI publishing, supplier approval or purchasing.

## 8. Vision-board guardrails

- Protect the original Business Hub strategy; Global Trade is an additional division, not a replacement.
- Keep one application and codebase with explicit module boundaries.
- Maintain separate buyer and supplier organisation contexts.
- Do not start production deployment or provision paid external services without explicit authorisation.
- Do not claim incorporation, brand affiliation, supplier verification, payment integration or launch until evidence exists.
- Record changes to scope, budget, schedule and decisions in the repository.
- Use the [professional milestone execution contract](../engineering/PROFESSIONAL_MILESTONE_DELIVERY.md): bounded work, resource preflight, verified backup/rollback, reproducible tests, source-only reviewed PRs and durable evidence. Professional competency and product claims must be demonstrated, not inferred from documentation.
- No new product, third-party service marketplace, providers or production deployment are authorised by an engineering process change.

## 9. Delivery and evidence board — 19 December 2026

**19 December 2026 — founder direction D-078: desktop-first; Android frozen.** Work only on the existing desktop/browser workspace (`web/`) and shared backend (`backend/`). No Android source, dependency, emulator, build, test or deployment work until the founder explicitly resumes it. Preserve the existing Android project and checkpoint. The Android CI job is intentionally disabled rather than marked passed. The six-month product target and full G1 criteria are not declared achieved or silently removed; assess schedule impact when Android is resumed. No final stack/provider or production release is approved.

At published proof head `3da4ada2ec30bc933ef206827451ab676b03ca00`, [Repository CI run 50457465866](https://github.com/Pedurabo/TradeShift/actions/runs/50457465866) passed repository validation, browser tests/typecheck/build and backend/PostgreSQL authorisation tests. Android compilation failed resolving Kotlin Compose plugin `2.5.0`; its runtime and full cross-platform proof remain unverified.

| Track | Actual checkpoint | Next proof / decision |
|---|---|---|
| Scope and governance | D-048–D-075 recorded; 26 policy/framework items approved, W1-OD-004 partial; original five-batch workstream complete | Named owner/evidence and explicit Week 1 exit review; no new numbered batch |
| User journeys | W1-RB-02 founder-accepted (PR #77) with 20 P1 gaps, 79 partial requirements, 64 assessments, 59 proposed scenarios and 165 unexecuted scenarios carried forward | Complete applicable mapping, implementation and actual test/reviewer evidence |
| Security and data | PRs #78/#79 merged draft tenancy/security design, ten-role matrix and 33 initial data categories | Field/attachment scope, reviewed threat mitigations, data flows and specialist sign-off |
| Architecture | PR #80 technology evaluation merged; D-076 synthetic-proof approval is recorded on open PR #81, not final production stack approval | Complete the bounded proof and founder's separate stack decision |
| Desktop-first engineering | Repository validation, desktop/browser and backend/PostgreSQL checks passed at `3da4ada2`; Android frozen with compilation failure retained | Continue only desktop/backend proof and actual API runtime. Full cross-platform acceptance remains open. |
| Market, commercial and operations | Uganda-first and China-first recruitment direction; policies and assessment frameworks recorded | Discovery, category evidence, cost/capacity re-cost, provider/legal due diligence, named reviewers, scoped operational readiness |
| G1 → G6 | Week 1 and Month 1 in progress; G1 not passed; Months 2–6 not started as delivery milestones | Preserve the approved sequence and gate evidence; no production launch or external commitment |

**Next engineering action:** continue M1-PROOF-04 on PR #81: the existing desktop/browser workspace and shared backend, actual local API integration and tenant-scoped evidence. Do not restart Android or repeat the completed Week 1 work.

**Commercial and trust boundaries:** No category is open for listings/trading, no supplier or product is approved, no provider is selected, no real supplier/customer data is authorised in the proof, and no incorporation, brand permission, final compliance determination, production release or pilot operation is approved. Preserve the June 2027 controlled-pilot target contingent on G1–G6; report slip or scoped changes honestly.

### 14 December 2026 — adviser identifier reconciliation

The adviser identifier reconciliation has been closed as a documentary data-quality task. Three official-source findings remain classified strictly as organisational research: KPMG Uganda (ADV-004, corrected mapping), SGS Uganda Limited (ADV-011) and Bureau Veritas Uganda (ADV-012). PwC Uganda (ADV-003) has no official-source finding in this batch. These findings do not establish that any individual adviser has been vetted, qualified, conflict-cleared or appointed. W1-EV-001 remains open; Week 1 remains unaccepted; G1 remains not passed.
