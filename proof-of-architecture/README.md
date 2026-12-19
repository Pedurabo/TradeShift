# Cross-platform proof of architecture

This disposable proof validates one server-authorised organisation record read across the shared API and two clients. All records and tokens are synthetic. It is not production-ready and does not configure an identity provider.

## Components

- backend/: Kotlin + Spring Boot resource-server API. The API validates JWTs through a configured OIDC issuer/JWKS endpoint, then independently checks active organisation membership and scopes the record lookup by both record ID and organisation ID.
- web/: React Router v7 Framework Mode. Public route is server-rendered. The workspace loader forwards the incoming bearer token to the same API; the browser never makes the membership decision.
- android/: native Kotlin/Jetpack Compose workspace-state proof. The access-token provider is deliberately an interface until an identity provider is selected.
- proof-of-architecture/compose.yaml: isolated PostgreSQL 18.7 database for local synthetic-data runs.

## Run the backend

Requirements: JDK 17+, Maven 3.9+, and PostgreSQL 18.7 (or use the disposable Compose service).

~~~powershell
docker compose -f proof-of-architecture/compose.yaml up -d
$env:SPRING_DATASOURCE_URL = "jdbc:postgresql://localhost:55432/tradeshift_proof"
$env:SPRING_DATASOURCE_USERNAME = "proof"
$env:SPRING_DATASOURCE_PASSWORD = "proof-only-local"
$env:SPRING_SECURITY_OAUTH2_RESOURCESERVER_JWT_ISSUER_URI = "https://your-test-issuer.invalid/"
$env:SPRING_SECURITY_OAUTH2_RESOURCESERVER_JWT_JWK_SET_URI = "https://your-test-issuer.invalid/.well-known/jwks.json"
mvn -f backend/pom.xml spring-boot:run
~~~

The OIDC values above are placeholders, not a usable identity service. The backend fails closed for bearer-token validation until a test issuer and JWKS endpoint are configured. The CI tests use synthetic JWT authentication and do not contact an issuer.

## Run the browser

~~~powershell
cd web
npm install
$env:API_BASE_URL = "http://localhost:8080"
npm run dev
~~~

The public route is available without a token. The workspace route returns an authentication response until an upstream identity integration supplies an Authorization bearer header. No mock login or production token storage is included.

## Run Android

Open android/ in Android Studio with Android SDK 36 installed. The reviewed CI uses Gradle 9.6.0 and AGP 9.5.0. These are proof pins, not final production selections. Build the debug variant and run the instrumented Compose UI test on an emulator.

## API proof contract

GET /api/v1/organizations/{organizationId}/records/{recordId} requires a valid OIDC JWT. The API reads the authenticated subject, checks an active membership for the requested organisation, and queries the record by both its ID and organisation ID. Non-members receive 403. A member requesting a record that is not in the requested organisation receives 404, avoiding disclosure of another tenant's record existence.

## Exit criteria and limitations

- Backend tests: member allowed, non-member denied, cross-tenant object lookup returns not found, unauthenticated request denied.
- Browser tests: no bearer token rejected before fetch; API denial preserved; successful API response returned.
- Android: native Compose state presentation and instrumentation test source included; emulator execution must be evidenced separately.
- PostgreSQL: local disposable service uses PostgreSQL 18.7; Repository CI run 49389399255 passed PostgreSQL integration at the previous exact proof head. The recovery candidate requires independent verification.
- No provider is selected; no production deployment, production database, personal data, customer/supplier account, paid service or external commitment is used.

The proof is complete only after exact-head CI passes and the PostgreSQL-backed and Android emulator checks have been executed and recorded.
