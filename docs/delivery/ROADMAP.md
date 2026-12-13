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
