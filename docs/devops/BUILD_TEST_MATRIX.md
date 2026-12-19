# Application Build and Test Matrix

Status: Main-branch design specification; the bounded application scaffolds and CI checks exist on unmerged PR #81. See current verification below.

## Purpose

Define the build, test, security and release evidence required before application CI jobs are introduced. This document does not select undecided frameworks, create application scaffolds, or claim that application CI is operational.

The repository-bootstrap workflow remains the only integrated CI workflow on the inspected main baseline. The branch proof supplies real component checks; these must pass and be reviewed before integration.

## Current delivery priority — D-078

**19 December 2026 — founder direction D-078: desktop-first; Android frozen.** Work only on the existing desktop/browser workspace (`web/`) and shared backend (`backend/`). No Android source, dependency, emulator, build, test or deployment work until the founder explicitly resumes it. Preserve the existing Android project and checkpoint. The Android CI job is intentionally disabled rather than marked passed. The six-month product target and full G1 criteria are not declared achieved or silently removed; assess schedule impact when Android is resumed. No final stack/provider or production release is approved.

At published proof head `3da4ada2ec30bc933ef206827451ab676b03ca00`, [Repository CI run 50457465866](https://github.com/Pedurabo/TradeShift/actions/runs/50457465866) passed repository validation, browser tests/typecheck/build and backend/PostgreSQL authorisation tests. Android compilation failed resolving Kotlin Compose plugin `2.5.0`; its runtime and full cross-platform proof remain unverified.

Only repository, desktop/browser and backend jobs are active in automatic Repository CI during the freeze. Android remains in the full product acceptance matrix, with its test source and historical blocked status retained. A skipped mobile job is not passing evidence.

## Product coverage

The six-month product scope includes Android and browser experiences for public users, buyers, suppliers, staff and administrators. These are experiences within one product and one repository, supported by shared domain rules and a modular-monolith approach.

The build matrix must not turn the Android client into a standalone demonstration or defer the browser experience.

## Current branch evidence — 18 December 2026

At exact proof head `32eb2f8c003de4ca12ad10f6e59bc22b2c338e15` on [PR #81](https://github.com/Pedurabo/TradeShift/pull/81), desktop/browser and backend/PostgreSQL jobs passed; repository validation and Android job failed. See [Repository CI run 49389399255](https://github.com/Pedurabo/TradeShift/actions/runs/49389399255) and the [roadmap checkpoint](../delivery/ROADMAP.md). No Android build or instrumented runtime result is recorded from that failed job. The component matrix below describes required coverage; its scaffold statuses describe main, not the unmerged proof.

## Required CI matrix

| Component | Required validation | Build evidence | Current status |
|---|---|---|---|
| Android application | Kotlin compilation, unit tests, lint/static analysis, dependency checks | Reproducible Gradle build and installable debug artifact | Pending Android project scaffold |
| Browser application | Formatting/lint, type checking, unit tests, production build, dependency checks | Reproducible production build artifact | Pending approved browser framework and scaffold |
| Backend application | Formatting/lint, type checking where applicable, unit and integration tests, dependency checks | Reproducible server build/package | Pending approved backend framework and scaffold |
| Shared domain and contracts | Domain unit tests, schema/contract validation, compatibility checks | Versioned shared modules or generated contracts where justified | Pending architecture and module boundaries |
| Database changes | Migration validation, schema consistency, integration tests against disposable test database | Versioned migration artifacts | Pending approved persistence and migration strategy |
| Repository governance | Markdown links, workflow security, secret-pattern scan, CI unit tests | Validation report | Implemented in repository-bootstrap workflow |

## Execution rules

1. Only add a build job after its project scaffold, wrapper/toolchain, dependency manifest and reproducible local command are committed.
2. CI must use the same versioned verification commands as local execution where applicable. Adopt Windows PowerShell 5.1-compatible local orchestration incrementally via the [professional milestone contract](../engineering/PROFESSIONAL_MILESTONE_DELIVERY.md); keep existing jobs and all checks until parity is verified.
3. Pin CI runtimes and external GitHub Actions to reviewed versions; external Actions must use full commit SHAs.
4. Use least-privilege workflow permissions. Pull-request validation must not receive deployment credentials.
5. Do not expose secrets in logs, artifacts, build output or pull-request comments.
6. Run tests before packaging. Preserve test results and build artifacts as workflow evidence.
7. Use isolated, disposable test services for integration tests. Never point CI tests at production databases or customer data.
8. Database migration checks must not run destructive operations against shared or production environments.
9. Do not deploy from ordinary pull-request validation.
10. Production deployment, signing, release publication and environment approvals require a separately approved release design.

## Proposed component job sequence

### Android

Once the Android project exists, establish and verify the Gradle wrapper and pinned JDK/Android SDK toolchain. The exact tasks must be confirmed against the selected Android Gradle Plugin and project configuration.

Expected validation categories:
- Kotlin compilation
- Unit tests
- Android lint
- Debug assembly
- Dependency and vulnerability review

Do not assume a Gradle task is available until the scaffold proves it.

### Browser

Once the browser framework is approved and scaffolded, use the project's actual package scripts.

Expected validation categories:
- Dependency installation from the committed lockfile
- Lint and formatting
- Type checking
- Unit and component tests
- Production build
- Dependency and vulnerability review

Do not invent package scripts or framework-specific commands before the project exists.

### Backend

The backend framework and persistence/data-access approach remain Month 1 decisions.

Expected validation categories:
- Reproducible dependency installation
- Formatting and static analysis
- Unit tests
- API and integration tests
- Database migration validation against disposable infrastructure
- Production package/build

No framework-specific job or dependency is approved by this matrix.

### Shared contracts and database

After domain boundaries and API contracts are approved:
- Validate request/response schemas and compatibility.
- Test tenant isolation and server-side authorization.
- Validate audit-event and permission boundaries.
- Test migration application against a disposable database.
- Keep test data synthetic and isolated.

## Pull-request and branch controls

- All application changes must pass applicable component jobs before merge.
- Required checks must be stable, named and enforced by branch protection.
- Changes affecting a component must run that component's checks.
- Shared domain, API contract, database and security changes must trigger the relevant cross-component checks.
- A skipped job must not silently satisfy a required check.
- Workflow changes require security review.
- No force pushes or branch deletion on protected main.

## Release and deployment separation

CI validation, artifact creation, staging deployment and production deployment are separate controls.

Before deployment jobs are designed, approve:
- Hosting and environment architecture
- Artifact storage and retention
- Android signing-key custody and release process
- Secret and environment ownership
- Staging data isolation
- Approval authority and rollback process
- Monitoring, incident response and recovery evidence

No paid provisioning, production deployment or external commitment is authorized by this design.

## Current implementation boundary

Implemented:
- Repository-bootstrap CI workflow
- Repository validator and its 22 unit tests
- Pull-request validation
- Read-only workflow permissions and SHA-pinned checkout
- Main branch protection and required repository validation check

Not implemented:
- Android build/test jobs
- Browser build/test jobs
- Backend build/test jobs
- Shared contract or database integration jobs
- Artifact publication
- Staging or production deployment
- Release signing or approval workflows

## Exit criteria for application CI matrix implementation

The matrix is ready to be implemented incrementally only when:
1. The corresponding application scaffold exists.
2. Its framework and toolchain are approved and documented.
3. Reproducible local build and test commands pass.
4. Required secrets and permissions are documented without exposing values.
5. CI jobs use isolated test resources and least privilege.
6. The jobs pass on a pull request and become required checks where appropriate.

This design does not complete full application CI/CD, operational readiness, Month 1 or G1.
