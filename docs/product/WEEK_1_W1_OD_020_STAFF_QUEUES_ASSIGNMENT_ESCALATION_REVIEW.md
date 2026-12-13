# W1-OD-020 — Staff queues, assignment and escalation coverage

**Decision:** D-068 — approved by the product owner on 14 December 2026.  
**Status:** Product/operating policy approved; operational evidence remains outstanding.  
**Related decisions:** D-049 role responsibilities; D-056 staff role lifecycle; D-057 sensitive-content access; D-058 audit event catalogue; D-065 managed-service capacity.

## Approved policy

1. Use a hybrid operational model: shared intake where appropriate, routed into separate controlled specialist queues for supplier onboarding/review, listing moderation, customer/trade support, Business Hub service delivery, and security/privacy escalation.
2. Assign/reassign cases only to staff with the applicable approved role and case scope. Record actor, reason, time, queue, responsible owner and resulting access changes.
3. Define case priorities, escalation criteria and queue ownership before operational use.
4. Make unassigned and high-risk cases visible to designated queue owners for triage.
5. Do not publish or promise response-time SLAs until staffing, operating hours, holiday coverage and escalation capacity are validated.
6. Queue routing does not itself grant access to case content or confer authority. Preserve D-056 separation of duties and D-057 case-linked, purpose-limited, least-privilege content access.

## Alternatives considered

- One shared operations queue: not selected as the operating model because specialist responsibilities and sensitive access need clearer separation.
- Fully isolated queues with no shared intake: not selected as the default because it can fragment customer intake and hide cross-functional routing needs.
- Hybrid shared intake with controlled specialist queues: adopted to balance accessible intake, specialist ownership and separation of duties.

## Rationale

The model creates clear ownership and escalation paths while preserving the distinction between routing a case and authorising access to its contents. It supports measurable operations without making unsupported service-level promises.

## Evidence and prerequisites before operational use

- Case taxonomy, intake categories and routing rules.
- Staffing/capacity assessment, rota and holiday coverage.
- Queue owners and authorised role/assignment mapping.
- Priority definitions, escalation map and security/privacy incident path.
- Audit mapping for creation, assignment, reassignment, escalation, access changes and closure.
- Relevant employment, privacy and legal review.
- Dry-run exercises covering unassigned, high-risk, misrouted, reassigned and out-of-hours cases.

## Explicit boundaries

D-068 appoints no staff, establishes no staffing levels, operating hours, response deadlines or SLA, selects no queue/case-management provider and makes no legal determination. It authorises no implementation, paid provisioning or production deployment.

## Engineering implications (not implementation approval)

Future workflow design should separate case routing, assignment authority and record-content authorisation. Queue membership must not become a substitute for object-level checks. Assignment and escalation transitions should be versioned and auditable. Tests should cover cross-functional routing, unauthorised assignment, reassignment revocation, unassigned/high-risk visibility, after-hours escalation and tenant/party isolation.
