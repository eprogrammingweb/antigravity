# BEAUTIFUL test suite

The main branch currently exposes project documentation and a compressed application archive, not individually browsable test files. No tests have been executed in this environment.

After extracting the source:
1. Inventory existing tests and test-runner configuration before adding dependencies.
2. Preserve operational data privacy; use a disposable schema and synthetic fixtures only.
3. Add unit tests for pricing/deposit calculations, URL validation, and state transitions.
4. Add integration tests for booking holds, wallet ledger posting, payment verification/idempotency, and migration behavior.
5. Add browser tests for real customer/admin workflows if supported by the existing runtime.
6. Add concurrency tests for slot exclusivity and wallet debit serialization.
7. Follow docs/testing-strategy.md and record exact commands/results.

Never commit production dumps, secrets, or real customer records as fixtures.
