# W1-OD-023 — Incident, privacy complaint and dispute escalation

**Decision:** D-071 — approved by the product owner on 14 December 2026.  
**Status:** Product and operating policy approved; operating model, specialist review and implementation evidence remain outstanding.  
**Related decisions:** D-050 tenant/object ownership; D-056 staff role lifecycle; D-057 sensitive-content access; D-058 audit events; D-068 operational queues; D-070 data classification and lifecycle.

## Approved policy

1. Adopt central incident and complaint intake with distinct specialist handling and escalation paths.
2. Maintain separate case categories for security incidents, privacy complaints/personal-data concerns, buyer/supplier disputes, onboarding/listing moderation appeals, service-delivery complaints and platform availability/operational incidents.
3. Provide a consistent reporting route, case reference and initial triage; route cases only to authorised specialist functions.
4. Define severity using impact, urgency, affected organisations, data sensitivity, ongoing exposure and business disruption.
5. Every case must have an accountable owner, status, next action and escalation path. High-severity and unassigned cases must be visible to designated operational leadership.
6. Preserve relevant evidence and attributable audit history, including original versions, under restricted access and safeguards against ordinary alteration or deletion.
7. Security investigation does not itself grant unrestricted access to personal or commercial records; apply D-056, D-057 and D-058.
8. Preserve disputing parties' submissions and supporting evidence separately. Operational staff must not silently alter commercial records or determine legal liability.
9. Escalate to product leadership, security/privacy specialists and qualified legal advisers as appropriate.
10. Do not promise public response/resolution times or regulatory notification periods until qualified legal advice and operational capacity are established.

## Rationale

Security incidents, privacy complaints, commercial disputes and service complaints have different evidence, access, expertise and escalation needs. Central intake supports consistent reporting and ownership; specialist routing preserves appropriate authority and confidentiality.

## Evidence and prerequisites

- Incident and complaint taxonomy, with case boundaries and cross-category handling.
- Severity classification and escalation matrix, including urgent and unassigned case visibility.
- Accountable operational roles, staffing/capacity and coverage arrangements.
- Evidence-preservation, access, integrity and audit procedures.
- Security, privacy and qualified legal review, including applicable notification obligations and deadlines.
- Synthetic exercises covering urgent incidents, privacy complaints, disputes, evidence preservation, revoked access and cross-tenant exposure.
- Audit-event mapping and case closure/reopening criteria.

## Explicit boundaries

D-071 appoints no staff, establishes no operating hours, response SLA, statutory deadline, legal duty or regulatory compliance determination. It selects no incident tooling/provider and authorises no implementation, paid provisioning or production deployment.

## Engineering implications (not implementation approval)

Future implementation should provide a shared intake/reference layer with specialist queues and case-specific access policies. Case routing must not automatically confer access to all linked content. Preserve evidence references and immutable/attributable history consistent with D-058 and D-070. Model severity, ownership, escalation, acknowledgement, investigation, resolution and closure explicitly. Tests should cover misrouting, unauthorised case access, conflicting assignments, urgent escalation, evidence integrity, privacy boundaries and tenant isolation.
