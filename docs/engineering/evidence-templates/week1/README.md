# Week 1 evidence input templates

These eight CSV files are the canonical, version-controlled **header-only templates** for the Week 1 evidence runner. They define column names and order only; they contain no operational evidence, personal data, supplier data, commercial records, legal advice, or approvals.

## Operating rules

- Copy a template into the local `artifacts/week1-evidence/input/` workspace when initializing a new workspace.
- Never copy a blank template over an existing populated input file.
- The runner's preservation behaviour is intentional: existing inputs must remain untouched during initialization and reruns.
- Record actual evidence only when it exists and can be traced to its source.
- Use ISO 8601 dates (`YYYY-MM-DD`) where a date is required. Preserve source dates and distinguish estimates from quotations.
- Use the runner's existing status and gate rules. A blank field, `Unknown`, or missing evidence is not a pass.
- Do not put secrets, credentials, unrestricted personal data, or unnecessary sensitive commercial information in these CSVs.
- Keep local execution logs, temporary backups, and mutable generated reports out of this template directory.
- Changes to a schema require a reviewed pull request, runner compatibility checks, and an explicit migration plan. Do not silently rename or reorder columns in existing evidence.

## Canonical schemas

The following column names and order are authoritative for new templates.

| Template | Columns | Purpose |
|---|---:|---|
| `owners.csv` | 11 | Role, accountability, authority, appointment/availability and confirmation evidence |
| `evidence-register.csv` | 13 | Evidence requirement, source, reviewer, owner, status and decision traceability |
| `prioritized-backlog.csv` | 9 | Prioritised work, journey, dependencies, acceptance and evidence reference |
| `risk-register.csv` | 11 | Risk description, likelihood, impact, severity, owner, mitigation and evidence |
| `provider-assessments.csv` | 18 | Provider candidates, mandatory due-diligence gates, TCO and review outcome |
| `market-research.csv` | 16 | Consent-aware buyer/supplier research observations and source confidence |
| `budget-lines.csv` | 20 | Scenario-based costs, quantity, rate, tax/FX assumptions, source and cash timing |
| `legal-reviews.csv` | 15 | Jurisdiction, question, qualified adviser, written advice, applicability and open issues |

### Field guidance

**owners.csv**

- `Role`, `Journey`, `Name`: identify the accountable role and named person; do not invent appointments.
- `Accountability`, `Authority`: describe responsibility and explicit authority limits.
- `Availability`, `Status`: distinguish capacity confirmation from appointment status.
- `EvidenceRef`, `DueDate`, `Notes`: record supporting evidence, due date and context.
- `ConflictCheck`: record the conflict-check outcome using the runner's accepted values: `Completed - no conflict` or `Completed - conflict disclosed and managed`. An uncompleted check remains a gap.

**evidence-register.csv**

- `Id`: stable evidence-record identifier.
- `Stream`, `Description`, `Required`: classify the evidence and state what would satisfy it.
- `Source`, `SourceDate`, `Confidence`: identify provenance and confidence.
- `Reviewer`, `Owner`, `Status`: identify accountability and review state.
- `Decision`, `DueDate`, `Notes`: link decisions and record follow-up context.

**prioritized-backlog.csv**

- `Id`, `Priority`, `Journey`, `Work`: identify and prioritise the work.
- `DependsOn`: semicolon-separated prerequisite IDs where multiple dependencies exist.
- `OwnerRole`, `Acceptance`, `Status`, `EvidenceRef`: define responsibility, completion criteria and evidence.

**risk-register.csv**

- `Id`, `Category`, `Description`: identify the risk.
- `Likelihood`, `Impact`, `Severity`: record assessed exposure; do not infer closure from mitigation text.
- `Owner`, `Mitigation`, `Dependency`, `Status`, `EvidenceRef`: record accountability, treatment and traceability.

**provider-assessments.csv**

- `Category`, `Candidate`, `Source`, `SourceDate`, `Region`: identify the provider option and evidence provenance.
- `Security`, `Privacy`, `LegalContract`, `DataOwnership`, `Resilience`, `BackupRecovery`, `PortabilityExit`, `Support`: mandatory due-diligence gates. Unknown is not pass.
- `TCO`, `Reviewer`, `Confidence`, `Decision`, `Notes`: record cost, independent review, confidence and disposition.

**market-research.csv**

- `ResearchId`, `Segment`, `Country`, `Category`, `ParticipantType`: identify the research observation.
- `Method`, `Date`, `ConsentRecorded`: record research method, date and consent status.
- `NeedObserved`, `CurrentAlternative`, `PurchaseFrequency`, `IndicativeVolume`: capture reported needs and indicative behaviour without presenting assumptions as facts.
- `SourceRef`, `Confidence`, `Researcher`, `Notes`: preserve provenance and limitations.

**budget-lines.csv**

- `LineId`, `Scenario`, `Deliverable`, `Month`, `CostType`, `RoleOrProvider`: identify the cost item and scenario.
- `Quantity`, `Unit`, `Rate`, `Currency`, `TaxFees`, `Contingency`, `FXAssumption`: record calculation inputs and assumptions.
- `CashTiming`, `SourceType`, `SourceRef`, `SourceDate`, `Confidence`, `Owner`, `Notes`: record cash timing, quote/estimate provenance and accountability.

**legal-reviews.csv**

- `ReviewId`, `Jurisdiction`, `Topic`, `Question`: identify the legal question and applicable jurisdiction.
- `QualifiedAdviser`, `Qualification`, `EngagementScope`: identify the appropriately qualified adviser and scope.
- `WrittenAdviceRef`, `AdviceDate`, `Applicability`, `OpenIssue`, `RiskRating`, `Owner`, `Status`, `Notes`: preserve the written advice reference, limits, unresolved issues and follow-up.

## Known runner compatibility item

The current runner's empty-workspace fallback header for `owners.csv` places `ConflictCheck` before `EvidenceRef`, while its populated owner records and the preserved local input place `ConflictCheck` last. The field set is the same, and the runner reads fields by name, but the ordering is inconsistent.

This canonical template follows the populated record order and preserved local input. The runner's fallback header must be aligned to this canonical order in a later, separately reviewed runner-refactoring batch. Existing owner evidence must not be rewritten to resolve this discrepancy.

## Scope and evidence status

These templates do not appoint owners, validate suppliers or providers, establish legal compliance, approve spending, or satisfy product acceptance. The synthetic governance harness remains separate from application acceptance testing. Week 1 remains open and G1 remains not passed until the required evidence and explicit product-owner decision are recorded.
