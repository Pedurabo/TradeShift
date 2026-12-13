> **Architecture status — 13 December 2026:** Domain boundaries and business invariants below are conceptual inputs for Month 1 review. The suggested repository tree and Prisma-specific infrastructure examples are not an approved implementation structure. Retain domain separation principles, but choose concrete project layout and adapters only after backend/browser architecture decisions are approved.

# Domain Boundaries and Repository Structure

## Domain ownership

| Module | Owns | Does not own |
|---|---|---|
| identity | User identity references and sessions integration | Organisation roles |
| organisations | Organisations, memberships, departments, teams | Authentication credentials |
| access-control | Roles, permissions and policy evaluation | User identity lifecycle |
| catalogue | Plans, service definitions and feature definitions | Payment collection |
| subscriptions | Subscription lifecycle, renewal dates and entitlements | Provider transaction truth |
| payments | Payment attempts, provider events, refunds and reconciliation | Feature permissions |
| CRM | Contacts, leads, opportunities and activities | Organisation membership |
| marketing | Campaigns, content calendar and channel connections | Payment ledger |
| creative | Brand assets, requests, reviews and approvals | File storage infrastructure |
| projects | Projects, milestones, tasks and assignments | Customer subscription status |
| analytics | Metrics, aggregates, reports and attribution | Raw credentials for external platforms |
| AI | Assistant sessions, prompts, generated drafts and recommendations | Autonomous approval of consequential actions |
| notifications | Email and in-app notification delivery | Business ownership rules |
| governance | Audit events and administrative records | Domain-specific business state |

## Suggested repository tree

```text
TradeShift/
├── docs/
│   ├── product/
│   ├── architecture/
│   ├── business/
│   ├── governance/
│   └── delivery/
├── prisma/
│   ├── schema.prisma
│   ├── migrations/
│   └── seed.ts
├── public/
│   ├── images/
│   ├── icons/
│   └── brand/
├── src/
│   ├── app/
│   │   ├── (marketing)/
│   │   ├── (auth)/
│   │   ├── (workspace)/workspace/
│   │   ├── admin/
│   │   ├── staff/
│   │   └── api/
│   ├── modules/
│   │   ├── identity/
│   │   ├── organisations/
│   │   ├── access-control/
│   │   ├── catalogue/
│   │   ├── subscriptions/
│   │   ├── payments/
│   │   ├── crm/
│   │   ├── marketing/
│   │   ├── creative/
│   │   ├── projects/
│   │   ├── analytics/
│   │   ├── ai/
│   │   ├── notifications/
│   │   └── governance/
│   ├── components/
│   │   ├── ui/
│   │   ├── marketing/
│   │   ├── workspace/
│   │   └── shared/
│   ├── lib/
│   │   ├── auth/
│   │   ├── database/
│   │   ├── payments/
│   │   ├── storage/
│   │   ├── email/
│   │   ├── security/
│   │   └── validation/
│   ├── config/
│   └── types/
├── tests/
│   ├── unit/
│   ├── integration/
│   ├── e2e/
│   ├── security/
│   └── tenancy/
├── .github/workflows/
├── .env.example
├── package.json
└── README.md
```

## Module internal structure

Where complexity warrants it, each module may use:
- `domain/` for entities, value objects and rules.
- `application/` for use cases and DTOs.
- `infrastructure/` for Prisma repositories and provider adapters.
- `presentation/` for route handlers or module-specific API schemas.
- `tests/` for module tests.

Keep the first implementation proportionate; do not create empty abstraction layers merely to fill the tree.

## Cross-module rules

- Access control is checked at application boundaries and again where sensitive domain operations require it.
- Organisation-scoped entities carry an organisation ID and are queried with it.
- Payment events are idempotent and auditable.
- Subscription entitlements are computed from subscription state and plan features.
- File metadata and access policy live in the application; binary content lives in object storage.
- Modules communicate through explicit interfaces or domain events, not direct access to another module's internal tables.


## Global Trade domain boundaries

| Module | Owns | Does not own |
|---|---|---|
| supplier-management | Supplier organisation profile, declared supplier type, onboarding status | Identity credentials or independent legal certification |
| supplier-verification | Evidence submissions, reviewer decisions, check scope/date/expiry | Guarantee of product quality or transaction performance |
| product-catalogue | Published product listings, specifications, MOQ, media and categories | Purchase settlement |
| marketplace-discovery | Search, filters, follows and disclosed sponsored placement | Supplier verification decisions |
| RFQ | Buyer requests, invitations, responses and deadlines | Binding legal advice or payment custody |
| quotations | Supplier quote versions, terms, currency, validity and status | FX execution |
| trade-messaging | Buyer/supplier threads, moderation and reports | External messaging provider credentials |
| purchase-orders | Buyer-confirmed order records and amendments | Escrow or legal determination of contract formation |
| trade-operations | Shipment milestones, document checklist and status history | Customs clearance or carrier system of record |
| live-commerce | Events, stream metadata, chat moderation and replay references | Video transport infrastructure |
| trade-support | Support cases, complaint intake and escalation | Arbitration or guaranteed dispute resolution |
| logistics-directory | Provider profiles, referrals and contact details | Carrier performance guarantees |

Cross-domain rules:
- A user may hold buyer and supplier memberships through different organisations, but permissions are explicit and context-specific.
- Public listing publication is a deliberate state transition with moderation checks.
- RFQs and quotations are private to invited parties; no cross-tenant disclosure.
- A quote is versioned; changes to price, MOQ, currency, Incoterms, lead time or validity create a new version or auditable amendment.
- A purchase order references the accepted quote version and stores a snapshot of material commercial terms.
- Verification status is time-bounded and scope-specific, not a universal trust guarantee.
- Stream event and recording access follows supplier ownership, buyer access and consent rules.
- Documents are access-controlled and retention rules are explicit.
