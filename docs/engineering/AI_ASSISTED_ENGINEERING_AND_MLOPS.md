# AI-Assisted Engineering, Batch Delivery and MLOps Playbook

**Status:** Approved engineering operating model; phased implementation.  
**Applies to:** Product discovery, requirements, architecture, Android, browser, backend, data, AI/ML, infrastructure, security, testing and release work.  
**Governing sources:** [Engineering Standards](ENGINEERING_STANDARDS.md), [CI/CD Strategy](../devops/CI_CD_STRATEGY.md), [Build/Test Matrix](../devops/BUILD_TEST_MATRIX.md), [Week 1 batch workflow](WEEK_1_BATCH_DELIVERY_WORKFLOW.md).

## 1. Purpose and system model

TradeShift will use an **AI-assisted engineering delivery control system**: deterministic engineering rules and human decision authority form the control plane; automation executes repeatable work; AI assists with bounded research, drafting, code navigation, test generation and analysis; ML models are introduced only for validated predictive or classification use cases.

This is not an autonomous system authorised to approve product policy, legal/compliance outcomes, suppliers, listings, quotations, payments, deployments or production changes. AI recommendations remain reviewable proposals. Existing product-owner, specialist, security and CI gates remain authoritative.

The operating model has five connected layers:

1. **Governance and work orchestration:** decision register, backlog, dependency graph, batch plan, approval states and evidence.
2. **Engineering workflow:** Git branches, small commits, pull requests, code review and architecture decision records.
3. **Quality automation:** formatting, static analysis, tests, security scans, build checks, documentation validators and exact-head CI.
4. **AI/ML lifecycle:** use-case register, data governance, model/prompt versioning, evaluation, regression, monitoring and rollback.
5. **Operations and learning:** release evidence, observability, incident response, DORA/SRE measures, retrospectives and continuous improvement.

## 2. Batch processing and work orchestration

### 2.1 Dependency-aware work graph

Represent each work item with: stable ID; outcome; owner; priority; size; risk; dependencies; acceptance criteria; evidence required; files/components affected; status; and target batch.

Classify dependencies as:
- **Hard prerequisite:** downstream work cannot be approved or implemented until the prerequisite is resolved.
- **Soft dependency:** work can proceed with an explicit assumption or parallel evidence request, but must be reconciled before completion.
- **Independent:** safe to research or draft concurrently.

Use a directed acyclic graph (DAG) and topological ordering to identify parallel work. Never parallelise conflicting writes to the same authoritative file or decisions that rely on unresolved prerequisites.

### 2.2 Batch execution sequence

1. Refresh authoritative `main`, roadmap, tracker, decision register and relevant architecture records.
2. Decompose work into small, independently reviewable items.
3. Map dependencies, risk and shared evidence requests.
4. Run independent research, design exploration and draft preparation concurrently.
5. Reconcile shared assumptions and cross-workstream impacts.
6. Present each policy decision for its own explicit approval; batch membership is not blanket approval.
7. Commit compatible approved changes together on one short-lived branch.
8. Run automated checks and review the PR.
9. Merge only after exact-head required CI passes and mergeability is confirmed.
10. Verify merge state/SHA, update the tracker and measure cycle time/rework.

### 2.3 Work-in-progress and batching controls

- Keep batches small enough for meaningful review; split by domain or risk boundary.
- Prefer one coherent PR per related work package, not one PR per trivial line and not one oversized PR for unrelated domains.
- Limit concurrent work-in-progress to avoid stale branches, merge conflicts and review queues.
- Use stable templates and structured metadata; do not use fragile bulk text replacement.
- Automation must be idempotent, retry-safe, observable and capable of dry-run/preview.
- Repository writes must target a feature branch and produce a PR; never write directly to protected `main`.
- Preserve atomic decisions, independent approvals and evidence links inside a shared batch.

### 2.4 Automation backlog

Implement in this order:
1. **Now:** templates, naming, state vocabulary, dependency tables, batch execution checklist and current repository CI.
2. **Next:** deterministic scripts to validate decision IDs, required metadata, duplicate identifiers, internal links, tracker consistency and PR evidence.
3. **After schemas stabilise:** generate review bundles, dependency reports, release notes and tracker summaries from structured source data.
4. **After application architecture exists:** changed-component CI matrices, test orchestration, artifact metadata, SBOM/provenance and environment promotion.
5. **After operational approval:** scheduled maintenance, deployment automation and incident workflows.

Every automation must have unit tests, failure behaviour, logs without sensitive data, clear ownership and a manual recovery path.

## 3. Software engineering methods

Use the methods that reduce risk and rework, not ceremony for its own sake:

- **Requirements engineering:** user stories/use cases, explicit acceptance criteria, traceability from decision to requirement to test.
- **Domain-driven design:** bounded contexts, ubiquitous language, domain invariants and explicit integration contracts; preserve the approved modular-monolith direction unless changed by decision.
- **Architecture decision records:** document context, options, consequences, status and supersession.
- **Modularity and separation of concerns:** isolate domain logic from UI, persistence and provider adapters.
- **SOLID and clean-code practices:** apply where they improve cohesion/testability; avoid abstraction without a real use case.
- **Design by contract:** validate inputs, define pre/postconditions and preserve invariants at trust boundaries.
- **Secure-by-design and privacy-by-design:** least privilege, fail-closed authorisation, data minimisation and explicit retention.
- **Code review and pair/mob review:** risk-focused review, especially for identity, tenant isolation, money, files and AI actions.
- **Refactoring and technical-debt control:** small reversible changes, regression coverage and recorded debt owners.
- **Trunk-based integration principles:** short-lived branches and frequent PR integration; protected `main` remains the only integration source of truth.
- **Documentation as code:** version docs, validate links and require updates when interfaces, decisions or operations change.

## 4. DevOps and delivery principles

Apply DevOps as an end-to-end culture and engineering system, not merely a CI tool:

### Plan and collaborate
- Shared ownership across product, engineering, security and operations.
- Small batches, visible queues, clear work-in-progress limits and fast feedback.
- Definition of Ready/Done, service ownership and blameless retrospectives.
- Measure outcomes and flow; do not optimise vanity activity.

### Source and build
- Version every source, configuration, schema, prompt, model and infrastructure definition that affects behaviour.
- Use reviewed branches, conventional commits, PRs and protected integration.
- Reproducible builds, dependency lockfiles, pinned toolchains and immutable artifacts.
- Build once; promote the same artifact between approved environments.
- Generate software bills of materials and provenance when the approved toolchain supports them.

### Continuous integration and delivery
- Run fast checks early, then broader tests and security scans.
- Validate every PR and verify the exact commit being merged.
- Fail closed on required checks; no silent skips or bypasses.
- Separate CI, artifact publication, staging and production permissions.
- Use feature flags and progressive rollout only after the architecture and operational controls support them.
- Keep production deployment disabled until separately approved.

### Infrastructure and configuration
- Infrastructure as Code (IaC) for provisioned infrastructure after a provider is selected.
- Declarative, reviewable environment configuration; configuration drift detection.
- Separate development, test, staging and production data/credentials.
- Secrets management, rotation, least-privilege service identities and no secrets in source.
- Immutable or reproducible infrastructure changes, with reviewed plans and recovery paths.
- No paid provisioning or infrastructure mutation without explicit authorisation.

### DevSecOps and software supply chain
- Threat modelling and security requirements at design time.
- SAST, dependency/SCA, secret scanning, container/IaC scanning where applicable, DAST and penetration testing at risk-appropriate stages.
- SBOM, provenance, signed artifacts and dependency/action pinning where supported.
- Vulnerability triage by severity, exploitability and exposure; time-bound documented exceptions.
- Protect build runners, CI tokens, artifacts, signing keys and release credentials.
- Test tenant isolation, IDOR, privilege escalation, abuse controls and data leakage.

### Reliability and SRE
- Define service-level indicators (SLIs) and service-level objectives (SLOs) after service boundaries and pilot expectations are known.
- Use error budgets to balance feature delivery and reliability work.
- Monitor availability, latency, error rate, saturation, queue depth and critical workflow outcomes.
- Structured logs, metrics and distributed traces with privacy-aware redaction and correlation IDs.
- Alert on actionable symptoms; assign an owner and runbook to each critical alert.
- Incident command, severity levels, communication, evidence preservation, post-incident learning and corrective actions.
- Backups, restore drills, disaster recovery, RTO/RPO and capacity planning must be evidenced before pilot.

### Continuous improvement and FinOps
- Track deployment frequency, lead time for changes, change failure rate and time to restore (DORA metrics) when deployment data exists.
- Track flow efficiency, queue time, PR age, batch size, rework, flaky tests and escaped defects.
- Measure cloud/provider spend, AI token/inference cost, storage, bandwidth and cost per critical business workflow.
- Set budgets and alerts only after cost ownership and provider choices are approved.
- Review accessibility, performance, sustainability and operational burden alongside feature throughput.

## 5. Testing and regression engineering

Use a risk-based layered test strategy:

| Layer | Purpose | Examples |
|---|---|---|
| Static checks | Catch defects without execution | Format, lint, type/compile, SAST, secret and dependency scans |
| Unit | Fast deterministic logic checks | Domain rules, validators, calculations, policy predicates |
| Component | Verify isolated modules | UI components, adapters, repositories |
| Contract | Prevent integration drift | API schemas, event schemas, provider contracts |
| Integration | Verify real component interaction | Auth, persistence, queues, transaction boundaries |
| End-to-end | Validate complete user journeys | Buyer RFQ to supplier quotation and service delivery |
| Security/negative | Prove prohibited paths are denied | Cross-tenant reads, IDOR, privilege escalation, unauthorised exports |
| Performance/resilience | Validate operational behaviour | Load, stress, soak, timeout, retry, recovery |
| Accessibility/usability | Verify inclusive use | Keyboard, screen reader, contrast, Android accessibility |
| Regression | Prevent known defects returning | Every confirmed defect gets a reproducible test |

Rules:
- Start with the smallest fast test set, then run broader suites according to change impact.
- Use synthetic fixtures and isolated environments; never use production customer data in routine tests.
- Keep tests deterministic, independent and repeatable. Flaky tests are defects to fix, not permanent ignored warnings.
- Test both positive and negative cases; assert business invariants and security boundaries.
- Use mutation testing selectively to assess whether important assertions detect meaningful faults.
- Use property-based and fuzz testing for parsers, validation, state transitions and untrusted inputs where appropriate.
- Maintain a regression corpus for business rules, API contracts, security cases and AI evaluations.
- Coverage is a diagnostic measure, not a substitute for test quality.

## 6. AI integration engineering

AI features must be treated as versioned, testable product components with explicit risk controls.

### 6.1 Architecture
- Use provider-neutral interfaces/adapters so model providers can be evaluated or replaced.
- Separate orchestration, retrieval, tools, policy enforcement, model calls and user interface.
- Keep deterministic business rules and authorisation outside model discretion.
- Apply least-privilege tool permissions, explicit allowlists, bounded execution, timeouts, rate limits and human confirmation for consequential actions.
- Treat retrieved documents, user content and tool outputs as untrusted data; defend against prompt injection and data exfiltration.
- Prevent AI from bypassing tenant boundaries, approval authority, moderation, quotation or payment controls.
- Provide fallback paths when models/providers are unavailable; graceful degradation must preserve core workflows.

### 6.2 Versioning and reproducibility
Version and trace:
- model/provider and model version;
- system/developer prompt and prompt-template version;
- retrieval/index configuration and corpus version;
- tool schemas, permissions and orchestration code;
- evaluation dataset and expected outcomes;
- decoding parameters and safety configuration;
- output schema and post-processing rules.

Record correlation IDs and non-sensitive evaluation metadata. Never log secrets, private customer content or unnecessary personal data.

### 6.3 AI evaluation and regression
Build a curated, versioned evaluation set before enabling an AI feature. Include representative, boundary, adversarial, ambiguous and out-of-scope cases. Evaluate:
- task correctness and groundedness;
- citation/source correctness where retrieval is used;
- completeness and schema validity;
- refusal and safe handling of unsupported requests;
- privacy/tenant leakage and prompt-injection resistance;
- latency, availability and cost;
- consistency across repeated runs where deterministic output is not guaranteed.

Use exact-match assertions for deterministic structured outputs; rubric/human review and calibrated semantic metrics for open-ended outputs. Run the evaluation suite on prompt, model, retrieval, tool or data changes. Block release on material regression against an agreed baseline. Keep human review for high-impact outcomes.

### 6.4 Human authority and audit
AI may assist research, triage, recommendations, drafting, extraction and anomaly detection. It must not autonomously:
- approve suppliers or listings;
- make final legal, tax, customs, sanctions or compliance determinations;
- issue or accept quotations or purchase commitments;
- award RFQs or change commercial terms;
- grant staff/customer access or change tenant ownership;
- initiate payments, deployments or irreversible production actions.

Capture model/version, prompt/evaluation version, tool/action, actor, approval and outcome metadata as appropriate, without copying sensitive payloads into logs. Users must be able to correct or contest consequential AI-assisted outputs.

## 7. Machine-learning algorithm selection

Choose algorithms from the problem, target variable, data volume/quality, error costs, interpretability and operational constraints—not novelty.

| Problem | Baseline to test first | Candidates after baseline | Important cautions |
|---|---|---|---|
| Group similar text/work items | Rules + embeddings with human review | HDBSCAN, hierarchical clustering, K-means on validated embeddings | K-means requires chosen K and works best with suitable numeric feature geometry; clusters need human interpretation |
| Structured binary/multiclass prediction | Logistic regression / simple decision tree | Random forest, gradient-boosted trees | Label quality, class imbalance, calibration, explainability and disparate impact |
| Numeric forecasting | Naive/seasonal baseline, linear regression | Regularised regression, tree ensembles, time-series models | Temporal leakage, uncertainty intervals, changing markets |
| Anomaly detection | Thresholds and robust statistical baselines | Isolation Forest, robust covariance, density methods | Anomaly is not proof of fraud or misconduct |
| Search/retrieval | Keyword/BM25 baseline | Dense embeddings, hybrid retrieval, reranking | Retrieval quality, freshness, access filtering and source traceability |
| Recommendation/ranking | Explicit filters and transparent rules | Learning-to-rank after sufficient feedback data | Do not introduce opaque ranking before policy and fairness review |

**K-means is a candidate, not a default.** It may help cluster embeddings or numerical operational patterns when distance geometry is meaningful and a defensible K can be selected. For irregular-density or noisy clusters, evaluate HDBSCAN or hierarchical methods. For high-dimensional semantic text, compare embedding-based clustering against a keyword/rule baseline and inspect cluster coherence. Do not use clustering to make eligibility, verification, legal or commercial decisions.

For supervised learning, require representative labelled data, a held-out test set, leakage-safe splits, a simple baseline, calibration and threshold analysis. Prefer time-based splits for temporal data. Evaluate precision, recall, F1, ROC/PR curves as appropriate, calibration, subgroup performance and the cost of false positives/negatives. Keep an explicit human-review path where errors have material consequences.

## 8. MLOps lifecycle

1. **Use-case registration:** define user problem, decision impact, owner, intended benefit, prohibited use and non-ML alternative.
2. **Data governance:** document source, consent/lawful basis review, classification, quality, provenance, minimisation, retention and access.
3. **Dataset engineering:** version datasets/features; detect leakage, duplicates, imbalance, drift and label quality issues.
4. **Experiment tracking:** record code commit, dataset version, feature pipeline, parameters, environment, metrics and model artifact.
5. **Model validation:** compare with simple baseline; test robustness, explainability, fairness, privacy and security.
6. **Approval and release:** human sign-off, model card, risk classification, rollback target and monitoring plan.
7. **Deployment:** controlled, reversible rollout; shadow/canary evaluation where appropriate; no automatic promotion solely on model score.
8. **Monitoring:** input/data drift, prediction quality, calibration, latency, failures, cost, abuse and subgroup outcomes.
9. **Retraining:** trigger only under approved criteria with fresh validation; no unreviewed self-training or silent model replacement.
10. **Retirement:** versioned deprecation, artifact retention and documented fallback.

Maintain a model registry or equivalent inventory only after an appropriate tool is selected. Each production model must have an accountable owner, model card, dataset lineage, evaluation report, approved operating threshold, monitoring and rollback plan.

## 9. Expert-system control pattern

For workflows needing an expert system, use a hybrid design:

- **Rule engine:** explicit, version-controlled policy predicates for eligibility, permissions, required evidence, state transitions and hard constraints.
- **Knowledge base:** approved product policies, decision records, operational procedures and qualified reference material, each with source, scope, version and review date.
- **Inference layer:** deterministic rule evaluation first; AI/ML may suggest classification, retrieval or likely next steps but cannot override hard rules.
- **Explanation layer:** return the rule/result, evidence source, uncertainty, missing information and next permitted action.
- **Human decision layer:** authorised person accepts, rejects or escalates consequential recommendations.
- **Audit layer:** preserve actor, rule/model version, evidence references, approval and outcome.

This hybrid expert system is preferable to an unconstrained autonomous agent. It provides repeatable outcomes, explainability, testability and clear accountability.

## 10. Security, privacy and governance for AI/ML

- Complete threat modelling and privacy/data-protection review before sensitive data is sent to an external model provider.
- Enforce tenant and object access before retrieval; never rely on the model to enforce permissions.
- Minimise or redact prompts and telemetry; define retention and deletion with qualified review.
- Protect model endpoints and artifacts against abuse, extraction, poisoning and unauthorised modification.
- Validate tool arguments and outputs; use schemas, allowlists and independent server-side checks.
- Test prompt injection, retrieval poisoning, sensitive-data leakage, insecure output handling and excessive agency.
- Document limitations, confidence/uncertainty and when a human must intervene.
- No AI/ML model may be used to infer protected/sensitive attributes or make consequential decisions without a separately approved legal, ethical and product review.

## 11. Engineering metrics and review cadence

Track a balanced scorecard:
- Delivery: lead time, cycle time, throughput, batch size, WIP, PR review time and rework.
- Quality: escaped defects, regression recurrence, flaky-test rate, change failure rate.
- Reliability: availability, latency, error rate, recovery time and restore-test success.
- Security: vulnerability age, secret incidents, access-control regression results and remediation time.
- AI/ML: evaluation pass rate, groundedness, task success, false-positive/negative cost, drift, latency and inference cost.
- Business: completion of validated user outcomes, operational workload and cost per workflow.

Review trends, not isolated numbers. Do not set arbitrary numeric targets before a baseline exists. At each retrospective, select a small number of measurable improvements.

## 12. Phased implementation and current boundary

| Phase | Work | Gate |
|---|---|---|
| A — Now, Week 1 | Adopt batch workflow, engineering standards, decision traceability, current repository CI and AI/ML governance design | Documentation PR passes exact-head CI and is merged |
| B — Month 1 | Approve architecture, data classification, threat model, test strategy, provider evaluation and automation backlog | G1 evidence and product-owner approval |
| C — Application foundation | Implement real Android/browser/backend build-test jobs, code quality, contract tests and security scans as scaffolds exist | Component CI passes on PRs |
| D — AI foundation | Select justified use cases, provider abstraction, evaluation corpus, prompt/model versioning and deterministic policy layer | Security/privacy review and evaluation baseline |
| E — MLOps | Dataset/model lineage, experiment tracking, registry, monitoring and controlled rollout | Model-specific approval and operational ownership |
| F — Release operations | Artifact provenance, SBOM, staging, SLOs, incident/restore drills and approval-gated deployment | Separate release-readiness approval |

**Current truth:** the repository has a working repository-bootstrap CI workflow and a documented Week 1 batch process. This playbook adds the AI/ML and broader DevOps operating model. It does not claim application CI, AI features, ML models, MLOps infrastructure, staging or production deployment have been implemented. Backend, browser and hosting choices remain open. No paid provisioning, production data use or deployment is authorised.
