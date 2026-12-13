# Product Requirements Document — Tradeshift

**Version:** 1.0 planning baseline  
**Target MVP date:** 13 June 2027  
**Status:** Proposed requirements; validate during Month 1 before implementation commitments.

## 1. Product summary

Tradeshift is one Africa-focused business and B2B trade platform with four connected divisions:
1. Business Hub.
2. Global Trade marketplace.
3. Tradeshift Live.
4. Trade Services.

The application uses one identity and organisation foundation with role-specific public, buyer, supplier, staff and administrator experiences.

## 2. Goals

- Help African businesses discover international suppliers and wholesale products.
- Give legitimate suppliers structured access to African business buyers.
- Support product demonstrations and buyer engagement through managed live video.
- Standardise RFQs, quotations, communication and basic trade coordination.
- Provide SMEs and enterprises with customer, service, project and growth operations.
- Create auditable trust, moderation and support workflows.

## 3. Non-goals for MVP

No escrow or custody of funds; no trade finance; no customs clearance; no guaranteed product quality; no carrier-grade logistics; no proprietary video CDN; no automated legal/compliance determinations; no open third-party service-provider marketplace.

## 4. User roles

- Visitor: browse public supplier profiles and published products.
- Buyer owner/admin: manage buyer organisation, members, RFQs, quotes, purchase records and documents.
- Buyer member/procurement officer: create RFQs, compare quotations and manage assigned records.
- Supplier owner/admin: manage supplier profile, team, listings, RFQs and live events.
- Supplier sales member: respond to assigned RFQs and communicate with buyers.
- Tradeshift onboarding reviewer: review supplier submissions and evidence.
- Tradeshift moderator: review listings, streams, chat reports and abuse cases.
- Tradeshift customer-success/trade-support staff: support buyers and suppliers, record case outcomes.
- Platform administrator: configure categories, plans, access policies and platform settings.
- Auditor: read permitted audit records without operational write privileges.

A person may belong to more than one organisation. Every action must be performed in an explicit organisation context and checked server-side.

## 5. MVP functional requirements

### 5.1 Identity, organisations and access
- FR-001 Users can register/sign in using the selected identity provider.
- FR-002 Users can create or accept membership in an organisation.
- FR-003 Organisation type distinguishes buyer, supplier, Tradeshift internal and other approved types.
- FR-004 Server-side RBAC enforces permissions for every protected operation.
- FR-005 Platform staff privileges are separate from customer organisation roles.
- FR-006 Sensitive actions create audit events.
- FR-007 Cross-tenant object access is denied and tested.

### 5.2 Supplier onboarding and verification
- FR-010 Supplier applies with legal/business name, country, address, contact, website and declared supplier type.
- FR-011 Supplier type is one of manufacturer/factory, trading company, wholesaler, distributor or exporter, with approved extensions.
- FR-012 Supplier submits evidence through restricted file storage.
- FR-013 Reviewer records checks performed, evidence references, decision, reviewer, date, scope, expiry/recheck date and reason.
- FR-014 Public badge displays only approved status, scope and date.
- FR-015 Statuses include draft, submitted, under review, additional information required, approved with scope, rejected, suspended and expired.
- FR-016 Verification language clearly states that checks are not a guarantee of quality, solvency, compliance or fulfilment.

### 5.3 Product catalogue and discovery
- FR-020 Approved suppliers can create product drafts.
- FR-021 Listings contain name, category, description, specifications, media, country of origin, supplier type, MOQ, indicative price basis/currency, lead time and export markets where known.
- FR-022 Supplier submits listings for moderation before publication.
- FR-023 Public visitors can search published listings and supplier profiles.
- FR-024 Filters include category, country, supplier type, MOQ band and other reliable structured attributes.
- FR-025 Buyers can save products and suppliers to a shortlist.
- FR-026 Sponsored listings are clearly labelled.
- FR-027 Product claims and media can be reported; moderation actions are logged.

### 5.4 RFQ and quotation workflow
- FR-030 Buyer creates an RFQ with product/specification, quantity, destination country/city/port where known, required date, attachments and response deadline.
- FR-031 Buyer selects suppliers or submits to a moderated category-based discovery workflow.
- FR-032 Only invited suppliers and authorised buyer members can access private RFQ details.
- FR-033 Supplier submits a versioned quotation.
- FR-034 Quote records currency, unit price, MOQ, validity, lead time, shipping basis, Incoterms where applicable, exclusions and notes.
- FR-035 Buyer can compare received quotes and ask clarification questions.
- FR-036 Quote acceptance is recorded as buyer intent/selection; legal contract formation is governed by the parties' terms and applicable law.
- FR-037 Every quote amendment is versioned and auditable.

### 5.5 Buyer-supplier messaging
- FR-040 Authenticated parties can message within an RFQ or permitted supplier conversation.
- FR-041 Users can report abuse, block contact where appropriate and receive moderation support.
- FR-042 Rate limits, spam controls and audit metadata are implemented.
- FR-043 Private attachments are access-controlled and scanned.

### 5.6 Tradeshift Live
- FR-050 Approved suppliers can propose a live event associated with a published listing or catalogue.
- FR-051 Staff can approve, reject or request changes to events.
- FR-052 Event page displays host, schedule, linked products, language, access policy and disclosure.
- FR-053 Authenticated viewers can join, ask moderated questions and open product details.
- FR-054 Product cards and RFQ calls-to-action are associated with the event.
- FR-055 Recordings/replays are available only when provider capability, consent and retention rules permit.
- FR-056 Provider webhooks are authenticated and idempotently processed.
- FR-057 Host controls and moderation can end or suspend an event.
- FR-058 Provider failure has a documented fallback (reschedule, replay or listing/RFQ path).

### 5.7 Trade records and support
- FR-060 Buyer can create a purchase-order record referencing a selected quote version.
- FR-061 Material commercial terms are snapshotted; amendments are auditable.
- FR-062 Parties can record order status and shipment milestones.
- FR-063 Parties can upload and share approved trade documents with role-based access.
- FR-064 Staff can manage support and complaint cases with ownership, priority, status and resolution notes.
- FR-065 MVP describes logistics data as manually entered unless a contracted integration supplies it.

### 5.8 Business Hub
- FR-070 Customer organisation can manage profile, members, services and subscriptions.
- FR-071 Customer can request services and receive quotations.
- FR-072 Staff can assign projects, milestones, tasks and deliverables.
- FR-073 Customers can review and approve deliverables.
- FR-074 Basic CRM supports contacts, leads, activities and follow-up status.
- FR-075 Basic reports show service delivery, lead pipeline and available campaign metrics.
- FR-076 Subscription entitlements are enforced server-side; service work is separately priced.

### 5.9 Administration and analytics
- FR-080 Staff dashboards show supplier review queue, listing queue, RFQs, live events, support cases and key operational metrics.
- FR-081 Admin can configure categories, prohibited listing rules and subscription plans.
- FR-082 All privileged actions are audited.
- FR-083 Reports distinguish platform activity from verified commercial transactions.

## 6. Non-functional requirements

- Security: threat model, server-side authorisation, tenant isolation, secure sessions, secrets management, upload validation, rate limiting and dependency checks.
- Privacy: data minimisation, purpose limitation, consent and retention rules; cross-border data processing reviewed before launch.
- Reliability: graceful provider failure, idempotent webhooks, retry policies and operational alerts.
- Performance: mobile-first; paginated catalogue; image optimisation; lazy-loaded media; measured performance on modest connections.
- Accessibility: keyboard-operable core flows, semantic structure, readable contrast and captions where supported.
- Localisation: store ISO country/currency/language codes; display timezone-aware event schedules.
- Auditability: trace supplier reviews, quote versions, access changes, moderation and order milestones.
- Recoverability: documented backups and a tested restore before pilot.
- Maintainability: modular monolith, typed contracts, automated tests and CI.

## 7. Acceptance journeys

### Journey A — Supplier to published listing
Supplier registers → creates supplier organisation → submits profile/evidence → reviewer checks evidence and records scope → supplier approved → listing submitted → moderation approves → listing is searchable. Verify rejected/expired suppliers cannot publish.

### Journey B — Buyer RFQ to quote comparison
Buyer registers → creates buyer organisation → finds product → creates private RFQ → invites supplier → supplier submits versioned quote → buyer compares terms → buyer records selection/decision. Verify other buyers cannot access the RFQ or quote.

### Journey C — Product live demonstration
Approved supplier schedules event → moderator approves → event page links products → host starts managed stream → buyers join and ask moderated questions → product card opens → buyer submits RFQ → recording is published only with valid consent and provider support.

### Journey D — Purchase and trade coordination
Buyer records selected quote → creates PO snapshot → parties record payment externally or provider reference where applicable → shipment milestones and documents are added → support case can be raised. No Tradeshift custody of funds.

### Journey E — Business Hub service delivery
Customer requests service → staff quotes → customer approves → project/tasks created → deliverables submitted → customer approves → report shows activity and outcome.

## 8. Release gates

- Gate 0: approved scope, budget, legal review plan, provider feasibility and named owners.
- Gate 1: secure tenancy and organisation foundation.
- Gate 2: supplier onboarding and catalogue internal acceptance.
- Gate 3: RFQ/quotation privacy and versioning acceptance.
- Gate 4: managed livestream proof-of-concept and moderation acceptance.
- Gate 5: trade record/support workflows and Business Hub pilot.
- Gate 6: security, restore, operational and pilot readiness approval.

## 9. Open decisions requiring evidence

Identity provider; video provider; file storage; payment provider; FX source; hosting and observability; verification vendors/inspection process; legal terms; restricted-product policy; languages; final pricing; supplier acquisition channels; buyer acquisition partners; budget and staffing. No vendor or integration is treated as selected until reviewed and approved.
