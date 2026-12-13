# W1-OD-009 — Staff access to sensitive content policy review

**Status:** Approved as D-057 by the product owner on 14 December 2026.  
**Prepared:** 14 December 2026.  
**Related decisions:** D-043, D-046, D-049, D-050, D-053, D-054, D-055 and D-056.  
**Affected journeys:** J-02 supplier onboarding and review; J-03 RFQ and quotations; J-04 Tradeshift Live and trade coordination; J-05 Business Hub services and projects; J-06 staff support and operations.

## 1. Decision question

Under what circumstances may Tradeshift staff inspect private messages, quotations, supplier evidence, customer records, trade documents and other sensitive content; who authorises that access; what must be recorded; and when must access end?

## 2. Recommended policy

Adopt **case-linked, purpose-limited, least-privilege staff access**. Staff must not receive broad standing access to customer or supplier content merely because they hold a support, onboarding, moderation, administrative or senior role.

1. **Legitimate purpose and case linkage.** Every content inspection must relate to a recorded support case, assigned onboarding/review task, moderation case, incident, legal/privacy request or other explicitly authorised operational purpose. Record the case/task identifier, requesting staff member, purpose, affected organisation/party and requested content scope before access. Unlinked browsing is prohibited.
2. **Minimum necessary scope.** Authorise only the specific records, fields, attachments, message thread, quotation version or document sections needed for the stated task. Prefer metadata or redacted excerpts where they are sufficient. Access must be time-bounded and end when the task, assignment or approved access window ends.
3. **Separate authorisation for sensitive classes.** Define a data-classification and access matrix before implementation. Supplier identity/evidence documents, personal data, confidential buyer RFQs and quotations, private buyer-supplier messages, trade documents, complaints/reports and live-event attendee information must be classified explicitly. Require an independent authorised approver for especially sensitive evidence, cross-party content, bulk access, downloads/exports or access outside the staff member's ordinary function. The approver must not be the requester.
4. **Party and tenant boundaries.** Staff access is a separate D-050 staff grant, not a bypass of organisation ownership or participant scopes. Do not expose one party's confidential content to another party or to staff without a valid, recorded basis. Access to multi-party records must respect field and attachment scopes; a case assignment does not automatically authorise every related record.
5. **Role separation.** Apply D-046 and D-056. Onboarding reviewers, moderators, support staff, platform administrators and auditors retain distinct responsibilities. A platform administrator does not gain routine content access by virtue of technical privileges. Auditors receive read-only access to authorised audit evidence, not unrestricted customer content. A person involved in a complaint, supplier decision or commercial dispute must not use support access to influence or alter that decision.
6. **No impersonation or silent intervention.** Staff must not impersonate a buyer or supplier, send messages as a customer, alter customer/supplier content or decisions, approve a transaction, change a quotation, or make a commercial commitment through support access. Any necessary correction or intervention must use a separately authorised, attributable workflow that preserves the original record and history.
7. **Audit every access path.** Record successful and denied access requests, case/purpose, requester, approver where required, target object and data class, scope, timestamp, access duration, view/download/export action, changes made, and revocation/expiry. Logs must be tamper-resistant and available to authorised audit/security personnel. Do not place sensitive content itself in audit logs.
8. **Downloads, exports and onward disclosure.** Disable downloads/exports by default for staff content access unless the case purpose requires them and the relevant approval is recorded. Apply appropriate minimisation, secure handling, retention and onward-disclosure restrictions. Do not copy sensitive content into ordinary support notes, email, chat, screenshots or unapproved external systems.
9. **Notifications and communications.** Notifications must disclose the minimum necessary information and must not reveal message bodies, supplier evidence, quotation terms or confidential documents to unintended recipients or through lock-screen/email previews. Staff communications to a customer or supplier must be attributable to the staff member and case.
10. **Expiry, closure and exceptional access.** Access ends automatically when its approved window expires, the case closes, assignment ends or the staff member's eligibility changes, whichever occurs first. Extensions require fresh justification and approval. Emergency/break-glass content access is not authorised by this recommendation; any future exception requires a separate product decision, documented necessity, independent approval, strict time limit, immediate alerting and post-event review.

## 3. Prohibited patterns

- Global or team-wide support browsing of private content.
- Searching customer or supplier content out of curiosity or without a recorded operational purpose.
- Access based solely on job title, seniority, technical administrator status or knowledge of an object identifier.
- Unlogged viewing, bulk collection, downloads or exports.
- Using staff access to bypass tenant, organisation, participant, attachment or case boundaries.
- Staff impersonation, silent message alteration, hidden commercial intervention or unrecorded decision changes.
- Sharing evidence or private content with another customer, supplier or external party without a separately established lawful and authorised basis.

## 4. Required operational and technical evidence before use

- A data-classification catalogue and record/field/attachment access matrix covering messages, supplier evidence, quotations, RFQs, trade documents, complaints, live-event data and support records.
- Case types, valid purposes, staff role eligibility, request/approval thresholds and independent approver mapping.
- Qualified Uganda and relevant cross-border privacy/legal review, including lawful basis, notices, data minimisation, cross-border transfers and retention/deletion obligations.
- Security architecture review of tenant isolation, object-level authorisation, delegated access, privileged access, session controls, export paths and audit-log integrity.
- Staff procedures for request, approval, access, redaction, download/export, onward disclosure, case closure, extension, complaint and incident escalation.
- Audit event definitions, monitoring ownership, review cadence, alert thresholds and evidence-preservation procedures.
- Synthetic negative tests for unrelated cases, wrong tenant, wrong party, unassigned staff, expired grants, unauthorised attachments, bulk export, impersonation, notification leakage, audit tampering and access after case closure.
- Accessibility and usability review so that access controls do not encourage staff to bypass approved workflows.

## 5. Alternatives considered

- **Broad support-wide read access:** rejected; it creates unnecessary exposure and weak accountability.
- **Case-linked, least-privilege access (recommended):** provides operational support while preserving purpose, party and tenant boundaries.
- **Case-linked access plus independent approval for defined sensitive classes (recommended safeguard):** adds proportionate oversight for supplier evidence, cross-party content and exports.
- **Emergency access by default:** rejected; any break-glass model requires a separate decision and tested controls.

## 6. Decision boundaries

This is a product-policy recommendation only. It does not grant staff access, appoint staff, establish a lawful basis for processing, determine statutory retention periods, approve a technical access-control implementation, select an identity provider, authorise external disclosure, approve paid provisioning or permit production deployment. D-043, D-046, D-049, D-050, D-053, D-054, D-055 and D-056 remain in force.

**Decision:** Approved as D-057 on 14 December 2026. The policy does not itself grant staff access or authorise implementation; all operational and technical prerequisites in section 4 remain outstanding.

