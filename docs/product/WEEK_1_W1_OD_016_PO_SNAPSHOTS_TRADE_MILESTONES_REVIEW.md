# W1-OD-016 — Purchase-order snapshots and trade milestones review

**Status:** Approved as D-064 by the product owner on 14 December 2026.  
**Scope:** Initial controlled pilot.  
**Decision type:** Product-policy boundary only.

## Approved policy

1. A purchase-order (PO) snapshot is a dated record of information submitted or confirmed by an authorised buyer or supplier representative.
2. Link each snapshot to the relevant RFQ, quotation and exact versions used to prepare it.
3. Record the submitter, organisation, authority/context, timestamp, source documents and subsequent changes.
4. Preserve prior snapshots and attributable change history. Do not silently overwrite confirmed records.
5. Distinguish buyer-issued, supplier-acknowledged, amended, disputed and cancelled records.
6. Represent trade milestones using explicit states: reported, evidence submitted, reviewed, disputed or not confirmed.
7. Identify the reporting party and supporting evidence for each milestone. Do not label a milestone externally verified without a defined evidence source and authorised review.
8. A PO snapshot is not proof of payment, escrow, shipment, customs clearance, legal contract formation or supplier fulfilment.

## Rationale

Version-linked, attributable records preserve the commercial context of buyer and supplier decisions without implying financial, legal, logistics or fulfilment guarantees.

## Required evidence before operational use

- Representative buyer and supplier PO/trade-record examples and usability review.
- Trade-operations review of record creation, acknowledgement, amendment, dispute and cancellation.
- Qualified legal/finance review of wording and the distinction between platform records and external legal/commercial instruments.
- Milestone evidence matrix identifying acceptable source types, submitting parties, review authority and limitations.
- Authority and organisation-context rules for creating, acknowledging and changing snapshots.
- Synthetic lifecycle and negative tests for wrong-organisation access, unauthorised changes, stale versions, duplicate submissions, disputes and cancellation.
- Audit mapping consistent with D-058 and access boundaries under D-050/D-057.

## Boundaries and exclusions

D-064 does not establish the legal effect or enforceability of any PO; prove payment, escrow, shipment, customs clearance or fulfilment; appoint operational reviewers; set retention periods; define a complete technical schema; select an ERP or integration provider; authorise payment custody; or approve implementation, paid provisioning or production deployment.

## Review record

| Field | Record |
|---|---|
| Worklist item | W1-OD-016 |
| Decision Register ID | D-064 |
| Outcome | Approved as recommended |
| Decision authority | Product owner |
| Approval date | 14 December 2026 |
| Outstanding prerequisites | Trade-operations examples; buyer/supplier review; legal/finance wording; milestone evidence matrix; authority rules; audit mapping; synthetic tests |
