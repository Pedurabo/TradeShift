# Budget and Financial Model

Status: planning estimate only. Obtain supplier quotes, confirm legal/statutory fees and validate customer willingness to pay before committing funds.

## 1. Six-month initial cash budget

Proposed controlled cash budget: **USD 5,500**. This excludes salaries, founder compensation, office rent and major paid advertising campaigns. The project is primarily implemented in-house.

| Category | Allocation |
|---|---:|
| Company setup, legal and governance | USD 500 |
| Brand identity and UI/UX assets | USD 400 |
| Domain, hosting and infrastructure | USD 750 |
| Database, storage, backups and monitoring | USD 500 |
| Security, privacy and compliance | USD 650 |
| Payment integration and testing | USD 250 |
| Marketing, sales and customer acquisition | USD 1,000 |
| Customer support and operational tools | USD 350 |
| Contingency | USD 1,100 |
| **Total** | **USD 5,500** |

These amounts are planning allocations, not quotations or verified statutory fee schedules.

## 2. Staged release

| Stage | Amount | Purpose |
|---|---:|---|
| Foundation | USD 1,000 | Governance, requirements, identity and infrastructure |
| MVP development | USD 2,000 | Main application and customer workflows |
| Testing and launch | USD 1,000 | Security, QA and payment testing |
| Initial sales | USD 500 | Marketing and acquisition |
| Reserve | USD 1,000 | Contingency |
| **Total** | **USD 5,500** | |

Release funds against milestones and evidence. Do not spend the full reserve automatically.

## 3. Internal labour

Track founder and team contribution separately as an economic cost:
- Estimated hours by role.
- Internal hourly or monthly shadow rate.
- Product and engineering effort.
- QA, security and operations effort.
- Sales and customer onboarding effort.

This gives a realistic view of total product cost even where cash payroll is not paid initially.

## 4. Proposed annual subscription prices

| Plan | Proposed annual price |
|---|---:|
| Essential | USD 200 |
| Growth | USD 600 |
| Professional | USD 1,500 |
| Enterprise | Custom; indicative starting point USD 5,000/year |

Prices are hypotheses to validate with prospective customers. The minimum subscription is USD 200/year. Professional services and advertising spend are separately scoped and priced.

## 5. Illustrative customer mix

| Plan | Customers | Price | Annual revenue |
|---|---:|---:|---:|
| Essential | 30 | USD 200 | USD 6,000 |
| Growth | 15 | USD 600 | USD 9,000 |
| Professional | 5 | USD 1,500 | USD 7,500 |
| Enterprise | 2 | USD 5,000 | USD 10,000 |
| **Total** | **52** | | **USD 32,500** |

The total is USD 32,500 (not USD 31,500). This is an illustrative scenario, not a forecast. It excludes churn, discounts, taxes, payment fees, refunds, bad debt and delivery costs.

## 6. Payment fees

Provider rates change and must be reconfirmed at contracting. One reviewed published example for Flutterwave lists 3% for local mobile money/wallet payments and 4.8% for local/international cards, excluding applicable VAT and other charges. A USD 200 payment at 3% would imply approximately USD 6 in fees before applicable taxes/other charges. Do not hard-code provider fees in product logic.

Build payment-provider adapters and keep provider references, fees, gross amounts, net settlements and reconciliation records distinct.

## 7. Financial metrics

- Annual recurring revenue (ARR).
- New subscriptions and renewal rate.
- Churn and cancellations.
- Average revenue per organisation.
- Customer acquisition cost (CAC).
- Gross margin by subscription and service line.
- Payment failure and recovery rate.
- Service delivery utilisation and cycle time.
- Cash runway and committed expenditure.

## 8. Break-even method

Calculate monthly fixed operating costs plus variable delivery costs. Compare these with monthly recognised subscription revenue (annual contract value divided by 12 for management reporting) plus service gross profit. Do not treat annual cash collection as monthly recurring profit. Include taxes, payment fees, refunds, discounts, support and the value of internal labour.

## 9. Spending principles

Avoid premature office costs, large outsourced development contracts, excessive SaaS tools, and complex marketplace/AI expenditure before demand is validated.

Do not underfund security, tenant isolation, backups, recovery tests, privacy, QA, payment reconciliation, customer acquisition and customer support.


## Global Trade and Tradeshift Live budget reassessment

The existing USD 5,500 initial budget is a prior planning baseline for the narrower Business Hub/services concept. It must not be represented as a validated budget for the expanded six-month Global Trade MVP.

Month 1 must produce a bottom-up costed plan covering:
- development capacity and QA/security review;
- identity, database, hosting, storage, backups and observability;
- managed video/streaming fees, recording, bandwidth and moderation;
- supplier verification checks and any independent inspection costs;
- legal review, platform terms, privacy/cross-border data and trade-compliance advice;
- payment-provider setup and transaction costs if an approved integration is included;
- buyer/supplier acquisition, onboarding, support and content moderation;
- contingency, foreign exchange and recurring operational costs.

Obtain written provider quotations and model fixed, variable and per-event costs. Estimate streaming cost using expected concurrent viewers, average session duration, video quality, recording and egress. Keep video usage caps and event quotas configurable.

If the validated budget cannot support all workstreams, prioritise the secure marketplace core (supplier onboarding, product listings, RFQ, quotations, messaging, moderation and audit). Use a limited managed-video pilot or defer Tradeshift Live rather than compromise tenancy, trust, legal review, security or restore testing.

No budget amount, provider price, customer count or revenue forecast is approved by this note.

## D-073 — approved re-cost assessment

A full six-month bottom-up re-cost and delivery-capacity assessment is approved. Produce minimum controlled-pilot, base-roadmap and higher-cost/expanded-scope scenarios. Separate one-time, recurring, usage-variable/per-event, taxes/fees, contingency and FX. Map costs to deliverables, months, dependencies, roles, quantities, rates, source/confidence and cash timing. Include legal, privacy/security, identity, infrastructure, video/moderation, supplier evidence, QA, support and conditional payment/FX costs. Distinguish quotes, estimates and unknowns; separate cash from unpaid labour and model capacity by role/skill/availability. Present baseline, increase, phased-scope and additional-resource options. Scope changes require separate approval and preserve security, tenant isolation, verification, RFQ integrity and restore controls. Assessment only; no spending, hiring, contracts, provider, provisioning or deployment authorised.
