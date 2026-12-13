# Week 1 â€” P0 decision briefs

**Status:** Recommendation papers for product-owner review; no decisions are approved by this document.  
**Prepared:** 13 December 2026.  
**Related worklist:** `WEEK_1_OPEN_DECISION_WORKLIST.md` W1-OD-001â€“W1-OD-010.

## How to read these briefs

Each brief states a recommended default to accelerate review. These are proposals only. The product owner must accept, amend, reject or defer each recommendation and record the outcome in `docs/DECISIONS.md`. Specialist review remains necessary where stated. The recommendations do not authorise implementation, external commitments, provider selection or production use.

---

## W1-OD-001 â€” Decision accountability and approval ownership

**Live review:** Under review in [WEEK_1_W1_OD_001_ACCOUNTABILITY_REVIEW.md](WEEK_1_W1_OD_001_ACCOUNTABILITY_REVIEW.md). No approval recorded yet.

**Question:** Who is accountable for product decisions, operational policy, security, privacy, legal review, budget/capacity and journey acceptance?

**Recommended default**
- Product owner is accountable for product scope, priorities, cross-journey policy and formal acceptance of product decisions.
- A named delivery lead maintains the delivery plan, dependencies, evidence and status but does not substitute for product approval.
- Each specialist domain has an explicitly named adviser/owner: security, privacy, legal/company-secretarial, finance/tax, trade operations and service delivery.
- Operational owners accept the runbooks and service procedures in their remit.
- No person is presumed appointed until the project owner confirms the name, authority and availability.

**Alternatives:** one person informally handles all decisions; distributed decisions without a final approver; product owner plus named specialist/operational owners.

**Why this default:** it preserves one accountable product authority while requiring specialist review and preventing silent delegation of legal/security/financial judgements.

**Evidence required:** named owner/role list, authority boundaries, decision/approval matrix and acknowledgement from each accountable owner.

**Blocks:** all P0 policy decisions, journey acceptance and G1 owner/capacity evidence.

**Specialist review:** governance and company-secretarial advice as appropriate. No corporate appointment is inferred.

## W1-OD-002 â€” Organisation roles and responsibility matrix

**Live review:** Prepared in [WEEK_1_W1_OD_002_ROLE_RESPONSIBILITY_REVIEW.md](WEEK_1_W1_OD_002_ROLE_RESPONSIBILITY_REVIEW.md). Product-owner and specialist review pending.

**Question:** Which organisation and staff roles can perform each consequential action across J-01â€“J-06?

**Recommended default**
- Keep buyer, supplier and staff identities/roles as distinct contexts; no role inheritance merely because an email address or person is shared.
- Use explicit organisation membership plus active organisation context for customer actions.
- Separate requester, commercial approver and deliverable reviewer where duties differ.
- Keep onboarding reviewer, moderator, support, platform administrator and auditor responsibilities distinct.
- Require explicit delegated authority for each consequential action; platform administration alone grants no commercial, supplier-verification or moderation authority.
- Define a deny-by-default matrix at action/object level before implementation.

**Alternatives:** broad organisation-admin powers; role bundles with overlapping responsibilities; granular action-level permissions.

**Why this default:** the platform handles private supplier evidence and commercial RFQ/quotation data; role confusion creates cross-organisation and separation-of-duty risk.

**Evidence required:** reviewed role/action matrix with actor, object, organisation scope, action, conditions, approval and audit event; specialist security review.

**Blocks:** permission design, J-01â€“J-06 access tests and safe staff operations.

## W1-OD-003 â€” Object ownership and tenant isolation

**Live decision:** Approved by the product owner on 14 December 2026 as D-050. See [WEEK_1_W1_OD_003_OBJECT_OWNERSHIP_TENANT_ISOLATION_REVIEW.md](WEEK_1_W1_OD_003_OBJECT_OWNERSHIP_TENANT_ISOLATION_REVIEW.md). Specialist review and implementation evidence remain required.

**Live review:** Prepared in [WEEK_1_W1_OD_003_OBJECT_OWNERSHIP_TENANT_ISOLATION_REVIEW.md](WEEK_1_W1_OD_003_OBJECT_OWNERSHIP_TENANT_ISOLATION_REVIEW.md). Product-owner decision and specialist review pending.

**Question:** How are records owned and isolated across organisations, users and staff cases?

**Recommended default**
- Every private business object has an explicit owning organisation and authorised actor scope.
- User-created personal objects are separately owned by that user and must not become organisation-wide by accident.
- Staff access is a separate, case/assignment/purpose-scoped grant, not a bypass of organisation boundaries.
- Apply the same authorisation policy to direct IDs, list/search, attachments, exports, notifications, background jobs and audit views.
- Wrong organisation context must fail closed and require explicit context switching; never silently transfer or expose records.
- Preserve authorised historical access according to approved suspension and retention rules.

**Alternatives:** organisation-only ownership; user-only ownership; mixed ownership with explicit object classes.

**Why this default:** J-01 through J-06 create different object types and actor relationships; a single unqualified owner field will not capture every access rule.

**Evidence required:** domain ownership catalogue, data-flow/access diagrams, threat model, negative cross-tenant test plan and security review.

**Blocks:** architecture/domain contracts and all meaningful isolation acceptance tests.

## W1-OD-004 â€” Pilot product categories and restricted-category boundaries

**Question:** Which categories are included in the first controlled pilot, and which goods/services require exclusion or enhanced review?

**Recommended default**
- Do not choose categories by convenience alone. Score candidate categories against buyer demand, supplier availability, evidence verifiability, fulfilment risk, legal/restricted-goods exposure, operational support burden and budget.
- Select a small, explicitly bounded pilot set only after buyer/supplier discovery and legal screening.
- Maintain a prohibited/restricted category policy and escalation path before public listing.
- Do not claim that a category is safe/legal merely because it is technically supported.

**Alternatives:** one category; a small multi-category pilot; broad catalogue with manual moderation.

**Why this default:** the initial China-focused supplier recruitment and Africa-focused buyer experience require category-level evidence and risk evaluation.

**Evidence required:** weighted category scorecard, interview evidence, supplier pipeline, restricted-goods/legal review and product-owner approval.

**Blocks:** supplier recruitment scope, evidence standards and G1 category selection.


**Product-owner outcome — 14 December 2026 (D-052):**
- Priority categories for validation: non-electrical household/general-use goods; packaging and ordinary business/office supplies.
- Basic textiles/apparel remain a reserve candidate.
- Enhanced-review and prohibited-category approaches are approved as interim product-policy baselines subject to qualified specialist review.
- This is not category launch approval. Buyer/supplier evidence, category-specific evidence requirements, operational-capacity assessment and legal/trade review remain prerequisites.
- Uganda is the sole initial destination market under D-051; China remains the priority supplier-recruitment corridor under D-014.
## W1-OD-005 â€” Supplier onboarding evidence framework

**Live review:** Prepared in [WEEK_1_W1_OD_005_SUPPLIER_ONBOARDING_EVIDENCE_REVIEW.md](WEEK_1_W1_OD_005_SUPPLIER_ONBOARDING_EVIDENCE_REVIEW.md). Product-owner review and specialist review are pending; no evidence framework is approved yet.

**Question:** What evidence is required from suppliers and how is it reviewed, refreshed and scoped?

**Recommended default**
- Use category- and risk-specific evidence requirements rather than one universal document checklist.
- Define evidence type, issuing authority/source, identity/entity match, scope, issue/expiry date, verification method, reviewer and review timestamp.
- Allow a documented alternative or clarification path where an expected document is unavailable, but do not silently treat missing evidence as verified.
- Minimise collection and restrict access to authorised reviewers; public profiles expose only approved status/scope/date metadata.
- Require re-review when evidence expires, scope changes or credible concerns arise.
- Separate evidence review from product-listing moderation.

**Alternatives:** fixed universal checklist; tiered evidence levels; category-specific checklists with controlled exceptions.

**Why this default:** supplier categories and jurisdictions differ; over-collection creates privacy risk while under-specified checks can mislead buyers.

**Evidence required:** category evidence matrix, reviewer procedure, exception criteria, sample synthetic cases and privacy/legal review.

**Blocks:** J-02 expected outcomes, supplier recruitment and public status claims.

## W1-OD-006 — Supplier review outcomes and public wording

**Question:** Which supplier states exist, who can change them, and what may be said publicly?

**Recommended default**
- Adopt a scoped multi-state model, separating internal application states from the limited public status projection.
- Use “Supplier review completed — [stated scope]” rather than a generic unqualified “Verified” badge; disclose only status, scope/category and last-reviewed date under D-042.
- Keep supporting evidence, personal data, internal notes, risk flags, complaints, referral details, rejection reasons and appeal submissions private by default.
- Distinguish pending, needs information, under review/referred, approved in stated scope, rejected/not approved, withdrawn, suspended, expired and appeal/correction/re-review.
- Rejection is not by itself a finding of fraud or illegality; expiry means the prior review is no longer current; suspension is an interim inactive state, not a final adverse finding.
- Do not publish rejected/withdrawn applications by default. Public suspension/expiry wording requires necessity and qualified legal/privacy review.
- Separate supplier review from listing moderation; positive supplier review never publishes a product.
- Apply D-043 to suspension/unpublication and preserve authorised historical RFQ/quotation records.
- Provide a traceable correction, appeal and re-review route; preserve original decisions and require a new authorised decision for reinstatement.

**Alternatives:** binary verified/not verified; multi-state review model; evidence-tier labels.

**Why this default:** it aligns with D-020, D-042, D-043 and D-053, reduces misleading public claims and preserves privacy while giving suppliers a fair route to correct or challenge decisions.

**Evidence required:** state definitions, public wording, transition matrix, decision authority, appeal/notification rules, legal/privacy review, operational capacity and sample public profile review.

**Blocks:** J-02 acceptance, public supplier claims and suspension/expiry/review testing. See [W1-OD-006 review paper](WEEK_1_W1_OD_006_SUPPLIER_REVIEW_OUTCOMES_PUBLIC_MEANING_REVIEW.md).

## W1-OD-007 — Listing and product moderation

**Question:** What can be published, edited, restricted, unpublished or restored, and by whom?

**Recommended default**
- Require mandatory pre-publication human moderation for every new listing during the initial controlled pilot; no listing is publicly discoverable until an authorised moderator approves the exact submitted version and category scope.
- Keep supplier review and listing approval separate. D-054 supplier review completion does not approve any product.
- Require minimum product identity, accurate attributes, category, images, unit/pack information, applicable origin/source claims and category-required evidence; distinguish supplier assertions from independently checked evidence.
- Apply D-052 candidate/restricted/prohibited category boundaries. Candidate status is not category authorisation; heightened-risk categories require documented specialist clearance and approved category-specific evidence.
- Record versioned, attributable outcomes for pending, correction requested, referred, approved, rejected, unpublished/suspended, withdrawn, appeal/re-review and restored states. Preserve decision history.
- Material product, origin, source, specification, category, claim or evidence changes require a new pre-publication review. Apply D-043 supplier suspension effects and preserve authorised historical RFQs/quotations.
- Separate moderator, onboarding reviewer, support and platform administrator authority; require conflict handling, proportionate second review and a supplier correction/appeal route.
- AI may assist triage but must not make final approval, rejection, suspension, restoration or legal/compliance decisions.

**Alternatives:** pre-publication review for every listing (recommended for pilot); risk-tiered pre-publication review (possible later after evidence and approval); supplier self-publication with post-publication moderation (not recommended for initial pilot).

**Evidence required:** category/legal and privacy review; category-specific evidence matrices; staffed moderation authority/capacity; supplier and buyer notices; version/state transition matrix; appeal and escalation procedure; audit/access controls; synthetic negative tests for restricted content, evidence failures, cross-tenant access, unauthorised publication, changes, conflicts, suspension and restoration.

**Blocks:** public catalogue launch, J-02 publication tests and moderation operations. See [W1-OD-007 listing moderation review](WEEK_1_W1_OD_007_LISTING_MODERATION_POLICY_REVIEW.md).

## W1-OD-008 — Staff role lifecycle and separation of duties

<badge>Approved as D-056 on 14 December 2026</badge>

**Decision:** Approve named, individually attributable, purpose-limited, assignment-scoped and time-bounded staff grants with documented purpose, role, scope, authorised non-self approver, effective date and review/expiry point. Separate onboarding review, listing moderation, customer/trade support, platform administration and audit. Multiple roles require documented need, explicit approval and conflict assessment. High-impact privileges and defined high-impact actions require independent second-person approval. Require conflict declarations, recusal/reassignment, risk-based recertification, reassessment for role/scope changes, no silent renewal, prompt suspension/revocation and verified removal across access paths. Reinstatement requires fresh approval. No emergency/break-glass access without a separate decision and safeguards.

**Evidence and prerequisites before operational use:** staff role/permission and role-combination matrix; accountable role-owner and approver matrix; joiner/mover/leaver procedures; risk-based review/expiry intervals and capacity; conflict/recusal procedures; HR/employment and privacy/security review; revocation evidence across application, identity, sessions, tokens, groups and connected tools; audit procedures; synthetic negative tests.

**Boundary:** D-056 is product policy only. It appoints no staff, establishes no employment or statutory authority, grants no access, selects no identity provider or technical IAM design, and does not authorise implementation, paid provisioning or production deployment. See [W1-OD-008 staff role lifecycle review](WEEK_1_W1_OD_008_STAFF_ROLE_LIFECYCLE_REVIEW.md).

## W1-OD-009 — Staff access to sensitive content

**Live review:** Prepared in [WEEK_1_W1_OD_009_STAFF_SENSITIVE_CONTENT_ACCESS_REVIEW.md](WEEK_1_W1_OD_009_STAFF_SENSITIVE_CONTENT_ACCESS_REVIEW.md). Product-owner decision pending.

**Question:** When may support or operational staff inspect private messages, quotations, supplier evidence, customer records and trade documents?

**Recommended default**
- Require a recorded case/task, legitimate operational purpose, named requester and explicitly bounded record/field/attachment scope before access.
- Apply least privilege and time-bounded access; a case assignment does not authorise every related record or bypass tenant/party boundaries.
- Require independent non-self approval for defined sensitive classes, cross-party content, bulk access and downloads/exports.
- Preserve separation between onboarding review, moderation, support, platform administration and audit under D-046/D-056; technical administrator status alone grants no routine content access.
- Prohibit staff impersonation, silent alteration of customer content/decisions and unrecorded commercial intervention.
- Audit successful/denied access, purpose, case, requester, approver, target, scope, viewing/download/export and expiry/revocation without copying sensitive content into logs.
- Minimise notifications and prevent disclosure of private content in previews or to unintended recipients.
- End access on case closure, assignment end, eligibility change or expiry, whichever comes first; extensions require fresh approval.
- Do not enable emergency/break-glass content access without a separate decision.

**Alternatives:** support-wide read access; case-linked least-privilege access; case-linked access with independent approval for defined sensitive classes (recommended).

**Why this default:** it allows staff to resolve legitimate operational issues without creating broad insider access or bypassing D-050 ownership, tenant and participant scopes.

**Evidence required:** data-classification and record/field/attachment matrix; case-purpose and approver rules; qualified privacy/legal review; security architecture and audit review; staff procedures; monitoring ownership; and synthetic negative tests for wrong tenant/party, unrelated cases, expired grants, unauthorised attachments, exports, impersonation, notification leakage and access after closure.

**Blocks:** staff permission design, support operations, sensitive-data handling and privacy/security acceptance. See [W1-OD-009 review](WEEK_1_W1_OD_009_STAFF_SENSITIVE_CONTENT_ACCESS_REVIEW.md).

## W1-OD-010 â€” Audit event catalogue and evidence governance

**Question:** Which events must be recorded, protected, reviewed and retained?

**Recommended default**
- Record authentication/role and membership changes, access grants/denials to sensitive records, supplier review decisions, moderation, RFQ/quotation submission and version changes, commercial approvals, service scope changes, deliverable decisions, privileged administration, escalations and audit findings.
- Capture actor, action, target, organisation/context, timestamp, outcome and reason/reference where appropriate; avoid storing unnecessary sensitive content in logs.
- Protect audit records from operational users' unilateral alteration and audit access to the logs themselves.
- Keep auditor access read-only; record findings separately from operational source records.
- Define retention and legal-hold periods only after qualified legal/privacy review.
- Establish review ownership and a process to investigate gaps or suspicious activity.

**Alternatives:** event-specific logs only; central audit event model; central audit model plus separate security telemetry.

**Why this default:** D-037â€“D-047 and all six journeys rely on demonstrable accountability; logs must be useful without becoming a secondary repository of sensitive documents.

**Evidence required:** event catalogue, sample event schema proposal, integrity/access design, retention approval, reviewer ownership and audit scenario mapping.

**Blocks:** evidence architecture, J-01/J-06 completion and G1 security design approval.

---

## W1-OD-010 — Audit event catalogue and evidence governance

**Live review:** Prepared in [WEEK_1_W1_OD_010_AUDIT_EVENT_CATALOGUE_REVIEW.md](WEEK_1_W1_OD_010_AUDIT_EVENT_CATALOGUE_REVIEW.md). Product-owner decision pending.

**Question:** Which events must be recorded, protected, reviewed and retained across membership, supplier review, moderation, RFQ/quotes, service approvals, privileged changes and restricted-data access?

**Recommended default**
- Adopt a central, append-only business audit event model, complemented by separately governed security telemetry and operational diagnostics.
- Catalogue identity/membership/context changes; supplier evidence and review outcomes; listing moderation/publication; RFQ, invitations, quotation versions and buyer decisions; restricted-content access; Live event moderation/consent/replay access; service quote/project/deliverable approvals; staff privilege changes; audit-log access; retention/legal-hold changes; backup/restore and incident actions.
- Capture event ID/schema version, event/action/outcome, actor and delegated role/context, tenant/organisation/participants, target object/version, case/workflow/correlation reference, trusted timestamps, source, reason/approval reference and bounded access/change scope.
- Record metadata and stable source/version references, not full message bodies, documents, credentials, secrets or unnecessary personal data.
- Make events append-only to ordinary application roles; corrections are new attributable events. Protect integrity, segregate write/read authority, log audit-log searches/exports and periodically verify integrity.
- Keep business audit, security telemetry and diagnostic logs separate by purpose, access and retention. Auditor access remains read-only.
- Assign review ownership, escalation, investigation, evidence preservation, cadence and alert thresholds.
- Set retention, deletion and legal-hold rules only after qualified Uganda and relevant cross-border privacy/legal review.

**Alternatives:** event-specific logs only; central business audit model; central audit plus separately governed security telemetry and diagnostics (recommended).

**Evidence required:** cross-journey event catalogue, versioned schema, access/integrity design, privacy/legal retention review, audit access matrix, review/incident procedures, alert ownership and synthetic tamper/access/leakage/retention/restore tests.

**Blocks:** evidence architecture, J-01/J-06 completion, incident review and G1 security design acceptance. See [W1-OD-010 review](WEEK_1_W1_OD_010_AUDIT_EVENT_CATALOGUE_REVIEW.md).

## Cross-P0 dependency chain

1. W1-OD-001 establishes decision and specialist accountability.
2. W1-OD-002 and W1-OD-003 establish actor/object/organisation boundaries.
3. W1-OD-008 and W1-OD-009 establish staff privilege and sensitive-data access constraints.
4. W1-OD-010 defines evidence required to prove those controls.
5. W1-OD-004 establishes pilot category scope.
6. W1-OD-005 through W1-OD-007 define supplier evidence, public status and listing moderation for those categories.

These items can be reviewed in parallel where appropriate, but downstream permission design and acceptance tests must reflect the approved outcomes.

## Review record

| Worklist ID | Outcome | Product-owner decision | Specialist review | Date | Decision Register ID / evidence |
|---|---|---|---|---|---|
| W1-OD-001 | Approved (D-048) | Product owner | Functional/specialist role holders to be assigned | 13 Dec 2026 | [Approved accountability review](WEEK_1_W1_OD_001_ACCOUNTABILITY_REVIEW.md) |
| W1-OD-002 | Approved (D-049) | Product owner | Security and relevant operational/privacy review outstanding | 13 Dec 2026 | [Approved role responsibility review](WEEK_1_W1_OD_002_ROLE_RESPONSIBILITY_REVIEW.md) |
| W1-OD-003 | Open | Not recorded | Not recorded | â€” | â€” |
| W1-OD-004 | Open | Not recorded | Not recorded | â€” | â€” |
| W1-OD-005 | Approved (D-053) | Product owner approved framework and safeguards | Qualified legal/trade and privacy review outstanding; category matrices and operational controls still required | 14 Dec 2026 | [Approved supplier evidence framework](WEEK_1_W1_OD_005_SUPPLIER_ONBOARDING_EVIDENCE_REVIEW.md) |
| W1-OD-006 | Approved (D-054) | Product owner approved scoped multi-state supplier-review outcomes and limited public-disclosure safeguards | Legal/trade and privacy review, operational capacity, validity/appeal parameters, expiry effects and synthetic transition tests remain outstanding | 14 Dec 2026 | [Approved supplier review outcomes policy](WEEK_1_W1_OD_006_SUPPLIER_REVIEW_OUTCOMES_PUBLIC_MEANING_REVIEW.md) |
| W1-OD-007 | Approved (D-055) | Product owner approved mandatory pre-publication human moderation for every new listing during the initial controlled pilot; supplier review and listing approval remain separate | Qualified legal/trade and privacy review, category evidence matrices, moderation capacity/authority, notices, state-transition procedures, audit/access controls and synthetic tests remain prerequisites | 14 Dec 2026 | [Approved listing moderation policy](WEEK_1_W1_OD_007_LISTING_MODERATION_POLICY_REVIEW.md) |
| W1-OD-008 | Approved (D-056) | Named, individually attributable, purpose-limited, assignment-scoped and time-bounded staff grants; explicit non-self approval, role separation, conflict controls, recertification and revocation | Role/permission and approver matrices, HR/employment and privacy/security review, procedures, audit design, revocation evidence and synthetic tests remain prerequisites | 14 Dec 2026 | [Approved staff role lifecycle review](WEEK_1_W1_OD_008_STAFF_ROLE_LIFECYCLE_REVIEW.md) |
| W1-OD-009 | Approved (D-057) | Case-linked, purpose-limited, least-privilege staff content access; independent approval for defined sensitive classes and exports; tenant/party boundaries; attributable audit; no impersonation; expiry on case closure or assignment end | Data classification, record/field/attachment access matrix, qualified privacy/legal and security review, procedures, audit monitoring and synthetic negative tests remain prerequisites | 14 Dec 2026 | [Approved sensitive-content access review](WEEK_1_W1_OD_009_STAFF_SENSITIVE_CONTENT_ACCESS_REVIEW.md) |
| W1-OD-010 | Approved (D-058) | Product owner | Qualified privacy/legal, security architecture and audit/control review remain outstanding | 14 Dec 2026 | [Approved audit event catalogue](WEEK_1_W1_OD_010_AUDIT_EVENT_CATALOGUE_REVIEW.md) |

**Acceptance boundary:** these recommendations are review aids only. W1-OD-001, W1-OD-002, W1-OD-005, W1-OD-006 and W1-OD-007 have been approved as D-048, D-049, D-053, D-054 and D-055 respectively. W1-OD-008, W1-OD-009 and W1-OD-010 are approved as D-056, D-057 and D-058. Other items remain open. D-053 establishes the supplier evidence framework; D-054 establishes supplier review outcomes and public-disclosure safeguards; D-055 establishes mandatory pre-publication human moderation for initial-pilot listings. These policy approvals do not complete specialist review, operational readiness or acceptance testing, approve suppliers/products/categories/listings/transactions, establish legal compliance or authorise technical implementation.

