# Tradeshift Uganda — Decision Register

Status: approved project direction, 13 December 2026.

| ID | Decision | Locked direction |
|---|---|---|
| D-001 | Product identity | Tradeshift Uganda as a digital business-growth hub/platform |
| D-002 | Business model | Hybrid: software platform plus professional services delivered by Tradeshift |
| D-003 | Target market | SMEs and enterprise organisations |
| D-004 | Application delivery | One unified application and codebase with role-appropriate portals |
| D-005 | External providers | Deferred; initial services delivered by Tradeshift's own team |
| D-006 | Commercial model | Annual software subscriptions and individual service purchases; enterprise contracts also supported |
| D-007 | Minimum annual subscription | USD 200 |
| D-008 | Initial development | Primarily in-house |
| D-009 | Architecture | Modular-monolith direction with tenant-aware domain modules; concrete backend, database, data-access and hosting technologies remain subject to Month 1 evaluation and approval |
| D-010 | Initial delivery horizon | Six-month planning target, subject to scope and capacity |
| D-011 | Initial cash budget | USD 5,500 planning baseline, excluding salaries, office rent and major paid campaigns |

## Governance planning decision

Proposed company governance: three directors and one company secretary. This is a proposed governance arrangement, not evidence of incorporation or appointment. Confirm eligibility, qualification, filings, articles, shareholding and statutory requirements with a qualified Ugandan lawyer/company secretary and URSB.

## Deferred decisions

- Final company legal form, shareholding and beneficial ownership.
- Final brand/trademark permission and any relationship with the global Tradeshift brand.
- Final authentication provider and payment providers.
- Final hosting, database and storage vendors.
- Final pricing after customer interviews and willingness-to-pay validation.
- External provider marketplace design and launch timing.
- Final data retention, tax and contractual policies.

## Change control

Any change to a locked decision should be recorded here with date, rationale, impact and approval. Do not silently change commercial or architecture assumptions.


## Global Trade and six-month MVP decisions — 13 December 2026

| ID | Decision | Locked direction |
|---|---|---|
| D-012 | Strategic expansion | Add Global Trade as a core strategic division alongside Business Hub and Tradeshift Services |
| D-013 | Market orientation | Africa-focused buyer experience; globally open supplier participation |
| D-014 | Initial supplier corridor | Prioritise China for initial supplier recruitment, without excluding other countries |
| D-015 | Trade product scope | Supplier directory, evidence-based verification states, product catalogue, RFQs, quotations, buyer-supplier messaging and basic trade records |
| D-016 | Live commerce | Add Tradeshift Live for scheduled product/factory demonstrations tied to product listings |
| D-017 | Streaming architecture | Use a managed video provider behind an adapter; no proprietary video infrastructure in the six-month MVP |
| D-018 | Trade payments | No escrow, wallet, custody of buyer funds, payment guarantee or trade finance in the MVP |
| D-019 | Logistics | Initial directory/referral and manually updated milestones; no guaranteed freight prices or customs automation |
| D-020 | Trust | Supplier verification must state evidence scope/date and is not a guarantee of quality or fulfilment |
| D-021 | Six-month target | Pilot-readiness target 13 June 2027, subject to formal stage gates |
| D-022 | MVP launch | Curated, controlled pilot with selected categories and suppliers before broad public expansion |
| D-023 | Budget review | Earlier USD 5,500 baseline must be re-costed; expanded trade/video/legal/security scope is not yet proven affordable |

## Scope and approval guardrails
- One unified application and codebase remains the architecture decision.
- Buyer and supplier organisation contexts are distinct and server-authorised.
- No paid external provider, production deployment, public supplier commitment or payment custody is authorised merely by this roadmap.
- Category selection, supplier verification standards, legal terms, payment provider, streaming provider and final pricing require evidence and approval.
- The 13 June 2027 date is a target for a controlled MVP pilot, not a promise of a fully mature cross-border marketplace.

## Delivery governance and development workflow — 13 December 2026

| ID | Decision | Locked direction |
|---|---|---|
| D-024 | Governing project source | The Six-Month Vision Board and the current approved Development Roadmap govern all delivery. Review them at the start of every work session before planning or changing implementation. |
| D-025 | Development workflow | Start the implementation from scratch. Android Studio is the primary development IDE; Kotlin and Jetpack Compose are the Android application direction; PowerShell is the scripting and local execution workflow. |
| D-026 | Repository continuity | Keep `Pedurabo/TradeShift` on `main` current as the project record. Commit progress, decisions, evidence, risks, blockers and milestone status as work proceeds; verify each repository update. |
| D-027 | Milestone integrity | A milestone is complete only when every applicable roadmap exit criterion has been met and its evidence recorded in the repository. Otherwise report it accurately as not started, in progress or blocked. |
| D-028 | Scope discipline | Do not silently change the product goal, defer a committed roadmap outcome, substitute unrelated work or alter an approved direction. Record proposed changes and obtain the product owner's approval before adopting them. |

### Additional client-surface decision — 13 December 2026


| D-029 | Six-month client surfaces | Deliver Android access and the browser-based public, buyer, supplier, staff and admin experiences required by the existing Month 2 roadmap. Keep one product/repository and shared backend/domain rules; do not defer browser portals outside the six-month scope. Android Studio remains the primary IDE, with the necessary browser toolchain used within the same repository. |


### Superseded technology direction

The historical D-009 row previously named PostgreSQL and Prisma as if selected. That concrete technology selection is withdrawn: it is not an approved implementation decision. The retained architectural direction is a modular monolith with tenant-aware domain boundaries. Backend framework, database engine, data-access layer, hosting and the exact browser stack remain open for Month 1 evaluation and explicit approval. Do not carry forward the earlier Next.js/React/TypeScript/Prisma proposal by default. D-025 governs the Android Studio/Kotlin/Jetpack Compose/PowerShell development workflow; Android and browser client surfaces remain required by D-029.

### Milestone status discipline

Month 1 (foundation and validation) is the next scheduled stage and begins 14 December 2026. This governance update does not declare any roadmap milestone or exit gate complete. Record completion only after implementation or validation evidence satisfies the corresponding exit gate.



### Engineering freeze and DevOps-first delivery — 13 December 2026

| D-030 | Application development freeze | Pause application feature and product implementation while the engineering standards and CI/CD foundation are designed and established. Only repository governance, engineering standards, automated quality/security checks, and CI/CD work are in scope during this freeze. Resume application implementation only after the product owner approves the engineering foundation and the required CI gates are operational. |
| D-031 | DevOps-first integration strategy | Establish automated continuous integration before application feature development. Use pull-request validation, reproducible builds, automated tests, security/quality checks, artifact traceability and controlled release approvals. Continuous delivery must remain non-production by default; staging and production deployment require separately approved environments, credentials, gates and explicit authorisation. |
| D-032 | CI/CD technology | GitHub Actions is the proposed CI/CD orchestration because the authoritative source is GitHub. Confirm the exact workflow, runners, action versions, build matrix and any additional tooling against the approved Android/browser/backend architecture before implementation. No hosting, backend or deployment provider is selected by this decision. |
| D-033 | Engineering quality gates | No change is eligible for integration unless its applicable formatting/lint, static analysis, type/compile, unit/integration, security and build checks pass. Tests must be repeatable, isolated, and run against controlled test data; secrets must be stored in approved secret stores and never committed. Required status checks and branch protections must be verified in GitHub rather than assumed. |


### Development resumption and CI foundation boundary — 13 December 2026

| D-034 | Resume application development; stage CI/CD alongside implementation | The product owner accepts the repository-bootstrap CI as an initial engineering foundation sufficient to resume application development. This supersedes the application-development freeze in D-030. At the time D-034 was recorded, repository-bootstrap CI was established on PR #1 and awaiting explicit merge approval; PR #1 was subsequently merged into main on 13 December 2026 (merge commit c49adcbf4f3f081be77d081725004fb7a128add6). This is not a declaration that full CI/CD is complete. Add and enforce Android, browser, backend, shared-contract and database checks as their approved architecture and real application scaffolds are delivered. Keep artifact publication, staging and production delivery separately gated; production remains unauthorised without explicit approval. |


### Weekly delivery planning — 13 December 2026

| ID | Area | Decision |
|---|---|---|
| D-035 | Weekly roadmap and delivery cadence | Break the six-month plan into explicit weekly work packages with dates, deliverables, dependencies, acceptance criteria and month-end gates G1–G6. Use Monday planning, midweek demonstration/security review and Friday evidence/risk review. Weekly dates are planning windows, not completion claims. A task or gate is complete only when acceptance evidence is recorded. This operationalises existing scope and does not approve a technology selection, budget change or release. |


### Week 1 governance baseline — 13 December 2026

| ID | Area | Decision |
|---|---|---|
| D-036 | Week 1 baseline reconciliation | Use `docs/product/WEEK_1_SCOPE_AND_JOURNEYS.md` as the draft working baseline for Week 1 review of MVP scope, exclusions, user journeys, role boundaries and acceptance evidence. It is a review artefact, not final product-owner sign-off. No technology/provider selection, budget change, legal determination or milestone completion is implied. Record accepted changes and decisions through the normal repository pull-request process. |



### J-01 buyer organisation membership and registration boundary — 13 December 2026

| ID | Area | Decision |
|---|---|---|
| D-037 | Buyer organisation membership | A user who creates a buyer organisation becomes its initial Buyer owner/admin. A user joining an existing buyer organisation must be invited or have a join request approved by an existing authorised Buyer owner/admin. Registration alone does not grant membership. Buyer owner/admin users may invite, approve and remove members within their organisation. Membership invitations, approvals, creation and removals are auditable. This is a business-rule decision; it does not select an identity provider, account recovery/MFA design, technical implementation or final permission matrix. |
| D-038 | J-01 public discovery and registration boundary | Visitors may browse public supplier profiles and published products without an account. An account is required to save suppliers/products to a personal shortlist. Creating or submitting an RFQ requires an account and approved membership in the relevant buyer organisation. Public visitors cannot access private buyer or supplier information. This does not define minimum buyer-organisation profile fields, saved-list MVP priority, identity provider or technical implementation. |


### J-01 buyer organisation profile, creation, public disclosure and operational safeguards — 13 December 2026

| ID | Area | Decision |
|---|---|---|
| D-039 | Minimum buyer organisation profile | Before creating an RFQ, a buyer organisation must have an organisation name, country of operation and organisation type. Additional profile information may be collected progressively. A universal documentary verification prerequisite is not established by this decision. |
| D-040 | Buyer organisation creation eligibility | Any registered user may create a buyer organisation. Duplicate detection and abuse controls apply. Organisation creation does not, by itself, establish that the organisation is verified or legally validated. |
| D-041 | Saved suppliers and products | Personal saved lists/shortlists are a Should-have capability, not a launch-critical MVP requirement. If provided, saving requires an account in accordance with D-038. |
| D-042 | Public supplier review disclosures | Public supplier profiles may display review status, review scope, category and last-reviewed date. Supporting evidence and internal reviewer notes remain non-public. Public review information must not imply a guarantee of supplier quality or regulatory compliance. |
| D-043 | Supplier suspension and listing unpublication effects | Existing RFQs and historical quotations are preserved. Unpublished products are removed from public discovery. A suspended supplier cannot begin new participation or perform relevant new commercial actions. Affected buyers are notified, and authorised access to historical records is retained. Detailed transition and notification rules remain to be specified. |
| D-044 | Buyer registration and RFQ abuse safeguards | Email verification is required before buyer-private activity. Launch safeguards must include controls for registration/RFQ abuse, duplicate organisation detection, user reporting and staff review. Exact thresholds, mechanisms and operational procedures remain for subsequent design. |

These are product/business-rule decisions only. They do not select identity, verification, messaging or other technical providers; prescribe a technical implementation or detailed permission matrix; establish legal verification or regulatory compliance; approve retention periods, service levels, budget, paid provisioning, application implementation or deployment. Any legal interpretation or statutory requirement remains subject to qualified specialist review.

### J-01 exception handling, operational ownership and acceptance evidence — 13 December 2026

| ID | Area | Decision |
|---|---|---|
| D-045 | J-01 exception outcomes | A pending buyer-organisation membership request grants no buyer-private access; a denied request may be followed by a new request or invitation, subject to the organisation's applicable process. A user acting in the wrong organisation context must switch to an organisation in which they hold valid membership; records must never be silently transferred or exposed across organisations. Supplier suspension and product unpublication follow D-043: preserve authorised historical records, restrict new participation/actions as applicable, remove unpublished products from public discovery and notify affected buyers. A saved RFQ draft remains private and is not an issued RFQ until explicitly submitted. Submission failures must communicate an unambiguous outcome where possible; retries must not create duplicate RFQs, and the user must be able to establish whether submission succeeded. Where no suitable supplier is found, the buyer may revise the search or retain work as a draft; private supplier information must not be exposed. Duplicate or suspicious organisation signals are referred for review and are not, by themselves, proof of fraud or grounds to disclose another organisation's private details. |
| D-046 | J-01 operational responsibility boundaries | Buyer owner/admin users manage invitations, membership approvals and removals within their organisation. Onboarding reviewers own supplier application/review decisions within their assigned scope. Moderators own public listing/content moderation. Customer-success/trade-support staff handle customer support and escalation within authorised scope. Platform administrators handle exceptional platform operations and do not thereby acquire routine commercial decision authority. Auditors have authorised read-only access to relevant audit evidence. These are responsibility boundaries, not a detailed permission matrix or staffing/service-level commitment. |
| D-047 | J-01 acceptance evidence | J-01 cannot be declared complete until review/test evidence demonstrates: public visitors cannot access private buyer/supplier records; registration alone and pending/denied membership do not grant existing-organisation access; multiple organisation contexts do not expose records across organisations; D-043 suspension/unpublication outcomes are respected; RFQ draft/submission/retry handling preserves ownership and avoids duplicate submissions; and consequential membership/RFQ actions are auditable. Evidence must be recorded before the journey is marked complete. |

These are product and operational-boundary decisions only. They do not select technical mechanisms or providers; define a detailed permission matrix, state machine or notification wording; set escalation time limits, service levels or retention periods; establish legal conclusions; approve a budget, paid provisioning, application implementation or deployment. Security, privacy, technical and legal design work remains subject to the relevant Month 1/Week 2 review and qualified specialist input where required.


### Week 1 governance and decision accountability — 13 December 2026

| ID | Area | Decision |
|---|---|---|
| D-048 | Decision accountability and approval ownership | Adopt a single product-owner approval authority with explicitly assigned functional accountability and specialist advice. The product owner is the final authority for product direction, scope, priorities, cross-journey business policy, changes to the approved baseline, product-decision approval and journey acceptance. A delivery lead/coordinator maintains plans, dependencies, evidence, risks and status but does not self-approve product scope, policy or gates. Functional/operational owners are accountable for procedures, capacity and readiness within explicitly assigned functions. Qualified specialist advisers provide advice and identify professional/legal constraints within their competence; their advice is not silently replaced by product approval. An engineering/architecture lead evaluates technical options, documents trade-offs and assures engineering quality within approved direction. Role holders, authority limits, availability and any delegated limits must be explicitly confirmed; no named appointments are made by this decision. A person may cover multiple functions only where the product owner records the assignment and assesses conflicts/separation-of-duty risks. This decision does not constitute a company/board appointment, employment relationship, professional appointment, legal delegation, spending authority, provider selection or implementation authorisation. |
 


### Week 1 organisation roles and responsibility boundaries — 13 December 2026

| ID | Area | Decision |
|---|---|---|
| D-049 | Organisation roles and responsibility matrix | Approve the ten-role responsibility matrix in [W1-OD-002 role responsibility review](product/WEEK_1_W1_OD_002_ROLE_RESPONSIBILITY_REVIEW.md): Visitor, Buyer owner/admin, Buyer member/procurement officer, Supplier owner/admin, Supplier sales member, Onboarding reviewer, Moderator, Customer-success/trade-support staff, Platform administrator and Auditor. Keep buyer, supplier, public and staff contexts distinct; require explicit organisation membership or staff assignment and active context for protected actions; deny by default; scope staff access to assigned function/case and minimum necessary information; preserve separation between supplier verification, listing moderation, support, platform operations and audit; keep auditors read-only. Membership administration remains with the respective organisation owner/admin, consistent with D-037. Platform administration does not confer commercial, verification or moderation authority. Multi-role access requires explicit assignment and conflict review; exceptional access requires documented approver, purpose, minimum scope, time limit and audit. This is a product-level responsibility decision, not a technical permission specification, named appointment, employment or legal delegation. The proposed additional commercial submission/award approval controls, dual approval thresholds, emergency access and detailed content-access rules remain subject to separate decisions and specialist review. Security review and relevant operational/privacy/legal review remain required before implementation; no implementation or deployment is authorised. Approved by the product owner on 13 December 2026. |

### Week 1 object ownership and tenant isolation — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-050 | Object ownership and tenant isolation | Adopt the explicit mixed ownership model in [W1-OD-003 object ownership and tenant isolation review](product/WEEK_1_W1_OD_003_OBJECT_OWNERSHIP_TENANT_ISOLATION_REVIEW.md): private business records are organisation-owned by default; genuinely personal records remain explicitly user-owned; multi-party workflows have one authoritative owner plus explicit participant and field/attachment scopes; staff access requires a separate case/task assignment, stated purpose and minimum necessary scope. Require active authorised organisation context for customer actions; mismatched, missing, stale or unauthorised context fails closed. Apply consistent object-level authorisation to direct identifiers, lists/search, attachments, exports, notifications, background jobs, integrations and audit interfaces. Do not infer access from role, record creation, another organisation membership or knowledge of an identifier. Preserve historical access only for explicitly authorised parties and staff with a continuing purpose, subject to separately approved retention/deletion/legal-hold rules. Do not silently transfer ownership or broaden participants. This is a product-policy decision, not a database/API/security implementation specification; security, domain/operations and privacy/legal review plus a negative cross-tenant test plan remain required before technical design and implementation. No implementation, customer-data processing or deployment is authorised. Approved by the product owner on 14 December 2026. |

### Week 1 initial pilot destination market — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-051 | Initial pilot destination market | Uganda is the sole initial destination market for the first controlled Global Trade pilot. China remains the priority initial supplier-recruitment corridor under D-014; this does not restrict supplier participation to China. Expansion to any additional African or other destination market requires separate market validation, qualified legal/trade review and product-owner approval. This decision does not select pilot product categories, approve any individual product or supplier, establish import/export legality, authorise transactions or customer commitments, or approve production deployment. Approved by the product owner on 14 December 2026. |

### Week 1 pilot product categories and restricted-category baseline — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-052 | Initial pilot category priorities and category-boundary baseline | Prioritise for buyer-demand and supplier-availability validation: (1) non-electrical household and general-use goods; and (2) packaging and ordinary business/office supplies. Basic textiles and apparel are retained as a reserve candidate, not a current priority category. These are the selected category priorities for validation, not authorisation to publish listings or trade. Adopt the proposed enhanced-review category approach as an interim product-policy baseline: products with heightened safety, licensing, certification, provenance or regulatory exposure require documented specialist clearance before any listing is accepted. Adopt the proposed prohibited-category baseline, including illegal goods, prohibited weapons-related goods, illicit substances, explosives and unlawfully traded hazardous materials, controlled military/restricted dual-use goods absent a separately approved lawful process, counterfeit/stolen/unlawfully obtained goods, prohibited wildlife products, prohibited-party/sanctioned activity and goods whose lawful origin or trade eligibility cannot reasonably be established. The examples are a screening baseline, not an exhaustive legal classification. Uganda remains the sole initial destination market under D-051; China remains the priority supplier-recruitment corridor under D-014. Before any category is opened, complete buyer-demand and supplier-availability evidence, category-specific evidence requirements, operational-capacity assessment and qualified legal/trade review. Specialist review may refine, narrow or require additional restrictions. No individual product, supplier, transaction or destination-market expansion is approved by this decision. No legal determination, supplier commitment, production deployment or paid provisioning is authorised. Approved by the product owner on 14 December 2026. |


### Week 1 supplier onboarding evidence framework — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-053 | Supplier onboarding evidence framework | Approve the risk- and category-based supplier evidence framework with a small common supplier baseline, as set out in [W1-OD-005 supplier onboarding evidence framework review](product/WEEK_1_W1_OD_005_SUPPLIER_ONBOARDING_EVIDENCE_REVIEW.md), subject to these safeguards: (1) evidence requirements are proportionate to supplier type, product/category, risk and relevant jurisdictions; (2) each evidence item records its purpose, applicability, subject/scope, source, verification actually performed, validity, limitations, reviewer and outcome; a supplier-provided copy must not be described as independently verified unless an independent check was performed; (3) controlled alternatives and exceptions must be documented, preserve the requirement's purpose and never bypass a legal prohibition or specialist-confirmed mandatory requirement; (4) missing, expired, unreadable, inconsistent or out-of-scope evidence is handled explicitly, with escalation where appropriate; (5) re-review is triggered by relevant expiry, material supplier/product/source/jurisdiction changes, adverse information or changed requirements; and (6) evidence and internal reviewer notes remain private by default, with collection, access and lifecycle controls subject to qualified privacy/legal review. Supplier document review is not a guarantee of product quality, safety, authenticity, legality, regulatory compliance, solvency or fulfilment. This is a product-policy framework only: category-specific evidence matrices, qualified legal/trade and privacy review, reviewer procedures, access/audit controls and synthetic test evidence remain required before operational use. It does not approve a supplier, product, category opening, listing, transaction, public verification badge, technical implementation, paid provisioning or production deployment. Approved by the product owner on 14 December 2026. |


### Week 1 supplier review outcomes and public meaning — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-054 | Supplier review outcomes and public meaning | Approve the scoped multi-state supplier-review model and public-disclosure safeguards in [W1-OD-006 supplier review outcomes and public meaning](product/WEEK_1_W1_OD_006_SUPPLIER_REVIEW_OUTCOMES_PUBLIC_MEANING_REVIEW.md). Internal workflow states distinguish draft, submitted/pending, needs information, under review/referred, approved in stated scope, rejected/not approved, withdrawn, suspended, expired and appeal/correction/re-review. A positive public status, only where a supplier profile is independently eligible for public discovery, uses “Supplier review completed — [stated scope]” with category and last-reviewed date under D-042; it must not be an unqualified “Verified” claim and must carry clear limitations. Supporting evidence, personal data, reviewer notes, complaints, referral details, rejection reasons and appeal submissions remain private by default. Rejection is not itself a finding of fraud or illegality; expiry means the prior review is no longer current; suspension is an interim inactive state, not a final adverse finding. Rejected/withdrawn applications are not public by default; public suspension/expiry disclosure requires documented necessity and qualified legal/privacy review. Supplier review remains separate from listing moderation; supplier approval never publishes a product. Preserve original decisions and provide traceable correction, appeal and re-review; reinstatement requires a new authorised decision. Apply D-043 to suspension/unpublication and preserve authorised historical RFQs and quotations. Exact validity periods, appeal windows, service targets, detailed expiry effects and named decision authorities remain open pending qualified legal/privacy review, operational-capacity evidence and further product-owner approval where needed. This is product policy only: it does not approve a supplier, product, category opening, listing, transaction, public disclosure of confidential reasons, technical implementation, paid provisioning or production deployment. Approved by the product owner on 14 December 2026. |


### Week 1 listing and product moderation — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-055 | Listing and product moderation | Approve mandatory pre-publication human moderation for every new listing during the initial controlled pilot. No listing is publicly discoverable until an authorised moderator explicitly approves the exact submitted version and applicable category scope. Supplier review and listing moderation are separate decisions: D-054 supplier-review completion does not approve a product, and listing approval does not verify a supplier or guarantee product attributes. Apply D-052 category boundaries; candidate categories are not thereby opened, and heightened-risk categories require documented specialist clearance and approved category-specific evidence before any listing is considered. Require versioned, attributable moderation outcomes, re-review after material changes, documented correction/appeal and controlled restoration, role separation and conflict management. AI may assist triage/completeness checks but may not autonomously approve, publish, reject, suspend, restore or make final legal/compliance determinations. Apply D-043 suspension and historical-record protections. Public content must not expose confidential evidence, personal data, reviewer notes, reporter identity or allegations, and must not imply guarantees of quality, safety, authenticity, legality, certification, delivery or fulfilment. This is pilot product policy only; it does not open any category or approve any supplier, product, listing, transaction or destination, make a legal determination, approve category evidence matrices or operational procedures, authorise implementation, paid provisioning or production deployment. Qualified legal/trade and privacy review, category-specific evidence matrices, moderation capacity/authority, notices, state-transition procedures, audit/access controls and synthetic acceptance tests remain prerequisites before operational use. Approved by the product owner on 14 December 2026. |


### Week 1 staff role lifecycle and separation of duties — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-056 | Staff role lifecycle and separation of duties | Approve W1-OD-008's recommended named, individually attributable, purpose-limited, assignment-scoped and time-bounded staff access model. Every grant requires a documented business purpose, specific role and scope, authorised non-self approver, effective date and review/expiry point. Separate onboarding review, listing moderation, customer/trade support, platform administration and audit; multiple roles require documented need, explicit approval and conflict assessment. Require independent second-person approval for high-impact privileges and defined high-impact actions. Require conflict declarations, recusal/reassignment and restricted handling; risk-based periodic recertification; reassessment for role/scope changes; no silent renewal; prompt suspension/revocation when need or eligibility ends, with removal confirmed across application and connected access paths. Reinstatement requires fresh approval and review. Do not enable emergency/break-glass access without a separate decision and safeguards. This is product policy only: it appoints no staff, establishes no employment or statutory authority, grants no access, selects no identity provider or technical IAM design, and does not approve implementation, paid provisioning or production deployment. Role/permission and approver matrices, HR/employment and privacy/security review, operating procedures, audit design, revocation evidence and synthetic acceptance tests remain prerequisites before operational use. Approved by the product owner on 14 December 2026. |


## D-057 — Staff access to sensitive content — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-057 | Staff access to sensitive content | Approve W1-OD-009's case-linked, purpose-limited, least-privilege staff access policy. Every inspection of private messages, quotations, supplier evidence, customer records, trade documents or other sensitive content must be linked to a recorded case/task or other explicitly authorised operational purpose, with a named requester and bounded record/field/attachment scope. Prefer metadata or redacted excerpts where sufficient. Require independent non-self approval for defined sensitive classes, cross-party content, bulk access and downloads/exports. Staff access must not bypass D-050 organisation ownership, tenant isolation or participant/attachment scopes; role assignment or case linkage alone does not grant blanket access. Preserve D-046/D-056 separation of onboarding review, moderation, support, platform administration and audit; technical administrator status grants no routine content access. Prohibit staff impersonation, silent content/decision alteration and unrecorded commercial intervention. Audit successful and denied requests, purpose, case, requester, approver where required, target, scope, view/download/export, changes, expiry and revocation without placing sensitive content in logs. Minimise notifications and prevent disclosure through previews or unintended recipients. Access expires on case closure, assignment end, eligibility change or approved time limit, whichever occurs first; extensions require fresh approval. Emergency/break-glass content access is not authorised without a separate decision and safeguards. This is product policy only: it grants no staff access, establishes no lawful basis for processing, determines no statutory retention period, appoints no staff, authorises no external disclosure, selects no technical implementation, and does not approve paid provisioning or production deployment. Data classification, record/field/attachment access matrix, qualified Uganda and relevant cross-border privacy/legal review, security architecture and audit review, staff procedures, monitoring ownership and synthetic negative tests remain prerequisites before operational use. Approved by the product owner on 14 December 2026. |


## D-058 — Audit event catalogue and evidence governance — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-058 | Audit event catalogue and evidence governance | Approve W1-OD-010's central, append-only business audit event model, complemented by separately governed security telemetry and operational diagnostics. Audit the cross-journey events covering identity, authentication and membership; supplier evidence/review; listing moderation/publication; RFQs, invitations, quotation versions and buyer decisions; restricted-content access; Live event moderation/consent/replay access; service quotes/projects/deliverables; staff privilege and platform operations; audit-log access; retention/legal-hold changes; backup/restore and incident actions. Use a versioned minimum event envelope recording event ID/type/action/outcome, actor and delegated role/context, organisation/tenant/participant context, target object and version, case/workflow/correlation reference, trusted timestamps, source, reason/approval reference and bounded access/change scope as applicable. Record source/version references and necessary metadata, not full message/document/evidence/quotation content, credentials, secrets or unnecessary personal data. Make events append-only to ordinary application roles; corrections are new attributable events. Require integrity protections, segregated write/read authority, audit of audit-log searches/exports, periodic integrity verification, read-only auditor access, assigned review ownership, escalation/investigation and evidence-preservation procedures. Keep business audit, security telemetry and diagnostics separate by purpose, access and retention. Do not set universal retention or legal-hold periods until qualified Uganda and relevant cross-border privacy/legal review defines the applicable requirements. This is product policy only: it selects no database, event bus, SIEM, logging vendor, cloud provider, cryptographic mechanism or retention duration; establishes no lawful basis or statutory compliance; appoints no auditor or operational owner; and does not authorise implementation, paid provisioning or production deployment. Cross-journey event catalogue, schema/versioning, security architecture, audit access matrix, privacy/legal review, named review ownership, procedures, alert thresholds and synthetic tamper/access/leakage/retention/restore tests remain prerequisites before operational use. Approved by the product owner on 14 December 2026. |


## D-059 — RFQ visibility and supplier access — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-059 | RFQ visibility and supplier access | Approve buyer-directed, invitation-only RFQs for the initial controlled pilot. Public visitors may browse eligible public supplier profiles and published listings under D-038 and D-042/D-054, but public discovery does not expose RFQs, buyer sourcing requirements, invitations, quotations, clarification threads or private attachments. An authenticated buyer member with the required permission, acting in the correct buyer-organisation context, prepares and explicitly submits the RFQ and selects each supplier organisation to invite. Only specifically invited, eligible supplier organisations and their currently authorised representatives may access the RFQ content expressly shared with that invitee. A buyer may invite multiple eligible suppliers, but each supplier sees only its own invitation and shared RFQ scope; invitees do not see competing supplier identities, invitation/response status, quotations, private clarifications or buyer deliberations. Supplier access is organisation-specific, scoped, authenticated and rechecked on protected operations, including attachment access; identifiers or forwarded links are not credentials. No public/open RFQ index, open response pool, anonymous access, supplier self-enrolment or automatic broad distribution is permitted in the initial pilot. Eligibility must be checked against D-052 category boundaries and D-054 supplier review scope/status; this decision opens no category and approves no supplier. Revocation, expiry, closure, supplier ineligibility and membership changes must restrict future access/actions under the approved rules while preserving authorised historical records and D-043 protections. Exact invitation/expiry/reissue, RFQ edit-after-issue, late-response, retention and transition details remain subject to W1-OD-012 and specialist review. A curated staff-assisted candidate shortlist may be considered only as a separately authorised operational aid; buyer selection and explicit invitation remain required, and staff may not disclose RFQs or bypass D-050, D-056 or D-057. A controlled discovery pool is deferred until separately approved after buyer/supplier research, supplier availability, eligibility and field-level disclosure matrices, threat/privacy review, operational capacity and synthetic negative tests. This is product policy only: it creates no RFQ, supplier invitation or transaction; makes no legal/privacy compliance determination; establishes no lawful basis or retention period; appoints no staff; selects no technical provider; and authorises no implementation, paid provisioning or production deployment. Approved by the product owner on 14 December 2026. |


### Week 1 RFQ fields, attachments and lifecycle — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-060 | RFQ fields, attachments and lifecycle | Approve the structured-core RFQ model with category-specific optional fields for the initial controlled pilot. Require buyer confirmation of the final RFQ version, recipient organisations, shared attachments and timezone-aware response deadline before issue. Keep attachments private and scoped to explicitly invited, eligible supplier organisations and authorised representatives under D-050 and D-059. Treat each issued RFQ version as immutable; material changes create a new version with a change summary and consistent notice to all active invitees. Preserve prior versions, invitation history, deadlines and submitted responses. Extensions must be explicit, attributable and consistently applied to active invitees; material changes affecting response preparation require a fair deadline extension/reset. Closing or withdrawing an RFQ must be explicit and attributable, notify affected invitees and preserve authorised history. Default to no submission or replacement after deadline; no late response may be silently accepted or compared as an ordinary on-time quote. Supplier invitation decline and supplier-initiated quote withdrawal must be explicit, attributable states rather than silent deletion. Exact file types/size/count limits, malware controls, retention/deletion periods, detailed state transitions and any late-response exception require specialist review and further specification. This is product policy only: it opens no category, approves no supplier/RFQ/transaction, establishes no lawful basis or legal compliance, selects no provider or technical architecture, sets no file limit or retention period, and authorises no implementation, paid provisioning or production deployment. Approved by the product owner on 14 December 2026. |

## D-061 — W1-OD-013 quotation revisions, clarifications and comparison

**Approved by the product owner on 14 December 2026 for the initial controlled pilot.** Adopt structured supplier quotations with immutable, attributable submitted versions tied to the exact RFQ version answered; supplier-private editable drafts; explicitly scoped private buyer–supplier and buyer-authored common clarifications; supplier-stated currency, unit, quantity basis and validity; factual side-by-side comparison of submitted information without automated ranking, scoring or winner recommendations; explicit supplier withdrawal; and explicit buyer outcomes of selected, partially selected, no award, cancelled or evaluation pending. Preserve prior quote versions and attributable history. Do not silently convert currencies, infer taxes/duties/freight, normalise unlike units or disclose one supplier's private response to another. Clarification cannot silently amend an RFQ or enable undisclosed post-deadline repricing; material RFQ changes follow D-060, and any reopening must be explicit and consistently communicated. Split awards require explicit line/scope/quantity allocation. A sourcing outcome is not a signed contract, purchase order or payment instruction; J-04 remains separately governed.

**Prerequisites remain:** buyer/supplier research and sample quotations; approved pilot-category field matrix; field-level disclosure and attachment/notification/export controls; finance review of currency, units, arithmetic and commercial presentation; qualified Uganda and relevant cross-border legal/privacy review; security review and synthetic negative tests; and approved decision-authority/conflict rules. No FX provider, exchange-rate source or conversion policy, retention period, statutory/legal compliance determination or technical architecture is selected. This product-policy decision opens no category, approves no supplier, quotation, award, RFQ or transaction, and authorises no implementation, paid provisioning or production deployment.


### W1-OD-014 — Tradeshift Live event governance — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-062 | Tradeshift Live event governance | For the initial controlled pilot, a supplier may propose a live demonstration only when linked to an eligible supplier profile and approved listing. A designated Tradeshift event owner approves event scope, schedule and intended audience before publication. Supplier presentation and Tradeshift moderation are separate responsibilities; presenters cannot approve their own events. Attendance is restricted to explicitly eligible or invited participants. Conduct rules, prohibited content, reporting, removal and incident escalation must be defined before events begin. Hosting a demonstration is not an endorsement or guarantee of supplier, product, claims or transaction. Recording and replay remain off by default and require separate W1-OD-015 approval and appropriate privacy/legal review. This is product policy only: it selects no video provider, grants no staff appointment/access, creates no service commitment, authorises no recording, implementation, paid provisioning or production deployment. Event operating procedures, audience eligibility, moderation capacity, privacy/security review and synthetic lifecycle tests remain prerequisites. |


### W1-OD-015 — Recording, consent and replay — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-063 | Tradeshift Live recording, consent and replay | For the initial controlled pilot, recording and replay are disabled by default. No recording may begin without prior qualified privacy/legal approval and affirmative consent from all participants whose consent is required. Participants must receive clear notice of purpose, scope and intended audience; recording state must remain visible; refusal/withdrawal must be supported; and the live demonstration must remain usable without recording. If separately approved, replay access is limited to authorised participants and the approved purpose. Storage location, access controls, retention/deletion, participant rights and cross-border processing must be reviewed and approved before recording is enabled. No automatic publication, public replay links or unrestricted downloads. D-063 is product policy only: it does not select a provider, authorise recording/replay functionality, establish lawful basis or legal compliance, set retention periods, or authorise implementation, paid provisioning or production deployment. Consent UX, data-flow, security, retention and deletion design and access tests remain prerequisites. |


### W1-OD-016 — Purchase-order snapshots and trade milestones — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-064 | Purchase-order snapshot and trade milestone integrity | For the initial controlled pilot, a PO snapshot is a dated record of information submitted or confirmed by an authorised buyer or supplier representative, linked to the relevant RFQ, quotation and exact versions. Record submitter, organisation, authority/context, timestamp, source documents and subsequent changes. Preserve prior snapshots and attributable change history; do not silently overwrite confirmed records. Distinguish buyer-issued, supplier-acknowledged, amended, disputed and cancelled records. Milestones use explicit states: reported, evidence submitted, reviewed, disputed or not confirmed; identify reporting party and supporting evidence. Do not label a milestone externally verified without a defined evidence source and authorised review. A PO snapshot is not proof of payment, escrow, shipment, customs clearance, legal contract formation or fulfilment. D-064 is product policy only: it does not establish legal effect, appoint reviewers, define a complete technical schema, select an ERP/integration/provider, authorise payment custody, or approve implementation, paid provisioning or production deployment. Trade-operations examples, buyer/supplier review, legal/finance wording review, milestone evidence matrix, authority rules and synthetic lifecycle tests remain prerequisites. |


### W1-OD-017 — Business Hub managed-service catalogue and capacity — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-065 | Business Hub managed-service catalogue and delivery capacity | For the initial controlled pilot, Tradeshift will offer only a short, curated catalogue of services that its in-house team can evidence it has the skills and capacity to deliver. Each service must define its customer outcome, scope, exclusions, required customer inputs, deliverable examples, delivery dependencies and an accountable internal capacity owner. Before accepting a request, the owner must confirm capability, availability, dependencies and a feasible delivery plan; no service commitment is created by catalogue publication or an enquiry alone. Requests outside the approved catalogue or available capacity are clarified, declined or deferred for later review. No external provider marketplace is implied. Annual software subscription entitlements remain separate from separately purchased services. Avoid promising dates, service levels or outcomes until scope, resources and dependencies are confirmed. D-065 is product policy only: it approves no specific service, price, staffing appointment, external provider, customer engagement or delivery commitment, and does not authorise implementation, paid provisioning or production deployment. A service catalogue, capability/capacity assessment, customer discovery, costing, operational ownership, and legal/commercial review remain prerequisites before any service is offered operationally. |


### W1-OD-018 — Service quotation and commercial authority — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-066 | Service quotation and commercial authority | Separately purchased services require a written, versioned quotation stating scope, deliverables, acceptance criteria, assumptions, exclusions, customer responsibilities, price and stated currency, tax treatment subject to qualified finance/tax review, validity, schedule assumptions, and cancellation/change terms subject to qualified legal review. Only a customer user with an explicitly approved commercial-approver role may accept a quotation. The USD 200/year software-subscription planning minimum does not establish a minimum service price. Payment collection and any payment-provider support are not enabled or implied by this decision and require separate approval. Automated service pricing is not adopted before service costing is validated. D-066 is product policy only: it does not approve a service, price, tax treatment, legal terms, payment method/provider, customer quotation or commitment, or implementation, paid provisioning or production deployment. A validated service cost model, finance/tax review, legal review, delegation-of-authority matrix and customer usability review remain prerequisites. |


### W1-OD-019 — Service scope changes, deliverable acceptance and closure — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-067 | Service scope changes, deliverable acceptance and closure | For separately purchased Business Hub services, material changes to scope, price, timing or deliverables require an explicit, versioned change request. Preserve the originally accepted scope and quotation; record the proposed change, reason, impact, revised deliverables/schedule/price where applicable, affected quotation and project versions, and the identities/authority of requesters and approvers. Obtain approval from the authorised customer commercial approver and the appropriate Tradeshift authority under a separately defined delegation-of-authority matrix before treating changed work as agreed or commencing it. Deliverables are versioned and linked to the agreed scope; only an authorised customer reviewer may record acceptance or request changes, with attributable timestamps and reasons. Disputes and rework requests remain explicit states and must not silently overwrite prior submissions or decisions. Deemed acceptance by silence, elapsed time or inactivity is not adopted unless qualified legal review and a further explicit product-owner decision approve its wording and operation. Closure records delivered, accepted, outstanding, disputed and cancelled items and the parties' recorded status; closure alone does not prove payment, waive unresolved rights or establish legal discharge. D-067 is product policy only: it does not establish legal effect, final contract terms, statutory acceptance rules, response deadlines, pricing thresholds, authority appointments, payment handling, a service catalogue, implementation, paid provisioning or production deployment. Service delivery procedures, customer approver matrix, delegation-of-authority matrix, qualified legal review, sample change/deliverable lifecycle, audit mapping and synthetic tests remain prerequisites. |

### W1-OD-020 — Staff queues, assignment and escalation coverage — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-068 | Staff queues, assignment and escalation coverage | Adopt a hybrid operational queue model: shared intake where appropriate, routed into separate controlled specialist queues for supplier onboarding/review, listing moderation, customer/trade support, Business Hub service delivery, and security/privacy escalation. Assign or reassign cases only to staff with the applicable approved role and case scope; record assignment/reassignment actor, reason, time, queue, responsible owner and any resulting access change. Define case priorities, escalation criteria and named queue ownership before operational use. Unassigned and high-risk cases must be visible to the designated queue owner for triage. Do not publish or promise response-time SLAs until staffing, operating hours, holiday coverage and escalation capacity are validated. Preserve functional separation and D-056/D-057 least-privilege, case-linked access; routing to a queue does not itself grant content access or authority. D-068 is product/operating policy only: it appoints no staff, establishes no staffing levels, operating hours, response deadlines, SLA, legal duty or technical queue provider, and authorises no implementation, paid provisioning or production deployment. Case taxonomy, staffing/capacity and rota, queue ownership, escalation map, qualified employment/privacy/legal review where relevant, audit mapping and dry-run evidence remain prerequisites. |

### W1-OD-021 — Notifications and retry behaviour — 14 December 2026

| ID | Area | Decision |
|---|---|---|
| D-069 | Notifications and retry behaviour | Adopt authenticated in-app notifications with complementary minimal email notifications. Maintain a versioned event-to-recipient matrix defining eligible recipients and event scope. Revalidate organisation membership, role, object-level access, active organisation context and notification eligibility at send time; membership or permission changes must prevent future unauthorised disclosure. Generic email/push content must not contain private quotations, supplier evidence, messages, RFQs, support-case content or other sensitive business details; direct recipients to authenticated views. In-app views are the authoritative location for sensitive notification details. Push notifications are deferred pending notification-preference, device-security and privacy review. Use unique event identifiers, idempotent processing and deduplication so retries cannot create duplicate business actions or contradictory notices. Record delivery attempts, outcomes and failures without treating delivery as proof of reading, acceptance or action. Define bounded retry, terminal-failure handling and operational reconciliation before implementation. D-069 is product policy only: it selects no email, push, queue or messaging provider; establishes no delivery-time guarantee or retention period; and authorises no implementation, paid provisioning or production deployment. Event/recipient matrix, privacy/threat review, membership-change and revoked-access tests, delivery failure/retry/deduplication tests, preference/security review and audit mapping remain prerequisites. |