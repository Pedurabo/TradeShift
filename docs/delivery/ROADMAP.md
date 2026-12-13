# Development Roadmap and Acceptance Criteria

Planning horizon: six months, subject to team capacity, validation and scope control. The sequence is more important than the calendar estimate.

## Phase 1 — Foundation (Month 1)

- Confirm product requirements and customer journeys.
- Establish design system and brand/legal usage rules.
- Configure repository, CI and environments.
- Implement PostgreSQL schema and reviewed migrations.
- Implement authentication and organisation membership.
- Implement role-based access control.
- Establish audit foundations.

**Exit criteria:** Users can securely create/join organisations; server-side access checks prevent cross-tenant access; CI is operational.

## Phase 2 — Customer and staff workspaces (Month 2)

- SME and enterprise onboarding.
- Customer dashboard and organisation settings.
- Staff workspace and client assignment.
- Admin portal.
- Service catalogue.
- Notifications and file metadata.

**Exit criteria:** Internal team can onboard a pilot customer and manage a basic service request.

## Phase 3 — Commercial operations (Month 3)

- Annual subscription plans and entitlements.
- Quotations and service orders.
- Payment provider integration.
- Invoices, payment records and reconciliation.
- Subscription renewals and expiry.
- Projects, milestones and tasks.

**Exit criteria:** A test customer can purchase a yearly plan and a separately priced service; verified payment results control access; duplicate callbacks are safe.

## Phase 4 — Marketing operations (Month 4)

- CRM and leads.
- Marketing campaigns and content calendar.
- Creative requests and approvals.
- Asset management.
- Initial analytics and reports.

**Exit criteria:** Customer and staff can coordinate marketing activity and track delivery and leads.

## Phase 5 — Intelligence and enterprise features (Month 5)

- AI-assisted content drafts and summaries.
- Digital presence assessment.
- Explainable recommendations.
- Departments, brands and granular enterprise permissions.
- Advanced reporting and selected integrations.

**Exit criteria:** AI features use authorised data and require human approval for publishing or spending actions; enterprise roles are tested.

## Phase 6 — QA and launch (Month 6)

- Tenant isolation and IDOR testing.
- Security and upload testing.
- Payment failure, duplicate callback and reconciliation testing.
- Backup and restore exercise.
- Performance and accessibility checks.
- Customer pilot and feedback.
- Production readiness review and launch.

**Exit criteria:** All launch acceptance criteria below pass and evidence is recorded.

## MVP acceptance criteria

| Area | Acceptance criterion |
|---|---|
| Registration | A business can register and create a workspace |
| Security | Cross-organisation access attempts are denied |
| Permissions | Staff and customer permissions differ correctly |
| Subscriptions | Annual plan purchase and renewal workflow works |
| Payments | Success/failure and provider reconciliation are verified |
| Entitlements | Paid features are enforced server-side |
| Services | Customer can request and purchase a service |
| Projects | Staff can deliver and track work |
| Administration | Admin can manage customers and plans |
| Auditing | Sensitive actions create traceable audit records |
| Recovery | Backup and restoration are tested |
| Quality | Lint, type checks, automated tests and production build pass |

## Deferred from initial launch

- Third-party provider marketplace.
- Microservices.
- Multi-region infrastructure.
- Autonomous AI publishing or advertising spend.
- Unlimited included agency work.

## Delivery governance

Maintain issue tracking with owner, priority, acceptance criteria, dependencies and status. Changes to scope, budget or architecture require a recorded decision. A milestone is complete only when its exit criteria are evidenced, not merely when code has been written.


---

# Revised Six-Month Roadmap — Business Hub + Global Trade MVP

**Target pilot-readiness date: 13 June 2027.** This section supersedes earlier roadmap assumptions where Global Trade and Tradeshift Live were not included. It is a stage-gated plan, not a guarantee; Month 1 must validate budget, capacity, legal constraints and vendor feasibility.

## Delivery strategy

Build the shared secure platform foundation once, then deliver vertical slices in dependency order. Keep one modular monolith. Pilot with Uganda-based buyers and a curated international supplier cohort, initially prioritising China as a supply corridor. Do not launch all countries or product categories at once.

### Month 1 — Product validation, architecture and delivery control (14 Dec 2026–13 Jan 2027)
**Outcomes**
- Finalise PRD, user journeys, role/permission matrix, data classification and threat model.
- Select 2–3 candidate pilot product categories using buyer demand, regulatory risk, shipping complexity and supplier availability.
- Conduct buyer and supplier discovery; secure expressions of interest from anchor buyers and candidate suppliers.
- Produce revised costed budget, staffing/capacity plan and monthly cash flow. Reconcile the USD 5,500 earlier planning baseline against streaming, legal, security, hosting, acquisition and support costs.
- Assess identity, managed video, file storage, notifications, payments, FX and hosting providers; no provider is selected until due diligence and approval.
- Review legal obligations: company/brand rights, marketplace terms, privacy/cross-border data, restricted goods, sanctions/export controls, import requirements, payments and live-content rights.
- Establish repository standards, CI, environments, coding conventions, issue templates and release evidence.
- Design organisation tenancy, RBAC, audit and core domain contracts.

**Exit gate G1**
- Signed-off MVP scope and explicit exclusions.
- Costed plan and named delivery owners.
- Buyer/supplier pilot evidence and selected categories.
- Legal/provider risk register with owners and mitigations.
- Architecture and security design approved.
- No unresolved critical issue that makes pilot operation unlawful or unsafe.

### Month 2 — Secure platform and role-based workspaces (14 Jan–13 Feb 2027)
**Outcomes**
- Implement identity integration and organisation membership.
- Implement buyer, supplier, Tradeshift staff and admin organisation contexts.
- Implement server-side permissions and tenant-scoped repository patterns.
- Implement audit events, notification foundation, file metadata and secure upload path.
- Build public site, buyer workspace, supplier workspace, staff operations and admin foundations.
- Build Business Hub company profile, service catalogue, basic service request and project/task skeleton.

**Exit gate G2**
- Tenant-isolation tests pass for all implemented entities.
- Users cannot cross-access another organisation's records.
- Staff/admin privileges are segregated and audited.
- CI runs lint, type-check, unit/integration tests and build.
- Backup plan and environment separation documented.

### Month 3 — Supplier verification, product catalogue and discovery (14 Feb–13 Mar 2027)
**Outcomes**
- Supplier application, declared supplier types and evidence submission.
- Reviewer queue, decision history, scoped verification status and expiry/recheck.
- Product categories, listing drafts, moderation and publication.
- Search, filters, product detail, supplier profile, saved suppliers/products.
- Content reporting and prohibited-listing moderation.
- Staff onboarding and supplier-support dashboard.

**Exit gate G3**
- A supplier can be onboarded and publish a reviewed listing.
- Public status never overstates checks performed.
- Private verification evidence is not public.
- Listings are searchable and mobile-usable.
- Moderation and takedown path is tested.

### Month 4 — Buyer sourcing, RFQ, quotations and messaging (14 Mar–13 Apr 2027)
**Outcomes**
- Buyer onboarding and procurement profile.
- Structured RFQ form, supplier invitation and private RFQ access.
- Supplier response workflow and versioned quotations.
- Quote comparison, clarification and decision records.
- Buyer-supplier messaging, reporting, spam controls and notifications.
- Business Hub CRM leads, contacts and service/project workflow vertical slice.
- Basic operational metrics: RFQ response rate, quote completeness and response time.

**Exit gate G4**
- Buyer RFQ → supplier quote → comparison/decision journey passes end-to-end.
- RFQs, quotes, messages and attachments pass privacy/tenant tests.
- Quote changes are versioned and auditable.
- Abuse/reporting and support process works.

### Month 5 — Tradeshift Live, trade coordination and Business Hub completion (14 Apr–13 May 2027)
**Outcomes**
- Integrate selected managed livestream provider behind adapter.
- Schedule events tied to approved supplier and published products.
- Host controls, viewer access, moderated chat, product cards and RFQ calls-to-action.
- Recording/replay only with consent and provider capability.
- Purchase-order record referencing accepted quote snapshot.
- Trade-document checklist and manual shipment milestone timeline.
- Support/complaint cases and escalation.
- Business Hub service requests, quotations, projects, deliverables, approvals and basic reporting.
- Staff training and pilot operating playbooks.

**Exit gate G5**
- At least one controlled live demo works end-to-end on supported devices/networks.
- Provider outage/fallback is documented.
- Recording consent and retention rules are enforced.
- PO/quote snapshots and document access are auditable.
- No payment custody, escrow or unapproved regulated functionality is present.

### Month 6 — Security, controlled pilot and launch decision (14 May–13 Jun 2027)
**Outcomes**
- Full security review: authorisation, IDOR, tenant isolation, uploads, rate limits, secrets, dependency and abuse controls.
- Load/performance tests for catalogue, RFQ and expected live-event concurrency.
- Accessibility, mobile and lower-bandwidth testing.
- Backup restoration exercise and incident response rehearsal.
- Payment references/reconciliation only for any approved provider integration; no custody/escrow.
- Legal terms, privacy, supplier/buyer policies, moderation and support procedures approved.
- Onboard curated pilot suppliers and African buyer organisations.
- Run RFQ and live-event pilots; collect structured feedback.
- Fix launch blockers and produce readiness report.

**Exit gate G6 — pilot go/no-go**
- All critical security and tenant tests pass.
- No open critical/high-risk defect without approved mitigation.
- Backup restore is evidenced.
- Support, moderation and incident owners are assigned.
- Pilot participants accept terms and onboarding.
- Supplier statuses and listing claims are accurate.
- At least one complete sourcing journey and one live demo are evidenced.
- Product owner approves pilot; legal/compliance blockers are cleared.

## Critical path and dependencies

1. Legal scope and role definition → tenancy/RBAC → all private data workflows.
2. Supplier verification model → supplier profile → listing publication → marketplace discovery.
3. Product catalogue → RFQ → quotation versioning → PO snapshot.
4. Approved supplier/listing → live event → product card → RFQ conversion.
5. Provider selection and contracts → live streaming and any payment/storage integration.
6. Support/moderation design → safe public pilot.
7. Backup/restore and security evidence → pilot go/no-go.

## Workstream ownership

Assign named accountable owners in the project tracker for: product/market validation; architecture/security; Business Hub; marketplace; video/integrations; supplier operations; buyer acquisition; legal/compliance; finance/budget; QA/release. One person may cover multiple roles in a small team, but accountability must be explicit.

## Weekly delivery cadence

- Monday: milestone plan, blockers, owner commitments.
- Midweek: working software demonstration and security review of changed flows.
- Friday: acceptance evidence, risk register update, spend/budget update and scope decisions.
- Every two weeks: pilot buyer/supplier feedback review.
- End of month: formal exit-gate decision; incomplete criteria remain open.

## Scope control

Must-have: tenancy/RBAC, supplier onboarding/review, product listings/search, RFQ, quotations, messaging, moderated managed live demo, trade records, support, audit and backup/restore.

Should-have if capacity permits: Business Hub CRM/service project workflows, saved lists, basic analytics, event replay, notification automation.

Could defer: multilingual UI, deep external CRM/social integrations, automated freight estimates, advanced ranking, supplier paid ads, multiple payment providers.

Won't ship in six months: escrow/custody, trade finance, automated customs clearance, proprietary video infrastructure, unrestricted marketplace, autonomous purchasing or legal compliance determinations.

## Schedule recovery rules

If behind schedule, protect security, supplier verification, RFQ privacy, quote integrity, moderation and restore testing. Defer advanced Business Hub features, analytics sophistication, replay, localisation and nonessential integrations. Do not compress legal review or tenant-security acceptance to preserve a date.
