# QA Regression Report

## Reproduced incident scenario

The partner catalog service can be unavailable while the application is running.

The application must not return a fake price or report success when its external dependency cannot be reached.

## Regression test

`test_missing_partner_returns_expected_502`

The test runs with the default QA profile, where the partner service is not started.

It verifies:
- HTTP 502 response
- Correct SKU
- Error information is returned
- The attempted partner URL is included

## Additional scenarios

- `test_ready_reports_postgres_store` - verifies database readiness.
- `test_visits_uses_postgres` - verifies the PostgreSQL counter.
- `test_partner_returns_expected_catalog_response` - verifies the WireMock catalog response.

## Execution

The QA suite runs with two matrix profiles:

- `default`
- `partner`

Each matrix row uploads its own JUnit XML report as a GitHub Actions artifact.
