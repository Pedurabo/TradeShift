# W1-OD-008 — Staff role lifecycle and separation of duties

**Status:** Approved by the product owner as D-056 on 14 December 2026.  
**Prepared:** 14 December 2026  
**Decision owner:** Product owner  
**Consulted roles:** Operations lead; security adviser; privacy adviser; HR/employment adviser where applicable; onboarding lead; moderation lead; support lead; auditor/control adviser.  
**Related decisions:** D-046 (staff role boundaries), D-048 (decision accountability), D-049 (organisation roles and responsibility matrix), D-050 (organisation ownership and tenant isolation), D-053 (supplier onboarding evidence framework), D-054 (supplier review outcomes), D-055 (listing moderation policy).

## 1. Decision question

How are staff roles requested, approved, assigned, reviewed, changed, suspended and revoked; how are conflicts handled; and what separation of duties must apply to privileged staff activity?

This paper proposes a minimum product-policy lifecycle for staff access. It does not appoint individuals, establish employment relationships, delegate legal authority, define technical IAM configuration or grant any real person access.

## 2. Recommended default

Adopt **named, individually attributable, purpose-limited staff access with explicit approval and assignment scope**. No shared staff accounts and no standing access merely because someone is employed, is a platform administrator, or has access to the application infrastructure.

Every staff grant must have:
- a named individual identity, authenticated through the separately selected identity system;
- a documented business purpose and accountable requesting owner;
- a specific staff role and permitted responsibility, not a generic “staff” entitlement;
- scope limited to the assigned function, case, queue, category or operational responsibility;
- an approver who is authorised to grant that role and is not approving their own access;
- start date, review/expiry point and revocation conditions;
- completion of required training, confidentiality and conflict declarations where applicable;
- an auditable record of request, approval, grant, changes, reviews and removal.

Access is denied until the grant is approved and effective. A staff member's customer organisation membership, supplier/buyer account, platform-admin technical access or knowledge of an object identifier must not create staff access. Staff access must remain distinct from customer and supplier contexts under D-049 and D-050.

## 3. Role boundaries and separation of duties

Apply the approved D-049/D-046 role distinctions:
- **Onboarding reviewer:** assesses supplier applications and evidence within assigned categories and review scope; cannot approve public product listings solely by virtue of supplier-review authority.
- **Moderator:** makes listing publication, unpublication and restoration decisions within assigned scope under D-055; cannot alter supplier evidence or approve supplier status solely by virtue of moderation authority.
- **Customer-success / trade-support staff:** handles assigned support or trade cases and communicates within the approved case scope; does not make supplier-review, listing-publication, buyer award or supplier commercial decisions unless separately and explicitly authorised under a distinct role.
- **Platform administrator:** performs technical/platform operations; does not gain routine access to private business content or authority over commercial, supplier-review or moderation outcomes through the admin role.
- **Auditor:** read-only access to specifically authorised audit evidence; cannot create, amend, approve or delete the business decisions being audited.

A person may hold more than one staff role only where there is a documented operational need, explicit approval for each role, scope separation and conflict assessment. Do not combine roles where the combination would allow a person to initiate and independently approve the same high-impact decision, review their own work, or conceal an action from independent oversight.

Require independent second-person approval for role grants that confer high-impact privileges and for specifically defined high-impact business actions. The operational policy must identify these actions and approval thresholds before implementation; this paper does not invent monetary or risk thresholds. The requester must never approve their own grant or the action they initiated where dual control is required.

## 4. Request, approval and activation lifecycle

Use the following lifecycle:
1. **Requested:** a manager or accountable operational owner states the business need, named individual, requested role, scope, duration/review date and relevant case/queue/category.
2. **Validated:** the role owner checks that the role exists, the request is necessary, training/confidentiality prerequisites are met and the scope is no broader than required.
3. **Conflict checked:** the individual declares relevant personal, financial, supplier, buyer, family, organisational or other conflicts; the approver assesses recusal, reassignment or restrictions.
4. **Approved or rejected:** an authorised approver records the decision and rationale. High-impact grants receive independent second-person approval under the role matrix.
5. **Activated:** access becomes effective only after approval, identity verification and required conditions are satisfied. The grant is time-bounded or subject to a recorded review date.
6. **Changed:** any change in role, scope, assignment, employment/contract status or conflict triggers reassessment; do not silently broaden an existing grant.
7. **Suspended:** access may be promptly suspended where compromise, misuse, conflict, investigation, leave or an urgent risk requires it; preserve an auditable reason and review path.
8. **Revoked / expired:** remove access when the assignment ends, role changes, contract/employment ends, approval expires, business need ceases, or the grant is withdrawn. Expired grants do not silently renew.
9. **Reviewed and closed:** confirm removal across relevant application roles, groups, tokens, sessions and connected operational tools; retain the access decision/audit record under an approved retention schedule.

## 5. Periodic review and expiry

- Every grant has a review date and an accountable role owner.
- Use risk-based review frequency: privileged platform operations, access to sensitive evidence and broad cross-tenant capabilities require more frequent review than narrow, low-risk assigned duties.
- The organisation must approve actual review intervals and expiry periods based on risk, staffing capacity, applicable law and operational evidence before go-live; this paper does not set an arbitrary universal interval.
- Review must confirm continuing business need, current assignment, scope, training, conflicts, manager/role-owner accountability and recent activity anomalies.
- Unconfirmed or overdue access is suspended or removed under the approved operational procedure; do not treat silence as recertification.
- Material role or scope changes require a new approval, not merely a periodic review.
- Temporary grants expire automatically at the recorded end point unless a new authorised decision is made.

## 6. Conflicts of interest and recusal

Require staff to disclose relevant actual, potential or perceived conflicts before assignment and when circumstances change. Examples include personal or financial interest in a supplier/buyer, close relationship with a party, outside employment, gifts or inducements, involvement in the underlying commercial decision, and reviewing one's own prior work.

The role owner records the conflict assessment and chooses proportionate controls:
- recusal and reassignment to an unconflicted reviewer;
- restricted access to the affected supplier, buyer, listing, case or decision;
- independent second-person review;
- removal of the conflicting role or assignment;
- escalation to an accountable senior owner where no independent reviewer is available.

A conflicted staff member must not decide their own recusal exception. Do not expose conflict declarations more widely than necessary; keep them in restricted HR/operational records with an appropriate access and retention policy. A conflict declaration is not, by itself, proof of misconduct.

## 7. Suspension, revocation and urgent removal

- Employment/contract termination, assignment end, role change, loss of required qualification/training, expired approval, or withdrawn business need triggers removal or reassessment without avoidable delay.
- Suspected account compromise, unauthorised access, misuse, serious conflict or security incident triggers prompt suspension pending investigation.
- Revocation must cover all relevant access paths, not only the visible application role: sessions, tokens, groups, service tools and delegated permissions where applicable.
- Record who requested, approved and executed suspension/revocation, effective time, affected roles/scope, reason category and confirmation evidence.
- Preserve necessary audit records and case evidence; do not delete records to simulate revocation.
- Reinstatement requires a new documented approval and fresh conflict/scope review; do not automatically restore after an investigation or leave ends.

## 8. Emergency / break-glass access

Do not enable emergency or break-glass staff access under this decision. If a future operational need is evidenced, it requires a separate product-owner decision and security/privacy review specifying eligible roles, triggering conditions, approver, maximum duration, scope, session monitoring, notification, immutable audit, independent post-event review and revocation. Emergency access must not become a routine bypass or permit unlogged customer-content access.

## 9. Audit and accountability

Maintain a protected record for every request, approval, rejection, activation, scope change, periodic review, conflict decision, suspension, expiry and revocation. Record actor, subject, role, scope, purpose, approver, timestamps, outcome and reason category. Restrict audit-record access and protect records from alteration by the person whose activity is being audited.

Periodic control review should identify stale grants, orphaned accounts, shared credentials, conflicting role combinations, overdue reviews, repeated exceptions, privileged actions outside scope and incomplete revocation. Define escalation and remediation ownership. Detailed event names, log retention, monitoring and alert thresholds belong in W1-OD-010 and the later technical/security design.

## 10. Evidence required before operational use

Before implementation or staff access is enabled, obtain:
1. A complete staff role-to-permission and role-combination matrix aligned with D-046/D-049 and the separate sensitive-content rules in W1-OD-009.
2. An accountable role-owner and approver matrix, including independent approval for privileged grants and high-impact actions; no self-approval.
3. An approved assignment lifecycle and joiner/mover/leaver procedure covering employees, contractors, temporary staff and third-party support.
4. Risk-based review intervals, temporary-grant expiry, overdue-review handling and evidence of operational capacity.
5. Conflict declaration, restricted handling, recusal, reassignment, escalation and independent review procedures.
6. Immediate suspension/revocation procedures and evidence across application, identity, sessions, tokens, groups and connected tools.
7. Training, confidentiality, acceptable-use and incident-reporting prerequisites reviewed by qualified HR/employment, privacy and security advisers as applicable.
8. Audit event catalogue and protected review procedure aligned with W1-OD-010.
9. Synthetic acceptance tests for self-approval denial, wrong scope, stale assignment, expired grant, role change, conflict recusal, dual-control enforcement, emergency-access denial, prompt revocation, session/token invalidation, cross-tenant denial and audit completeness.
10. Product-owner approval of final operating procedures and readiness evidence.

## 11. Alternatives considered

| Option | Assessment |
|---|---|
| Broad standing staff roles | Not recommended; creates persistent excess privilege and weak accountability. |
| Role bundles with periodic review | Better than broad access, but may still grant more access than a specific assignment requires. |
| Named, assignment-scoped, time-bounded grants with periodic recertification | Recommended; aligns access to a stated operational need and supports removal and audit. |
| Just-in-time access for every task | Potential future control for sensitive/high-risk work; depends on mature identity, case and approval operations and is not assumed as a launch dependency. |

## 12. Explicit exclusions

This paper does not:
- appoint staff, approve a headcount, establish employment/contract status or delegate statutory/legal authority;
- grant any person or account access;
- approve a technical identity provider, IAM architecture, database schema or implementation;
- define sensitive-content access permissions (W1-OD-009), full audit event catalogue (W1-OD-010), or detailed security monitoring;
- enable emergency/break-glass access;
- approve commercial award, payment, supplier, listing or moderation decisions;
- authorise paid provisioning, external commitments or production deployment.

**Approved disposition — D-056 (14 December 2026):** The product owner approves the recommended named, individually attributable, purpose-limited, assignment-scoped and time-bounded staff access model; explicit non-self approval; role separation; independent second-person approval for high-impact privileges and defined high-impact actions; conflict declarations and recusal; risk-based recertification; prompt suspension/revocation and verified removal across access paths; fresh approval before reinstatement; and no emergency/break-glass access without a separate decision. D-046, D-048, D-049 and D-050 remain in force. This approval grants no individual access and does not appoint staff, establish employment or legal authority, select technical IAM, or authorise implementation, paid provisioning or production deployment. Role/permission and approver matrices, HR/employment and privacy/security review, operating procedures, audit design, revocation evidence and synthetic acceptance tests remain prerequisites before operational use. Week 1 and Month 1 remain in progress; G1 has not passed.
