# BEAUTIFUL — requirements baseline

**Status:** Baseline from repository documentation; application-source verification pending.  
**Product:** Beauty salon booking system.  
**Evidence read:** README.md and all four existing Persian documents under docs/ on 2026-12-30.

## 1. Product purpose
BEAUTIFUL is a PHP/MySQL application for salon service discovery and appointment booking. Its operational source is currently stored in docs/beautiful.rar, not as individually browsable source files in the main branch. Repository documents state that the system is intended to run on a PHP/MySQL host; GitHub Pages cannot execute the PHP application.

## 2. Evidence and confidence
- **Confirmed by repository README:** Product is a salon booking system; documented stack is PHP and MySQL; deployment requires a PHP/MySQL host.
- **Stated in project review, pending archive verification:** PHP 8.2.12, MariaDB 10.4.32, 41 PHP files, 6 JavaScript files, 35 tables.
- **Stated in delivery/deployment documents:** db/beautiful.sql in the archive is schema-only; a separate operational dump contains personal data and must not be published.
- **Explicit feature requirements:** captured below from BOOKING-WALLET-PAYMENT-SPEC-FA.md and BEAUTIFUL-REVIEW-AND-PAYMENTS-PLAN-FA.md.
- **Not established:** exact routes, screen inventory, role names and permissions, provider selection, production host, complete existing booking lifecycle, and tests.

## 3. Functional requirements

### Existing product capabilities — verify against source
- **FR-001 Service discovery:** The application provides a salon/service-oriented customer booking experience. Exact search/filter/detail behavior must be inventoried from source.
- **FR-002 Booking:** Customers can request an appointment with a specialist/service and a time slot. Existing server-side concurrency/slot-lock behavior is reported by project docs and must be inspected, not assumed.
- **FR-003 Specialist management:** Specialist profile editing includes an image. An edit that does not upload a replacement must retain the current image.
- **FR-004 Social links:** Footer Instagram and Telegram links are read from salon settings. Their values must be valid links for the intended platform.

### Required booking, deposit, wallet, and payments enhancements
- **FR-010 Deposit configuration:** Admin can configure a deposit as a percentage or fixed amount. Default mode is percentage; suggested initial percentage is 10%. The setting is mutable, and saving an unrelated setting must not reset it to a default.
- **FR-011 Financial snapshots:** Each booking stores total service price, deposit rule/value at booking time, required deposit, amount paid, and remaining amount. Later deposit-setting changes must not alter historical bookings.
- **FR-012 Wallet account:** Customer wallet balance and transaction history are visible to the customer as permitted by the final role/permission model.
- **FR-013 Immutable ledger:** Wallet mutations use an auditable append-only ledger. Documented transaction categories are top-up, booking debit, booking refund, and adjustment. Every entry has amount, direction, reference, idempotency key, status, and timestamps.
- **FR-014 Wallet-only payment:** A customer may pay using wallet funds up to the payable amount, subject to a server-side balance check and atomic debit.
- **FR-015 Gateway payment:** A customer may pay through a selected gateway. A payment begins pending; only a verified server-to-server callback/verification may finalize it.
- **FR-016 Split payment:** A customer may combine wallet funds and gateway payment. Wallet debit is capped at available balance; if gateway payment fails, the wallet debit is rolled back or compensated atomically.
- **FR-017 Wallet top-up:** Wallet top-up uses pending → provider verification → wallet credit. Browser redirects or client-side state never credit funds.
- **FR-018 Idempotency:** Repeated callbacks/retries cannot duplicate a payment, wallet credit, debit, or refund.
- **FR-019 Slot hold:** Server checks capacity inside a database transaction and creates a unique temporary hold with an expiry.
- **FR-020 Payment deadline:** Booking payment has a bounded deadline. Expired holds are released; pending payment alone does not confirm a booking.
- **FR-021 Post-payment capacity check:** After provider verification, capacity is checked again inside a transaction. If the hold is still valid, belongs to the booking, and capacity remains available, confirm the booking. Otherwise do not confirm; credit the verified payment to that same customer's wallet.
- **FR-022 Management reporting:** Admin can see booking total, required deposit, paid amount, and remaining balance. Exact report filters/exports require source and stakeholder verification.
- **FR-023 Social URL validation:** Admin-managed Instagram/Telegram URLs are validated against allowed domains, stored as settings, HTML-escaped on output, and opened with safe link attributes.

### Security and operational requirements
- **FR-030 Server authority:** Prices, deposits, balances, permissions, payment state, and slot capacity are computed/validated server-side.
- **FR-031 Secret storage:** Database credentials and gateway merchant secrets remain outside Git and outside public web root.
- **FR-032 Payment gate:** Real payments remain disabled until a provider/merchant account is selected and sandbox tests prove the verification flow.
- **FR-033 Data minimization:** Operational database dumps containing customer data are not committed or used for public demonstrations. Public fixtures are synthetic.
- **FR-034 Image edit safety:** No-upload edits retain the existing specialist image. A failed/invalid new upload must not clear the old image.

## 4. Roles and permissions
The repository documents imply a customer and an administrator, but exact role names, specialist login behavior, and permission granularity have not been verified from the archived source. Do not invent RBAC. Before implementation, extract the authentication tables and route guards and create a source-backed role matrix. At minimum, payment, wallet adjustment, specialist administration, and booking ownership must be permission-checked server-side.

## 5. Integrations and external dependencies
- PHP runtime and MySQL/MariaDB database.
- Payment provider: **not selected/confirmed**. Provider must be chosen by the project owner; merchant identifiers and secrets are unavailable in repository evidence. No live integration can be declared complete.
- Instagram/Telegram are outbound links, not authenticated API integrations in current evidence.
- Hosting provider/web server and transactional email/SMS provider: not established.
- No dependency manifest or lockfile is visible on the main branch outside the archive.

## 6. Non-functional requirements
- Financial and booking operations must be atomic, auditable, and retry-safe.
- No duplicate slot confirmation for the same specialist/time.
- Preserve historical monetary snapshots and unit semantics (documents say toman; verify existing storage/API conventions).
- Protect personal data, credentials, uploads, sessions, and payment callbacks.
- Preserve compatibility with actual PHP/MariaDB versions and shared-host deployment if confirmed.
- Persian copy is present in project docs; inspect page direction and locale conventions. Apply RTL where confirmed.
- Responsive, keyboard-accessible UI is a target for all changed screens; source-derived baseline needed.
- Backup, restore, monitoring, and rollback must be defined before production release.

## 7. Acceptance-critical scenarios
See docs/testing-strategy.md. At minimum: concurrent slot booking, hold expiry, provider verification and duplicate callback, amount mismatch, lost slot after paid callback (wallet credit), wallet-only/split payments, failed gateway compensation, historical deposit snapshot, specialist image preservation, and safe social links.

## 8. Traceability
FR identifiers in this document are the source of truth for feature planning. Update docs/feature-matrix.md when code evidence is available. The existence of a written requirement does not mean the feature is already implemented.
