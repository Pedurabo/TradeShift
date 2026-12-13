# W1-OD-021 — Notifications and retry behaviour

**Decision:** D-069 — approved by the product owner on 14 December 2026.  
**Status:** Product policy approved; implementation evidence and prerequisites remain outstanding.  
**Related decisions:** D-050 tenant/object access; D-056 staff role lifecycle; D-057 sensitive-content access; D-058 audit events; D-059 invitation-only RFQs; D-060 RFQ lifecycle; D-061 quotation integrity; D-068 operational queues.

## Approved policy

1. Use authenticated in-app notifications with complementary minimal email notifications.
2. Maintain a versioned event-to-recipient matrix defining eligible recipients and event scope.
3. Revalidate organisation membership, role, object-level access, active organisation context and notification eligibility at send time. Membership, role or access changes must prevent future unauthorised disclosure.
4. Generic email/push content must not contain private quotations, supplier evidence, messages, RFQs, support-case content or other sensitive business details. Direct recipients to authenticated views.
5. Authenticated in-app views are the authoritative location for sensitive notification details.
6. Defer push notifications pending notification-preference, device-security and privacy review.
7. Use unique event identifiers, idempotent processing and deduplication so retries cannot create duplicate business actions or contradictory notices.
8. Record delivery attempts, outcomes and failures. Delivery is not proof that a recipient read, accepted or acted on a notice.
9. Define bounded retry, terminal-failure handling and operational reconciliation before implementation.

## Alternatives considered

- Email-only: not selected as the default because sensitive details should be accessed in an authenticated context and users need an in-product notification history.
- In-app plus minimal email: adopted.
- In-app, email and push: push deferred pending preference, device-security and privacy review.

## Rationale

Notifications can leak cross-tenant information and retry defects can create duplicate actions or contradictory communications. Send-time authorisation checks, minimal external content and idempotent processing reduce these risks while keeping the authenticated application authoritative.

## Evidence and prerequisites before implementation

- Event-to-recipient matrix across all six journeys and staff operations.
- Threat and privacy review of channels, payloads, links and recipient resolution.
- Tests for membership changes, role changes, revoked access, organisation-context mismatch and object-level permission changes.
- Tests for duplicate events, concurrent delivery, transient failure, exhausted retries, terminal failure and reconciliation.
- Notification preferences, unsubscribe/mandatory-notice distinctions and device-security review where applicable.
- Audit mapping for event creation, recipient resolution, attempts, outcomes, retries and administrative reconciliation.

## Explicit boundaries

D-069 selects no email, push, queue or messaging provider; no delivery-time guarantee or retention period; and no lawful basis or legal compliance determination. It authorises no implementation, paid provisioning or production deployment.

## Engineering implications (not implementation approval)

Future implementation should separate business-event creation from notification delivery. Persist a stable event identity and idempotency key; resolve recipients and recheck authorisation at dispatch; use bounded retry with explicit terminal states and reconciliation; keep channel payloads minimal; and make duplicate delivery harmless. Tests must cover tenant isolation, revocation between event creation and dispatch, idempotent retries, ordering/contradictory notices, provider failures and delivery-status semantics.
