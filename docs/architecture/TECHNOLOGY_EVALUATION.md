# Technology Evaluation — Month 1 Architecture Draft

**Status:** Engineering recommendation for founder review; no technology selection is approved by this document.  
**Prepared:** 14 December 2026.  
**Governing decisions:** D-025 (Kotlin/Compose Android direction and Android Studio workflow), D-029 (Android and browser both in six-month scope), D-034 (CI grows with real scaffolds).  
**Architecture constraints:** one repository, one modular-monolith product, shared backend/domain rules, Android and browser clients, no MVP microservices.

## 1. Executive recommendation

Evaluate the following as the preferred starting architecture:

| Layer | Recommended candidate | Status |
|---|---|---|
| Android | Kotlin + Jetpack Compose | Approved direction under D-025; implementation scaffold pending |
| Browser | React Router v7 Framework Mode + TypeScript | Recommended candidate; founder decision pending |
| Backend | Kotlin + Spring Boot modular monolith | Recommended candidate; founder decision pending |
| API | Versioned HTTPS JSON API; OpenAPI contract | Recommended design; exact tooling pending |
| Database | PostgreSQL 18.x initially, with upgrade path reviewed against PostgreSQL 19 | Recommended candidate; data-access library and hosting pending |
| Identity | Provider-neutral OpenID Connect; product-owned membership and staff assignments | Protocol direction for evaluation; provider not selected |
| File storage | Private object storage behind an application adapter | Provider not selected |
| Hosting | Container-compatible, provider-neutral deployment model | Provider not selected; no provisioning authorised |
| Background processing | Durable job/outbox pattern with idempotent handlers | Design candidate; service/provider pending |
| Observability | Structured logs, metrics, traces and separate security/audit streams | Requirements established; provider not selected |

**Why this combination:** it preserves the approved native Android direction, uses Kotlin for Android and backend engineering, provides a mature security/integration ecosystem for a multi-tenant modular monolith, and gives the browser server rendering, static pre-rendering and client-side application modes. The backend API remains the single authority for business rules, permissions and state transitions.

This is a recommendation, not a founder decision. Do not scaffold dependencies or describe the stack as selected until the founder records the decision.

## 2. Architecture shape

~~~text
Android app (Kotlin / Compose)       Browser app (React Router / TypeScript)
             |                                      |
             +---------------- HTTPS API -----------+
                              |
                 Kotlin / Spring Boot
                    Modular monolith
                              |
      +-----------------------+-----------------------+
      |                       |                       |
  Identity & access       Product domains         Integrations
  Organisations           Supplier/RFQ            Notifications
  Membership/RBAC          Quotations/PO            Storage
  Tenant policy            Live/Events              Video adapter
  Audit/governance          Business Hub             Payment references
      |                       |                       |
      +-----------------------+-----------------------+
                              |
                    PostgreSQL database
                  Private object storage adapter
~~~

The diagram describes logical boundaries only. It does not select hosting, identity, storage, payment, video or notification providers.

### 2.1 Core design rules

- Android and browser are first-class clients; neither is a reduced feature afterthought.
- The backend owns authentication validation, organisation context validation, permissions, object ownership, workflow transitions and audit events.
- Browser route loaders/actions may orchestrate presentation and call the API; they must not become a second business-rule implementation.
- Domain modules own their business invariants and expose explicit application interfaces.
- Use a modular monolith and one transactional database initially. Do not split into microservices without measured operational need.
- Provider integrations sit behind narrow adapters and are not the business system of record.
- No payment custody, escrow, wallet, lending, automated customs clearance or autonomous commercial action enters the MVP.

## 3. Backend comparison

| Criterion | Kotlin + Spring Boot | Kotlin + Ktor | TypeScript + NestJS |
|---|---|---|---|
| Language alignment | Strong with approved Kotlin Android direction | Strong with approved Kotlin Android direction | Shares TypeScript with browser; separate Kotlin Android client |
| Framework shape | Comprehensive application framework and ecosystem | Lightweight Kotlin-first asynchronous framework | Structured Node.js application framework |
| Security ecosystem | Spring Security supports OAuth2 resource-server JWT validation and scope/method authorisation | Ktor supports JWT/OAuth; documented OIDC server plugin is experimental/JVM-only | Requires a carefully selected and maintained authentication/authorisation integration |
| Data/integration ecosystem | Broad Spring ecosystem and Kotlin support | Smaller, composable ecosystem; more explicit library choices | Broad Node ecosystem; dependency selection and maintenance need review |
| Modular monolith fit | Strong; module boundaries can be enforced | Good; team must establish more conventions | Good; modules/providers can be organised by domain |
| Operational complexity | More framework surface and configuration; strong conventions | Leaner runtime; more assembly work | Moderate; runtime and package ecosystem differs from Android |
| Current assessment | **Preferred candidate** for platform security, audit and workflow breadth | Viable alternative if a proof shows simpler delivery without security compromise | Viable alternative if the team prioritises TypeScript reuse |

### Recommendation

Prefer **Kotlin + Spring Boot** for the backend, subject to a bounded architecture proof before selection. The platform has complex organisation membership, staff assignment, case-scoped access, immutable workflow history, provider callbacks and audit requirements. Spring Boot's integrated ecosystem is a stronger default for this breadth than assembling every infrastructure concern individually.

Ktor remains the fallback if a proof demonstrates materially simpler delivery without compromising identity, security, persistence, testing and operations. NestJS remains viable if the founder prioritises one TypeScript language across browser and backend; it must be assessed against equivalent security and modularity criteria.

## 4. Browser comparison

| Criterion | React Router v7 Framework Mode | Next.js App Router |
|---|---|---|
| React ecosystem | React-based framework; current React guidance lists it as a full-stack option | React-based full-stack framework |
| Rendering | CSR, SSR and static pre-rendering supported | SSR, static generation and React Server Components |
| Route data and mutations | Route loaders/actions and automatic data revalidation | Server Components, route handlers and server actions |
| Deployment | Full-stack container hosting and static hosting | Node/Docker-capable hosting and static export where applicable |
| Separation from backend API | Straightforward if loaders/actions are thin API clients | Possible, but server modules and route handlers need strict separation from domain logic |
| Assessment | **Preferred candidate** for a separate browser client over a shared backend API | Viable alternative; do not reuse the earlier Next.js/Prisma proposal without a fresh decision |

### Recommendation

Evaluate **React Router v7 Framework Mode** first. Public routes can use SSR or static pre-rendering for discovery and SEO; authenticated workspaces can use server loaders/actions or client navigation while calling the same backend API. Keep the browser server layer thin and presentation-focused.

React's current guidance recommends using a framework for new React applications and identifies React Router v7 and Next.js App Router as full-stack options. The choice remains open until a proof validates accessibility, route protection, API integration, deployment portability and CI.

## 5. Android direction

Kotlin and Jetpack Compose are already the approved Android direction under D-025. Use a native Android app, not a browser wrapper as a substitute.

Engineering requirements:
- clear presentation, domain-state and data-access separation;
- unidirectional UI state and event flow;
- explicit organisation-context selection and server revalidation;
- secure token/session handling through the selected identity provider's supported Android integration;
- offline behaviour limited to safe cached/read-only data until conflict and revocation rules are defined;
- Compose UI tests plus unit, integration and end-to-end tests;
- accessibility, adaptive layouts and supported-device testing.

Jetpack Compose provides native UI APIs and test APIs for semantic UI assertions and user interactions. The scaffold should include unit and UI-test source sets from the first commit.

## 6. Database and persistence evaluation

**Preferred candidate: PostgreSQL.** The data model includes organisation-owned records, explicit participants, versioned commercial workflows, audit events, staff assignments and structured metadata. PostgreSQL is a strong relational fit for referential integrity, transactions, constraints and queryable audit/operational data.

Version approach:
- Start the proof on a supported PostgreSQL 18.x release for broad ecosystem maturity.
- Evaluate PostgreSQL 19 compatibility as the ecosystem and hosting options mature; PostgreSQL 19 was released in November 2026, so it should not be selected automatically without provider/driver/tooling compatibility evidence.
- Choose data-access technology separately. Compare a SQL-first approach and a Kotlin persistence abstraction using tenant-aware repositories, migrations, transaction boundaries and integration tests.
- Enforce tenant scope in application repositories and critical database constraints. Database row-level security may be evaluated as defence in depth, not as a substitute for correct application authorisation.
- Require repeatable migrations, backup/restore exercises, schema compatibility checks and a documented rollback strategy before production.

No database provider, region, data residency or backup service is selected.

## 7. Identity, storage and provider evaluation gates

### Identity provider

Evaluate managed and self-hosted OIDC options against:
- Android and browser support, PKCE, session revocation and secure refresh-token handling;
- MFA/passkeys, recovery and account lifecycle controls;
- organisation membership remaining in the product domain rather than relying on identity-provider groups as the sole authorisation source;
- staff/customer separation, auditability, exportability and account deletion;
- data processing locations, subprocessors, contractual terms and cross-border requirements;
- pricing at pilot and projected scale, availability and exit path.

The product's role, membership, object and staff-case policies remain authoritative in the backend regardless of provider.

### Storage and communications

Do not select providers until the data inventory and qualified privacy/legal review identify permitted locations, processors, retention and deletion requirements. Any chosen provider must support private-by-default objects, scoped access, audit, export/deletion and tested backup/restore.

### Video, payments and FX

- Video: use an adapter for a managed provider; recording/replay stays off unless D-063 prerequisites and separate approval are met.
- Payments: no custody or escrow. Evaluate lawful provider availability and use externally completed payment references only after due diligence and approval.
- FX: preserve original quote currency and terms; any indicative conversion requires an identified source and timestamp. No binding FX service is selected.

## 8. Proof-of-architecture work before selection

Run a bounded, disposable proof with synthetic data only. Do not connect production accounts or provision paid services.

1. **Backend proof:** create one protected API endpoint and one domain use case in Kotlin/Spring Boot; validate a test OIDC issuer/JWT; prove membership, explicit organisation context and object-scope checks.
2. **Browser proof:** create a public SSR/static route and an authenticated workspace route in React Router; call the same backend endpoint; demonstrate denied cross-tenant access without relying on hidden UI controls.
3. **Android proof:** create one Compose screen using the same API contract; exercise loading, success, denial, expired-session and context-switch states; add a Compose UI test.
4. **Database proof:** persist a synthetic organisation, membership and owner-scoped record; test transaction rollback, foreign-key constraints, tenant-scoped repository access and migration repeatability.
5. **Audit proof:** record a successful and denied protected operation without storing secrets or sensitive payloads.
6. **CI proof:** run backend unit/integration tests, browser lint/type/build/tests, Android unit/Compose tests and migration validation on a clean CI runner.
7. **Portability proof:** build the backend and browser as containers; do not deploy to production or select a hosting provider during this proof.

### Proof exit criteria

- Same user and organisation context produce consistent policy outcomes across browser and Android.
- Cross-tenant, unassigned staff, expired membership and stale context attempts are denied server-side.
- No sensitive content is leaked through error responses, browser loaders, logs or audit payloads.
- Build and tests are repeatable from a clean checkout.
- Costs, operational burden, dependency health and provider portability are documented.
- Founder records the final technology decision after reviewing the evidence.

## 9. Decision recommendation and open items

| Decision | Recommendation | Status |
|---|---|---|
| Android | Kotlin + Jetpack Compose | Approved by D-025 |
| Browser | React Router v7 Framework Mode | Recommend for proof; not selected |
| Backend | Kotlin + Spring Boot | Recommend for proof; not selected |
| Database engine | PostgreSQL 18.x for proof | Recommend; not selected |
| Data access | Compare SQL-first and Kotlin persistence options | Open |
| Identity provider | OIDC-compatible provider selected after due diligence | Open |
| Hosting | Container-compatible provider selected after region, security, cost and exit review | Open |
| Object storage | Private object-storage adapter; provider after data-flow review | Open |
| Notifications | Provider adapter after privacy and recipient requirements | Open |
| Video | Managed provider adapter; no recording by default | Open |
| Payments/FX | Provider evaluation only; no custody or binding FX | Open |

## 10. Sources reviewed

- [Kotlin — Backend development](https://kotlinlang.org/docs/server-overview.html)
- [Spring Boot — Kotlin support](https://docs.spring.io/spring-boot/reference/features/kotlin.html)
- [Spring Security — OAuth2 Resource Server JWT](https://docs.spring.io/spring-security/reference/servlet/oauth2/resource-server/jwt.html)
- [Ktor — Authentication and authorization](https://ktor.io/docs/server-auth.html)
- [React — Creating a React App](https://react.dev/learn/creating-a-react-app)
- [React Router — Rendering strategies](https://reactrouter.com/start/framework/rendering)
- [React Router — Deployment](https://reactrouter.com/start/framework/deploying)
- [Android Developers — Jetpack Compose UI](https://developer.android.com/develop/ui)
- [Android Developers — Compose testing](https://developer.android.com/develop/ui/compose/testing)
- [PostgreSQL — Release notes](https://www.postgresql.org/docs/current/release.html)

**Current status: FOUNDER APPROVED UNDER D-076 — PROOF-OF-ARCHITECTURE IMPLEMENTATION AND CI VERIFICATION IN PROGRESS.**


## 11. Founder approval and proof baseline — 14 December 2026

The founder approved this recommended stack for the proof of architecture (Decision D-076):
- Backend: Kotlin + Spring Boot 4.2.0, Kotlin 2.5.0, Java 17 baseline.
- Browser: React Router v7 Framework Mode 7.18.0 + TypeScript. Keep the approved v7 line; do not silently upgrade to a different major version.
- Android: Kotlin + Jetpack Compose, Compose BOM 2026.06.00, Android Gradle Plugin 9.5.0, Gradle 9.6.0 and Android API 36 (CI-compatibility amendment recorded under D-076).
- Database engine: PostgreSQL 18.7 for the disposable proof. PostgreSQL 19 is available, but PostgreSQL 18 remains the approved proof baseline; reassess major-version choice with driver, hosting and operational compatibility evidence before production.

Version references:
- [Spring Boot 4.2.0 release and Kotlin compatibility](https://springboot.org/guides/spring-boot-system-requirements-and-compatibility)
- [Kotlin release history](https://kotlinlang.org/docs/releases.html)
- [React Router release history](https://reactrouter.com/changelog)
- [PostgreSQL versioning policy](https://www.postgresql.org/support/versioning/)
- [Android Gradle Plugin / Gradle compatibility](https://developer.android.com/build/releases/about-agp)
- [Compose BOM mapping](https://developer.android.com/develop/ui/compose/bom)

This approval is limited to a synthetic-data proof. Identity, hosting, region, database hosting, object storage, notifications, video, payments and FX providers remain unselected. No paid provisioning, production data, external commitments or production deployment is authorised.
