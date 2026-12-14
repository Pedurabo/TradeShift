# Week 1 decision review — W1-OD-001: accountability and approval ownership

**Review status:** Approved as written by the product owner; recorded as D-048 in `docs/DECISIONS.md`.  
**Week:** 1 (14–20 December 2026).  
**Source:** `docs/DECISIONS.md` D-001–D-047 and `WEEK_1_OPEN_DECISION_WORKLIST.md`.  
**Prepared during:** Week 1 working session.

## 1. Decision to make

Confirm who is accountable for product decisions, operational policy, specialist advice, delivery coordination, budget/capacity evidence and journey acceptance. This decision establishes the governance model for the remaining Week 1 reviews; it does not appoint named individuals or approve any downstream policy.

## 2. Recommended decision

Adopt a **single product-owner approval authority with explicitly assigned functional accountability and specialist advice**:

1. **Product owner — final product decision authority.** Owns product direction, scope, priority, cross-journey business policy, approval of changes to the agreed baseline, acceptance of journey outcomes and formal approval of product decisions. Where a decision affects law, security, privacy, tax or regulated obligations, product approval must be informed by qualified specialist advice and cannot replace it.
2. **Delivery lead/coordinator — delivery accountability.** Maintains the roadmap, work packages, dependencies, evidence register, risks, decisions log and status reporting; coordinates reviews and escalations. This role does not independently change product scope, approve policy or declare gates passed.
3. **Functional/operational owners — operational accountability.** Own procedures, capacity estimates, operational readiness and evidence within an assigned function. Proposed functions include supplier onboarding/review, listing moderation, trade operations, customer support, Business Hub managed services and service delivery. They recommend operational policy to the product owner and attest to readiness in their remit.
4. **Specialist advisers — professional advice.** Security, privacy/data protection, legal/company-secretarial, finance/tax and other relevant specialists provide written advice, identify mandatory constraints and review evidence within their competence. They do not silently make product decisions; legal, tax and statutory conclusions must come from appropriately qualified professionals.
5. **Engineering/architecture lead — technical recommendation and implementation assurance.** Evaluates technical options against approved requirements, documents trade-offs and evidence, and owns technical quality within an approved architecture. Technology/provider selection remains subject to the established project approval process.

**No appointments are implied.** Role holders, authority limits, availability and any delegated approval limits must be explicitly confirmed. One person may cover more than one function only where the product owner records the assignment and any conflict/separation-of-duty risk is assessed.

## 3. Proposed approval boundaries

| Decision or activity | Accountable / approver | Required contributors or evidence |
|---|---|---|
| Product vision, scope, priority and cross-journey policy | Product owner | Delivery lead; affected functional owners; relevant specialists |
| Changes to approved product decisions | Product owner | Impact assessment; affected owners; specialists as applicable |
| Journey acceptance and Week 1 exit recommendation | Product owner | Journey owner evidence; delivery coordination; security/privacy/legal review where relevant |
| Operational procedures and readiness within an approved policy | Assigned functional owner | Delivery lead; affected teams; relevant specialists |
| Security/privacy risk assessment and control advice | Assigned qualified security/privacy specialist | Architecture and data-flow evidence; operational owners |
| Legal/company-secretarial and tax advice | Qualified legal/company-secretarial or finance/tax adviser | Product owner supplies intended business model and facts |
| Budget/capacity recommendation | Delivery lead and relevant functional owners prepare; product owner approves project budget/scope | Finance/tax adviser; cost evidence; capacity assumptions |
| Technical architecture/provider recommendation | Engineering/architecture lead recommends; product owner approves project direction through a recorded decision | Security/privacy review; cost, portability and operational evidence |
| Repository status, evidence and gate reporting | Delivery lead/coordinator maintains; product owner confirms acceptance | CI/test records, review evidence and open-risk register |

This table is a proposed governance boundary, not a legal delegation instrument, company board resolution, spending mandate or professional appointment.

## 4. Minimum governance records

For each consequential decision, record:
- W1-OD reference and, after approval, a formal D-ID in `docs/DECISIONS.md`;
- decision statement, alternatives, rationale and affected journeys;
- accountable decision owner and consulted/reviewing roles;
- evidence considered, including specialist advice and unresolved caveats;
- security, privacy, legal, operational, cost and schedule impacts;
- approval status and effective date;
- implementation/acceptance evidence and review trigger.

A decision is not approved merely because a recommendation is written, a meeting occurs, or a PR is merged. Silence is not approval.

## 5. Consequences if approved

- The remaining W1-OD decisions can be reviewed against one consistent approval authority.
- Functional owners can be assigned without transferring product decision authority implicitly.
- Specialist advice and mandatory professional review remain visible.
- Delivery coordination can progress the work without self-approving scope, policy or stage gates.
- Unassigned roles remain explicit blockers where accountable operational capacity or specialist assurance is required.

## 6. Product-owner review record

| Review item | Proposed outcome | Status |
|---|---|---|
| Single final product decision authority | Product owner | Awaiting explicit approval |
| Delivery coordination role | Assigned role; named holder TBD | Awaiting confirmation |
| Functional/operational owners | Function-specific role assignments; named holders TBD | Awaiting confirmation |
| Security/privacy/legal/finance specialists | Qualified advisers; names and engagement TBD | Awaiting confirmation |
| Engineering/architecture accountability | Assigned technical lead; named holder TBD | Awaiting confirmation |
| Delegated approval/spending limits | Not established by this decision | Remains open |

## 7. Product-owner approval record

**Outcome:** Approved as written.  
**Approver:** Product owner.  
**Approval date:** 13 December 2026.  
**Decision Register:** D-048 in `docs/DECISIONS.md`.

The approval confirms the proposed governance model and approval boundaries. It does not appoint named role holders or specialists, establish delegated spending limits, create company/board appointments or professional engagements, or authorise implementation or deployment.

**Acceptance boundary:** this approved review establishes no named appointments, employment relationships, board/company appointments, legal delegation, professional qualification, spending authority, technical/provider selection, implementation permission or gate completion.


## 8. Founder authority clarification — D-077 (14 December 2026)

The founder has explicitly confirmed sole and final project authority. This resolves the project-level decision-authority question without requiring eleven separate appointments. The founder is the single accountable owner for project decisions, priorities, delivery coordination and interim functional accountability unless a delegation is recorded.

The earlier table in section 6 is superseded to the extent it suggests that named functional role holders or specialist appointments are prerequisites to recognising the founder's authority. Those positions are not presumed appointed. Specialist advisers remain external professional contributors whose engagement and written advice are required only where the relevant evidence or legal/professional standard requires them; they do not acquire project decision authority.

The founder's authority does not itself prove capacity, technical competence in every specialist discipline, independent review, legal compliance or operational readiness. Capacity is tracked under W1-EV-009; qualified advice and independent assurance remain under W1-EV-007 and the relevant evidence records. No product acceptance or gate is passed by D-077.
