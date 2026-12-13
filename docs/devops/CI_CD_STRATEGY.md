# CI/CD Strategy and Implementation Plan

**Status (current as of 13 December 2026):** Repository-bootstrap CI merged into main via PR #1; full application CI/CD remains incomplete.  
**Orchestration proposal:** GitHub Actions (Decision D-032)  
**Scope:** Continuous integration first; controlled delivery design without production deployment  
**Governing sources:** [Vision Board](../product/VISION_BOARD.md), [Roadmap](../delivery/ROADMAP.md), [Engineering Standards](../engineering/ENGINEERING_STANDARDS.md), [Decision Register](../DECISIONS.md)

## 1. Objectives

Establish a repeatable delivery system that detects defects early, enforces engineering quality, protects secrets and tenant data, and produces traceable release artifacts for the unified Tradeshift product.

The repository-bootstrap CI is the initial engineering foundation accepted for resuming application development under D-034. Extend CI alongside the approved Android, browser and backend architecture and real application scaffolds. Do not pretend that unselected technology stacks or nonexistent application components can already be built.

## 2. Delivery principles

1. **PR-first integration:** validate every proposed change before it enters `main`.
2. **Reproducibility:** use declared tool versions, deterministic commands and controlled dependencies.
3. **Fail closed:** required quality/security checks must fail the PR when they fail; do not silently skip required checks.
4. **Least privilege:** minimal workflow token permissions, isolated jobs and protected secrets.
5. **No secrets for untrusted code:** fork PR workflows must not receive repository or environment secrets.
6. **Traceability:** associate commit, PR, workflow run, artifact, release and deployment evidence.
7. **Build once, promote deliberately:** promote the same immutable artifact through approved environments.
8. **Human control:** staging and production releases require separately configured approvals; production remains disabled until explicitly authorised.
9. **No false green:** a skipped or missing component check is not evidence that the component passed.
10. **Architecture alignment:** build matrices and commands must match the approved Android, browser and backend architecture.

## 3. Pipeline stages

### Stage A — Pull-request validation (required before merge)

For each PR targeting `main`:
- validate repository structure and required documentation conventions;
- validate workflow syntax and configuration security;
- run formatting and lint checks for each implemented component;
- run static analysis and type/compile checks applicable to each component;
- run unit and integration tests with controlled test dependencies;
- run dependency vulnerability and secret scanning;
- build each affected component;
- publish concise test/check summaries and retain only non-sensitive artifacts needed for diagnosis.

A component that does not yet exist must be explicitly marked not applicable by the pipeline design, not represented as a successful build. Once the architecture and scaffolds exist, add their real commands and required status checks.

### Stage B — Main-branch integration

After an approved PR merges:
- rerun or confirm the required validation against the exact merge commit;
- produce versioned, immutable build artifacts for implemented components;
- record commit SHA, workflow run, toolchain versions and artifact checksums;
- generate an SBOM and provenance where supported by the approved toolchain;
- retain artifacts according to an approved repository policy.

### Stage C — Staging delivery (future, approval-gated)

Staging is not enabled by this strategy alone. Before activation, approve the hosting/provider, environment separation, data classification, secret ownership, deployment identity, migration process, health checks, rollback procedure and approvers. Use protected GitHub environments and deploy only the artifact produced by the trusted main-branch workflow.

### Stage D — Production delivery (disabled)

No production deployment workflow or production credentials are authorised by this document. Production release requires explicit product-owner approval and a completed release-readiness decision, including legal/security acceptance, backup/restore evidence, monitoring, support ownership and rollback readiness.

## 4. Proposed workflow boundaries

Keep separate workflow responsibilities rather than one over-privileged workflow:
- **PR CI:** read-only by default; no deployment credentials; validate changed components.
- **Main CI/artifact:** trusted branch only; narrowly scoped write permission only where artifact publication requires it.
- **Security automation:** dependency, secret and workflow configuration checks with controlled permissions.
- **Release workflow:** manual or protected-environment dispatch only after approval; disabled until environment and release policy are approved.

Use workflow-level and job-level permissions explicitly. Set concurrency groups to cancel obsolete PR runs where safe. Set timeouts. Avoid checking out and executing untrusted code in privileged contexts. Pin external actions to full verified commit SHAs and review updates. Do not use floating action tags as the final production pin.

## 5. Initial repository-only pipeline

The repository currently contains documentation and no application source tree or existing `.github/workflows` directory (inspection recorded in the progress tracker). Therefore, the first executable CI increment should validate what actually exists:
- Markdown/document link and formatting checks selected after confirming tool compatibility;
- GitHub Actions workflow lint/security checks once workflows are introduced;
- repository hygiene checks that detect accidental secrets or prohibited generated files;
- documentation consistency checks for required governance references and tracker status where practical.

This initial increment is a bootstrap pipeline, not proof of Android, browser or backend build capability. Do not add fabricated Gradle, web or backend jobs. Do not add production deployment steps.

## 6. Quality gates and failure policy

A PR cannot merge when a required check fails. Required checks should include, as applicable:
- formatting/lint;
- static analysis;
- compile/type check;
- unit tests;
- integration tests;
- component build;
- dependency/security scan;
- secret scan;
- workflow/configuration validation.

A failed check must provide actionable logs without exposing secrets or private data. Any exception must be documented, scoped, approved, time-limited and visible; do not disable a failing check merely to merge.

Branch protection and required check names must be configured and verified in GitHub. The existence of a workflow does not prove that it is required for merging.

## 7. Test and data isolation

- Unit tests must not require network access or production credentials.
- Integration tests must use disposable services or controlled test fixtures.
- E2E tests must use dedicated synthetic accounts and data.
- Never point CI at production databases, production storage or live payment/video services.
- External contract tests must use provider sandboxes or mocks only after providers are approved.
- Clean up test resources and avoid shared mutable test state.

## 8. Artifacts and supply-chain integrity

For each trusted build, record:
- repository and commit SHA;
- workflow run identifier;
- component and version;
- toolchain/dependency lock state;
- test and security result summary;
- artifact digest/checksum;
- SBOM/provenance references when implemented.

Do not publish secrets, environment files, signing keys, private documents, raw test data or verbose sensitive logs as artifacts. Artifact retention and signing policy must be agreed before release use.

## 9. Environments and approvals

| Environment | Purpose | Current state | Activation condition |
|---|---|---|---|
| Local | Developer validation | Available | Follow documented toolchain setup |
| CI | Repository-bootstrap PR validation | Implemented on PR #1; merge to `main` pending | PR workflow run succeeds; PR #1 reviewed and explicitly approved for merge |
| Staging | Pre-release integration | Not selected/configured | Provider and architecture approved; protected environment and test data defined |
| Production | Live pilot service | Not authorised | Explicit approval plus G6/release-readiness evidence |

No hosting provider is selected. No paid provisioning or production credentials are authorised.

## 10. Rollback and operational readiness

Before any environment deployment is enabled, define:
- immutable artifact identification;
- deployment health checks and stop conditions;
- rollback to a known-good artifact;
- database migration compatibility and recovery strategy;
- backup/restore responsibilities;
- incident ownership and communication;
- audit evidence for approvals and deployment actions.

A rollback plan must account for data/schema changes; reverting application binaries alone may not restore compatibility.

## 11. Implementation sequence

1. **Policy baseline:** commit engineering standards, branch/PR expectations and CI/CD strategy.
2. **Repository bootstrap CI:** add minimal documentation/repository validation and workflow security checks; run it on a PR and verify results.
3. **GitHub governance:** inspect and configure branch protection/required checks where permissions allow; record actual settings and limitations.
4. **Architecture-aligned build matrix:** after approved technology decisions and real scaffolds, add Android, browser and backend lint, static analysis, compile, tests and build jobs.
5. **Trusted artifacts:** add versioning, checksums, SBOM/provenance and retention.
6. **Staging design:** only after provider, environment, data and operational approvals.
7. **Production release:** remains disabled until explicit authorisation and release-readiness approval.

## 12. Acceptance criteria for an operational CI foundation

The CI foundation may be marked operational only when evidence demonstrates:
- a PR triggers the intended workflow automatically;
- repository/bootstrap checks pass on a representative PR;
- a deliberately failing validation causes a failed check;
- required checks are configured and verified as merge controls;
- untrusted PRs receive no secrets or privileged write permissions;
- action pins, workflow permissions, concurrency and timeouts are reviewed;
- results are traceable to the PR and commit;
- no deployment or production credentials are present in the PR workflow.

Full application CI remains incomplete until the real Android, browser and backend build/test jobs are implemented and demonstrated. CI foundation completion alone does not complete Month 1 or G1.


## 13. Bootstrap workflow implementation evidence — 13 December 2026

The first repository-only workflow is implemented at `.github/workflows/repository-ci.yml` on feature branch `ci/repository-bootstrap`. It runs for pull requests targeting `main`, pushes to `main`, and manual dispatch. It has read-only `contents` permissions, a SHA-pinned checkout action, disabled persisted checkout credentials, concurrency cancellation and a ten-minute job timeout. It does not receive secrets or deploy.

The validator at `scripts/ci/validate_repository.py` uses only the Python standard library. It checks tracked Markdown inline local links, workflow permission/action-pin/trigger guardrails, and selected high-confidence private-key/token patterns. Unit tests are in `tests/ci/test_validate_repository.py`.

Execution evidence:
- Positive PR #1: run `49126882550` succeeded; all workflow steps passed.
- Negative PR #2: run `49126951547` failed at the repository validation step after a deliberately broken local Markdown link was added; validator unit tests passed. The probe PR was closed unmerged.
- Historical observation from the initial connector-based inspection. Superseded on 13 December 2026: main-branch protection was applied through GitHub CLI and verified. Strict required status checks, the `Repository validation` context and administrator enforcement are enabled; force pushes and branch deletion are disabled.

At the time of this historical observation, the bootstrap workflow was functioning on a PR but was not yet an enforced merge gate. Main-branch protection was subsequently enabled and verified. The bootstrap workflow still does not constitute full application CI. PR #1 remains unmerged pending review. Do not enable production deployment or resume application feature development on the strength of this bootstrap pipeline alone.


The evidence-record update on PR #1 also passed a subsequent workflow execution: run `49127071010` completed successfully against head commit `b37729f8f1440cdd5d1a0ef4f39b14a496f5f1f7`. PR #1 remains open and unmerged pending product-owner review.


**Validation boundary:** Run `49127220695` completed successfully for final PR head `7de9342f047558f508990c6015c53e536e5f58f0`. All workflow steps passed.


The subsequent tracker evidence update is also on the PR branch; it is subject to the same pull-request workflow before merge.

### 13 December 2026 — Verified repository protection and validator hardening

- Main branch protection is enabled and verified through GitHub CLI.
- Strict required status checks are enabled, with `Repository validation` as the required context.
- Administrator enforcement is enabled. Force pushes and branch deletion are disabled.
- The repository validator now rejects write permissions in top-level and job-level workflow permission mappings and requires top-level `contents: read`.
- Fine-grained GitHub token detection and additional regression tests have been added.
- Local evidence: 12 unit tests passed; repository validation passed against 17 Markdown files, 1 workflow and 20 tracked files.
- The updated implementation remains on PR #1 pending commit, push, fresh remote CI verification and review.
- Markdown link validation currently covers inline Markdown destinations, not reference-style Markdown or HTML links.

### 13 December 2026 — Fresh CI evidence verified

- Verified GitHub Actions run `49128912966` against commit `a148d1f0045529a321e64caaea43dcd25de0c700`.
- The `Repository CI` workflow completed successfully.
- The required `Repository validation` PR check passed, with no failing or pending checks.
- PR #1 remains open and unmerged.
- This evidence confirms the repository-bootstrap validation gate only. It is not evidence that Android, backend, browser application, release, or deployment pipelines are complete.
- Application feature work remains frozen while the DevOps/CI-CD objectives are reviewed.

Evidence:
- https://github.com/Pedurabo/TradeShift/actions/runs/49128912966
- https://github.com/Pedurabo/TradeShift/pull/1

### 13 December 2026 — Expanded validator hardening (local and remote verification)

The repository validator and its tests have been expanded on `ci/repository-bootstrap`.

Implemented checks and regression coverage:
- Inline Markdown link extraction, including nested parentheses and angle-bracket destinations, while excluding image destinations.
- Repository traversal protection and detection of missing local link targets.
- Explicit workflow permission mappings, required top-level `contents: read`, and rejection of write permissions at top-level or job-level scope.
- Rejection of `pull_request_target` and `write-all`.
- Detection of common dot-notation and bracket-notation secret references, and serialized `secrets` context expressions.
- Full 40-character SHA pinning for external workflow actions.
- Detection of selected private-key and token patterns in tracked text files.
- Binary files are skipped by the text scanner; oversized text files are reported rather than silently skipped.

Local verification:
- 22 unit tests passed.
- Repository validation passed: 17 Markdown files, 1 workflow file and 20 tracked files inspected.
- `git diff --check` passed.

Validation boundaries:
- Workflow inspection uses lightweight regular expressions and indentation checks; it is not a complete YAML parser.
- Markdown validation covers inline links, not all reference-style Markdown, HTML links or every valid Markdown construct.
- Secret detection uses selected patterns and size limits. It is not a substitute for a dedicated secret-scanning service.
- Binary detection is based on a NUL-byte check and is not a comprehensive file-type classifier.

Remote verification:
- Commit `42e242b6ab0431be5daba688b42a8e441ef18bb3` was pushed to `ci/repository-bootstrap` and verified as PR #1 head.
- GitHub Actions run `49131173091` completed successfully against that exact commit.
- The required PR check `Repository CI/Repository validation` passed.
- PR #1 remains open and unmerged; no merge was performed.
- Main branch protection was independently verified: strict required status checks, `Repository validation`, and administrator enforcement enabled; force pushes and branch deletion disabled.
- This verifies the repository-bootstrap validation workflow only. It does not complete full application CI/CD, operational readiness, Month 1 or G1. Application feature development remains frozen.

## Application build/test matrix design — 13 December 2026

The component-level build and test requirements are defined in `BUILD_TEST_MATRIX.md`.

The matrix covers Android, browser, backend, shared domain/contracts, database changes and repository governance. It preserves the approved single-product scope: Android and browser experiences are both in the six-month plan.

Implementation remains gated on actual project scaffolds and approved framework/toolchain decisions. The backend framework and persistence approach remain Month 1 decisions. No framework-specific commands, application build jobs, paid infrastructure, deployment jobs or release credentials are introduced by this design.

The repository-bootstrap workflow remains the only implemented CI workflow. Android, browser, backend, shared-contract and database jobs remain pending. Full application CI/CD, operational readiness, Month 1 and G1 are not complete. Application feature development remains frozen during this CI/CD design task.

## 13 December 2026 — Latest checkout action and CI verification

- Updated `actions/checkout` to v7.0.1, pinned to verified commit SHA `3d3c42e5aac5ba805825da76410c181273ba90b1` (Node.js 24 runtime).
- Disabled persisted checkout credentials; workflow permissions remain read-only.
- Local verification: 22 repository-validator unit tests passed.
- Repository validation passed: 18 Markdown files, 1 workflow file and 21 tracked files inspected.
- `git diff --check` passed after normalising the workflow file ending.
- Commit `ec9c890110ea97f3f65106d75ca5991c683bf378` was verified by GitHub Actions run `49133046034`; the run completed successfully against that exact commit.
- PR #1 remains open and unmerged. Main-branch protection and the required `Repository validation` status check remain configured and verified.
- This evidence covers repository-bootstrap CI only. Application component checks, dependency vulnerability scanning, comprehensive secret scanning, trusted build artifacts, SBOM/provenance, staging and production delivery remain incomplete or approval-gated.


## 14. Current milestone boundary — 13 December 2026

The repository-bootstrap CI milestone is recorded as **established**, not as a complete end-to-end CI/CD pipeline. The latest verified run is GitHub Actions run `49133552430` for PR #1 head commit `d0642d4705cc03520f25a669146f23512a64e0bd`. PR #1 remains open and unmerged; therefore the workflow's integration into `main` is still pending.

Application development may proceed under Decision D-034. Add component-specific checks as the approved architecture and implementation become real:
- Android: Gradle/Kotlin formatting, static analysis, unit tests, instrumentation tests where appropriate, and reproducible APK/AAB build checks.
- Browser: the selected framework's formatting/lint, type checking, unit/E2E tests and production build.
- Backend: selected framework's lint/static analysis, unit/integration tests, API contract checks and build.
- Shared contracts and database: compatibility tests, migration validation against disposable test databases, and tenant/security tests.

The following remain incomplete: full component CI, integrated end-to-end tests, trusted build artifact publication and provenance, SBOM/retention policy, staging deployment, production release automation and operational rollback. Production deployment remains disabled and unauthorised. This status supersedes earlier statements in this strategy that application development must remain frozen until a complete application CI/CD matrix exists.


## Current-state correction — 13 December 2026

This section supersedes earlier historical status statements that PR #1 is open/unmerged, integration into main is pending, or the D-030 application-development freeze remains active.

- PR #1 (ci/repository-bootstrap) was merged into main after explicit product-owner approval.
- Merge commit: c49adcbf4f3f081be77d081725004fb7a128add6.
- Exact PR-head CI run 49135929324 succeeded for commit 71ae18c8b73ea37a8e0bf730520ad3a09e6e0fd5.
- Required check Repository validation is configured on protected main.
- D-034 supersedes the D-030 application freeze. Application development may proceed while component CI is added alongside real approved scaffolds.
- Android, browser, backend, shared-contract and database CI jobs are not yet implemented. Artifact publication, SBOM/provenance, staging and production release automation remain incomplete.
- Production deployment remains disabled and unauthorised. No paid infrastructure or production credentials are approved by this status update.
- Earlier PR-pending/freeze statements are retained only as historical session records; they are not current status.


## Repository validator — guarantees and limitations

The repository-bootstrap validator is a bounded repository-hygiene check.
A passing result means only that the checks implemented by the validator
passed for the tracked files visible to the current checkout.

### Scope of the checks

- It checks supported local Markdown link targets and reports missing or
  repository-escaping destinations.
- It applies conservative structural and security checks to GitHub Actions
  workflow files, including permission and action-reference guardrails.
- It scans eligible tracked text files for a limited set of recognised
  credential and private-key patterns.
- It uses a configured maximum text-file size. Files outside the scan limit
  must not be treated as having passed secret scanning.

### Limitations

- It is not a complete YAML parser and does not validate every GitHub Actions
  schema rule, expression, trigger combination or execution behaviour.
- It does not implement the complete CommonMark or GitHub Flavored Markdown
  specifications. Uncovered syntax and extensions may remain undetected.
- It does not verify external URLs, anchors, destination permissions or
  whether a link is useful to a reader.
- Secret detection is a limited pattern scan, not comprehensive secret
  discovery. It may miss credentials in unsupported formats, encoded or
  split values, binary files, or files outside the scan limit.
- It does not replace GitHub secret scanning, push protection, dependency
  scanning, code scanning, peer review, threat modelling or security testing.
- It does not test application behaviour, tenant isolation, authentication,
  authorisation, database migrations, runtime security or production readiness.

A successful validator run must not be described as a complete security
audit, complete Markdown/YAML validation, or completion of application
CI/CD.


## AI/ML delivery, automation and operational engineering

The [AI-Assisted Engineering, Batch Delivery and MLOps Playbook](../engineering/AI_ASSISTED_ENGINEERING_AND_MLOPS.md) extends this strategy across dependency-aware batch scheduling, deterministic automation, AI evaluation, model/data lineage, MLOps, observability, SRE, DevSecOps and FinOps. Apply its phases without selecting unapproved frameworks or providers.

For AI/ML changes, CI should eventually validate prompt/configuration schemas, run versioned evaluation and regression datasets, check retrieval/citation correctness, test tenant isolation and prompt-injection resistance, and publish non-sensitive evaluation summaries. Model or prompt changes must be traceable to code, model/provider version, dataset/evaluation version and approval. A material evaluation regression blocks release. Consequential model actions require explicit human review and deterministic policy checks.

Automation must be idempotent, least-privilege, observable, retry-safe and branch/PR based. Infrastructure-as-Code, artifact signing, SBOM/provenance, environment promotion, deployment automation, model registries and monitoring are phased capabilities; they are not claimed as implemented until real configuration and execution evidence exists. Production deployment remains disabled and separately authorised.
