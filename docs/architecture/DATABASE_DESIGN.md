> **Architecture status — 13 December 2026:** This document is a historical conceptual sketch only. PostgreSQL and Prisma are not approved implementation selections. Do not generate a schema, install dependencies, create migrations or provision a database from this sketch. Evaluate database, persistence and migration options during Month 1 and approve them through a recorded decision. Preserve domain invariants below where they remain consistent with approved requirements.

# Initial Database Design

Status: conceptual foundation for review. Not a production-ready migration or complete schema.

## Design principles

- PostgreSQL as the relational source of truth.
- Prisma as the ORM, with Prisma configuration aligned to the selected Prisma version.
- A user may belong to multiple organisations.
- An organisation may have many users, departments, teams, brands and locations.
- Organisation-owned records are tenant-scoped.
- Store monetary values as integer minor units, with an explicit ISO currency code.
- Preserve payment and subscription history.
- Keep payment state separate from subscription entitlement state.
- Add audit trails for sensitive changes.
- Use UTC timestamps in storage and localise in presentation.

## Initial entities

### Identity and tenancy
- User
- ExternalIdentity / authentication subject
- Organisation
- Membership
- Department
- Team
- Role
- Permission
- MemberRole
- RolePermission

### Commercial
- Plan
- PlanFeature / Entitlement
- Subscription
- SubscriptionItem (if multiple products are later supported)
- Service
- ServicePrice
- ServiceOrder
- Quote
- Invoice
- InvoiceLine
- Payment
- PaymentProviderEvent
- Refund
- CreditNote

### Operations
- Project
- Milestone
- Task
- TaskAssignment
- TimeEntry
- Contract
- Approval
- FileAsset

### Product domains
- Contact
- Lead
- Opportunity
- Campaign
- MarketingChannelConnection
- ContentItem
- CreativeRequest
- BrandKit
- Metric
- Report
- AssistantSession
- Recommendation
- Notification
- AuditEvent

## Core relationships

- User 1..n Membership; Organisation 1..n Membership.
- Membership n..m Role through MemberRole.
- Role n..m Permission through RolePermission.
- Organisation 1..n Subscription; Plan 1..n Subscription.
- Subscription 1..n Payment attempts/transactions as appropriate.
- Organisation 1..n ServiceOrder; Service 1..n ServiceOrder.
- Organisation 1..n Project; Project 1..n Task.
- Organisation 1..n AuditEvent.

## Initial Prisma model sketch

The following is a starting sketch for the foundational records. It intentionally omits many production concerns listed below. Prisma 7 projects may keep connection configuration in `prisma.config.ts`; confirm generator/provider syntax against the pinned Prisma version before generating a client.

```prisma
generator client {
  provider = "prisma-client"
  output   = "../src/generated/prisma"
}

datasource db {
  provider = "postgresql"
}

enum OrganisationStatus {
  PENDING
  ACTIVE
  SUSPENDED
  CLOSED
}

enum MembershipStatus {
  INVITED
  ACTIVE
  SUSPENDED
  REMOVED
}

enum SubscriptionStatus {
  PENDING
  ACTIVE
  PAST_DUE
  CANCELLED
  EXPIRED
}

enum PaymentStatus {
  PENDING
  SUCCEEDED
  FAILED
  REFUNDED
  PARTIALLY_REFUNDED
}

model User {
  id          String       @id @default(cuid())
  authSubject String       @unique
  email       String       @unique
  name        String?
  memberships Membership[]
  createdAt   DateTime     @default(now())
  updatedAt   DateTime     @updatedAt
}

model Organisation {
  id             String             @id @default(cuid())
  name           String
  slug           String             @unique
  status         OrganisationStatus @default(PENDING)
  countryCode    String             @default("UG")
  defaultCurrency String            @default("USD")
  memberships    Membership[]
  subscriptions  Subscription[]
  serviceOrders  ServiceOrder[]
  projects       Project[]
  auditEvents    AuditEvent[]
  createdAt      DateTime           @default(now())
  updatedAt      DateTime           @updatedAt
}

model Membership {
  id             String           @id @default(cuid())
  userId         String
  organisationId String
  status         MembershipStatus @default(INVITED)
  user           User             @relation(fields: [userId], references: [id])
  organisation   Organisation     @relation(fields: [organisationId], references: [id])
  createdAt      DateTime         @default(now())

  @@unique([userId, organisationId])
  @@index([organisationId, status])
}

model Plan {
  id             String         @id @default(cuid())
  code           String         @unique
  name           String
  priceMinor     Int
  currency       String         @default("USD")
  billingInterval String        @default("YEARLY")
  active         Boolean        @default(true)
  subscriptions  Subscription[]
}

model Subscription {
  id             String             @id @default(cuid())
  organisationId String
  planId         String
  status         SubscriptionStatus @default(PENDING)
  startsAt       DateTime?
  endsAt         DateTime?
  autoRenew      Boolean            @default(false)
  organisation   Organisation       @relation(fields: [organisationId], references: [id])
  plan           Plan               @relation(fields: [planId], references: [id])
  payments       Payment[]
  createdAt      DateTime           @default(now())
  updatedAt      DateTime           @updatedAt

  @@index([organisationId, status])
}

model Service {
  id            String         @id @default(cuid())
  code          String         @unique
  name          String
  description   String?
  priceMinor    Int
  currency      String         @default("USD")
  active        Boolean        @default(true)
  serviceOrders ServiceOrder[]
}

model ServiceOrder {
  id             String      @id @default(cuid())
  organisationId String
  serviceId      String
  status         String      @default("DRAFT")
  amountMinor    Int
  currency       String
  organisation   Organisation @relation(fields: [organisationId], references: [id])
  service        Service      @relation(fields: [serviceId], references: [id])
  payments       Payment[]
  createdAt      DateTime    @default(now())
}

model Payment {
  id             String        @id @default(cuid())
  subscriptionId String?
  serviceOrderId String?
  provider       String
  providerRef    String?
  idempotencyKey String        @unique
  amountMinor    Int
  currency       String
  status         PaymentStatus @default(PENDING)
  paidAt         DateTime?
  subscription   Subscription? @relation(fields: [subscriptionId], references: [id])
  serviceOrder   ServiceOrder? @relation(fields: [serviceOrderId], references: [id])
  createdAt      DateTime      @default(now())

  @@index([provider, providerRef])
}

model Project {
  id             String       @id @default(cuid())
  organisationId String
  name           String
  status         String       @default("PLANNED")
  organisation   Organisation @relation(fields: [organisationId], references: [id])
  tasks          Task[]
  createdAt      DateTime     @default(now())
}

model Task {
  id        String   @id @default(cuid())
  projectId String
  title     String
  completed Boolean  @default(false)
  dueAt     DateTime?
  project   Project  @relation(fields: [projectId], references: [id])
}

model AuditEvent {
  id             String       @id @default(cuid())
  organisationId String
  actorUserId    String?
  action         String
  resourceType   String
  resourceId     String?
  metadata       Json?
  createdAt      DateTime     @default(now())
  organisation   Organisation @relation(fields: [organisationId], references: [id])

  @@index([organisationId, createdAt])
}
```

## Required before production

1. Implement the complete role/permission relations and policy evaluation.
2. Add department/team membership and organisation-scoped unique constraints.
3. Add plan feature entitlements, limits and versioned prices.
4. Add immutable payment provider events, signature verification and idempotency.
5. Add invoices, invoice lines, refunds, credit notes and reconciliation.
6. Define tax calculation, currency conversion policy (if needed) and rounding.
7. Add project assignments, approvals and service-delivery records.
8. Add file metadata, access rules, upload validation and retention.
9. Add indexes for all high-volume tenant-scoped access patterns.
10. Add audit events for privileged actions and payment/subscription changes.
11. Review referential actions, deletion policies and archival requirements.
12. Test cross-tenant isolation, migrations and restore procedures.

Never use floating-point types for money. Price changes must not rewrite historical transactions or existing contract terms. A payment provider callback must be verified server-to-server before changing subscription state.
 

## Global Trade conceptual data additions

These are domain-level requirements, not a complete Prisma schema. Model names, relations, indexes, enums and referential actions must be reviewed against the pinned Prisma version before migrations are created.

### Supplier and verification
- SupplierProfile: organisationId, declaredSupplierType, publicProfile fields, onboardingStatus.
- SupplierEvidence: supplierProfileId, evidenceType, restricted object reference, submittedAt, reviewState, retentionClass.
- VerificationReview: supplierProfileId, reviewerId, decision, scope, checkedAt, expiresAt, rationale and evidence references.
- VerificationCheck: reviewId, checkType, outcome, performedAt, source/method and limitations.
- SupplierStatusHistory: previous/new status, actor and timestamp.

### Catalogue and discovery
- ProductCategory: parentId, code, name, active.
- ProductListing: supplierOrganisationId, categoryId, status, title, description, originCountry, supplierTypeSnapshot, MOQ, priceBasis, currency, leadTime and publication timestamps.
- ProductAttribute: listingId, attributeKey, typed/normalised value and unit.
- ProductMedia: listingId, restricted storage key, media type, moderation status and display order.
- SavedSupplier / SavedProduct: buyerOrganisationId and target reference with tenant-scoped uniqueness.
- ListingModeration: listingId, reviewer, decision, reason and audit timestamps.

### RFQ and quotation
- RFQ: buyerOrganisationId, creatorId, destination, deadline, status and visibility.
- RFQLine: RFQ product/specification, quantity and unit.
- RFQInvitation: RFQId, supplierOrganisationId, invitation status and timestamps.
- Quotation: RFQId, supplierOrganisationId, current version pointer and status.
- QuotationVersion: version number, currency, unit/total amounts, MOQ, validity, lead time, shipping basis, Incoterms where applicable, exclusions and immutable terms snapshot.
- QuotationMessage / Conversation: participant organisation context and access policy.
- BuyerDecision: buyer organisation, selected quotation version or decision reason, actor and timestamp.

### Orders and trade operations
- PurchaseOrder: buyerOrganisationId, supplierOrganisationId, selectedQuotationVersionId, status and terms snapshot.
- PurchaseOrderLine: product/specification snapshot, quantity, unit price and currency.
- TradeMilestone: purchaseOrderId, milestoneType, status, expectedAt, occurredAt and source.
- TradeDocument: purchaseOrderId, uploader organisation, documentType, private storage key, access scope, scan status and retention metadata.
- TradeSupportCase: reporter, parties, category, priority, status, assigned staff and resolution.

### Live commerce
- LiveEvent: supplierOrganisationId, hostUserId, status, scheduled start/end, providerKey, providerEventId, access policy, consent state and replay policy.
- LiveEventProduct: eventId and listingId.
- LiveEventModeration: eventId, actor, action, reason and timestamp.
- LiveChatMessage: eventId, sender organisation/user, content, moderation state and timestamps.
- ProviderWebhookEvent: providerKey, externalEventId unique, signature verification outcome, payload reference and processing state for idempotency.

### Required data invariants
1. Every private RFQ, quotation, conversation, purchase order and document has explicit buyer/supplier organisation relationships and policy checks.
2. A quotation version is immutable after submission; edits create a new version.
3. Purchase orders snapshot selected quote terms so later quote edits cannot rewrite historical records.
4. Public supplier verification displays only reviewed status metadata; evidence files remain restricted.
5. A product listing is publicly visible only after publication/moderation state permits it.
6. A live event can only link products owned by the host supplier organisation and already published.
7. Provider webhook external IDs are unique and processing is idempotent.
8. Monetary values use integer minor units plus ISO currency; never floating-point.
9. Indicative FX rates store source and timestamp and are not treated as executable prices.
10. Every sensitive state transition records actor, organisation context and timestamp.

Do not create migrations until the domain model, access rules, retention, legal requirements and Prisma-version compatibility are reviewed.