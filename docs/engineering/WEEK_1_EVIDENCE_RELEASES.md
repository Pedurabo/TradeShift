# Week 1 controlled evidence release process

**Status:** Implemented in runner 1.3.0; no real evidence release has been created or approved.

## Purpose

Provide a repeatable, fail-closed process for preparing an auditable Week 1 evidence snapshot without committing mutable workspace files or treating generated automation output as product acceptance.

## Two-stage lifecycle

1. **Draft:** Run the evidence batch successfully, then invoke `-CreateReleaseDraft -ReleaseId 'W1-YYYYMMDD-XXX'`. The runner copies only the allow-listed package files to `artifacts/week1-evidence/release-staging/<ReleaseId>/`. The draft includes a hash inventory and an `approval.json` template set to `NOT APPROVED`.
2. **Human review:** Inspect every packaged input and output. Confirm source provenance, personal and commercially sensitive information, secrets/credentials, scope, redactions, and whether each item is appropriate for version control. Complete the approval record only when an authorised human has actually performed the review.
3. **Promotion:** Invoke `-PromoteRelease -ReleaseId '<same-id>'`. Promotion validates the approval decision, reviewer, reference, date and three review outcomes; validates the expected file inventory; recomputes SHA-256 hashes; rejects changed or additional staged files; and refuses an existing release destination.
4. **Version control:** The promoted folder appears under `evidence/releases/week1/<ReleaseId>/`. It is not automatically staged or committed. Review it as a separate PR, with normal CI and human review. Never commit a release merely because the promotion command succeeded.

## Approval record

The required fields in `approval.json` are:

| Field | Required value |
|---|---|
| `ReleaseId` | Exact ID of the staged draft |
| `Decision` | `APPROVED FOR VERSION CONTROL` |
| `Reviewer` | Named human reviewer; no placeholder |
| `ApprovalReference` | Traceable evidence of the review/approval |
| `ApprovalDate` | Valid `YYYY-MM-DD` date |
| `SensitivityReview` | `PASSED` |
| `SecretsReview` | `PASSED` |
| `ScopeReview` | `PASSED` |

These are assertions recorded by the reviewer; the script cannot independently establish that a review was competently performed. A missing, placeholder, failed or malformed value blocks promotion.

## Package allow-list

- Eight canonical input CSVs.
- Six generated reports, including acceptance traceability and the consolidated Week 1 evidence package.
- Two synthetic governance harness outputs.
- The runner's portable `manifest.json`.

The package excludes `run.log`, temporary backups, local absolute paths, and unlisted workspace files. Synthetic harness outputs must remain labelled synthetic; they are not application acceptance results.

## Integrity and immutability controls

- Draft manifest records source commit, runner version and per-file SHA-256 hashes.
- Promotion verifies the complete allow-listed file set and every hash.
- Release IDs are date-formatted and validated; an existing release ID is never overwritten.
- Promotion uses a temporary directory and moves it into the final location only after package creation succeeds.
- Corrections require a new release ID and a new review; never edit a previously promoted release in place.
- The release manifest records approval metadata and the hash of `approval.json`.

These controls detect accidental or unauthorised changes between draft and promotion. They do not make a Git working tree physically immutable or prove the truth of evidence. Git history, PR review and repository access controls remain necessary.

## Gate separation

A release may document an incomplete Week 1 state. It does not accept Week 1, pass G1, appoint owners, approve providers, establish legal compliance, authorise expenditure, or approve production deployment. Product-owner acceptance remains a separate explicit decision supported by evidence.

## CI coverage

Repository CI uses disposable synthetic fixtures to verify that:
- a new draft starts unapproved;
- unapproved promotion is blocked;
- tampered staged content is rejected by hash verification;
- a synthetic approved package can be promoted;
- local logs and draft metadata are excluded from the final package; and
- an existing release ID cannot be overwritten.

CI's synthetic reviewer and approval reference are test fixtures only, never real release approval.
