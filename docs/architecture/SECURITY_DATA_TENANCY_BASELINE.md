# Security, Data and Tenancy Architecture Baseline

**Status:** Engineering design draft — not yet approved for implementation.  
**Prepared:** 14 December 2026.  
**Scope:** Month 1 security, data and domain architecture; shared Android and browser product.  
**Policy sources:** D-049 through D-070, especially D-049 (role boundaries), D-050 (ownership and tenancy), D-057 (staff content access), D-058 (audit), D-063 (recording/replay), D-069 (notifications) and D-070 (data lifecycle).  
**Journey sources:** J-01 through J-06 walkthroughs and acceptance-test specifications.

## 1. Purpose and status boundary

This document converts approved product-policy decisions into a technology-neutral logical design that can later be implemented by the approved backend, browser and Android components.

It is a design baseline, not an implementation authorisation, security certification, legal opinion, provider selection or production approval. The backend framework, browser framework, database/data-access layer, hosting and identity provider remain open. No data retention period, lawful basis, cross-border transfer, staff appointment, service-level commitment or emergency-access procedure is invented here.

The design applies consistently to Android, browser, APIs, search, files, exports, notifications, background jobs, integrations and audit interfaces. A user-interface restriction is never the security boundary.

## 2. Architecture invariants

1. **Identity is not membership.** An authenticated account receives no customer-organisation access without a current membership and an allowed action.
2. **Context is explicit.** Every protected customer action executes in one selected organisation context. Missing, stale, suspended or mismatched context fails closed.
3. **Role is not object permission.** A role describes eligible responsibilities; the object owner, participant scope, action permission and current assignment must also authorise the operation.
4. **Business records are organisation-owned by default.** Genuinely personal records remain user-owned. Multi-party records have one authoritative owner plus explicit participant, field and attachment scopes.
5. **Staff access is separate.** Staff content access requires a valid staff identity, eligible function, assigned case/task, stated purpose and minimum necessary scope. A staff role alone is insufficient.
6. **No privilege inheritance.** Platform administrator, auditor, another organisation membership, creator status, object identifier knowledge or a previously valid URL does not independently grant content access.
7. **Public release is deliberate.** Only explicitly approved public fields of a published object are available publicly. Drafts, evidence, private commercial records and internal notes remain private.
8. **Every consequential transition is attributable.** Record actor, authority/context, target, version, outcome and reason reference in the business audit stream.
9. **History is preserved.** Corrections and reversals create new attributable events or versions; do not silently overwrite commercial, review, moderation or audit history.
10. **Same policy on every channel.** Android and browser call the same server-enforced policy; neither client can widen authority or bypass a denied operation.

## 3. Logical identity, membership and authority model

The following are logical concepts, not a selected database schema.

| Concept | Minimum meaning | Security rule |
|---|---|---|
| User identity | Stable account subject and authentication/session reference | Authentication establishes who is acting, not what they may access. |
| Organisation | Buyer, supplier or other approved organisation context | Has a stable organisation identifier and lifecycle state. |
| Membership | User-to-organisation relationship, role and lifecycle | Must be active and current for customer actions; pending, denied, suspended or removed membership grants no private access. |
| Staff assignment | Staff subject, eligible staff function, case/task, scope, purpose, approver where required, start and expiry | Separate from customer membership; case-linked and revocable. |
| Role | Approved responsibility class | Does not grant blanket access to all objects or all actions. |
| Action permission | Specific operation on an object class and state | Evaluated server-side with context and object scope. |
| Organisation context | Explicit active buyer or supplier organisation for the current action | Revalidated on each protected operation; never inferred from a stale client selection. |
| Object ownership | Authoritative organisation or user owner | Owner is not equivalent to every member having every action. |
| Participant grant | Explicit counterparty/recipient access to selected object fields, versions and attachments | Must be workflow-specific, revocable where policy allows, and never imply public access. |
| Staff content grant | Separate purpose-bound grant for a specific case/task and data scope | Expires on the earliest of grant expiry, assignment end, case closure or staff eligibility loss. |
| Approval record | Independent authority decision for a controlled action | Requester cannot approve their own sensitive access request where independent approval is required. |

### 3.1 Authorisation decision sequence

For each protected operation, the server evaluates the following sequence and denies by default:

1. Validate authenticated subject and session state.
2. Resolve the requested action and target object without disclosing protected existence details.
3. Resolve one explicit active context: public, a specific buyer organisation, a specific supplier organisation or a staff assignment.
4. Confirm current membership or staff eligibility and lifecycle status.
5. Confirm the actor is permitted to perform the action under the relevant role/action policy.
6. Confirm authoritative object ownership and any explicit participant/recipient scope.
7. Confirm object state and version permit the requested transition.
8. For staff access, validate case/task assignment, purpose, data class, allowed fields/attachments, grant window and any independent approval.
9. Apply data-classification controls to view, download, export, notification and onward disclosure paths.
10. Record the consequential action or sensitive access decision in the audit stream; return only the permitted result.

A failure at any stage denies the operation. A client-side role switch, hidden button, guessed identifier, cached page, stale token claim or direct attachment URL must not bypass the server decision.

## 4. Object ownership and access catalogue

| Object / record class | Authoritative owner or subject | Permitted participants / staff access |
|---|---|---|
| Buyer organisation profile and membership | Buyer organisation | Active authorised buyer members; assigned staff only for an approved case/purpose |
| Supplier profile and product listing | Supplier organisation | Supplier-authorised members; only explicitly published fields are public; assigned reviewer/moderator scope is separate |
| Supplier application and evidence | Supplier organisation is the subject; evidence custodian is recorded separately | Supplier-authorised submitters for their own evidence; assigned onboarding reviewer; independent approver for defined sensitive access; never public by default |
| RFQ and buyer attachments | Buyer organisation | Authorised buyer members; explicitly invited/eligible supplier organisations receive only intended RFQ fields and attachments |
| Supplier quotation and revisions | Submitting supplier organisation, linked to RFQ | Supplier-authorised commercial actors; the RFQ-owning buyer receives submitted versions and permitted clarification data; other suppliers are excluded |
| Buyer/supplier messages and clarifications | Workflow object with sender, recipient and organisation scopes | Explicit thread participants; staff only through a separately authorised case grant |
| Personal saved items and preferences | Individual user | That user unless an explicit sharing/organisation transition is recorded |
| Live event proposal/workspace | Sponsoring organisation | Approved audience, authorised host/moderator and assigned operations staff; replay/recording access requires separate approval and consent controls |
| Purchase order, trade document and milestone | Buyer organisation or other explicitly defined transaction owner, with counterparty participation | Named transaction parties see permitted fields/versions; support staff only through assigned case scope |
| Service request, quotation, project and deliverable | Requesting customer organisation; service provider participation is explicit | Customer approvers and assigned delivery staff within scope; no silent scope or price changes |
| Support, incident, moderation or complaint case | Case-owning operational function, linked to affected organisation(s) | Assigned staff and explicitly authorised escalations; customers see only their permitted case content |
| Business audit event | Platform-controlled record linked to actor and target object | Authorised auditor/security-control scope; read-only by default; access to source content is separately authorised |

A single generic owner field is not assumed sufficient. The eventual implementation must distinguish owner, subject, custodian, participant, recipient, case assignment and public projection where those concepts differ.

## 5. Role and separation-of-duty baseline

The approved ten-role model remains the business responsibility baseline. The technical permission matrix must refine it by action, object, state, organisation and data class.

| Role | Default responsibility boundary | Explicitly not implied |
|---|---|---|
| Visitor | Read approved public supplier/listing/event information | No account, private record or staff access |
| Buyer owner/admin | Manage own buyer organisation and authorised buyer records/membership | No other buyer, supplier evidence, moderation or platform administration |
| Buyer member/procurement officer | Prepare and manage assigned buyer procurement work | No membership administration or unrelated buyer records unless separately granted |
| Supplier owner/admin | Manage own supplier organisation and authorised supplier records | No other supplier, buyer-private data, own verification or own listing moderation |
| Supplier sales member | Respond to assigned RFQs, quotations and permitted conversations | No supplier membership administration or private evidence review |
| Onboarding reviewer | Review assigned supplier applications/evidence and record scoped outcomes | No self-review, listing moderation or platform-wide access |
| Moderator | Moderate assigned listings/events/reports under approved policy | No supplier verification or commercial decisions |
| Customer-success/trade-support staff | Work assigned support/trade cases using minimum necessary data | No broad browsing, impersonation or commercial commitment |
| Platform administrator | Perform approved technical/platform configuration under change control | No inherent customer-content, verification, moderation or commercial authority |
| Auditor | Read authorised audit evidence and record separate findings | No operational writes, approvals, impersonation or source-record alteration |

Role combinations require explicit approval, conflict review and scope controls. High-impact dual-control thresholds and emergency/break-glass access are not defined or authorised by this baseline.

## 6. Initial data-classification register

The five classes below are approved by D-070. The examples and initial handling rules are engineering mappings for review; they do not establish a lawful basis or retention period.

| Class | Typical information | Default access and handling |
|---|---|---|
| Public | Approved public company/profile fields, published product fields, public event metadata, public service descriptions | Anonymous read only for the exact approved public projection; no draft, evidence or private metadata leakage |
| Organisation-confidential | Membership records, internal organisation settings, draft listings, unpublished event proposals, organisation workflow metadata | Active authorised members of the owning organisation; staff access only through an assigned and justified case |
| Commercially sensitive | RFQs, supplier quotations, price/volume terms, buyer-supplier messages, PO snapshots, service quotes, negotiation and project commercial details | Owning organisation and explicit counterparties for permitted fields/versions; competitor and unrelated-tenant access denied |
| Personal data | Account identifiers, contact details, user activity, attendee identity, staff assignment and case-linked personal information | Minimum necessary for declared workflow; scoped by purpose, organisation/participant relationship and reviewed privacy requirements |
| Restricted evidence data | Supplier identity/corporate evidence, licences/certificates, beneficial ownership or other sensitive evidence, internal reviewer notes, complaints and restricted attachments | Assigned reviewer or separately approved staff access only; no public exposure; downloads/exports independently controlled and audited |

### 6.1 Lifecycle metadata required for every inventoried data item

The data inventory must record: data item and format; source (collected, generated, received or derived); declared purpose; accountable business owner; data class; subject and organisation scope; permitted roles/actions; recipients/processors; storage and processing locations; cross-border path; encryption/access requirements; audit events; retention trigger; archival/deletion rule; backup expiry/restoration treatment; legal-hold exception; and qualified review reference.

Retention periods remain **TBD pending qualified Uganda and relevant cross-border privacy/legal advice**. Cross-border processing/transfer is not approved by D-070 and must remain disabled until separately reviewed and approved. Deletion from live stores, search/indexes, replicas, exports, backups and legal holds must be designed as related but distinct controls.

### 6.2 Channel and data-path controls

| Path | Required control |
|---|---|
| Android and browser UI | Display only data already authorised by the server; do not treat client state as authority |
| API and direct object references | Object-level authorisation on every request; deny IDOR and stale-context access |
| Lists, search and discovery | Apply the same tenant, participant, publication and field scopes before results are returned |
| Files, previews and attachments | Authorise each read/download; short-lived access where appropriate; no public predictable paths |
| Exports and reports | Separate permission; minimise fields; record requester, purpose, scope and output event |
| Notifications/email | Revalidate recipient and organisation context; disclose minimal metadata, not sensitive bodies/attachments |
| Background jobs/webhooks | Use explicit service identity and scoped authority; idempotent processing; no inherited end-user privilege |
| Audit and diagnostics | Separate business audit from security telemetry and diagnostic logs; never log secrets or full sensitive payloads |
| Backups and restore | Protect backup access separately; preserve legal holds; test restoration and deletion/expiry behaviour |

## 7. Threat model and required controls

The following is an initial design threat register, not a completed penetration test or risk acceptance. Priority is a design priority, not a measured likelihood.

| ID | Threat / failure mode | Required design controls | Acceptance-test anchors | Priority / evidence status |
|---|---|---|---|---|
| T-01 | Cross-tenant IDOR through guessed IDs, stale links, API routes or cached content | Server-side object/tenant checks on every read/write; opaque error behaviour; cache isolation; attachment authorisation | J01-AT-002/011/012; J02-AT-002/006/012; J03-AT-002/010/011/015/016; J05-AT-002/011; J06-AT-004/005 | Critical design priority; implementation and negative tests outstanding |
| T-02 | Privilege escalation or customer/staff context confusion | Separate customer membership and staff assignment; explicit context; deny by default; server-side role/action checks; revocation handling | J01-AT-022; J02-AT-025; J03-AT-029; J04-AT-029; J05-AT-027; J06-AT-001/002/003/018/019/024/026 | Critical design priority; permission matrix and tests outstanding |
| T-03 | Supplier evidence or internal reviewer notes exposed publicly or to unrelated parties | Restricted-evidence class; case-linked reviewer scope; field/attachment filtering; no evidence in public projection or notifications | J01-AT-003; J02-AT-001/006/007/008/011/012/024; J06-AT-008/009 | Critical design priority; data inventory and tests outstanding |
| T-04 | RFQ, quote, clarification or trade-document disclosure to wrong counterparty | Owner plus explicit participant and recipient scopes; immutable version access; attachment-level checks; recipient revalidation | J03-AT-008/009/010/011/015/016/021/022/025; J04-AT-024/025; J05-AT-011 | Critical design priority; policy mapping and tests outstanding |
| T-05 | Staff overreach, unassigned browsing, impersonation or silent commercial intervention | Case/task assignment; purpose and time limit; independent approval for sensitive access; no impersonation; complete access audit | J05-AT-005/024/027; J06-AT-004/005/006/014/015/016/020 | Critical design priority; operational ownership and tests outstanding |
| T-06 | Public listing/event exposure before human approval or after unpublication/suspension | Explicit publication state; exact-version moderation; re-moderation on material edits; public projection; D-043 historical-record rules | J01-AT-014/015/016; J02-AT-015/016/017/018/019/023; J04-AT-007/008/031 | High design priority; category and moderation prerequisites outstanding |
| T-07 | Duplicate or ambiguous submission, invitation, service request or webhook processing | Idempotency keys or equivalent deduplication, stable operation identity, safe retry and outcome lookup | J01-AT-019; J03-AT-006; J05-AT-004; J04-AT-015 | High design priority; technical design and tests outstanding |
| T-08 | Sensitive data leakage through notification, export, logs, search or backups | Classification-aware minimisation; recipient/context revalidation; export approval; no sensitive payload logging; backup access and lifecycle controls | J02-AT-006/024; J03-AT-030; J04-AT-030; J05-AT-028; J06-AT-028 | High design priority; data-flow and specialist review outstanding |
| T-09 | Audit record tampering, incomplete attribution or unauthorised audit access | Append-only event semantics; separate write/read permissions; integrity checks; audit-access logging; no secrets/payloads | J01-AT-021; J02-AT-024; J03-AT-030; J04-AT-030; J05-AT-028; J06-AT-023/025/028 | High design priority; event schema and integrity design outstanding |
| T-10 | Unlawful or unsafe retention, deletion, legal hold or cross-border transfer | Data inventory; purpose-specific lifecycle; qualified legal/privacy review; transfer gate; backup/deletion/hold analysis | J04-AT-021; J06-AT-027; cross-cutting D-070 | Critical specialist dependency; no retention or transfer approval claimed |
| T-11 | Invalid provider callback or untrusted integration event changes business state | Authenticated provider callbacks, signature/issuer validation, idempotency, state transition checks and audit | J04-AT-014/015; J03-AT-006; J05-AT-004 | High design priority; provider not selected |
| T-12 | Session, membership or staff revocation does not take effect | Server-side membership/assignment lifecycle checks, session invalidation/revalidation and revocation audit | J01-AT-010/011/012; J06-AT-003/026 | High design priority; identity/session architecture open |

### 7.1 Initial risk ownership

Functional ownership is proposed only; no individual appointment is inferred.

- Identity, membership and tenant enforcement: security architect / platform engineering lead (named owner pending).
- Supplier evidence and reviewer controls: onboarding operations lead plus privacy/security adviser (named owner pending).
- RFQ, quotation and trade-record confidentiality: trade operations lead plus security architect (named owner pending).
- Staff case access and moderation: operations lead plus function owners (named owners pending).
- Data inventory, retention, transfers and deletion: privacy lead/adviser with security and domain owners (qualified advice and named owner pending).
- Audit integrity and review: security/control owner independent of operational writers (named owner pending).
- Provider callbacks and integration trust: integration/backend lead (provider and named owner pending).

## 8. Acceptance-test execution plan

The existing J01–J06 specifications contain 165 distinct acceptance scenarios. They remain design artefacts and are **NOT EXECUTED**. This baseline does not change their status.

Before execution, create isolated synthetic fixtures for at least two buyer organisations, two supplier organisations, multi-organisation membership, distinct customer/staff/auditor roles, assigned and unassigned cases, public/private/published/unpublished objects, versioned RFQs/quotes and synthetic restricted evidence. Do not use real customer, supplier or identity evidence.

For every run, record scenario ID, requirement/decision trace, environment, build/commit, fixture IDs, tester, date, expected and observed result, evidence reference, defect ID and retest result. A scenario blocked by unresolved policy remains Blocked; an unrun scenario remains Not Executed. CI checks of repository tooling are not product acceptance results.

### Priority execution waves

1. **Wave A — identity, membership and tenant isolation:** J01-AT-004–012 and J06-AT-001–007, 018–020, 023–026.
2. **Wave B — supplier evidence and publication:** J02-AT-001–013, 015–025, plus J01-AT-003/014–016.
3. **Wave C — RFQ, quotation and trade confidentiality:** J03-AT-001–030 and J04-AT-022–028.
4. **Wave D — staff operations and least privilege:** J05-AT-005/024/027 and J06-AT-004–028.
5. **Wave E — data lifecycle, audit and resilience:** J01-AT-019/021, J02-AT-024, J03-AT-030, J04-AT-014–021/030, J05-AT-004/028 and J06-AT-023/025/027/028.

These waves define execution order only. They do not imply that any scenario has passed or that all policy-dependent expected outcomes are approved.

## 9. Decisions and evidence still required

| Dependency | Required outcome | Current status |
|---|---|---|
| Detailed action/object/field/attachment permission matrix | Approved mapping for all ten roles, six journeys, object states and staff scopes | Draft work required; D-049/D-050 policy only |
| Object ownership and participant catalogue | Product/security/domain review of every object class and multi-party access rule | Logical baseline drafted here; specialist review pending |
| Data inventory and flow map | Actual data collection, processors, recipients, storage and transfer paths | Not complete |
| Data retention and deletion | Qualified Uganda and relevant cross-border privacy/legal advice; workflow-specific schedules | Not approved; no periods invented |
| Threat model | Named owners, likelihood/impact assessment, mitigations, residual risk and review | Initial threats listed here; formal assessment pending |
| Audit implementation design | Event schema, integrity, access, monitoring and review ownership | D-058 policy approved; technical design pending |
| Identity/session approach | Provider evaluation, MFA/recovery/session lifecycle and revocation design | Provider and detailed policy open |
| Backend/browser/database/hosting choices | Evidence-based technology comparison and separate product-owner decision | Open; no stack assumed |
| Operational owners | Named role holders, authority, availability and conflicts | Not evidenced; no appointments inferred |
| Product-owner design approval | Explicit approval or requested amendments to this design baseline | Pending |

## 10. Exit criteria for this design workstream

This design workstream may be marked complete only when:

- every private object class has an authoritative owner/subject, participant scope and permitted staff path;
- the detailed action/object/field/attachment permission matrix is reviewed against all ten roles and six journeys;
- the five data classes are mapped to actual data items and every item has purpose, owner, access, transfer and lifecycle metadata;
- a qualified privacy/legal review resolves the applicable retention, deletion and cross-border prerequisites without assumptions;
- the threat model has named owners, assessed risks, mitigations and explicit residual-risk dispositions;
- audit event and sensitive-access requirements are mapped to the relevant scenarios;
- all 165 acceptance scenarios have controlled execution states, with actual results and evidence only where runs occurred; and
- the product owner explicitly accepts the design baseline before implementation decisions are treated as approved.

**Current workstream status: DESIGN DRAFT PREPARED — REVIEW, EVIDENCE AND APPROVAL PENDING.**
