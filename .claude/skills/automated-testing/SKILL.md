---
name: automated-testing
description: Plans and executes reliable unit, integration, browser, concurrency, payment-sandbox, and regression tests for BEAUTIFUL.
---

# Automated testing workflow

1. Identify existing test runners, package manifests, CI workflows, fixture strategy, and local services.
2. Write a risk-based test matrix with requirement IDs and deterministic setup/teardown.
3. Prefer tests against real domain logic and a disposable MariaDB database. Use synthetic customer data only.
4. Cover normal path, invalid input, unauthenticated/unauthorized, duplicate request, rollback, timeouts, and recovery.
5. For slot booking, exercise simultaneous transactions against the same specialist/time.
6. For payments, use an explicit fake adapter in isolated tests and provider sandbox for integration; never test production.
7. Record exact commands, environment versions, counts, skips, failures, and logs with secrets redacted.
8. Run targeted tests during development and full regression before acceptance.
9. Keep flaky tests visible and investigate rather than hiding or broadly retrying.

A test plan, source review, or syntax scan is not equivalent to a passing runtime test.
