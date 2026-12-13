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
