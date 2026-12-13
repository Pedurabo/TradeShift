# Week 1 — Scope, journeys and role baseline

**Status:** Approved as the official Week 1 review baseline on 13 December 2026; amendments remain subject to recorded review decisions.  
**Planning dates:** 14–20 December 2026.  
**Prepared:** 13 December 2026.  
**Governing sources:** [Vision Board](VISION_BOARD.md), [Product Requirements](PRODUCT_REQUIREMENTS.md), [Delivery Roadmap](../delivery/ROADMAP.md), [Decision Register](../DECISIONS.md).

## 1. Purpose and status

This document consolidates the current product direction into the official Week 1 review baseline. The product owner approved the six principal journeys and ten-role model on 13 December 2026. The baseline may be amended through recorded Week 1 review decisions. This approval does not approve a technology stack, provider, revised budget, legal position, implementation or production release.

## 2. Product scope

Tradeshift is one unified business and B2B trade platform with four connected divisions:

1. **Business Hub** — organisation workspaces, CRM, service requests, subscriptions, projects, tasks, deliverables and reporting.
2. **Global Trade** — supplier discovery, evidence-based supplier review, product catalogue, RFQs, quotations, messaging and basic trade records.
3. **Tradeshift Live** — scheduled product demonstrations using a managed video provider, moderated interaction and product-linked RFQs.
4. **Trade Services** — Tradeshift-managed sourcing assistance, trade coordination, support and complaints.

The platform shares identity, organisation membership, server-side access control, audit and administration. Android and browser experiences are both required within the six-month delivery window. Android direction is Kotlin and Jetpack Compose; browser and backend technology choices remain open.

## 3. Draft MVP capabilities

- Identity, organisation creation/membership and role-based access.
- Supplier applications, restricted evidence submission, reviewer decisions and scoped verification status.
- Supplier product drafts, moderation and public catalogue discovery.
- Buyer shortlists, private RFQs, supplier invitations and versioned quotations.
- Buyer-supplier messaging with abuse reporting and access controls.
- Scheduled managed-provider demonstrations with event approval and moderation.
- Purchase-order records referencing selected quote versions, trade documents and manually maintained milestones.
- Support/complaint case management and audit.
- Business Hub service requests, quotations, project delivery, deliverable approval and basic CRM.

## 4. Explicit MVP exclusions

- Escrow, wallets, custody of buyer funds or payment guarantees.
- Lending, insurance or trade finance.
- Automated customs clearance, tariff determinations or legal import advice.
- Guaranteed freight pricing or carrier-grade shipment tracking without contracted integrations.
- Proprietary global video infrastructure.
- Unrestricted supplier onboarding without moderation.
- Fully open third-party professional-services marketplace.
- Multi-region microservices architecture.
- Autonomous AI supplier approval, publishing or purchasing.

These exclusions are consistent with the current Vision Board and Product Requirements. Any proposed change requires recorded product-owner approval.

## 5. Principal user journeys

### J-01 — Visitor discovers a supplier and becomes a buyer

1. Visitor browses public supplier profiles and published products.
2. Visitor inspects supplier type, disclosed review status/scope/date and product details.
3. Visitor registers and creates or joins a buyer organisation.
4. Buyer member saves suppliers/products and starts an RFQ.
5. Buyer activity is scoped to the selected buyer organisation.

**Acceptance checks:** public visitors cannot access private RFQs, quotations, messages or organisation records; registration does not grant access to another organisation.

### J-02 — Supplier onboarding and product publication

1. Supplier representative registers and creates or joins a supplier organisation.
2. Supplier declares its supplier type and submits profile information.
3. Supplier submits supporting evidence through restricted storage.
4. An authorised reviewer records checks performed, evidence references, scope, outcome, reviewer and review date.
5. Approved supplier creates a product listing draft.
6. An authorised moderator reviews and approves publication.

**Acceptance checks:** supplier evidence is not public by default; review status does not imply a guarantee; rejected, suspended or expired suppliers cannot publish; reviewer and moderator actions are audited.

### J-03 — Buyer RFQ and supplier quotation

1. Buyer creates an RFQ with specifications, quantity, destination, requested date and response deadline.
2. Buyer selects/invites suppliers or uses an approved moderated discovery route.
3. Only invited suppliers and authorised buyer members access private RFQ details.
4. Supplier submits a quotation with currency, unit price, MOQ, validity, lead time, shipping basis, exclusions and notes.
5. Supplier amendments create new quote versions.
6. Buyer compares quotations, requests clarification and records a decision.

**Acceptance checks:** non-invited suppliers and unrelated buyers cannot access the RFQ or quote; quote versions are immutable/auditable; buyer selection is not represented as legal contract formation by the platform.

### J-04 — Product demonstration and trade coordination

1. Approved supplier proposes an event linked to a published product.
2. Authorised staff review and approve the event.
3. Buyers view event details and join according to its access policy.
4. Host and moderator manage the session and questions.
5. Buyers open linked products and may submit RFQs.
6. Recording/replay is enabled only where provider capability, consent and retention rules permit.
7. Parties may record a selected quote, purchase-order snapshot, documents and manually maintained milestones.

**Acceptance checks:** event access and moderation are enforced; provider failure has a documented fallback; no platform custody of funds is implied.

### J-05 — Business Hub service delivery

1. Customer organisation requests a Tradeshift service.
2. Tradeshift staff prepare a scoped quotation.
3. Customer approves or declines.
4. Staff create a project, tasks and milestones after approval.
5. Staff submit deliverables.
6. Customer reviews and approves or requests changes.
7. The platform records service status and outcome.

**Acceptance checks:** service requests and deliverables are organisation-scoped; commercial approval and delivery actions are auditable; service purchase is distinct from annual software subscription.

### J-06 — Staff review, moderation and support

1. Staff member enters an authorised operational context.
2. Reviewer handles assigned supplier applications; moderator handles assigned content/events/reports; support staff handle assigned cases.
3. Each action records actor, role, organisation/context where relevant, object, timestamp and outcome.
4. Escalations are assigned to an authorised staff role.
5. Auditor can inspect permitted audit records without operational write access.

**Acceptance checks:** staff access is least-privilege and purpose-limited; staff permissions are separate from customer organisation roles; privileged actions are auditable.

## 6. Draft role and responsibility matrix

| Role | Permitted responsibility | Boundary |
|---|---|---|
| Visitor | Browse public profiles and published listings | No private or organisation data |
| Buyer owner/admin | Manage buyer organisation, members, RFQs, quotes and trade records | Limited to authorised buyer organisation |
| Buyer member/procurement officer | Create/manage assigned RFQs, compare quotes and communicate | No organisation administration unless separately granted |
| Supplier owner/admin | Manage supplier organisation, members, profile, listings and events | No access to other suppliers' private records |
| Supplier sales member | Respond to assigned RFQs and manage permitted conversations | No unrestricted supplier administration |
| Onboarding reviewer | Review supplier application/evidence and record scoped decision | No implied platform-wide administration |
| Moderator | Review listings, events, chat reports and abuse cases | Only assigned moderation powers |
| Customer-success/trade-support staff | Manage assigned support and trade-coordination cases | No unrestricted customer-data access |
| Platform administrator | Configure approved platform settings, categories, plans and policies | Privileged actions restricted and audited |
| Auditor | Read permitted audit records | No operational write or approval authority |

A person may belong to more than one organisation. The active organisation context must be explicit for every organisation-scoped action. A user's identity alone does not establish organisation membership or permission.

## 7. Cross-cutting access and trust principles

1. Every private business object has an owning organisation or an explicitly defined access scope.
2. Protected operations are authorised server-side.
3. Organisation context is explicit and validated on every request.
4. Cross-tenant access is denied by default.
5. Buyer RFQs, quotations, messages and private attachments are accessible only to authorised parties.
6. Supplier evidence is restricted to authorised review purposes.
7. Staff roles are separate from buyer/supplier roles.
8. Sensitive actions, permission changes, verification decisions, quote amendments and moderation outcomes are audited.
9. Public verification disclosures state scope and date and do not promise quality, solvency, compliance or fulfilment.
10. Currency conversion, where later offered, is indicative and timestamped; original quote currency remains visible.

Detailed permission actions, data classification and threat analysis are Week 2 work, not claimed complete here.

## 8. Open decisions — do not assume

- Backend framework and runtime.
- Browser framework/toolchain.
- Database engine, data-access layer and migration tooling.
- Hosting, deployment and observability providers.
- Identity provider and account recovery/MFA design.
- Secure file storage, malware scanning and retention provider.
- Notifications provider.
- Managed video provider and recording/consent model.
- Payment provider and payment scope.
- FX data source.
- Supplier verification vendors/process and evidence standards.
- Restricted-product policy and sanctions/export/import review process.
- Legal terms, privacy notices, cross-border data arrangements and retention periods.
- Pilot categories, buyer/supplier acquisition partners and validated willingness to pay.
- Revised budget, staffing and named delivery owners.

## 9. Week 1 review checklist

- [x] Establish the four-division product summary, MVP capabilities and explicit exclusions as the Week 1 review baseline.
- [x] Approve J-01 to J-06 as the six principal user journeys for Week 1 review.
- [x] Approve the ten-role model as the Week 1 review baseline.
- [x] Accept organisation-context and private-data principles as baseline design constraints.
- [ ] Conduct detailed Week 1 walkthroughs, record amendments and prioritise implementation backlog.
- [ ] Prioritise Week 1/Month 1 backlog and dependencies.
- [ ] Record decisions, objections, owners and evidence.
- [ ] Update the Progress Tracker only after acceptance evidence exists.

## 10. Acceptance boundary

The product owner approved this document as the official Week 1 review baseline on 13 December 2026. That approval establishes the starting scope, six principal journeys and ten-role model; it does not mean all Week 1 work is complete or that implementation is authorised. Amendments require recorded review decisions. Week 1 completion still requires detailed review, recorded decisions, prioritised backlog and evidence. Month 1 remains not started and G1 remains not passed until their own exit criteria are met.
