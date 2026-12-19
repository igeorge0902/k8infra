# API Smoke Tests (RestAssured)

This module replaces Python smoke scripts in `k8infra` with Java + RestAssured.

## What is covered

- Login handshake (`POST /login/HelloWorld`) with HMAC headers.
- Admin/user retrieval (`GET /login/admin`).
- Active sessions (`GET /login/activeSessions`).
- mbooks smoke endpoints:
  - `GET /mbooks-1/rest/book/locations`
  - `GET /mbooks-1/rest/book/hello`
- Manual race smoke template:
  - `POST /mbooks-1/rest/book/payment/fullcheckout2` (`BookingConcurrentApiTest`)

## Run

From the `k8infra/` directory, use system Maven 3 and JDK 21. `MAVEN_BASEDIR`
prevents the Maven launcher from loading the smoke module's `.mvn/maven.config`,
which contains a workstation-specific settings path.

The default configuration enables live tests, including the booking race. The first
command disables live tests; for live runs, supply an isolated base URL and suitable
test data. Replace the quoted placeholders before running.

```bash
MAVEN_BASEDIR="$PWD" mvn -s settings-local.xml -f api-smoke-restassured/pom.xml test -DsmokeLive=false
```

Run with explicit overrides:

```bash
MAVEN_BASEDIR="$PWD" mvn -s settings-local.xml -f api-smoke-restassured/pom.xml test \
  -DbaseUrl='<isolated-base-url>' \
  -Duser=GI \
  -DpassHash=... \
  -DdeviceId=test-device-001 \
  -DsmokeLive=true
```

## Notes

- Tests use relaxed TLS to support local self-signed certs.
- If backend is unavailable, tests are skipped with a clear message.
- `BookingConcurrentApiTest` can make live checkout requests; use isolated seat data.
- Python scripts are retained temporarily for fallback, but RestAssured is the default framework moving forward.

Run the race smoke test explicitly with overrides only against an isolated environment:

```bash
MAVEN_BASEDIR="$PWD" mvn -s settings-local.xml -f api-smoke-restassured/pom.xml \
  -Dtest=BookingConcurrentApiTest \
  -DbaseUrl='<isolated-base-url>' \
  -DsmokeLive=true \
  -DbookingUserA=GG \
  -DbookingPassHashA='<GG_PASS_HASH>' \
  -DbookingUserB=GI \
  -DbookingPassHashB='<GI_PASS_HASH>' \
  -DbookingScreeningDateId=1 \
  -DbookingPaymentNonce=fake-valid-nonce \
  -DbookingRaceSeats=A1-A2 \
  test
```

The backend checkout API still expects `payment_method_nonce` input; for automation use a known sandbox nonce (for example `fake-valid-nonce`) or pass one via `-DbookingPaymentNonce=...`.

