# W1-OD-026 — Provider evaluation and due diligence

**Decision:** D-074 — approved by the product owner, 14 December 2026.  
**Status:** Evaluation framework only; no provider selected or commercial/technical commitment authorised.

## Scope by provider category

- Identity and authentication.
- Hosting and application infrastructure.
- Database and data access.
- File/object storage, backup and recovery.
- Managed video and event moderation.
- Notifications and email.
- Payments and foreign exchange, only if retained in approved product scope.

## Mandatory pass/fail gates

For each category define and evidence applicable requirements for security controls, privacy, data location and cross-border transfer, legal/contractual suitability, data ownership and access, subprocessors, incident/breach notification and support, resilience, backup/recovery, portability/export, termination/exit and operational control. Requirements are category-specific. A candidate failing a mandatory gate cannot pass by scoring well elsewhere. Unverified mandatory claims remain open, not passed.

## Weighted assessment after gates

Assess functional fit; architecture and interoperability; integration effort; reliability/resilience; support and service evidence; observability; accessibility where relevant; scalability; maintainability; lock-in and exit cost; total cost of ownership; usage, overage and currency exposure. Define weights and rating anchors before scoring. Show evidence confidence and unknowns alongside numerical scores. Do not let an aggregate score conceal a critical weakness.

## Candidate and evidence discipline

Compare at least two credible candidates per category where feasible. If fewer exist, document market/search limitations, why the comparison is incomplete and the mitigation/validation needed. Distinguish independently verified evidence, contractual commitments, vendor assertions, estimates and unanswered questions. Record source, date, reviewer, confidence, assumptions, conflicts and evidence expiry/revalidation triggers. Use synthetic/non-personal data in trials unless separate privacy/security approval expressly permits otherwise. Avoid production data and real customer/supplier records in demonstrations.

## Architecture and commercial review

Prefer provider-neutral interfaces and portable data formats where proportionate, without unnecessary abstraction. Assess migration, export, deletion, backup restoration, key/identity dependencies, service limits and exit cost. Model total cost over the relevant roadmap horizon, including setup, minimum commitments, usage tiers, overages, egress, support, taxes, currency and termination. Obtain qualified architecture/engineering, security, privacy/legal and finance review before any provider selection or commitment.

## Required deliverables

1. Category-specific requirements and mandatory gate checklist.
2. Candidate longlist/shortlist and inclusion/exclusion rationale.
3. Gate evidence and pass/fail/unknown results.
4. Scoring rubric with predeclared weights and evidence-linked scorecards.
5. Due-diligence register, risks, conflicts and unresolved questions.
6. Architecture, portability, recovery and exit assessment.
7. Comparable TCO estimates, assumptions and confidence.
8. Specialist review and a product-owner decision paper for each category.

## Boundaries

D-074 approves evaluation only. It does not authorise provider selection, account creation, terms acceptance, data submission, contract, expenditure, paid subscription, provisioning, production integration or deployment. No provider should receive personal, confidential or production information for evaluation absent separate approval. No weighted ranking overrides mandatory legal, privacy or security gates.

## Alternatives considered

| Approach | Outcome |
|---|---|
| Select one provider globally before requirements are tested | Rejected: category needs and risk profiles differ. |
| Choose by price or weighted score alone | Rejected: mandatory gates cannot be traded away. |
| Category-specific gated evaluation with evidence and specialist review | Approved. |
