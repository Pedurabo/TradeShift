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
