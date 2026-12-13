# W1-OD-007 — Listing and product moderation policy

**Status:** Approved by the product owner as D-055 on 14 December 2026. Specialist validation, operational procedures and acceptance evidence remain outstanding before operational use.  
**Prepared:** 14 December 2026  
**Decision owner:** Product owner  
**Consulted roles:** Moderator/operations lead; onboarding lead; qualified legal/trade adviser; privacy adviser; security adviser; buyer and supplier research leads.  
**Related decisions:** D-038 (public supplier/listing discovery boundaries), D-042 (supplier-review disclosures), D-043 (supplier suspension and listing unpublication), D-046 (staff role boundaries), D-049 (role responsibilities), D-050 (organisation ownership and tenant isolation), D-052 (pilot-category candidates and restricted boundaries), D-053 (supplier onboarding evidence framework), D-054 (supplier-review outcomes and public meaning), D-055 (listing and product moderation).

## 1. Decision question

What product/listing content may be submitted and published, what review is required, who may decide, how corrections and appeals work, and what happens when a supplier or listing becomes restricted, suspended or ineligible?

This paper proposes product-policy defaults for the controlled pilot. It does not decide whether any individual supplier, product, category, listing, transaction or destination market is authorised.

## 2. Recommended policy

Adopt **mandatory pre-publication human moderation for every new listing** during the initial controlled pilot. A listing is not publicly discoverable until an authorised moderator records an explicit approval for the submitted version and applicable category scope. Supplier review and product/listing moderation are separate decisions: D-054 supplier review completion does not approve a product, and listing approval does not verify the supplier or guarantee the product.

This is the recommended pilot control, not a technical design. Reconsider review sampling or risk-tiered publication only after documented pilot evidence, operational capacity, abuse metrics and a separate product-owner decision. Do not permit supplier self-publication with post-publication-only review during the initial pilot.

## 3. Listing eligibility and minimum submission information

Require, at minimum:
- an identifiable supplier account and organisation with the required active supplier context and applicable onboarding state;
- a clear product name, description, product type/category, material or composition where relevant, intended use, and accurate product attributes;
- representative images that depict the offered product and do not misrepresent brand, origin, certification, condition or specification;
- unit of measure, pack/quantity information and other information needed to interpret the offer, without forcing a public price where the commercial model does not require one;
- stated country of origin and relevant manufacturing/source information where applicable, with the basis and limits of any claim recorded;
- applicable evidence references and evidence status, where a category rule requires evidence; never expose private source documents or internal reviewer notes publicly by default;
- declarations of known restrictions, licences, certifications, safety information or other category-specific conditions where required by an approved category matrix;
- a supplier contact/response route consistent with public profile and privacy rules.

The system and reviewer must distinguish supplier assertions, uploaded documents, independently checked evidence and unresolved claims. Do not present a supplier assertion or document upload as independently verified.

## 4. Category and content boundaries

Apply the approved D-052 category posture:
- The non-electrical household/general-use goods and packaging/ordinary business or office supplies remain priority candidates for demand and supply validation, not categories already authorised for public listings.
- Basic textiles/apparel remains a reserve candidate.
- Products with heightened safety, licensing, certification, provenance or regulatory exposure require documented specialist clearance and category-specific evidence requirements before any category or listing is opened.
- The D-052 prohibited baseline remains applicable, including illegal goods; prohibited weapons-related goods; illicit substances; explosives and unlawfully traded hazardous materials; controlled military/restricted dual-use goods absent a separately approved lawful process; counterfeit, stolen or unlawfully obtained goods; prohibited wildlife products; prohibited-party/sanctioned activity; and goods whose lawful origin/trade eligibility cannot reasonably be established.

These examples are a policy screening baseline, not an exhaustive legal classification or legal opinion. Qualified Uganda and relevant source-jurisdiction legal/trade review must determine applicable restrictions. A reviewer must refer uncertain or high-risk content rather than improvise a legal determination. No listing in a candidate category may go live merely because the category appears in D-052.

Reject or return content that is deceptive, materially incomplete, unlawfully copied, impersonates another supplier/brand, contains prohibited personal or confidential information, attempts to evade category restrictions, or makes unsupported claims about certification, origin, safety, quality, environmental attributes or regulatory status.

## 5. Moderation outcomes and decision record

Use distinct, auditable outcomes:
- **Submitted / pending review:** not public.
- **Needs information / correction requested:** not public; give the supplier a clear, actionable reason and identify what must change or be supplied.
- **Referred / specialist review required:** not public while the required specialist decision is pending.
- **Approved for publication:** only the exact reviewed version and stated category/scope may be published.
- **Rejected / not approved:** not public; provide a reasoned supplier-facing explanation without disclosing confidential reviewer notes or unsupported allegations.
- **Unpublished / suspended:** removed from public discovery while the relevant issue is assessed or restriction applies.
- **Withdrawn by supplier:** removed from active public discovery; preserve records according to approved retention and historical-access rules.
- **Appeal / correction / re-review pending:** no automatic restoration; a new authorised decision is required.
- **Restored / re-approved:** a new decision identifies the reviewed version, scope and effective date.

Every moderation decision should record the listing/version, supplier organisation, category, decision, stated reason code and supplier-facing explanation, evidence considered and its verification limits, reviewer identity/role, timestamps, any referral, conditions, appeal/re-review link, and the prior decision it supersedes. Preserve version and decision history; never silently overwrite a previously reviewed version.

## 6. Changes, expiry, suspension and restoration

- A material change to product identity, specification, composition, intended use, origin, manufacturer/source, claims, evidence, category or other risk-relevant field creates a new version and returns it to pre-publication review before the changed version is discoverable.
- Minor non-material corrections may use a documented lighter review only after a change taxonomy and authority are approved. Do not classify changes as minor solely for convenience.
- Do not infer listing validity periods or evidence expiry rules in this paper. Category matrices must specify relevant validity and re-review triggers; an expired or invalid required item blocks continued eligibility pending review.
- When a supplier is suspended under D-043/D-054, remove affected active listings from public discovery and block new relevant commercial participation. Preserve existing RFQs and historical quotations, authorised historical access, and notify affected buyers as required by D-043. Do not delete historical records as a substitute for unpublishing.
- If a listing itself is challenged, unsafe, misleading or potentially unlawful, an authorised moderator may place it in a temporary unpublished state under a documented, proportionate procedure while review is pending. The final outcome must be separately recorded.
- Restoration requires a new authorised review confirming that the reason for restriction has been resolved and the currently submitted version meets applicable requirements. Do not automatically restore on supplier request, expiry of an internal timer or completion of an appeal submission.

## 7. Authority, separation of duties and appeals

- An authorised moderator decides publication, correction requests, listing rejection, unpublication and restoration within an approved role assignment and category scope.
- Supplier onboarding reviewers decide supplier-review outcomes; they do not gain listing-publication authority merely by approving supplier evidence.
- Platform administrators do not gain routine commercial moderation authority through technical administration rights. Support staff route and communicate assigned cases but do not make moderation decisions unless separately authorised.
- Declare and manage conflicts of interest; conflicted reviewers recuse themselves. Define second-person review for high-impact, contested, specialist-referred or exceptional decisions before operational use.
- Suppliers receive a clear reason and practical correction/appeal route. Appeals should be reviewed by a different authorised reviewer where practicable, with the original and appeal decisions preserved separately. An appeal is not an automatic publication right.
- Buyer/user reports are intake signals, not proof of wrongdoing. Record the report, triage it, protect reporter information, and assess the listing using the same evidence and decision standards.

## 8. AI and automation boundary

AI may assist with classification suggestions, duplicate detection, completeness checks, policy prompts or reviewer summaries only as an assistive aid. It must not autonomously approve, publish, reject, suspend, restore or make a final legal/compliance determination. A human moderator must review the underlying listing and evidence, record the decision and remain accountable. Automated flags must be explainable enough for staff triage and must not be treated as proof.

## 9. Public presentation and privacy

Publish only the approved listing fields and status. Do not expose supplier-submitted confidential evidence, personal data, internal notes, reporter identity, appeal submissions, security signals or confidential allegations. Public product claims must not imply guarantees of quality, safety, authenticity, legality, certification, regulatory compliance, delivery or fulfilment. Public supplier review language remains governed by D-042 and D-054 and must not be conflated with listing approval.

## 10. Required evidence before operational use

Before this policy is implemented or any category/listing is opened, obtain:
1. Qualified Uganda and relevant source-jurisdiction legal/trade review of category boundaries, prohibited goods, required claims and evidence.
2. Privacy review of public listing fields, supplier evidence, reporter information, appeals, access, retention and notices.
3. Category-specific evidence matrices aligned with D-052 and D-053, including source, applicability, verification method, validity and escalation.
4. A staffed moderation operating model: authority, role assignment, coverage, conflicts, second review, referrals, service capacity and escalation.
5. Supplier-facing submission, correction, rejection, unpublication and appeal notices; buyer-facing notices for material listing/supplier restrictions.
6. A listing-state and version-transition matrix, including supplier suspension, evidence expiry, category restriction, changed product details, withdrawal, appeal and restoration.
7. Synthetic acceptance tests for prohibited and restricted categories, missing/expired/contradictory evidence, misleading claims, duplicate/counterfeit signals, unauthorised publication, cross-tenant access, changed-version publication, moderator conflict, appeal, suspension and restoration.
8. Audit/access controls and evidence that private documents, notes and reports cannot be exposed through public pages, search, exports, notifications or direct object references.
9. Product-owner approval of the final policy and operational readiness evidence.

## 11. Alternatives considered

| Option | Assessment |
|---|---|
| Pre-publication human review of every listing | Recommended for initial controlled pilot; predictable control and manageable early volume, with operational capacity to be evidenced. |
| Risk-tiered pre-publication review | Potential later optimisation; requires approved risk criteria, reliable evidence and monitoring before lower-risk self-service is considered. |
| Supplier self-publication with post-publication review | Not recommended for initial pilot because misleading or restricted content could become discoverable before intervention. |

## 12. Explicit exclusions

This paper does not:
- open any category or approve any individual supplier, product, listing, transaction or destination market;
- make a legal determination or certify a product, supplier, origin, safety, quality or regulatory status;
- authorise public disclosure of confidential evidence, reviewer notes, reporter details or allegations;
- approve detailed evidence matrices, statutory classifications, review deadlines, service levels, retention periods or named staff appointments;
- decide RFQ eligibility, quotation acceptance, purchase awards or commercial commitments;
- select technical schemas, providers, moderation software or implementation architecture;
- authorise application implementation, paid provisioning, external commitments or production deployment.

**Current disposition:** W1-OD-007 is approved as D-055 on 14 December 2026. Mandatory pre-publication human moderation applies to every new listing during the initial controlled pilot, and supplier review remains separate from listing approval. D-042, D-043 and D-052 through D-054 remain in force. Before operational use, complete qualified Uganda and relevant source-jurisdiction legal/trade review; privacy review; category-specific evidence matrices; moderation staffing, authority, coverage and escalation; conflict/second-review rules; supplier/buyer notices; listing version/state-transition procedures; audit/access controls; and synthetic acceptance tests. Category candidates are not opened and no supplier, product, listing, transaction or destination is approved. This policy does not authorise implementation, paid provisioning or production deployment. Week 1 and Month 1 remain in progress; G1 has not passed.
