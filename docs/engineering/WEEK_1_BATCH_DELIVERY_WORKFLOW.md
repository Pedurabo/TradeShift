# Week 1 batch delivery workflow

**Applies to:** TradeShift Week 1 decision and evidence work.  
**Effective:** 14 December 2026.  
**Authority:** Product-owner decisions remain individual and explicit.

## 1. Objectives

Increase throughput by reducing repeated preparation, repository round-trips, context switching and duplicated review. Preserve decision traceability, security/privacy/legal review, repository validation and G1 evidence standards.

## 2. Work package model

A work package groups related decision items by journey or operational domain. Each package has:

- a package lead/coordinator (coordination role only; no new approval authority);
- a defined set of W1-OD identifiers and dependency links;
- one shared evidence/research checklist where requirements overlap;
- one review bundle containing a separate recommendation and outcome for every decision;
- one documentation branch and PR when the package is ready;
- a package-level completion summary, while each decision retains its own status.

Keep packages small enough to review coherently. Split a package when it crosses unrelated domains, introduces a material scope change, or becomes difficult to validate as one unit.

## 3. Batch preparation and parallel work

1. Read the current Vision Board, Roadmap, open-decision worklist, relevant decision briefs and risk register before starting a package.
2. Build a dependency map. Mark items as independent, prerequisite-dependent or blocked.
3. Research and draft independent items in parallel. Reuse common evidence requests (for example, buyer/supplier usability or legal/privacy review) rather than repeating them for each item.
4. Keep prerequisite-dependent decisions in order. Do not decide a downstream issue using assumptions that an earlier decision has not approved.
5. Prepare each decision's options, recommendation, rationale, alternatives, evidence gaps, boundaries and approval question separately.
6. Present substantive decisions individually for explicit product-owner approval. An approval applies only to the identified recommendation and stated scope.
7. Once the decisions selected for the package are individually approved, update the Decision Register, worklist, relevant brief, Vision Board and review papers together on one branch.
8. Open one PR for the coherent package. Do not bundle unrelated decisions merely to reduce PR count.

## 4. Decision and evidence states

Use these states consistently:

| State | Meaning |
|---|---|
| Drafting | Recommendation or evidence package is being prepared. |
| Ready for owner review | Recommendation and alternatives are complete; unresolved evidence is explicit. |
| Awaiting approval | Presented to the product owner; no approval is inferred. |
| Approved | Explicit approval received for that exact recommendation; decision ID assigned. |
| In PR | Approved decision is recorded on a review branch; not yet on main. |
| CI verified | Required checks passed for the exact current PR head SHA. |
| Merged | GitHub confirms the PR is merged; merge SHA recorded. |
| Blocked | A named dependency or missing evidence prevents progress. |
| Deferred / rejected / amended | Product owner outcome recorded with rationale and follow-up. |

Do not collapse these states. In particular, approved is not merged, a green check on an old SHA is not current CI evidence, and a merged policy is not proof that operational prerequisites are complete.

## 5. Branch, PR and CI procedure

- Start each work-package branch from the current main.
- Make compatible documentation changes together; avoid multiple competing writes to the same file.
- Use the standard PR body: purpose, included W1-OD items and decision IDs, changed documents, evidence, unresolved prerequisites, scope boundaries and guardrails.
- Confirm the PR base is main, the head SHA is stable, and the PR is mergeable.
- Require the repository's configured validation checks on the exact PR head. If checks are pending, wait and poll; if they fail, fix the cause and validate the new head.
- Squash-merge only after CI succeeds and mergeability is confirmed; supply the expected head SHA.
- Verify the PR is closed with merged=true; record the merge commit SHA. Check post-merge CI where available.
- Never push directly to protected main, bypass required checks, or claim merge/validation without evidence.

## 6. Reuse and automation

Use the [decision review template](../product/templates/DECISION_REVIEW_TEMPLATE.md) for consistent decision papers. Keep common PR descriptions, evidence checklists and status vocabulary reusable. Apply the [AI-assisted engineering and MLOps playbook](AI_ASSISTED_ENGINEERING_AND_MLOPS.md) for dependency-aware batch scheduling, deterministic automation, testing and AI/ML guardrails.

Automation should be incremental:

- First standardise fields, filenames, status vocabulary and checklists.
- Then add deterministic validators for missing decision metadata, broken internal links, duplicate IDs, inconsistent status references or missing review records.
- Add tests for validators and run them in existing Repository CI.
- Only automate repository writes after the input format and conflict/retry behaviour are stable. Prefer generated previews and branch/PR output over direct mutation of protected branches.
- Do not introduce a framework, external service, paid tool or provider solely for process automation.

## 7. Quality and approval safeguards

Batching is a throughput technique, not a shortcut around governance. It does not:

- grant blanket approval to every item in a batch;
- waive qualified legal, privacy, security, finance/tax or operational review;
- turn a policy decision into implementation or deployment authority;
- approve a supplier, category, service, price, customer commitment or provider unless that exact approval is expressly recorded;
- change the six-month scope, budget, architecture or G1 exit criteria;
- mark Week 1 or G1 complete without their required evidence and explicit acceptance.

## 8. Measures for the Week 1 trial

Track these measures for the remaining Week 1 items:

- number of decision items prepared/reviewed per work package;
- elapsed time from ready-for-review to owner outcome;
- number of PRs and repeated file updates avoided through coherent batching;
- first-pass Repository CI success and rework causes;
- number of decisions returned for missing evidence or unclear scope;
- unresolved dependencies and blocked time.

Do not optimise for raw decision count at the expense of quality. At Week 1 close, review whether batching reduced cycle time and rework while preserving complete approval and CI evidence.

## Definition of Ready and Definition of Done

**Ready for review** requires: a precise decision question; bounded scope; affected journey; options and recommendation; known dependencies; evidence sources and gaps; relevant specialist reviews; acceptance/negative-test implications; and the exact product-owner approval question.

**Done for a decision** requires: an explicit recorded owner outcome; assigned decision ID where approved; Decision Register/worklist/brief/Vision Board consistency; named owners for remaining evidence; a PR containing the approved record; successful exact-head CI; verified merge and SHA; and tracker update. Operational prerequisites may remain open and must not be marked complete merely because the policy decision is merged.

## Work-in-progress control

Parallelise research and drafting, not conflicting writes. Keep a single authoritative branch per package and avoid concurrent edits to the same shared files. Finish or deliberately split a package before opening another PR that edits the same Decision Register/worklist/brief files. This reduces merge conflicts and stale-head CI reruns without serialising independent research.
