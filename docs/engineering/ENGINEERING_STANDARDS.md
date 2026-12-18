# Engineering Standards

**Status:** Engineering baseline; implementation details remain subject to approved architecture decisions  
**Applies to:** All Android, browser, backend, shared-domain, infrastructure and documentation changes in this repository  
**Governing sources:** [Vision Board](../product/VISION_BOARD.md), [Roadmap](../delivery/ROADMAP.md), [Decision Register](../DECISIONS.md)

## 1. Purpose and authority

These standards establish consistent, reviewable and secure engineering practices for the unified Tradeshift product. They do not select an undecided application framework, backend, database, hosting provider or paid service. Where a standard depends on those choices, the corresponding implementation detail remains open until the Month 1 architecture decision is approved.

Decision D-034 superseded the application feature freeze in D-030. Application development may proceed within approved product scope; add component-specific CI as approved architecture and real application scaffolds are delivered. This document does not approve an unselected framework, database, hosting provider, paid service or production release.

The [Professional Milestone Delivery Contract](PROFESSIONAL_MILESTONE_DELIVERY.md) applies to each bounded change: inspect first, Windows PowerShell 5.1-compatible local orchestration, resource checks, hash-verified backups, targeted validation/rollback and traceable publication. Use the [Milestone Evidence Record](templates/MILESTONE_EVIDENCE.md). The existing AI-assisted delivery playbook and protected PR workflow remain in effect; no architecture or release decision is changed.

## 2. Repository and source-of-truth rules

- The authoritative repository is `Pedurabo/TradeShift`; `main` is the integration branch and durable project record.
- Do not treat an uncommitted local copy, generated IDE metadata or a deployment as the source of truth.
- Keep one repository and one product. Preserve explicit module boundaries for Business Hub, Global Trade, Tradeshift Live, Trade Services and shared platform capabilities.
- Do not introduce a second product repository, duplicate identity/tenant model or independent business rules without an approved architecture decision.
- Never commit credentials, private keys, access tokens, production data, personal data or local machine secrets.
- Keep generated files, IDE state, build outputs and local environment files out of commits unless explicitly required and reviewed.

## 3. Branching and integration

- Use short-lived branches for changes; do not develop directly on `main`.
- Recommended branch names: `feat/<issue>-<short-description>`, `fix/<issue>-<short-description>`, `docs/<short-description>`, `ci/<short-description>`, and `chore/<short-description>`.
- Open a pull request (PR) to `main` for every change.
- Keep PRs focused, reviewable and small enough to understand. Split unrelated work.
- Rebase or update a branch from current `main` before merge where required; resolve conflicts deliberately.
- Do not force-push shared branches. Do not bypass required checks or review controls.
- Prefer squash merging to keep the integration history readable, subject to repository configuration and product-owner approval.
- Branch protection and required status checks must be inspected and verified in GitHub. This document does not claim that protection is already enabled.

## 4. Pull requests and review

Every PR must state:
1. The problem or engineering objective and linked issue/decision.
2. The scope of the change and affected product/domain boundaries.
3. Acceptance criteria and how they were verified.
4. Tests and quality/security checks run, including results.
5. Data, migration, API, permission, privacy or operational impact.
6. Risks, rollback/recovery considerations and follow-up work.
7. Screenshots or recordings for UI changes, where relevant and safe.

Reviewers must assess correctness, maintainability, security, privacy, tenant isolation, accessibility, performance, observability, test quality and consistency with the Vision Board and Roadmap. Reviewers should request changes when critical evidence is missing. Authors must not approve their own PR as a substitute for independent review.

For security-sensitive changes (authentication, authorisation, tenant boundaries, uploads, secrets, payments, supplier verification, moderation or personal data), require a focused security review in addition to normal code review. The minimum reviewer count and CODEOWNERS rules remain to be configured and verified.

## 5. Commit conventions

Use imperative, specific commit subjects. Recommended format:

`<type>(<optional-scope>): <imperative summary>`

Allowed types include `feat`, `fix`, `docs`, `ci`, `build`, `test`, `refactor`, `security`, and `chore`.

Examples:
- `docs(devops): define pull request quality gates`
- `ci: add documentation validation workflow`
- `test(auth): cover organisation access boundaries`

Avoid vague messages such as `updates`, `changes` or `fix stuff`. Reference issue or decision identifiers in the PR description where available. Do not claim a milestone or acceptance criterion in a commit title without its evidence.

## 6. Architecture and code quality

- Preserve a modular-monolith direction unless an approved decision changes it.
- Keep domain logic independent of UI and external-provider implementations.
- Keep Android, browser and backend responsibilities separated while sharing approved domain contracts and server-enforced business rules.
- Enforce organisation and user permissions on the server/backend boundary; hiding a UI control is not authorisation.
- Use explicit interfaces/adapters for external providers. Provider selection and contracts require due diligence and approval.
- Prefer simple, readable, cohesive code over premature abstraction or microservices.
- Validate all untrusted input at system boundaries. Apply safe output handling, least privilege, secure defaults and explicit error handling.
- Avoid logging secrets, authentication material, private documents or unnecessary personal data.
- Document architectural decisions that affect data ownership, module boundaries, security, integrations, operational cost or delivery scope.

## 7. Testing standard

Use a risk-based test pyramid:
- **Unit tests:** fast tests for deterministic domain logic and validation.
- **Component/integration tests:** verify module boundaries, persistence adapters, API contracts, permissions and provider adapters using controlled test dependencies.
- **End-to-end tests:** cover critical user journeys once the relevant application surfaces exist.
- **Security tests:** specifically cover authentication, authorisation, tenant isolation, IDOR, input validation, upload controls, abuse/rate limits and sensitive-data exposure.
- **Regression tests:** preserve a test for each confirmed defect.

Tests must be deterministic, repeatable, isolated and safe to run in CI. Use synthetic or explicitly approved test data; never use production personal data in routine CI. Do not make tests depend on developer-specific machine state or unapproved external services. Record flaky tests and fix or quarantine them transparently; do not silently ignore failures.

The exact frameworks, coverage thresholds and platform-specific test commands are architecture decisions. Preserve verified results when source/inputs/dependencies are unchanged, but re-run applicable exact-head CI for the final PR. Record build, controlled test, real isolated integration and end-to-end results separately. Coverage percentages must not replace meaningful assertions or risk-based acceptance.

## 8. Security and dependency management

- Apply least privilege to code, workflows, tokens, service accounts and environments.
- Pin third-party GitHub Actions to verified full commit SHAs; review action source and update pins deliberately.
- Use explicit workflow permissions and grant only the minimum required.
- Do not expose repository secrets to untrusted fork pull requests. Do not use `pull_request_target` to execute untrusted PR code.
- Scan dependencies and resolve vulnerabilities according to severity, exploitability and exposure. Record accepted risks with an owner, rationale and expiry/review date.
- Keep dependencies minimal and update them through reviewed changes with CI evidence.
- Enable and review GitHub secret scanning and dependency security features where repository plan and permissions permit; verify actual settings rather than assuming they are active.
- Never store secrets in source, workflow YAML, logs, issue comments or artifacts. Use approved GitHub secret/environment mechanisms only after access and environment governance are reviewed.

## 9. Data, privacy and migrations

- Classify data before implementation and define access, retention, deletion and audit requirements.
- Keep tenant-owned data scoped by authenticated organisation context at every server-side read and write.
- Treat migrations as reviewed, versioned changes. No destructive migration, reset or production data operation may run automatically from a pull-request workflow.
- Use disposable or isolated test databases for integration tests.
- Backups, restoration and production data handling require documented procedures and evidence before pilot readiness.

## 10. Accessibility, performance and observability

- Design for mobile-first use, constrained connections and the launch language/localisation strategy in the Vision Board.
- Include keyboard, screen-reader, contrast and responsive checks for browser interfaces; include platform accessibility checks for Android.
- Establish performance budgets after architecture and pilot load assumptions are approved.
- Use structured, privacy-conscious logs and measurable service health indicators. Do not log private trade documents or sensitive verification evidence.
- Critical user journeys must have an identified operational owner and actionable error handling before pilot.

## 11. Release and change control

- Every release must be traceable to a reviewed commit, CI run and versioned artifact.
- Build artifacts once and promote the same artifact between approved environments; do not silently rebuild different binaries for production.
- Use environment protection and human approval for staging/production actions as applicable.
- Production deployment, external provisioning, paid services and external commercial commitments require separate explicit authorisation.
- Maintain release notes, known issues, deployment evidence and a tested rollback/recovery plan.
- A successful CI run is not permission to deploy.

## 12. Definition of done for an engineering change

A change is done only when:
- it meets its stated acceptance criteria;
- it is reviewed and merged through the approved PR process;
- applicable automated quality, test and security checks pass;
- documentation and decision records are updated where needed;
- no secret, private data or unintended generated artifact is included;
- operational, migration and rollback impacts are addressed;
- evidence is linked from the PR or project tracker.

## 13. Open items requiring architecture or repository configuration

- Approved backend, database, browser framework and hosting choices.
- Exact Android/browser/backend build and test matrix.
- Branch protection, required reviewers, CODEOWNERS and merge settings.
- CI coverage/quality thresholds and vulnerability severity policy.
- Artifact registry, signing, SBOM and provenance requirements.
- Staging/production environment design and release approvers.

These open items must be resolved and evidenced before claiming the full engineering foundation is operational.


## 14. AI-assisted engineering and machine learning

Use the versioned [AI-Assisted Engineering, Batch Delivery and MLOps Playbook](AI_ASSISTED_ENGINEERING_AND_MLOPS.md) as the governing method for batch orchestration, AI integration, ML selection, evaluation and MLOps. AI may assist research, drafting, coding and analysis, but deterministic policy, server-side authorisation and human approval remain authoritative for consequential actions. Version prompts, models, datasets, tools and evaluation sets; regression-test model changes; protect tenant data; and provide monitoring, fallback and rollback. Do not introduce an ML model without a measurable use case, suitable data, a baseline, validation and an accountable owner. K-means is one possible clustering method, not a universal solution or an authority mechanism.
