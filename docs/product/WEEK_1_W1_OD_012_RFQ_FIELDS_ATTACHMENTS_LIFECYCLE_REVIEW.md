# W1-OD-012 — RFQ fields, attachments and lifecycle review

**Status:** Approved as D-060 by the product owner on 14 December 2026.  
**Prepared:** 14 December 2026.  
**Related decisions:** D-038, D-043, D-050, D-054, D-057, D-058 and D-059.  
**Affected journey:** J-03 — Buyer RFQ and supplier quotation; dependencies J-01, J-02 and J-04.

## 1. Decision question

What information is required to issue an RFQ, which supporting files may be shared, and how should the platform govern RFQ versions, invitation validity, response deadlines, withdrawal and late or withdrawn quotations?

## 2. Recommended decision

Adopt a **structured core RFQ with category-specific optional fields**, buyer confirmation before issue, immutable issued versions and explicit lifecycle transitions.

1. Require a concise, understandable description of the requirement and the minimum structured information needed for an invited supplier to decide whether it can respond and prepare a meaningful quotation.
2. Make the issued RFQ a versioned, immutable snapshot. Changes to an issued RFQ that affect scope, specifications, quantity, destination, delivery requirements, attachments or commercial response expectations create a new version; never silently overwrite the version suppliers received.
3. Require buyer review of the final version, recipient organisations, shared attachments and response deadline before issuing invitations.
4. Preserve each invitation's organisation-specific recipient, RFQ version(s) shared, issue time, response deadline, delivery/notification outcome and subsequent state changes.
5. Use explicit deadline date, time and time zone. The buyer sets a reasonable response window; no universal duration or default is approved here.
6. Treat extensions as explicit, attributable changes. Notify all affected invitees consistently and preserve the prior deadline. Where a material RFQ revision affects response preparation, extend or reset the deadline for all active invitees rather than selectively disadvantaging one supplier.
7. Close or withdraw an RFQ explicitly. Closing stops new responses and amendments; withdrawal records the buyer's reason and sends a controlled notice to active invitees. Preserve the historical record under applicable retention rules.
8. Do not accept a response after the stated deadline by default. Permit a buyer to reopen or extend the response window only through a recorded action that applies consistently to all active invitees. Any late-response exception must be visible, attributable and governed by a separately approved rule; no silent acceptance.
9. A supplier may decline an invitation. A supplier may withdraw its own unselected quotation before the response deadline, with the withdrawal recorded and buyer notified. A submitted quotation is not silently deleted or overwritten.
10. Exact attachment limits, file types, malware scanning, retention and deletion controls require security, privacy/legal and technical review before implementation. No technical file limit or retention period is selected by this decision.

## 3. Minimum RFQ field recommendation

### Required structured core

- **RFQ title/reference:** buyer-readable title and system-generated unique reference.
- **Product or service category:** selected only from categories approved for the pilot; this field does not open a category.
- **Requirement description/specification:** clear description, relevant quality/performance attributes and acceptable alternatives where applicable.
- **Quantity and unit:** quantity plus explicit unit of measure; where not applicable, record why.
- **Destination:** country and level of destination detail necessary for the quotation; do not collect precise personal/home address data where a business destination or city/region is sufficient.
- **Requested delivery or service date/window:** date or date range, or an explicit statement that it is negotiable/not yet determined.
- **Response deadline:** date, time and time zone, with a clear statement of whether the platform closes submissions automatically.
- **Buyer contact/clarification route:** authorised organisation contact or controlled platform clarification channel; do not expose private contact details publicly.
- **Commercial response expectations:** identify the requested currency or permit supplier to state its currency; identify any requested delivery basis or commercial assumptions where relevant, without imposing an unreviewed universal Incoterms/legal rule.
- **Shared attachment register:** names, version/reference, purpose and intended invitee scope of each file shared with the RFQ.

### Optional/category-specific fields

Depending on approved category and evidence, the RFQ may include technical drawings, dimensions/tolerances, material/composition, standards/certificates requested, packaging, branding/customisation, sample requirements, inspection expectations, service scope/deliverables, installation/training, warranty request, minimum order constraints and other category-specific details. These must be justified by pilot-category research and reviewed for unnecessary personal or confidential information.

The platform should not require buyers to fill irrelevant fields. Structured core fields plus clearly labelled optional/category-specific sections are preferred to a single universal form or unconstrained free text.

## 4. Attachment and disclosure safeguards

- Attachments are private RFQ material, not public catalogue content.
- The buyer confirms the intended recipients and attachment set before issue. Each invitee receives only the files and RFQ version explicitly shared with its organisation.
- Apply D-050 ownership and participant scope to attachment metadata, preview, download, export, notification and background processing paths.
- Do not expose filenames, thumbnails, extracted text, document metadata or notification snippets to uninvited suppliers or unrelated buyers.
- Require clear purpose and a warning before sharing confidential drawings, customer data, personal information, pricing, trade secrets or third-party restricted material.
- Prefer redacted or minimum-necessary files. The buyer must have authority to share material; the platform does not determine ownership or legal permission.
- File type allowlists, size/count limits, malware scanning, content inspection, storage encryption, access expiry, retention/deletion and incident handling remain security/privacy/technical decisions.
- Do not place full attachment contents in audit logs or ordinary notifications. D-058 governs audit evidence minimisation.

## 5. RFQ versioning and change control

- A draft may be edited by authorised buyer members before issue; suppliers cannot see drafts.
- On issue, preserve an immutable RFQ version snapshot and the exact invitation/attachment scope sent to each invitee.
- Correcting a typographical or non-material display issue may be handled through an attributable correction event, provided it cannot change the commercial meaning; retain the original record.
- Any material change creates a new numbered version with a change summary and reason. The buyer reviews and explicitly publishes the new version.
- Notify every active invitee of a material change and provide the new version to all active invitees consistently. Preserve access to the prior version as authorised historical context, clearly marked superseded.
- If the change could reasonably affect a supplier's ability to quote, extend/reset the deadline consistently for all active invitees. The system must not silently alter an existing deadline.
- A supplier quotation must identify the exact RFQ version it answers. A supplier may not be forced to accept new terms by silent version replacement.
- If a material revision makes existing quotations no longer comparable, require the buyer to request a revised response from all active invitees or close and reissue the RFQ; exact workflow detail remains for product-owner confirmation.

## 6. Proposed RFQ and invitation lifecycle

This is a proposed policy-level lifecycle, not a final technical state machine.

| Record | Proposed states | Key rule |
|---|---|---|
| RFQ | Draft → Issued/Open → Closed; Draft → Withdrawn; Issued/Open → Withdrawn; Issued/Open → Superseded version | Explicit buyer action; no silent edits |
| Invitation | Prepared → Issued/Active → Accepted/Viewed (if tracked) → Declined; Active → Revoked; Active → Expired; Active → Completed | Organisation-specific; only valid invitee representatives act |
| Response window | Scheduled → Open → Extended/Revised → Closed | Explicit deadline and time zone; preserve prior values |
| RFQ version | Draft → Issued → Superseded/Closed historical | Immutable after issue |

"Viewed" should be recorded only if reliable and necessary; do not use read receipts as proof of understanding or agreement. Invitation acceptance is not necessarily required before viewing; decide whether explicit acceptance is operationally useful after usability research. The recommended minimum is that an issued invitation grants scoped access to the invited organisation, while the supplier can decline.

## 7. Deadline, withdrawal and late-response rules

- The buyer sets the response deadline before issue and sees it in the final review.
- The deadline must be unambiguous, timezone-aware and visible to every invitee.
- The platform should prevent new submissions after deadline unless an authorised buyer action has extended or reopened the response window.
- Extension notices go to all active invitees and state the new deadline and reason where appropriate.
- A buyer may close an RFQ early, but should notify all active invitees and record a reason.
- A buyer may withdraw an RFQ before or after responses arrive. Withdrawal ends new participation; it does not erase already submitted quotes, invitations, clarifications or audit records.
- A supplier may decline an invitation without adverse inference. The supplier may withdraw its own quotation before the deadline; retain a withdrawn status and timestamp, not a silent deletion.
- After deadline, a supplier cannot submit or replace a quotation by default. A buyer-requested clarification must not be used to permit a supplier to materially reprice after deadline unless a consistent, documented reopening rule is approved and communicated to all affected invitees.
- No late quotation should be silently included in the buyer's comparison. Any future exception needs a distinct status, reason, approval and visibility to affected participants; default recommendation is reject/record as late, not evaluate as an ordinary on-time quote.

## 8. Open dependencies and alternatives

Alternatives include a free-text-only RFQ (rejected as too difficult to compare), a rigid universal schema (rejected as burdensome across categories), and category-specific forms for every category (deferred until pilot categories are evidenced). Structured core plus optional category-specific fields is recommended.

W1-OD-013 should separately settle supplier quotation content, versioning, validity, withdrawal, clarification and comparison integrity. D-059 already settles who may access the RFQ; W1-OD-012 must not reopen invitation-only access. D-043 governs supplier suspension/unpublication and preservation of historical commercial records. D-050 governs tenant ownership and object-level authorisation. D-058 governs audit evidence and log minimisation.

## 9. Required evidence before operational use

- Pilot-category field matrix showing which optional fields are relevant and why.
- Buyer and supplier usability research validating minimum fields, destination granularity, units, deadline and extension behaviour.
- Field-level disclosure matrix for RFQ fields, metadata, attachments, extracted text, notifications, exports and audit events.
- Security/privacy threat review for malicious files, oversharing, attachment leakage, guessed identifiers, stale access, notification leakage, version confusion and cross-tenant access.
- Qualified Uganda and relevant cross-border privacy/legal review of purposes, notices, personal data, confidential material, retention and deletion.
- Approved file-handling requirements and operational procedures for malware alerts, wrong-recipient disclosure, withdrawal and incident response.
- Synthetic tests for immutable versions, attachment isolation, invitation scope, deadline enforcement, consistent extensions, late-response rejection, withdrawal, historical preservation and audit evidence.
- Evidence that no open category or unreviewed regulated/sensitive category is implied by field availability.

## 10. Decision boundaries and requested outcome

This recommendation does not open any category, approve any supplier, RFQ or transaction, establish legal compliance or a lawful basis, set file-size/type/retention limits, select providers or technical architecture, or authorise implementation, paid provisioning or production deployment.

**Decision:** Approved as D-060 by the product owner on 14 December 2026. The structured-core RFQ fields with category-specific optional fields, private recipient-scoped attachments, immutable issued versions, material revision notices, consistent deadline extensions, explicit closure/withdrawal and default rejection of late responses govern the initial controlled pilot, subject to the prerequisites above. This does not set file limits or retention periods, open categories, approve suppliers/RFQs/transactions, select technical providers or authorise implementation, paid provisioning or production deployment.
