---
name: backend-development
description: Implements secure PHP application services and booking/payment workflows with transactions, validation, and provider isolation.
---

# Backend development workflow

1. Trace existing request path from route/form to handler, domain logic, SQL, and rendered response.
2. Identify authentication, authorization, CSRF, validation, and error-handling conventions before adding a path.
3. Keep business logic independent of provider SDKs. Define a narrow adapter only where an external provider is confirmed.
4. Recompute amounts and permissions on the server. Validate ownership and state transitions.
5. Wrap multi-record financial and booking operations in a transaction. Lock relevant account/slot/hold rows.
6. Add unique idempotency keys and safely handle duplicate callback/retry paths.
7. Never treat a browser redirect or client-side success flag as proof of payment. Verify server-to-server.
8. Add tests for invalid input, unauthorized access, rollback, replay, and concurrency.
9. Document migrations and API/service contract changes before merging.

Real payment stays disabled until provider and merchant onboarding are complete.
