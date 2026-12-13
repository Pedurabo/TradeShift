# W1-OD-006 — Supplier review outcomes and public meaning

**Status:** Product-owner approved as D-054 on 14 December 2026. Operational controls, specialist validation and unresolved service/validity parameters remain outstanding.  
**Prepared:** 14 December 2026.  
**Decision owner:** Product owner.  
**Consulted roles:** Onboarding lead; moderator; qualified legal/trade or compliance adviser; privacy adviser; security adviser; customer-success/trade-support lead; buyer/supplier research lead.  
**Related decisions:** D-020 (limited evidence is not a quality or fulfilment guarantee), D-042 (public supplier review disclosures), D-043 (supplier suspension and listing unpublication effects), D-049 (role responsibilities), D-050 (organisation ownership and scoped access), D-053 (supplier onboarding evidence framework).  
**Related journey:** J-02, Supplier onboarding and product publication.

## 1. Decision question

Which supplier-review outcomes should exist, what do they mean to the supplier and the public, who may set or change them, and how should clarification, correction, appeal, expiry, suspension and re-review work?

This paper addresses supplier-review status and its public meaning only. It does not approve listing content or publication rules (W1-OD-007), detailed staff privileges (W1-OD-008), sensitive-content access (W1-OD-009), audit event implementation (W1-OD-010), any supplier or product, or any category opening.

## 2. Recommended default

Adopt a **scoped, multi-state review model**. Do not use a generic, unqualified “Verified” badge. Keep internal workflow states distinct from the limited public disclosure permitted by D-042. A supplier-review outcome must never automatically approve a product listing.

The model should have:
- internal application and case states for work in progress;
- a formal supplier-review decision with an explicit scope, effective date, review date/expiry basis and evidence limitations;
- a restricted public status projection, shown only when the supplier is eligible for public discovery;
- separate product/listing moderation outcomes and publication state.

## 3. Proposed outcome vocabulary and meaning

| State | Internal meaning and supplier-facing treatment | Public treatment |
|---|---|---|
| Draft | Supplier is preparing an application; it has not been submitted for review. | No public review status or discoverable supplier profile by virtue of this state. |
| Submitted / pending | Application has been received but substantive review is not complete. Submission is not approval. | No “approved”, “reviewed” or verification claim. No public profile unless separately permitted by another approved policy. |
| Needs information | Reviewer has identified specific missing, unclear, expired or conflicting material and requested a response. The case remains undecided. | Not displayed as an approval. Do not disclose the evidence gap or internal concern publicly. |
| Under review / referred | An authorised reviewer is assessing the case, or it has been escalated for specialist input. Referral is not an adverse finding. | No approval claim; do not publish investigative or referral details. |
| Approved — stated scope | Review decision is positive only for the named supplier identity, stated category/scope, evidence items and checks actually completed, as of the recorded review date. It is not a guarantee. | If the supplier profile is otherwise eligible for publication, show neutral wording such as **“Supplier review completed — [stated scope]”**, the category and last-reviewed date. Include a concise limitation that review is limited to the stated scope and is not a guarantee of quality, safety, authenticity, legality, regulatory compliance, solvency or fulfilment. |
| Rejected / not approved | The application did not meet the approved review requirements for the stated application/scope. A rejection is a process outcome, not by itself a finding of fraud, illegality or misconduct. Record a reason and supplier-facing next step. | Do not publish a rejected applicant's status or rejection reason by default. Do not present the rejection as a public allegation. No approved profile/status is displayed. |
| Withdrawn | Supplier withdrew the application or discontinued the process. Record who withdrew it and when; do not infer wrongdoing. | No public approval status. Do not disclose withdrawal reasons. |
| Suspended | A previously approved review status is temporarily inactive pending a defined reassessment, material concern, evidence issue, policy change or authorised precautionary action. Suspension is not itself a final adverse finding. Record reason, scope, decision-maker, start date, review owner and next review point. | Show a neutral **“Review status inactive”** or equivalent only if a public profile remains visible and disclosure is justified. Do not disclose confidential allegations or investigative details. Apply D-043 to participation and listing effects. |
| Expired | The review's stated validity/review period has ended, or a required item is no longer current. Expiry means the prior review is no longer current; it does not mean the supplier has failed or acted improperly. | Do not show an active/current approval claim. If the profile remains visible, show **“Review expired — renewal required”** with the last-reviewed date only where approved; otherwise remove the review-status projection. Apply the approved eligibility and listing transition rules. |
| Appeal / correction / re-review | A supplier may request correction of factual errors, provide additional evidence, or seek reconsideration under a defined process. The original decision remains in history. An appeal does not automatically restore approval or suspend a justified protective restriction. | Do not publish appeal submissions, internal deliberations or allegations. Keep the current effective status visible, if any, until a new decision is made. |

The exact review-validity periods and appeal submission windows are not set by this recommendation; they require evidence, operational-capacity assessment and qualified legal/privacy review before approval.

## 4. Public disclosure rules

1. Apply D-042: public disclosure is limited to review status, review scope, category and last-reviewed date where approved.
2. Display a positive status only for a supplier profile independently eligible for public discovery. Application submission or supplier approval does not itself publish a profile or any product.
3. Use “Supplier review completed — [scope]” rather than a standalone “Verified” badge. If the word “verified” is retained in any future wording, it must identify exactly what was independently checked and must not imply broader certification.
4. State the scope and date in plain language. Never imply that every product, shipment, transaction, factory, beneficial owner, licence or future performance has been checked unless that precise matter was actually within scope and verified.
5. Do not publish supporting evidence, document images, personal data, internal reviewer notes, risk flags, complaints, referral details, rejection reasons or appeal submissions.
6. Do not disclose rejected or withdrawn applications by default. Public disclosure of a suspension or expired status requires a documented necessity and qualified legal/privacy review; disclose no confidential reason.
7. A public status must be generated from the current effective decision, not from an old approval record or a supplier-entered claim. Corrections and status changes must be reflected promptly under a defined operational procedure.
8. Public review wording must carry a proportionate limitation: a scoped document/review process is not a guarantee of quality, safety, authenticity, legality, regulatory compliance, solvency, stock availability or fulfilment.

## 5. Decision authority and separation of duties

- Only an authorised onboarding reviewer acting within an assigned scope may make a supplier-review recommendation or decision under the approved operating procedure.
- The decision record must identify the reviewer, scope, evidence/checks actually completed, rationale, effective date, limitations and any required follow-up.
- A reviewer must not approve their own supplier organisation or a case where they have a relevant conflict. Recusal and reassignment must be recorded.
- Require a second-person approval or escalation for high-impact suspension, contested rejection, material exception or reinstatement where the risk-based procedure specifies it. The thresholds and named approvers remain open.
- Moderators decide listing publication separately; supplier-review approval does not grant moderation authority and does not publish a listing.
- Support staff may communicate process information and route a case but may not change the review outcome without the assigned authority.
- Platform administrators do not gain supplier-review or moderation authority merely through exceptional platform privileges.
- Detailed staff grants, access controls and audit events remain subject to W1-OD-008 through W1-OD-010 and D-049/D-050.

## 6. Transitions and safeguards

- Draft → Submitted/Pending → Needs information / Under review / Referred → Approved in stated scope or Rejected / Withdrawn.
- Approved → Suspended, Expired or renewed/re-reviewed following a recorded trigger and authorised decision.
- Suspended → Reinstated only after the specified reassessment and a new recorded decision; otherwise remains suspended or becomes rejected/expired where justified by policy.
- Rejected → Reconsideration/reapplication only through the approved appeal or resubmission route. Preserve the original outcome and its rationale.
- No status change may silently rewrite prior decisions, evidence, listings, RFQs or quotations.
- A supplier's response, appeal or newly uploaded document does not itself change the effective status.
- A change in supplier identity, ownership/authority, category, source, material evidence, relevant jurisdiction or applicable requirements may trigger re-review under D-053.
- A status change must cause the appropriate supplier notification and, where relevant, buyer notification without exposing restricted information.
- Apply D-043 to suspension and any associated listing unpublication: preserve existing RFQs and historical quotations, remove unpublished products from public discovery, restrict suspended suppliers from new participation/relevant new commercial actions, notify affected buyers and retain authorised historical access.
- The detailed effects of expiry on existing listings, invitations and ongoing commercial workflows must be explicitly decided before implementation; do not silently equate expiry with misconduct or automatically erase historical records.

## 7. Appeal, correction and re-review

Recommended minimum safeguards:
- give the supplier a clear, supplier-visible decision summary and actionable reason, separating it from internal-only notes;
- allow correction of factual errors and submission of relevant additional evidence;
- define a reasonable submission window and a route for late requests where there is a justified reason;
- where practicable, have a reviewer not responsible for the original decision assess a contested appeal;
- acknowledge receipt, record the materials considered and issue a reasoned outcome;
- preserve the original decision, appeal record and new decision as separate history;
- do not promise a particular outcome or automatically reinstate a suspended/expired status;
- provide re-review triggers for expiry, material changes, credible new information, complaints or changed requirements.

Appeal timelines, service targets, fees (if any), independent reviewer availability and legal rights must be validated with qualified advisers and operational research before approval.

## 8. Evidence required before operational use

- Qualified Uganda and relevant supplier/source-jurisdiction legal/trade review of public wording, rejection/suspension handling, notices, appeal and disclosure.
- Privacy review of public disclosure, personal data, complaints, reasons, access, correction, retention and cross-border handling.
- Operational capacity and role/authority mapping for initial review, second review, suspension, appeals, buyer notifications and re-review.
- Sample public profile states for approved, suspended and expired statuses, reviewed for clarity and non-misleading claims.
- Supplier-facing message templates for pending, needs information, approved, rejected, withdrawn, suspended, expired and appeal outcomes.
- Transition matrix covering existing listings, invitations, RFQs, quotations and historical records, consistent with D-043.
- Synthetic test cases for each state and transition, unauthorised state changes, stale public status, reviewer conflict, appeal, re-review and cross-supplier privacy.
- Audit requirements aligned with W1-OD-010 and scoped access under D-049/D-050.
- Product-owner approval of the final policy before implementation or public use.

## 9. Explicit boundaries

This recommendation does not:
- approve a supplier, product, listing, category opening, RFQ, quotation or transaction;
- create a legal certification, statutory compliance determination, quality guarantee or general “verified supplier” claim;
- approve detailed review validity periods, appeal deadlines, service levels or named staff appointments;
- decide the listing moderation policy (W1-OD-007);
- define technical schemas, permission implementation, identity or verification providers;
- authorise application implementation, paid provisioning, external commitments or production deployment.

**Current disposition:** W1-OD-006 is approved as D-054 on 14 December 2026. This establishes the scoped multi-state supplier-review policy and public-disclosure safeguards only. Qualified Uganda and relevant supplier/source-jurisdiction legal/trade review; privacy review; operational capacity and named authority mapping; exact review-validity periods, appeal windows and service targets; detailed expiry effects; supplier/buyer notification procedures; transition matrix; and synthetic state/transition, access and stale-public-status tests remain outstanding before operational use. D-042 and D-043 remain in force. No supplier, product, category opening, listing, transaction, public disclosure of confidential reasons, technical implementation, paid provisioning or production deployment is authorised. Week 1 and Month 1 remain in progress; G1 has not passed.
