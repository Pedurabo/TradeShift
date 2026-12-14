# Week 1 evidence batch runner

**Entry point:** scripts/week1/Invoke-Week1EvidenceBatch.ps1  
**Method:** Approved dependency-aware batch workflow; deterministic automation; version-controlled inputs; synthetic regression checks; human approval remains authoritative.  
**Status:** Runner 1.3.0 merged into main through PR #73; exact-head and post-merge Repository CI passed on 14 December 2026. Automation availability is not a Week 1 completion claim.

## Purpose

One PowerShell entry point prepares and validates the Week 1 evidence workspace across all six journeys. It creates reusable registers, maps the existing J01-J06 acceptance scenarios to decision references, validates the backlog dependency graph, runs synthetic governance-harness checks and produces a consolidated evidence report.

It does not invent names, research results, supplier facts, provider approvals, legal opinions, cost quotations or operational capacity. It does not execute TradeShift product functionality.

## Requirements

- Windows PowerShell 5.1 or PowerShell 7+.
- A local checkout of Pedurabo/TradeShift containing the six J01-J06 acceptance specifications.
- No external PowerShell modules or paid services are required.

## Run

From the repository root:

~~~powershell
# Initialise the input registers only; preserves existing files.
.\scripts\week1\Invoke-Week1EvidenceBatch.ps1 -InitializeOnly

# Run the complete batch: parse journey tests, validate dependencies,
# run synthetic governance checks and generate the evidence package.
.\scripts\week1\Invoke-Week1EvidenceBatch.ps1

# Explicit repository path when launched from another directory.
.\scripts\week1\Invoke-Week1EvidenceBatch.ps1 -RepositoryRoot 'D:\work\TradeShift'

# Rebuild reports without running the synthetic harness.
.\scripts\week1\Invoke-Week1EvidenceBatch.ps1 -SkipSyntheticTests

# Create a local, unapproved release draft after a full successful run.
.\scripts\week1\Invoke-Week1EvidenceBatch.ps1 -CreateReleaseDraft -ReleaseId 'W1-20261214-001'

# After reviewing every staged file, edit approval.json in the release-staging
# folder with the real reviewer, approval reference/date and completed reviews.
# Promote only after that approval record is complete.
.\scripts\week1\Invoke-Week1EvidenceBatch.ps1 -PromoteRelease -ReleaseId 'W1-20261214-001'
~~~

The runner defaults to `artifacts/week1-evidence/`. On a new workspace it loads the eight canonical header-only schemas from `docs/engineering/evidence-templates/week1/`, then writes the runner's deterministic seed rows in canonical column order. Existing input files are preserved byte-for-byte and are never overwritten by template updates. Generated inputs and reports are local working artefacts; review and selectively release only evidence that is appropriate for the repository. Do not commit personal data, confidential supplier/buyer data, credentials or unredacted legal advice.

The manifest records runner version, the source checkout commit SHA, workspace-relative input/output paths, and SHA-256 hashes for every input CSV and generated report/test output. It does not record machine-specific absolute paths. The diagnostic log redacts the configured repository and workspace roots. Hashes provide integrity fingerprints, not proof that evidence is true, complete, approved or independently verified.

## Batch outputs

| Path | Purpose |
|---|---|
| input/owners.csv | Named operational and specialist owner confirmation; names begin as TBD. |
| input/prioritized-backlog.csv | P0 work items, journeys, acceptance criteria, owners and dependencies. |
| input/risk-register.csv | Consolidated risk, severity, mitigation, owner and evidence fields. |
| input/evidence-register.csv | Market, category, budget, capacity, provider, legal, security, operations and QA evidence requests. |
| input/market-research.csv | Actual buyer/supplier discovery records and source/confidence. |
| input/budget-lines.csv | Three-scenario cost inputs, quote/estimate provenance, cash timing and FX/tax assumptions. |
| input/provider-assessments.csv | Provider candidate evidence and mandatory pass/fail gates. Unknown is not pass. |
| input/legal-reviews.csv | Jurisdiction, qualified adviser, written advice, applicability and open issues. |
| reports/acceptance-test-traceability.csv | Every scenario parsed from the six authoritative journey test specifications. |
| reports/prioritized-backlog.csv | Batch backlog export. |
| reports/risk-dependency-register.csv | Risk register export. |
| reports/dependency-register.csv | Dependency graph, unmet prerequisites and invalid/cyclic dependency detection. |
| reports/evidence-gap-register.csv | Missing owner, source, provider gate, legal review and risk closure evidence. |
| reports/WEEK_1_EVIDENCE_PACKAGE.md | Consolidated Week 1 review package and G1 evidence checklist. |
| test-results/synthetic-governance-harness.csv | Deterministic synthetic control checks. |
| manifest.json, run.log | Run metadata and diagnostic trail. |

## Execution and status rules

- Existing CSV inputs are never overwritten by template initialisation. Back up the evidence workspace before manual bulk edits.
- A name is not confirmed until the person, role, authority boundary, availability, conflict check and confirmation evidence are recorded.
- A market interview or supplier directory entry is not independently verified supply or demand.
- A budget estimate is not a quotation; a quotation is not spending authority. The old USD 5,500 planning estimate is not treated as a validated budget for the expanded roadmap.
- Provider mandatory gates are category-specific. Security, privacy, legal/contractual suitability, data ownership, resilience, recovery, portability/exit and support must be evidenced. An unknown or failed mandatory gate blocks selection; weighted scores cannot override it.
- Legal and privacy reviews require qualified, scoped advice. The runner does not interpret law or declare compliance.
- J01-J06 specifications are parsed as test designs. Every product scenario remains Not executed in the traceability export until an approved non-production product test is actually run and its evidence/reviewer recorded.
- The eleven harness checks validate synthetic control examples and fail-closed evidence rules. They do not test the application, provider integrations, identity, tenancy, APIs, UI or production behaviour.
- G1 is always reported as NOT PASSED by this runner. Only the product owner can accept Week 1, and G1 remains a separate six-criterion gate.

## CI integration

Repository CI executes the runner in a disposable fixture directory containing copies of the six acceptance specifications. On the merged run it parsed 165 scenarios, passed all eleven synthetic harness checks, generated 92 evidence-gap rows from blank fixture inputs and kept the gate closed. The 92 gaps are expected blank-fixture results, not a count of failed real-world activities. The fixture run is a regression test of the automation, not product acceptance evidence. CI also tests the controlled release lifecycle using synthetic-only approval metadata: unapproved promotion is blocked, staged tampering is rejected, a synthetic approved package is promoted, and repeat promotion to an existing release ID is blocked. No real project evidence release is produced by CI.

## Safe operating sequence

1. Initialise and review the CSV templates.
2. Confirm named people and specialist advisers outside the script, then record their confirmation and authority.
3. Gather actual buyer/supplier research with appropriate consent and traceable sources.
4. Populate sourced budget lines, provider due-diligence evidence and qualified legal review outcomes.
5. Assign risk owners and update dependency/backlog status only when evidence exists.
6. Run the batch again; resolve missing dependencies, evidence gaps and any harness failures.
7. Execute product acceptance tests in an approved non-production application environment; attach test logs and defects.
8. Submit the evidence package for explicit product-owner accept/defer/rework. Do not advance phases or declare G1 passed merely because the script completed.

No provider account, contract, expenditure, paid provisioning, category opening, supplier approval, customer commitment, production deployment or public launch is authorised by this automation.


## Owner confirmation validation correction — 14 December 2026

The runner now distinguishes an appointment from complete confirmation evidence. An owner is fully confirmed only when all of the following are present and valid:

- A real named person (not TBD).
- A non-placeholder authority boundary.
- Availability recorded as Confirmed, Available or Committed.
- A completed conflict-check outcome: `Completed - no conflict` or `Completed - conflict disclosed and managed`.
- A non-empty evidence reference supporting the appointment/confirmation.
- A valid due date.
- Appointment status of Confirmed or Active.

A named person with appointment status Confirmed/Active remains counted as appointed even if one or more confirmation fields are incomplete. The evidence-gap register lists the missing fields and reports that appointment as incomplete rather than treating it as fully confirmed. Existing CSVs are preserved; a missing ConflictCheck column is treated as missing evidence, not as a pass.

The synthetic harness now includes three regression cases: named owner with unconfirmed availability, missing conflict check, and missing evidence reference. Repository CI requires all 11 harness checks and all three owner-validation regressions to pass. These remain automation tests, not product acceptance evidence.


## Canonical template and provenance behaviour — introduced in runner 1.2.0; retained in 1.3.0

- All eight CSV schemas are loaded from the version-controlled canonical template directory; the runner no longer maintains independent fallback header definitions.
- Seed rows are projected into canonical column order before export. In particular, `owners.csv` now places `ConflictCheck` last, matching the approved schema.
- Empty registers are copied from the header-only canonical template.
- Existing local inputs are preserved without rewriting, migration or header reordering. Schema changes require a separate reviewed migration.
- The manifest records `RunnerVersion`, `SourceCommitSha`, workspace-relative `Inputs`/`Outputs`, and SHA-256 digests in `Inputs` and `OutputHashes`.
- Logs redact the configured repository and evidence-workspace roots. Hashes establish file integrity only; they do not establish evidence truth or acceptance.


## Controlled evidence releases

The opt-in release workflow creates a local draft under `artifacts/week1-evidence/release-staging/<ReleaseId>/`. Drafts begin unapproved and are excluded from Git by the narrow workspace ignore rule. The draft contains the eight input CSVs, six generated reports, two synthetic harness outputs and the run manifest; it excludes `run.log`, temporary backups and unlisted files.

Promotion requires a completed `approval.json` with a named reviewer, traceable approval reference, ISO date, explicit `APPROVED FOR VERSION CONTROL` decision, and passed sensitivity, secrets and scope reviews. The promoter verifies the staged file set and SHA-256 hashes, refuses an existing release ID, and writes the package under `evidence/releases/week1/<ReleaseId>/` using a temporary publishing directory. It does not run `git add`, commit, push or create a PR. The promoted folder must still be reviewed and versioned through the normal pull-request workflow.

The release mechanism is a packaging and integrity control, not a declaration that Week 1 or G1 passed. CI tests it only with disposable synthetic fixtures and synthetic approval metadata; CI does not create a real project evidence release.


## Current release implementation

Runner version 1.3.0 includes the controlled two-stage release workflow described in [WEEK_1_EVIDENCE_RELEASES.md](WEEK_1_EVIDENCE_RELEASES.md). No real evidence release has been created. The final release folder must be submitted through a separate PR after a real human review; the runner never stages or commits it automatically.
