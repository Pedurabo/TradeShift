# W1-OD-013 — Quotation revisions, clarifications and comparison review

**Status:** Approved as D-061 by the product owner on 14 December 2026; operational prerequisites remain outstanding.  
**Prepared:** 14 December 2026.  
**Related decisions:** D-043, D-050, D-056, D-057, D-058, D-059 and D-060.  
**Affected journeys:** J-03 buyer RFQ and supplier quotation; J-04 selected-quote reference and purchase-order snapshot.

## 1. Decision question

How should supplier quotations be submitted, revised, clarified, withdrawn and compared, and how should buyers record full award, partial award or no-award outcomes without compromising confidentiality, quote integrity or buyer accountability?

## 2. Recommended decision

Adopt **structured supplier quotations with immutable submitted versions, scoped clarifications, factual comparison and an explicit buyer decision**. Keep automated ranking/scoring and any binding recommendation out of the initial controlled pilot.

1. Supplier working drafts remain private to the supplier organisation until explicitly submitted.
2. Each submitted quotation is an immutable, attributable version tied to the exact issued RFQ version it answers. A revision is a new version, never a silent overwrite.
3. Each quotation identifies the responding supplier organisation, submitting authorised representative, submission time, RFQ/version reference, validity period, currency, unit and quantity basis, price components, delivery/service assumptions, exclusions, lead time and relevant supporting material where applicable.
4. Supplier quotations and private clarifications are visible only to the responding supplier organisation and the owning buyer organisation's authorised participants. Other invitees cannot see a supplier's identity, quotation, status, negotiation or private clarification.
5. Clarification audience must be explicit: private buyer–supplier thread, or a buyer-authored common clarification shared with all active invitees. A supplier's private answer is never automatically broadcast. Common clarifications must not disclose the source supplier or its commercially sensitive content.
6. After a response deadline, suppliers cannot revise or replace a quote by default. A buyer may request clarification that explains an existing offer but must not use it as a hidden route to material repricing. Any reopening or revised submission window must be explicit, justified, consistently communicated to affected invitees and preserve prior versions.
7. Quote validity is stated by the supplier with an expiry date/time and time zone. The platform may warn when an offer is near expiry or expired; it must not imply that an expired offer remains available or automatically extend validity.
8. Compare only factual, submitted and comparable fields. Show missing values, differing units/currencies, exclusions and assumptions prominently. Do not fabricate normalised totals or treat unlike offers as equivalent.
9. Do not provide automated supplier ranking, scoring, winner selection or an AI-generated award recommendation in the initial pilot. Any later scoring requires separate approved criteria, explainability, conflict controls, validation and human decision authority.
10. Buyer records an explicit outcome: selected, partially selected, no award, cancelled or still under evaluation. A split award records line/scope, quantity and selected supplier per allocation. Record a reason and authorised decision-maker; retain non-selected quotations and decision history under applicable retention rules.

## 3. Minimum structured quotation fields

### Required common fields

- Supplier organisation and authorised submitting representative.
- RFQ identifier and exact RFQ version answered.
- Quote version number, submission timestamp and status.
- Currency (ISO currency code) and price basis.
- Quoted product/service description and any deviations from the RFQ.
- Quantity and unit of measure; unit price and extended amount where calculable from the same unit/basis.
- Delivery, service or fulfilment lead time and stated destination/basis where relevant.
- Quote validity end date/time and time zone.
- Taxes, duties, freight, installation or other charges: included, excluded, separately stated or not known. Do not infer tax treatment.
- Assumptions, exclusions, minimum order/lot constraints and material conditions.
- Supporting documents explicitly shared with the buyer and their purpose/version.

### Category-specific fields

Only require fields justified by the approved pilot category: technical specifications/deviations, packaging, samples, certifications or evidence requested, service milestones, installation/training, warranty offered, inspection terms, delivery schedule and other relevant line-level details. The supplier must be able to state "not applicable" or "not provided" rather than inventing a value.

A quote should distinguish supplier-stated information from platform-derived arithmetic. The platform may calculate an extension only when quantity, unit and unit price use the same declared basis; it must show the calculation basis and avoid silently applying tax, FX, freight or duty assumptions.

## 4. Quote versioning, validity and withdrawal

- Drafts are supplier-private and editable by authorised supplier representatives before submission.
- Submission captures an immutable version and the RFQ version answered.
- A supplier may submit a revised version only while the response window is open, unless a buyer-authorised, consistently communicated reopening applies.
- A new version supersedes the prior version for current evaluation only when explicitly submitted; retain the previous version and its timestamp/status.
- The buyer can see the version history and whether a quote is current, superseded, withdrawn or expired.
- A supplier may withdraw its quotation through an explicit action. Record actor, time and reason where supplied; notify the buyer. Do not erase the historical version.
- Quote validity is supplier-declared. A supplier may explicitly extend validity; record a new attributable event/version or validity amendment and notify the buyer. No automatic extension.
- If a material RFQ version is issued, each supplier response must remain tied to the earlier RFQ version until that supplier explicitly responds to the new version. Do not silently migrate quotes or presume acceptance of changed requirements.
- A buyer may request a revised quotation before the deadline. The request must be recorded and should be available under the same policy to all affected invitees when it changes the common sourcing requirement.

## 5. Clarification policy and confidentiality

- Each clarification records author, organisation, timestamp, target quotation/RFQ version, audience, question/answer and attachments if allowed.
- Private clarification: visible only to the buyer organisation and the addressed supplier organisation.
- Common clarification: buyer-authored, reviewed for confidentiality and shared with all active invitees in the same RFQ scope; no supplier attribution or private content.
- A supplier cannot address another supplier or view competitors' questions/responses.
- If one supplier raises a question whose answer materially changes the common RFQ interpretation, the buyer should issue a common clarification to all active invitees without revealing the source.
- Clarification cannot silently change the issued RFQ. A material change follows D-060 versioning and deadline rules.
- Clarification after deadline may explain a submitted quote but cannot be used for undisclosed repricing or to alter competitive terms. If revised commercial submissions are necessary, formally reopen/reissue under a consistently applied rule.
- Staff access to sensitive quote/clarification content remains subject to D-056 and D-057 case-purpose, approval, scope and audit controls.

## 6. Currency, units and factual comparison

- Store and display each quote in the supplier-stated currency; never silently convert to buyer currency.
- No FX provider, rate source, timestamp convention, conversion fee or accounting treatment is selected. Any future conversion must show source, rate, timestamp, base/quote currency and be clearly labelled indicative unless separately validated.
- Compare like units and quantities only. Where units differ or are ambiguous, show "not directly comparable" and require human clarification.
- Distinguish unit price, line total, stated additional charges and supplier-stated grand total. Do not infer taxes/duties/freight or calculate a landed cost without complete, validated inputs.
- Show delivery/lead time, validity, exclusions, assumptions and deviations beside price, not hidden in an expandable note.
- Missing, unverified or non-comparable values remain visibly missing/non-comparable. Do not use AI to fill gaps or infer supplier commitments.
- Side-by-side comparison is a factual display aid, not a recommendation or endorsement.

## 7. Buyer award and no-award record

- Only an authorised buyer actor acting in the correct buyer organisation context may record a sourcing outcome.
- Outcomes: selected (one supplier/defined scope), partially selected (explicit split by line/scope/quantity), no award, cancelled, or evaluation pending.
- For selected/partial selection, record selected supplier, quotation version, RFQ version, awarded line/scope and quantity, decision-maker, timestamp and rationale/reference.
- For no-award/cancelled, record the outcome and reason category; avoid publishing confidential deliberations to suppliers.
- Notify each affected supplier only of the outcome information appropriate to that supplier. Do not disclose competing quotations, rankings, deliberations or supplier-specific confidential information.
- A sourcing outcome is not itself a signed contract, purchase order, payment instruction or guarantee. J-04 separately governs any purchase-order snapshot/reference and requires its own approval.
- Award changes/corrections are new attributable events; do not overwrite the original decision. Reopening an awarded RFQ requires an explicit authorised action and review of downstream J-04 records.
- Dual approval thresholds and commercial signing authority are not defined by this decision and remain separate governance decisions.

## 8. Alternatives and rationale

- **Free-form quote exchange:** flexible but weakens comparability, version integrity and structured audit.
- **Structured comparison with human decision (recommended):** gives buyers useful factual visibility without claiming that unlike offers can be mechanically ranked.
- **Automated scoring/ranking:** deferred; risks false precision, hidden weighting, bias, explainability gaps and perceived endorsement before criteria and evidence are mature.

## 9. Required evidence before operational use

- Sample quotations from buyer and supplier research across approved pilot categories.
- Field-level quote and clarification visibility matrix, including attachments, notifications, exports and audit.
- Finance review of currency, units, arithmetic, tax/charge presentation and any later FX proposal.
- Qualified Uganda and relevant cross-border legal/privacy review of quotation wording, commercial records, disclosures and retention.
- Buyer/supplier usability tests for revision, validity, withdrawal, private/common clarifications, non-comparable offers, partial award and no-award.
- Security review for cross-tenant quote access, invitee isolation, attachment leakage, stale membership, forwarded links and notification leakage.
- Synthetic negative tests for quote immutability, RFQ-version linkage, late revision blocking, clarification audience isolation, withdrawn/expired quote handling, comparison integrity, award permissions and audit events.
- Approved decision-authority and conflict-of-interest rules before real sourcing outcomes are recorded.

## 10. Approved decision and boundaries

This recommendation does not open any category, approve any supplier, quotation, award, RFQ or transaction; establish legal compliance or a lawful basis; set retention periods; select an FX, identity, storage or other provider; or authorise implementation, paid provisioning or production deployment.

**Decision D-061:** The product owner approved the recommendation on 14 December 2026 for the initial controlled pilot. Structured immutable submitted quotation versions, scoped private/common clarifications, supplier-stated validity/currency/unit handling, factual non-ranking comparison, explicit supplier withdrawal and explicit buyer selected/partial/no-award outcomes are the approved product-policy baseline. The research, finance, field-disclosure, qualified legal/privacy/security, decision-authority and synthetic-test prerequisites above remain mandatory before operational use. No FX provider or conversion policy, retention period or technical architecture is selected; no implementation, paid provisioning or production deployment is authorised.
