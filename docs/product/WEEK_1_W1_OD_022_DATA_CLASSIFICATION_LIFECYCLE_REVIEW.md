# W1-OD-022 — Data classification, collection and lifecycle

**Decision:** D-070 — approved by the product owner on 14 December 2026.  
**Status:** Product policy approved; data inventory, specialist review and implementation evidence remain outstanding.  
**Related decisions:** D-050 tenant/object ownership; D-057 sensitive-content access; D-058 audit events; D-063 recording/replay safeguards; D-069 notification content and recipient controls.

## Approved policy

1. Adopt a classification-first data lifecycle framework with workflow-specific retention schedules.
2. Maintain an inventory of information collected, generated, received, stored and shared across product divisions.
3. Establish five initial classes: public; organisation-confidential; commercially sensitive; personal data; and restricted evidence data.
4. Collect and process only the minimum information necessary for a declared, approved workflow.
5. For each data category, record purpose, accountable owner, permitted roles, organisation/participant scope, processing and transfer constraints, retention trigger, archival/deletion rule, backup treatment and any authorised legal-hold exception.
6. Apply least-privilege access and preserve tenant and participant boundaries.
7. Define retention periods only after qualified legal/privacy review. Classification alone does not establish a retention period.
8. Document deletion, archival, backup expiry/restoration and legal-hold handling as related but distinct lifecycle controls.
9. Require explicit privacy, legal and security assessment and approval before cross-border processing or transfer is enabled.
10. Reassess classification and lifecycle requirements when purpose, data type, jurisdiction, provider or applicable requirements change.

## Alternatives considered

- One broad retention policy: rejected because the platform processes materially different information with different purposes, access needs and risks.
- Workflow-specific schedules without a common classification framework: not selected as the foundation because shared handling rules and consistent inventory are also needed.
- Classification-first framework with workflow-specific schedules: adopted.

## Evidence and prerequisites

- Data inventory covering collection, generation, receipt, storage, access, sharing and deletion.
- Data-flow map, including processors, recipients, storage locations and cross-border paths.
- Privacy impact review and qualified legal advice on purposes, lawful basis, retention, rights and transfers.
- Security architecture mapping classification to access, encryption, logging, export and operational controls.
- Provider due diligence before any storage or processing provider is selected.
- Backup, restoration, archival, deletion and legal-hold lifecycle analysis.
- Tests for least privilege, tenant/participant isolation, retention triggers, deletion propagation, backup restoration and legal-hold exceptions.

## Explicit boundaries

D-070 establishes no lawful basis, statutory retention period, legal compliance determination, data residency, cross-border transfer approval or provider choice. It authorises no implementation, paid provisioning or production deployment.

## Engineering implications (not implementation approval)

Future design should make classification and purpose metadata explicit and enforceable across collection, APIs, storage, search, exports, notifications, logs, backups and deletion workflows. Data class must not be used as a substitute for object-level authorisation. Retention schedules should be versioned by workflow and jurisdiction after specialist approval. Tests should cover cross-tenant access, data minimisation, unauthorised transfer, deletion/backup interactions, legal holds and reclassification.
