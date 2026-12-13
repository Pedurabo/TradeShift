# W1-OD-019 — Service scope changes, deliverable acceptance and closure

**Decision:** D-067 — approved by the product owner on 14 December 2026.  
**Status:** Product policy approved; operational and legal prerequisites remain open.  
**Related decisions:** D-065 managed-service catalogue and capacity; D-066 service quotation and commercial authority; D-058 audit event model.

## Approved policy

1. Material changes to service scope, price, timing or deliverables require an explicit, versioned change request.
2. Preserve the originally accepted scope and quotation. Record the change request, rationale, impact, revised deliverables/schedule/price where applicable, affected quotation/project versions, and requester/approver identity and authority.
3. Obtain approval from the authorised customer commercial approver and the appropriate Tradeshift authority under a separately defined delegation-of-authority matrix before treating changed work as agreed or commencing it.
4. Version deliverables and link each to the agreed scope. Only an authorised customer reviewer may accept a deliverable or request changes. Preserve attributable submission, review, acceptance, rework and dispute history.
5. Do not adopt deemed acceptance by silence, elapsed time or inactivity unless qualified legal review and a further explicit product-owner decision approve the wording and operation.
6. Closure records delivered, accepted, outstanding, disputed and cancelled items and each party's recorded status. Closure alone does not prove payment, waive unresolved rights or establish legal discharge.

## Alternatives considered

- Informal email-only changes: rejected as the default because they can obscure version, authority and impact.
- Formal change request and re-approval: adopted for material changes.
- Change orders only above thresholds: not adopted because thresholds and authority rules are not yet evidenced. A future proposal may define proportionate low-risk handling, subject to product-owner approval.

## Rationale

The policy prevents silent scope expansion, preserves the original commercial agreement record, protects both parties' review rights and supports an auditable service-delivery lifecycle. It builds on D-065's capacity controls, D-066's written quotations and D-058's attributable audit model.

## Evidence and prerequisites before operational use

- Service delivery playbook and lifecycle examples.
- Customer commercial-approver and deliverable-reviewer role definitions.
- Tradeshift delegation-of-authority matrix and separation-of-duties review.
- Qualified legal review of change, acceptance, dispute, cancellation and closure wording.
- Finance review where price/tax changes are involved.
- Audit event mapping for change requests, approvals, deliverable versions, acceptance, rework, disputes and closure.
- Synthetic positive/negative lifecycle tests, including unauthorised change approval and attempted acceptance by an unauthorised user.

## Explicit boundaries

D-067 does not determine legal effect, final contract terms, statutory acceptance rules, response deadlines, pricing thresholds, staff appointments, payment handling or service catalogue contents. It does not authorise implementation, paid provisioning, production deployment or any customer commitment.

## Engineering implications (not implementation approval)

When the service workflow is designed, it should represent change requests and deliverables as versioned records with explicit state transitions and actor authority. The original accepted quotation/scope must remain immutable; new versions reference their predecessor. Server-side authorisation must enforce customer organisation context and reviewer/approver authority. Every transition should emit an attributable audit event without copying sensitive deliverable content into logs. Regression tests must cover version preservation, approval authority, tenant isolation, disputes, rework and closure semantics.
