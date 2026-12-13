> **Architecture status — 13 December 2026:** This file contains an earlier implementation proposal, not an approved technology selection. Its Next.js/React/TypeScript/Prisma/Vercel recommendations must not be treated as defaults. D-025 establishes Android Studio, Kotlin/Jetpack Compose and PowerShell as the current development direction; backend framework, browser framework, database/data-access layer, hosting and identity provider remain open for Month 1 evaluation. The browser experience remains mandatory. Review and replace this proposal through an approved architecture decision before scaffolding or dependency selection.

# Implementation Blueprint

## Architecture decision

Build one unified application and one repository, initially as a modular monolith. It contains public marketing pages, customer workspace, staff workspace and administration portal. These are route/layout areas of one product, not separate applications.

### Recommended stack

| Layer | Proposed technology |
|---|---|
| Web and application | Next.js, React, TypeScript |
| UI | Tailwind CSS and accessible component primitives |
| Server application | Next.js server-side modules and API routes |
| Database | PostgreSQL |
| ORM | Prisma |
| Authentication | Established identity provider, selection pending |
| Validation | Zod |
| File storage | S3-compatible object storage |
| Background work | Redis-backed queue or managed job service |
| Payments | Provider adapters; final providers pending Uganda availability review |
| Deployment | Vercel initially, subject to cost and operational validation |
| Tests | Unit, integration, end-to-end and tenant-isolation suites |

This is a recommendation, not a statement that these services are already configured.

## Application areas

- Public website: home, services, solutions, pricing, about, resources, contact and registration.
- Customer workspace: overview, organisation settings, subscriptions, service catalogue, CRM, marketing, creative requests, projects, files and reports.
- Staff workspace: client accounts, assignments, delivery queues, tasks, approvals and support.
- Admin workspace: platform configuration, users, organisations, plans, billing oversight, audit and operational reports.

## Layering

1. Presentation: route groups, layouts, UI components and forms.
2. Application: use cases, input validation, authentication and authorisation.
3. Domain: business rules and entities within each module.
4. Infrastructure: Prisma repositories, storage, email, payment and external API adapters.

Routes and UI components must not contain core business rules. Domain modules expose explicit service interfaces. Avoid circular module dependencies.

## Security requirements

- Enforce organisation membership and permissions on the server for every protected operation.
- Never rely on hiding a UI element as authorisation.
- Scope organisation-owned queries by organisation ID.
- Use composite constraints and tenant-aware repository methods where appropriate.
- Test IDOR and cross-tenant access attempts.
- Separate platform-admin privileges from customer organisation roles.
- Store secrets only in server-side environment variables/secret management.
- Validate uploads, file type, size and access.
- Rate-limit authentication and sensitive endpoints.
- Audit privileged changes, payment state changes and access-control changes.
- Use verified payment-provider callbacks, signature checks and idempotency.
- Keep backups and perform documented restoration exercises.

## Payment and subscription workflow

1. Customer selects an annual plan.
2. Create a pending subscription/checkout attempt.
3. Create payment request with a unique idempotency key.
4. Provider processes payment.
5. Server verifies provider result, signature and transaction status.
6. Persist immutable provider event and payment record.
7. Activate subscription only after verified success.
8. Grant entitlements from the active subscription.
9. Schedule renewal reminders and expiry handling.
10. Reconcile provider settlements against internal records.

Browser redirects alone must never activate paid access. Failed or duplicate callbacks must not grant duplicate entitlements or duplicate charges.

## Deployment and quality

Use separate development, staging and production environments. Apply database migrations through reviewed deployment steps. CI should run formatting/lint, type checking, unit tests, integration tests, build and security checks. Production release requires a tested backup/restore process and a rollback plan.

## Non-goals for initial launch

- Public third-party provider marketplace.
- Microservices.
- Complex multi-region infrastructure.
- Fully autonomous AI publishing or ad-spend decisions.
- Unlimited included agency work.


## Global Trade and live-commerce architecture

Extend the same modular monolith with bounded modules for:
- supplier-profiles and supplier-verification;
- product-catalogue and category-taxonomy;
- buyer-workspaces and supplier-following;
- RFQ and quotation management;
- buyer-supplier conversations and moderation;
- purchase-orders and trade-milestones;
- trade-documents and file access;
- live-events, stream-provider integration and replay metadata;
- marketplace discovery, ranking and sponsored-placement disclosure;
- trade-support and dispute intake.

### Integration boundaries
- Live video: integrate a managed provider behind a provider adapter. Persist provider IDs, event status, access policy, recording consent and metadata; do not persist provider secrets in client code. Confirm provider geographic availability, recording controls, moderation, data-processing terms, pricing and concurrency limits before selection.
- Payments: use a licensed/approved provider for any payment collection. MVP should link or record externally completed payments where lawful and operationally safe; Tradeshift does not hold funds, operate escrow or guarantee settlement.
- Logistics: begin with directory/referral and manual milestone updates. Do not promise real-time freight prices, customs calculations or shipment tracking without contracted data integrations.
- Translation/currency: show original quote currency and clearly labelled indicative conversions with timestamp/source; do not treat estimates as binding FX quotes.
- Messaging: in-platform messaging with reporting, rate limits and audit/moderation controls. WhatsApp/email may be notification or assisted-contact channels only after provider/API permission review.

### Marketplace security
- Separate buyer and supplier organisation roles and capabilities.
- Enforce tenant ownership and object-level permissions for every product, RFQ, quotation, conversation, order and document.
- Public product data must be deliberately published; drafts, private prices and buyer RFQs remain private.
- Supplier verification evidence is restricted to authorised reviewers; publish only status, scope and date.
- Protect streams with authenticated host controls, scheduled access, moderation tools and abuse reporting.
- Scan and validate uploads; apply file size/type limits and signed, short-lived access URLs.
- Record moderation actions, verification decisions, changes to quote/order terms and admin access.
- Prevent spam, scraping, fake engagement, listing manipulation and unauthorised stream access.

### Operational requirements
Use background jobs for notifications, stream webhooks, media processing and expiry reminders. Make webhook handling idempotent. Apply observability to stream start/failure, provider callbacks, RFQ response time, listing moderation and payment references. Document provider outage and fallback procedures.
