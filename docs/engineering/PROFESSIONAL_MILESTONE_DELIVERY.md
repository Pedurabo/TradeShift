# Professional milestone delivery contract

**Adopted delivery direction:** dependency-aware, evidence-first engineering. Applies to TradeShift's existing roadmap; this is a working method, not a new feature, architecture, hiring, provider or deployment decision.

## 1. One milestone, one executable entry point

Use Windows PowerShell 5.1-compatible scripts for local inspection, implementation orchestration, tests, artifact preparation and publication checks. Kotlin, Java, TypeScript, SQL, Gradle, Maven, Python and other approved tools remain appropriate implementation technologies. PowerShell orchestrates their real commands.

For each bounded milestone, provide one self-contained versioned entry point with parameters, preconditions, failure handling and summary. Avoid fragments requiring manual path changes, repeated build/test runs, or broad destructive operations. Do not create automation simply to produce scripts: reuse an existing verified runner when it satisfies the task. Migrate existing CI incrementally to call the same versioned logic, using PowerShell available on the applicable runner and OS-specific tool adapters. The current mixed-language CI remains intact until equivalent checks and failure paths have been proven; no required check may be dropped during migration.

## 2. Before any changes (Definition of Ready)

- Review the [Vision Board](../product/VISION_BOARD.md), [Roadmap](../delivery/ROADMAP.md), [Progress Tracker](../delivery/PROGRESS_TRACKER.md) and applicable approved decisions.
- Identify the stable milestone, owner, bounded deliverable, acceptance criteria, risks, prerequisites, expected paths/branch/HEAD and intended effects. Record existing verified evidence; do not reopen completed work unless changed inputs/dependencies or a demonstrated defect invalidate it.
- Inspect actual Git status, local/remote refs, source, relevant configuration, toolchain versions and test discovery. Stop on unexplained drift or an unexpectedly dirty worktree. Do not reset or delete user changes.
- Check usable RAM, Windows committed memory/limit, disk space and relevant running build processes. Select bounded, conservative concurrency; prefer sequential heavy Gradle/Maven/browser builds on a constrained laptop. If insufficient capacity, stop and report rather than silently exhausting resources or changing OS/network settings.
- Define expected files and create a timestamped backup of each existing file to be changed, recording SHA-256 and verifying the backup matches the original. Track newly created paths separately. Preserve user data, previous evidence and unrelated files. Backups/logs stay outside tracked source and are never published wholesale.

## 3. Implementation and assurance

| Stage | Required action and evidence |
|---|---|
| Requirements | Trace approved decision/requirement → task → explicit acceptance scenario, data scope, role/tenant and reviewer. Identify non-goals. |
| Architecture | Preserve one modular monolith and shared server authority; document affected client, API contract, domain invariants and provider/data boundaries. Record material design choices in the decision register only with approval. |
| Source | Make the smallest coherent change, readable interfaces and explicit errors. Review input validation, denied/expired membership, concurrency, idempotence, data minimisation and safe failure wherever applicable. |
| Tests | Discover and run actual changed-component tests, then integration/cross-component tests dictated by risk. Record command, counts, exit status, fixture scope and limitations; no fabricated passes. Keep regressions for confirmed defects. |
| Operations | Bound build/network/boot waits; instrument progress and elapsed time, clean up only processes/resources the batch owns, retain redacted diagnostic data. No paid service, production deployment, data transfer or network configuration mutation without separate authorisation. |
| Failure | Stop on unexpected output/nonzero exit or invariant failure. Restore every affected existing file, remove only known newly created files where safe, and verify restoration hashes/Git status. Retain failed-run evidence. Never report a successful rollback without checking it. If an irreversible side effect or published change occurred, report and seek the appropriate recovery decision. |
| Publication | Verify exact changed paths and staged contents, scan for secrets/private data/generated files, commit source-only on a scoped branch and open a PR. Verify exact-head applicable CI, review, mergeability and approval; integrate only through protected-main controls. Retrieve the resulting commit and verify evidence. |

## 4. Definition of Done and status vocabulary

A milestone is complete only to its **demonstrated scope**. A label must be backed by a dated source revision, actual results and review; it is not an automatic ladder to production.

| State | Required evidence |
|---|---|
| Planned / blocked | Defined scope/dependencies/acceptance; blocker and next owner where blocked |
| Source-reviewed | Actual source and bounded change inspected; no compile/runtime claim |
| Build-verified | Relevant artifact compiled/packaged successfully with exact toolchain and input revision |
| Controlled-test-verified | Actual isolated unit/fixture assertions and exit codes; record negative cases and count |
| Isolated-integration-verified | Real controlled component/persistence/client boundary exercised; distinguish mocks, direct calls and runtime integration |
| Integrated | Reviewed PR, exact-head applicable CI, verified merge and applicable post-merge evidence |
| Release-accepted | All applicable gate criteria, operational/security/legal evidence, acceptance by accountable authority and scope of release explicitly recorded |

A CI harness pass is not end-to-end product acceptance; a successful compilation is not runtime proof; a merged document is not implementation; toolchain pins are not final provider selection. An unavailable or skipped check remains not verified. Reuse passing local evidence when unchanged, but the required final PR/merge checks still apply. Use [the evidence record](templates/MILESTONE_EVIDENCE.md) for each substantial change; keep sensitive original logs private and publish only reviewed, redacted summaries.

## 5. Professional skills and reproducible engineering

For each milestone, identify the relevant applied engineering competencies and demonstrate them through artefacts rather than claimed credentials. Use practical workstreams:

- **Product and requirements:** user problem, approved scope, traceable requirements, evidence-based market/customer validation and honest release notes.
- **Application and systems:** modular domain design, versioned contracts, Android/web accessibility, database modelling, migrations, state transitions and reliable resource ownership.
- **Security and assurance:** threat models, server-side access control, tenant isolation, controlled negative tests, dependency and supply-chain review, privacy and recovery.
- **Delivery and operations:** resource-aware PowerShell orchestration, reproducible toolchains, CI/CD, immutable artifacts, monitoring, rollback and incident readiness.
- **Research and AI:** scoped hypothesis, documented sources/baseline, synthetic or approved data, measured errors and uncertainty, evaluator/owner review and explicit limitations; no autonomous consequential actions.

Select only methods and tools justified by the actual requirement. Avoid rewrites or adding AI, microservices, dependencies or infrastructure just to showcase a technique. Never publish private academic records, unredacted internal logs, credentials or sensitive customer/supplier evidence.

## 6. Applying this to the active proof

Resume the existing [PR #81](https://github.com/Pedurabo/TradeShift/pull/81) using the roadmap's M1-PROOF work items:

1. Inspect/preserve source and exact prior evidence. Do not repeat verified Week 1 work.
2. Correct the evidence-runner/CI version contract with regression tests; do not weaken validation.
3. Establish reproducible Android AVD creation, boot, debug build and instrumented tests. Evidence each stage.
4. Review the remaining technology-proof criteria against actual code/test reports; add missing controlled checks and reconcile obsolete instructions with actual toolchain pins. Record Android wired API behaviour separately from Compose state tests.
5. Review exact-head CI and limitations, then integrate via PR and obtain the separate final stack decision.

The canonical application milestone runner, CI parity and automated evidence validation are implementation increments to be built and tested along this path, not completed capabilities. Existing repository/evidence runners and prior acceptance decisions remain valid within their recorded scope.

## 7. End-of-milestone handover

Record: outcome, scope, source/branch and revision before/after, affected files, hash evidence, actual commands/tests/status/counts, elapsed time/resources, limitations, rollback or unchanged areas, PR/CI/merge state and the next dependency-ready task. Update roadmap status and tracker once evidence is available. If work stops, state exactly where to resume without repeating completed work.
