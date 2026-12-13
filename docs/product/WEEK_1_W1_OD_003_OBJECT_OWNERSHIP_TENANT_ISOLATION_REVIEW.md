# Week 1 — W1-OD-003 object ownership and tenant isolation review

**Status:** Proposed product-policy review; not an approved decision or technical design.  
**Prepared:** 14 December 2026.  
**Decision owner:** Product owner (per D-048).  
**Related approved baseline:** D-037, D-043, D-046, D-048 and D-049.  
**Related worklist:** W1-OD-003 in `WEEK_1_OPEN_DECISION_WORKLIST.md`.

## 1. Decision to make

Define who owns each record, which organisation or person it belongs to, and the circumstances in which another organisation member or an assigned staff member may access it. The rules must remain consistent across user interfaces, APIs, search, files, exports, notifications, background processing and audit.

This is a product-policy decision. It does not select a database, identity provider, framework, tenancy implementation or hosting provider.

## 2. Recommended policy

Adopt **explicit object classes with organisation ownership as the default for private business records**, user ownership for genuinely personal records, and separately granted staff-case access for operational work.

1. **Organisation-owned business records.** RFQs, quotations, buyer/supplier messages, supplier evidence, organisation live events, service requests, projects, deliverables and support cases must identify the owning organisation or organisations and the permitted participant organisations. Participation does not make a record public or transfer ownership.
2. **User-owned personal records.** Personal drafts, preferences and private saved items belong to the individual account unless deliberately created in an organisation context. A personal record must not become visible to an organisation merely because its creator joins that organisation. A user-owned draft that is intentionally converted into a business submission must undergo an explicit, recorded transition into the relevant organisation context.
3. **Multi-party records.** Where a workflow involves a buyer and supplier, define one authoritative record owner plus explicit participant/recipient scopes. Each party sees only the fields and attachments intended for that party. A shared workflow is not equivalent to unrestricted shared access.
4. **Staff access.** Staff access is a separate, assigned, purpose-bound grant linked to a case or operational task. It does not arise from a staff role alone and does not bypass customer-organisation boundaries. Access must be limited to the minimum data needed for the assigned function and must be auditable and revocable.
5. **Context and membership.** Customer actions require an active, authorised organisation context and current membership/authority. A stale, missing, suspended or mismatched context fails closed. Switching context is explicit; it never silently changes record ownership or grants access.
6. **Consistent enforcement.** Apply the same object-level policy to direct record identifiers, list and search results, attachments/previews, exports, notifications, background jobs, integrations and audit interfaces. Hiding a link or button is not an access control.
7. **Lifecycle and historical records.** Suspension, removal from an organisation, supplier unpublication or closure of a case must not silently reassign ownership or erase authorised history. Preserve historical access only for parties and staff with a documented continuing purpose, subject to approved retention, deletion and legal-hold policy.
8. **No implicit privilege.** Platform administration, auditor status, membership in another organisation, record creation, knowledge of an identifier or possession of a previously valid URL must not independently grant content access.

## 3. Proposed ownership catalogue

| Object class | Proposed owner / scope | Other access |
|---|---|---|
| Buyer organisation profile and membership | Buyer organisation | Its authorised members; narrowly scoped staff only where assigned and justified |
| Supplier organisation profile and listings | Supplier organisation | Publicly approved profile/listing fields; supplier-authorised members; scoped reviewers/moderators |
| Supplier verification evidence and internal review notes | Supplier organisation as subject; evidence custodian recorded separately | Assigned onboarding reviewers; exceptional approved staff access; never public by default |
| RFQ | Buyer organisation | Explicitly invited/eligible suppliers receive only the RFQ material intended for them; authorised buyer members |
| Supplier quotation and revisions | Submitting supplier organisation, linked to the RFQ | Supplier-authorised commercial actors; RFQ buyer participants receive the submitted version and permitted clarification data |
| RFQ/quotation messages and clarifications | Workflow record with sender, recipient and organisation scopes | Explicit participants; staff only through assigned case access |
| Personal saved list/preferences | Individual user | That user only unless explicitly shared |
| Live event proposal and event workspace | Sponsoring organisation | Approved audience and operational staff within assigned duties |
| Service request, project and deliverables | Requesting customer organisation, with provider/service-team participation recorded | Customer and assigned delivery staff according to item-level scope |
| Support/moderation case | Case-owning operational function, linked to affected organisation(s) | Assigned staff; customer sees only its permitted case conversation and attachments |
| Audit event | Platform-controlled immutable/auditable record, scoped to the relevant object and organisation | Authorised audit/control roles; content access is not implied by metadata access |

The catalogue is a proposed starting point. The technical model may use separate owner, participant, subject, custodian and case-assignment relationships; a single generic `owner_id` is not assumed sufficient.

## 4. Alternatives and trade-offs

### A. Organisation-only ownership
All business records belong to one organisation.

- **Advantages:** simple default; clear tenant boundary.
- **Risks:** does not adequately describe personal drafts, supplier evidence custody, bilateral workflow participation or staff case assignments.
- **Assessment:** insufficient as a complete platform-wide model.

### B. User-only ownership
Every record belongs to its creator.

- **Advantages:** easy attribution and personal draft handling.
- **Risks:** staff turnover, membership changes and organisation workflows become fragile; creator identity is not the same as business authority; shared commercial records become ambiguous.
- **Assessment:** reject as the default for business records.

### C. Explicit mixed ownership and scoped participation (recommended)
Classify each object, record its authoritative owner/subject and participant scopes, and grant staff access through a separate case/purpose assignment.

- **Advantages:** fits all six journeys; supports personal drafts and multi-party transactions without collapsing tenant boundaries.
- **Risks:** requires a carefully reviewed object catalogue and consistent enforcement; greater policy and test complexity.
- **Assessment:** best fit, provided the catalogue and negative-access tests are completed before implementation.

## 5. Mandatory access invariants

The following are proposed acceptance invariants, not claims that controls already exist:

- A user in Organisation A cannot read, change, enumerate or infer private Organisation B records unless explicitly authorised as a participant in that specific workflow.
- A buyer participant cannot access another buyer's RFQ or another supplier's quotation merely by changing an identifier or URL.
- A supplier can access only its own organisation's evidence and quotations plus the RFQs and messages explicitly made available to it.
- Removing or suspending membership revokes subsequent access without changing historical record ownership.
- A staff member cannot access customer content solely because they are staff, an administrator or a moderator; a valid assignment, purpose and permitted scope are required.
- An auditor's read-only status does not itself authorise unrestricted access to message bodies, evidence files or commercial documents.
- Search, counts, autocomplete, notifications, attachment URLs, exports and error messages do not disclose the existence or content of unauthorised records.
- Background jobs and integrations enforce the same tenant and participant scopes as interactive requests.
- Missing owner/scope metadata, conflicting organisation context or failed authorisation checks deny access and produce an appropriately minimised audit/security event.
- No operation silently changes an object's owner or broadens its participant set.

## 6. Product-owner questions

1. Approve organisation ownership as the default for private business records, with explicit user-owned personal objects? **Recommendation: yes.**
2. For buyer–supplier workflows, approve one authoritative record owner plus explicit participant scopes and field/attachment visibility? **Recommendation: yes.**
3. Should staff access require a case/task assignment, stated purpose and minimum necessary scope rather than staff role alone? **Recommendation: yes.**
4. Should all access paths—including search, exports, notifications, background jobs and attachment delivery—be subject to the same object-level policy? **Recommendation: yes.**
5. Should historical access after membership removal, supplier suspension or case closure be preserved only where an explicit continuing purpose and retention rule allow it? **Recommendation: yes; exact retention periods remain a separate decision.**
6. Should platform administrators and auditors have no default access to customer content? **Recommendation: yes; exceptional content access requires a separate documented approval and audit trail.**

The product owner may approve, amend, reject or defer the recommendations. Any deferral should identify the blocked design/test work, an owner and a review date.

## 7. Specialist review and evidence required

Before technical design or implementation:
- Security review of tenant isolation, object-level authorisation, identifier manipulation, privilege escalation, background processing and attachment delivery.
- Privacy/legal review of supplier evidence, personal data, retention, deletion, legal holds and cross-border handling.
- Domain-owner review of the ownership/participant catalogue for J-01 through J-06.
- A data-flow and trust-boundary diagram showing owner, subject, custodian, participants and staff assignment.
- A negative test matrix covering cross-tenant reads/writes, enumeration, search, files, exports, notifications, async jobs and membership/status changes.
- Traceability from each object class and invariant to acceptance scenarios.

## 8. Explicit non-decisions and implementation boundary

This review does not define database tables, row-level security, token/session claims, API middleware, encryption, storage architecture, provider choices, retention periods, legal bases, staff appointments or technical permission syntax. It does not authorise implementation, customer-data processing, external commitments or deployment. Those require separate technical and specialist review under the approved governance model. The product owner approved the proposed policy as written on 14 December 2026; D-050 records that product decision.

## 9. Review record

| Review | Status |
|---|---|
| Product-owner decision | Approved as written, 14 December 2026; D-050 |
| Security specialist review | Pending |
| Domain/operations review | Pending |
| Privacy/legal review | Required for personal data, evidence and lifecycle rules |
| Decision Register ID | D-050 |
| Implementation authority | Not granted |
