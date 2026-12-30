# BEAUTIFUL — system architecture

**Status:** Target architecture baseline. Must be reconciled with the extracted legacy source before implementation.  
**Decision owner:** Project Manager.

## 1. Architecture principles
- Preserve the existing PHP/MySQL application and customer-facing behavior.
- Prefer a modular monolith on the documented runtime rather than adding services or a framework without measured justification.
- Place all authoritative business decisions on the server.
- Treat booking capacity and money movement as transactional, auditable state changes.
- Isolate payment provider specifics behind a server-side adapter.
- Keep secrets/private uploads and operational personal data outside public Git and web roots.
- Evolve legacy schema with additive, versioned migrations.

## 2. Current state vs target
Current repository main branch visibly contains README and project documents plus docs/beautiful.rar. Application code and schema are not individually inspectable via the visible tree. Project documents report PHP 8.2.12, MariaDB 10.4.32, 41 PHP files, 6 JS files, and 35 tables. These counts/versions remain unverified.

Target logical modules (map to actual files after extraction):
1. Presentation: PHP-rendered pages, forms, templates, CSS, JS.
2. Identity/access: session authentication, role/ownership policies.
3. Catalog: salon settings, services, specialist profiles, image assets.
4. Scheduling: availability, slot capacity, temporary hold, expiration, booking state machine.
5. Pricing: server-derived service total, deposit configuration, financial snapshot.
6. Wallet: account, append-only transaction ledger, reconciliation.
7. Payments: pending payment lifecycle and provider adapter/verification.
8. Reporting: booking/payment/remaining-balance views.
9. Infrastructure: database access, validation, logging, file storage, configuration.

These are responsibility boundaries, not claims that current code already has them as packages/classes.

## 3. Critical booking/payment flow
1. Authenticated customer submits service/specialist/time and payment preference.
2. Server loads service price, deposit settings, customer identity, and eligibility.
3. In a transaction, server checks slot capacity and creates a uniquely identified hold with a bounded expiry.
4. If wallet funds are to be used, lock/check wallet funds and record an idempotent debit or reservation according to the approved split-payment ADR.
5. For gateway amount, create pending payment and request provider session/authority using server-calculated amount and fixed callback URL.
6. Callback/return is only a signal to begin verification. Server-to-server provider verification validates merchant, reference, amount, unit, and status.
7. In a transaction, lock payment/hold/slot rows and re-check hold ownership, expiry, and capacity.
8. If valid, append ledger movements and transition booking/payment atomically to the approved final state.
9. If gateway payment is verified but the hold/slot is lost, keep booking unconfirmed and credit the verified amount to that customer's wallet exactly once.
10. If pending payment expires or fails, release hold and reverse/compensate any reserved wallet funds exactly once.
11. Return a customer-safe status page; never expose raw provider credentials or stack traces.

Exact sequencing of wallet debit vs gateway authorization must be decided after selecting the provider and reviewing its refund/void capabilities. It must not be improvised during frontend implementation.

## 4. Data consistency and concurrency
- Use InnoDB (verify actual table engines) for all tables participating in transactional workflows.
- Define one canonical slot key from the existing schedule model; lock relevant rows or enforce a unique reservation/hold constraint so simultaneous requests cannot both win.
- Keep hold/payment/booking transitions explicit and guarded by current state.
- Use unique idempotency keys at the database layer for provider callback/verification and ledger posting.
- Use integer or exact DECIMAL amounts consistent with current schema and provider unit. Never use floating point for money.
- Store booking-time snapshots so later catalog/deposit configuration changes do not mutate old bookings.
- Use database time consistently for expiry decisions; handle time zone only at presentation and business-calendar boundaries.

## 5. Error handling and logging
- Expected validation/business failures return safe, localized user messages.
- Unexpected failures are logged with correlation IDs and sanitized context.
- Never log passwords, session IDs, secrets, complete payment credentials, or unnecessary customer personal data.
- Payment reconciliation events (amount mismatch, duplicate callback, provider unavailable, slot lost after payment) are auditable and alertable.
- Retried requests must be safe and idempotent where they change money/booking state.

## 6. File storage
- Inspect existing upload behavior before changing paths.
- Validate file extension, MIME/content, size, and image decoding; generate server-side random filenames.
- Prevent script execution in upload directories. Keep private customer uploads outside public web root or serve them through authorized handlers.
- Preserve current specialist image path when no replacement is supplied or a new upload fails.
- Back up media independently from DB and document restore behavior.

## 7. Configuration and external adapters
- Use environment variables or a protected configuration file outside Git and public web root.
- Keep a sanitized config example only.
- Define payment adapter contract only after archive inspection; provider remains unselected.
- Separate sandbox/production endpoints and credentials. Default live payments to disabled.
- Social links are plain validated settings and do not require OAuth/API access in current evidence.

## 8. Deployment model
Expected model is a PHP-capable web server plus MySQL/MariaDB, consistent with project README. Exact provider, document root, cron support, TLS, PHP extensions, and database version must be confirmed. GitHub Pages is not a runtime target for this server-side application.

Production layout should separate public document root from configuration, logs, backups, and private uploads wherever host permits. Deploy with HTTPS, least-privilege DB user, secure session cookies, disabled display_errors, log rotation, monitoring, database backup, and tested restore.

## 9. Observability
Minimum operational events: booking requested/held/expired/confirmed, payment pending/verified/failed, wallet ledger posted/compensated, provider verification mismatch, migration success/failure, and authentication/security failures. Use correlation IDs without logging secrets.

## 10. Architecture validation required
After extracting archive: map each logical module to concrete PHP files; inspect SQL engines/keys; determine whether the existing app already uses transactions and slot locks; identify scheduled-task model; verify public root and config placement; then revise this document and record changes in ADRs.
