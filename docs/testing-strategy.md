# BEAUTIFUL — testing strategy

**Status:** Risk-based plan. No application tests have been executed in this environment.

## 1. Environment discovery
Before selecting tools, inspect the archive for composer.json, package.json, PHPUnit/Pest/Playwright config, SQL schema, and run instructions. Confirm PHP CLI/extensions and MariaDB/MySQL version. Prefer existing tooling. Do not add a test runner until compatibility and benefit are established.

## 2. Test layers
- Static/syntax: PHP syntax check, JavaScript lint if configured, dependency/security scan, SQL/migration inspection.
- Unit: money/deposit calculation, URL validation, state transition guards, idempotency key generation, provider response normalization.
- Integration: PHP handlers/services against disposable MariaDB schema; transaction commit/rollback; auth/session and CSRF.
- Browser E2E: real customer/admin workflows, responsive and RTL behavior if supported; Playwright only if the existing stack can run it.
- Concurrency: simultaneous booking/hold and wallet debit requests against the same rows.
- Security: access-control, ownership, CSRF, XSS, SQL injection, upload constraints, callback replay/amount mismatch.
- Operational: migration rehearsal, backup/restore, deployment smoke test.

## 3. Critical acceptance matrix
| Scenario | Expected invariant |
|---|---|
| Successful booking | One valid booking consumes intended capacity. |
| Two customers request same exclusive slot concurrently | At most one wins; losing request receives safe unavailable response. |
| Hold expires | Slot becomes available; stale hold cannot confirm later. |
| Gateway success after slot lost | Booking remains unconfirmed; verified amount credits same customer's wallet once. |
| Invalid/failed verification | No booking confirmation and no wallet credit. |
| Duplicate callback | Exactly one payment transition and one ledger posting. |
| Amount/merchant/reference mismatch | Reject; record safe reconciliation/security event. |
| Payment pending | Does not confirm booking. |
| Wallet-only debit | Balance and ledger change atomically; no overdraft. |
| Split gateway failure | Wallet contribution rolls back or is compensated atomically; no lost funds. |
| Top-up callback replay | Exactly one wallet credit. |
| Deposit setting changes | Existing booking snapshots remain unchanged. |
| Invalid/unrelated settings save | Stored deposit/social settings are not silently reset. |
| Specialist save without new image | Existing image path remains unchanged. |
| Invalid/new upload failure | Existing image path remains unchanged. |
| Valid new image | New validated path is stored; old media cleanup follows safe policy. |
| Social URL malicious host/scheme | Rejected; output escaped and link attributes safe. |
| Customer accesses another customer's records | Denied server-side. |

## 4. Test data and safety
Use a disposable local/test DB and synthetic customers. Do not import the operational dump into GitHub Actions, public fixtures, or shared demo environments. Never use production merchant credentials. Provider integration tests use sandbox only after provider selection; unit tests use an explicit fake adapter.

## 5. Test reporting format
Each report must record:
- Commit SHA and exact environment versions.
- Exact command and working directory.
- Test count, pass/fail/skip, and relevant failure excerpt with secrets/PII redacted.
- Data setup and cleanup.
- Whether result is static, unit, integration, browser, concurrency, or manual.
- Known gaps and confidence limits.

## 6. Performance testing
Measure representative baseline before optimizing. Record scenario, dataset, concurrency, warm/cold state, sample count, median/p95, PHP/DB versions, and query plans. Do not state performance claims without actual measurements.

## 7. Release gates
No release-ready QA claim until critical acceptance scenarios pass, regression suite passes, security review has no unaccepted critical/high issue, migration and restore are rehearsed, and production configuration is reviewed.
