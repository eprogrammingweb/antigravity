# BEAUTIFUL — project instructions

## Mission and source of truth
BEAUTIFUL is an existing PHP/MySQL beauty-salon booking application. Preserve the current application and public behavior; do not replace it with a new framework or greenfield implementation without an approved architecture decision.

Read docs/requirements.md, docs/assumptions-and-open-questions.md, docs/system-architecture.md, docs/database-design.md, docs/api-specification.md, docs/security-architecture.md, and docs/implementation-roadmap.md before implementation. Read the original Persian specifications under docs/ as well.

The application currently exists in the repository as docs/beautiful.rar. Its contents have not yet been inspected in this environment. Extract it into an isolated working copy and inventory it before changing application code. Do not infer the archive contents from its filename or from prior documentation statements.

## Verified repository facts and evidence status
- Product: BEAUTIFUL, a salon booking system (README).
- Documented runtime: PHP 8.2.12 and MariaDB 10.4.32 (review document; verify from extracted source and deployment host).
- The review document reports 41 PHP files, 6 JavaScript files, and 35 tables in the delivered schema/dump. These are reported counts until independently rechecked.
- The documented database is MariaDB/MySQL and money values are currently described in toman.
- Existing specifications require adjustable deposits, a wallet ledger, gateway verification, idempotent callbacks, slot holds/expiry, social-link validation, and preserving specialist images on edits.
- Real gateway payments must remain disabled until a provider is selected and sandbox verification is complete.
- The operational dump is described as containing customer personal data. Never commit it or use it for public/demo data.

## Coordination rules
- The Project Manager is the coordination authority for shared architecture, database contracts, API contracts, and milestone acceptance.
- Departments may independently inspect and propose changes. They must not independently alter shared schemas, request/response contracts, status enums, or cross-module behavior.
- Record material decisions in docs/architecture-decisions/ before implementing them.
- Use small, reviewable changes and migrations. Never modify production data or live payment credentials.
- Do not overwrite or delete existing files before understanding their purpose.
- Keep existing behavior working unless a requirement explicitly changes it.

## Engineering standards
- Inspect runtime, PHP version, schema, entry points, authentication, deployment layout, and test commands before choosing tools or adding dependencies.
- Keep business rules on the server. Never trust browser-submitted price, deposit, wallet balance, payment status, user role, or slot availability.
- Use prepared statements, output escaping, CSRF protection for state-changing browser requests, server-side authorization, and transactions for money and booking concurrency.
- Use integer monetary units consistent with the existing schema; do not introduce floating-point money calculations or silently change toman/rial semantics.
- Every payment callback and wallet ledger mutation must be idempotent and auditable.
- Secrets, operational dumps, customer data, and private uploads must stay out of version control and public web roots.
- Prefer the existing stack and a modular-monolith design. Do not add microservices or unnecessary infrastructure.
- Add/update tests for behavior changes. Never claim a test, integration, or performance measurement passed unless it was executed.
- Use meaningful commit messages. Never commit credentials or personal data.

## Milestone gates
1. Requirements: evidenced requirements, roles, journeys, external dependencies, and open questions documented.
2. Architecture: existing source and schema inspected; system/data/security/UI contracts reviewed by the Project Manager.
3. Implementation: migration and API changes coordinated; feature tests and review completed.
4. Release: regression, security, performance, backup/restore, and deployment checks completed; residual risks documented.

## Current constraint
No local checkout or runnable application environment was available during the initial inspection. The repository currently carries the application in a RAR archive. Do not claim the application has been built, run, tested, benchmarked, or deployed until archive extraction and environment setup are complete.
