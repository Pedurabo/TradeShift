# W1-OD-010 — Audit event catalogue and evidence governance review

**Status:** Approved as D-058 by the product owner on 14 December 2026.  
**Prepared:** 14 December 2026.  
**Related decisions:** D-037–D-057, especially D-043, D-046, D-049, D-050, D-056 and D-057.  
**Affected journeys:** J-01–J-06; cross-cutting security, support, commercial accountability and gate evidence.

## 1. Decision question

Which consequential events must Tradeshift record, protect, make reviewable and retain; what minimum context makes those records useful; who may inspect them; and how should audit records be distinguished from security telemetry and ordinary application logs?

## 2. Recommended policy

Adopt a **central, append-only business audit event model**, complemented by separately governed security telemetry and operational diagnostics. Audit records are evidence of actions and outcomes, not a substitute for source records, approvals or legal records.

### 2.1 Events that must be auditable

1. **Identity, membership and organisation context:** account lifecycle and authentication outcomes where security-relevant; email/identity verification; organisation creation and changes; invitations, join requests, approvals, removals, role changes, active-context switches affecting protected actions, and failed or denied membership/context checks.
2. **Supplier onboarding and review:** application submission and withdrawal; evidence upload, replacement, access and removal; reviewer assignment/recusal; requests for information; evidence-scope and validity changes; referrals; decisions, reasons/reference codes, appeals, corrections, suspensions, expiry and reinstatement.
3. **Listing moderation and publication:** listing submission and version changes; moderation assignment; evidence reviewed; approve/reject/request-changes/suspend/restore decisions; publication/unpublication; category scope and escalation; appeals and re-review. Preserve the exact version and decision linkage.
4. **RFQ, invitations and quotations:** RFQ creation, edits, submission, withdrawal and closure; invitation creation/revocation/delivery outcome; supplier eligibility/access outcomes; quotation submission, revision, withdrawal, expiry and clarification; comparison exports; buyer decisions, approvals, no-award/split-award outcomes and PO snapshot creation/confirmation. Preserve version identifiers and actor/authority context without duplicating commercial payloads.
5. **Messages, files and sensitive content:** staff and customer access grants/denials to restricted records; staff viewing, download, export, redaction and approved intervention; attachment access and sharing changes; reports/complaints and case access; notifications that disclose restricted content or fail recipient/context checks.
6. **Tradeshift Live and events:** event proposal/approval, audience eligibility, moderator assignment, attendee admission/removal, moderation actions, reports, consent state changes, recording/replay authorisation and access, and incident escalation. Recording remains governed by separate W1-OD-015 policy.
7. **Business Hub services and projects:** service request and quote lifecycle; scope, price/currency/tax presentation changes; acceptance authority; project initiation; scope-change approvals; deliverable submission/review/acceptance/rejection; pause/cancel/closure; dispute and escalation.
8. **Staff privilege and platform operations:** staff role grants/changes/reviews/revocations; case assignment; sensitive-content access requests/approvals; privileged configuration and access-control changes; break-glass attempts (even though not authorised by D-056/D-057); security-control changes; key integration/account changes; backup/restore and incident actions affecting evidence or availability.
9. **Audit governance:** audit-log access/search/export; retention-policy changes; legal hold application/release; integrity verification; monitoring alerts, investigations, findings, exceptions and remediation closure.

### 2.2 Minimum event envelope

Every business audit event should, where applicable, include:

- Unique event identifier and schema version.
- Event type/category and action; outcome (success, denied, failed, reversed or superseded).
- Actor identifier and actor class (customer, supplier, staff, system/service); authenticated identity and delegated role/context relevant to the action.
- Organisation/tenant and participant context, without implying that context itself grants access.
- Target object type and stable identifier; affected version or revision; related case/task/workflow and correlation identifier.
- UTC event timestamp and trusted ingestion/recording timestamp; source component/service.
- Reason or controlled reason code and approval/decision reference where applicable.
- Scope of access/action and sensitivity classification reference, not the sensitive content itself.
- For privileged or sensitive access: requester, independent approver, purpose, grant window, data classes, access mode and expiry/revocation reference.
- For changes: distinguish before/after references or structured changed-field names where necessary; avoid copying full documents, messages, evidence or quotation contents into the audit stream.

Use controlled event names, stable identifiers, schema versioning and documented required/optional fields. Record denied attempts where they provide meaningful security/accountability evidence, while rate-limiting noisy events and avoiding credential or secret capture.

### 2.3 Integrity, access and review

- Audit events must be append-only to ordinary application roles. Corrections must be new attributable events that reference the original; never silently rewrite history.
- Protect integrity through independently controlled write permissions, tamper-evident sequencing or equivalent verification, monitored retention controls and periodic integrity checks. Specific cryptographic/storage design remains for architecture review.
- Separate business audit records, security telemetry and diagnostic logs by purpose, access, content and retention. Do not use diagnostic logs as the authoritative audit trail.
- Limit audit access to authorised auditors and explicitly assigned security/control personnel. Auditor access is read-only; platform administration does not automatically confer audit-content access.
- Record searches, views and exports of audit records themselves. Restrict bulk exports and protect them as sensitive records.
- Assign a named accountable operational owner for routine review, and a separate escalation path for suspected insider activity, cross-tenant access, unexplained privilege changes, audit gaps and integrity alerts.
- Define risk-based review cadence and actionable alert thresholds before operational use. Alerts require triage, case ownership, evidence preservation and documented closure; an alert is not itself a finding of misconduct.

### 2.4 Retention, privacy and legal holds

- Do not invent universal retention periods in this product decision. A qualified Uganda and relevant cross-border privacy/legal review must define purpose-specific retention, lawful basis, notices, data-subject rights, cross-border handling, deletion and legal-hold requirements.
- Collect only metadata necessary to demonstrate accountability. Never log passwords, authentication secrets, private keys, full payment credentials, full document bodies, message bodies, supplier evidence contents or unnecessary personal data.
- Retention and deletion must preserve required legal holds and audit integrity without turning audit into an indefinite shadow archive. Record hold placement/release and authorised retention-policy changes.
- Ensure customers and staff receive appropriate, reviewed notices about relevant logging and monitoring.

## 3. Alternatives considered

- **Event-specific application logs only:** rejected as the sole model because evidence becomes inconsistent across journeys and difficult to correlate.
- **Central business audit event model (recommended):** consistent accountability, cross-journey traceability and reviewable outcomes.
- **Central audit plus separate security telemetry and diagnostics (recommended):** preserves clear purpose and access boundaries while supporting security investigation and operations.
- **Store full content snapshots in every event:** rejected; it duplicates sensitive data and expands breach impact. Reference source records and versions instead.

## 4. Required evidence before operational use

- Cross-journey event catalogue mapped to D-037–D-057, roles, objects, actions, approvals, outcomes and acceptance scenarios.
- Event schema and versioning rules; actor/tenant/context semantics; stable correlation and source-record references.
- Security architecture for append-only writes, integrity verification, access segregation, time synchronisation, export controls, monitoring and incident preservation.
- Qualified Uganda and relevant cross-border privacy/legal review of lawful basis, transparency, retention, deletion, legal holds and cross-border processing.
- Audit access matrix, named operational review ownership, escalation and investigation procedures, review cadence and alert thresholds.
- Synthetic tests for missing/forged actor context, denied cross-tenant access, unlogged privileged actions, audit tampering, duplicate/replayed events, schema evolution, unauthorised audit search/export, sensitive-content leakage, retention expiry and legal holds.
- Restore and incident exercises proving audit evidence remains available and trustworthy after recovery.

## 5. Decision boundaries

This is a product-policy recommendation only. It does not select a database, event bus, logging vendor, SIEM, cloud provider, cryptographic mechanism or retention duration. It does not establish a lawful basis, satisfy statutory compliance, appoint an auditor or operational owner, approve technical implementation, paid provisioning or production deployment.

**Decision — D-058:** The product owner approved the central append-only business audit event model, minimum event envelope, separation of audit/telemetry/diagnostics, read-only auditor access, integrity protections and privacy/legal/retention safeguards on 14 December 2026. The approval remains subject to all prerequisites and boundaries stated above.
