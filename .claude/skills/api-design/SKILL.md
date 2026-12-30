---
name: api-design
description: Defines stable request/response and service contracts, validation rules, error semantics, and payment callback boundaries.
---

# API design workflow

1. Inventory existing routes, forms, AJAX calls, callback URLs, response formats, and authentication checks.
2. Preserve established conventions unless there is a measured reason to change them.
3. For each operation document actor, authorization, inputs, validation, state transition, outputs, errors, side effects, and idempotency.
4. Define a stable error envelope only for endpoints that actually use a JSON API; do not force JSON conventions onto server-rendered forms.
5. Specify server-side price/deposit calculation and ownership checks.
6. For payment callbacks document authenticity verification, merchant identity, amount/currency checks, reference matching, replay behavior, and final verification.
7. Define timeout/retry behavior without exposing secrets or internal exceptions.
8. Keep schema, backend, and frontend contracts synchronized through Project Manager approval.
9. Add contract tests for critical paths.

Do not invent a provider-specific callback shape until the provider is selected.
