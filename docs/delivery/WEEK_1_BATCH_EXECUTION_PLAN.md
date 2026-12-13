# Week 1 batch execution plan

**Baseline:** 14 December 2026.  
**Scope:** Remaining Week 1 decisions W1-OD-019 through W1-OD-027.  
**Method:** Prepare independent items in parallel, preserve prerequisite order, obtain explicit approval per decision, then merge coherent documentation packages.

## 1. Baseline

Follow the [batch delivery workflow](../engineering/WEEK_1_BATCH_DELIVERY_WORKFLOW.md) and use the [decision review template](../product/templates/DECISION_REVIEW_TEMPLATE.md).

W1-OD-001 through W1-OD-018 have product-owner outcomes recorded. D-064 and D-065 are merged; D-066 is merged through PR #52 at commit b412eb12e4c0c49486393e6add5c8ff107f83634. This does not mean the operational evidence prerequisites for those policies are complete.

Nine Week 1 decision items remain: W1-OD-019 through W1-OD-027. Week 1 remains in progress and G1 remains pending.

## 2. Work packages

### Package A — Business Hub service lifecycle (J-05)

| Item | Focus | Dependency / parallelisation |
|---|---|---|
| W1-OD-019 | Service scope changes, deliverable acceptance, disputes, pause/cancel and closure | Build on D-065 service catalogue and D-066 quotation authority. Prepare after those baselines; customer/operations/legal evidence can be gathered together. |

**Shared evidence:** Representative service project lifecycle, change request and deliverable examples; customer approver roles; operational delivery playbook; legal review; audit mapping to D-058; synthetic lifecycle tests.

**Exit:** One individually approved decision with explicit customer and Tradeshift authority, preserved original scope/quotation, versioned changes and deliverables, dispute and closure semantics, and outstanding operational prerequisites recorded.

### Package B — Cross-journey operations, communications and risk

| Item | Focus | Dependency / parallelisation |
|---|---|---|
| W1-OD-020 | Staff queues, assignment/reassignment, priorities, escalation and coverage | Build on D-056/D-057 staff governance. Can be researched alongside 021–023. |
| W1-OD-021 | Notification events, recipients, content minimisation, context checks, failures and retries | Build on D-050 tenant ownership and privacy/access boundaries. Can be drafted in parallel with 020/022. |
| W1-OD-022 | Data classes, evidence/file categories, collection, access, retention, deletion, legal hold and cross-border handling | Foundational input to finalise incident and provider handling; prepare first or in parallel, then reconcile dependent items. |
| W1-OD-023 | Incident, privacy complaint, supplier/customer dispute, urgent escalation and evidence-preservation ownership | Draft in parallel, but finalise against W1-OD-022 data classes and D-057/D-058 access/audit rules. |

**Shared evidence:** Operational case examples, role/capacity map, notification inventory, data-flow and classification matrix, access/retention/deletion requirements, incident scenarios, evidence-preservation needs, qualified privacy/legal/security review, synthetic negative tests.

**Exit:** Each item has its own approval and decision ID; cross-references are consistent; operational ownership and evidence gaps are explicit. No named staff appointment or access grant is inferred.

### Package C — Pilot and G1 business readiness

| Item | Focus | Dependency / parallelisation |
|---|---|---|
| W1-OD-024 | Pilot customer/supplier selection criteria, participation expectations and feedback | Depends on D-052 category boundaries and operational readiness evidence; discovery can begin in parallel. |
| W1-OD-025 | Re-cost six-month scope, USD 5,500 planning baseline, staffing/capacity, fees, providers and contingency | Use D-065/D-066 service model and actual scope/capacity estimates. Costing can be prepared alongside 024/026/027. |
| W1-OD-026 | Provider evaluation and due diligence for identity, video, storage, notifications, payments, FX and hosting | Use W1-OD-022 data classification and security/privacy requirements. Evaluate options without selecting or provisioning prematurely. |
| W1-OD-027 | Legal form, ownership, brand/trademark permissions, terms, tax and cross-border trade obligations | Qualified Ugandan legal, company-secretarial, tax and trade advice required. Research can run in parallel; unresolved professional advice remains a gate. |

**Shared evidence:** Buyer/supplier discovery, category and participant eligibility evidence, capacity model, costed budget, provider comparison criteria, legal/tax/trade risk register and documented professional-review actions.

**Exit:** Each decision is approved or explicitly deferred with owner and follow-up; G1 evidence gaps, affordability, resourcing and legal blockers are transparent. A planning decision is not incorporation, provider selection, spending approval or external commitment.

## 3. Execution cadence

1. At the start of a package, refresh main, tracker, worklist, Vision Board, relevant briefs and dependencies.
2. Prepare independent research and draft items concurrently.
3. Use shared evidence requests once and link the evidence from each relevant decision; preserve its scope and limitations.
4. Present recommendations one at a time or in a compact review session, with a separate approval question for each W1-OD item.
5. Record the exact outcome immediately. Do not assume an unanswered item is approved.
6. After all decisions selected for a package are individually approved, update all affected repository documents on one branch and open one PR.
7. Run Repository CI on the exact PR head, fix failures, merge with expected head SHA, and verify the merge.
8. Update the tracker with decision IDs, PR, CI run, merge SHA and unresolved evidence.

## 4. Week 1 completion is evidence-based

Week 1 may be marked complete only after the Week 1 exit criteria in the governing roadmap/review package are evidenced, including the reconciled decision register, journey baselines, role/permission and cross-journey rules, prioritised backlog/dependencies, risk updates, named owners and explicit product-owner review outcome.

Approval of W1-OD-001 through W1-OD-027 alone does not automatically pass Week 1 or G1. G1 remains a separate Month 1 gate requiring its full evidence and explicit approval.

## 5. Throughput and quality measures

For each package record:

- number of items prepared, approved, deferred and blocked;
- elapsed time from ready-for-review to owner decision;
- shared evidence reused and duplicated work avoided;
- PR count and files changed per coherent package;
- first-pass CI result and rework causes;
- unresolved evidence, professional-review dependencies and blocked time.

At Week 1 close, compare the package cycle times and rework against the preceding individual-PR approach. Retain the method only where speed improves without reducing traceability or quality.
