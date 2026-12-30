# BEAUTIFUL — security architecture

**Status:** Security baseline and mandatory controls; source audit pending until the archive is inspected.

## 1. Assets and trust boundaries
Assets: customer personal/contact data, account credentials/sessions, booking/calendar data, specialist images, wallet balances/ledger, payment references, merchant credentials, database backups, and admin configuration.

Trust boundaries: anonymous browser → PHP application; authenticated customer/admin/staff → role-protected handlers; PHP → MariaDB; PHP → payment provider; public assets → upload storage; deployment operator → server/configuration.

## 2. Authentication and authorization
- Inspect password hashing and session lifecycle. Require modern password hashing supported by the deployed PHP version.
- Rotate session ID after authentication/privilege change; set Secure, HttpOnly, and appropriate SameSite cookies under HTTPS.
- Enforce server-side authentication and role/object-ownership checks on every protected endpoint, including AJAX and direct POST requests.
- Validate customer ownership of booking, wallet, and payment references; never rely on hidden form inputs.
- Apply least privilege to admin functions, wallet adjustments, refunds, and settings.
- Exact roles must be derived from source and agreed permissions; do not infer them from UI visibility.

## 3. Request and data protection
- Use parameterized prepared SQL for all untrusted values.
- Validate types, bounds, formats, and state transitions on server.
- Escape output contextually (HTML text, attribute, URL, JS); avoid raw HTML interpolation.
- Protect state-changing session/browser requests with CSRF tokens and Origin/Referer checks as defense in depth.
- Validate redirect destinations and restrict URL schemes/hosts.
- Return generic public errors; keep sanitized diagnostic details in protected logs.

## 4. Payment/wallet security
- Gateway credentials remain server-only, outside public web root and Git.
- Keep production and sandbox credentials/endpoints separate; default live mode disabled.
- Treat redirect/return parameters as untrusted. Authenticate callback and perform provider-side verification.
- Match merchant account, internal payment reference, provider reference, exact amount and unit, and verified terminal status.
- Enforce idempotency and unique provider references in the database.
- Serialize wallet and booking state changes in one transaction; record append-only ledger events.
- Detect amount mismatch, replay, unknown reference, and success after hold expiry as security/reconciliation events.
- Do not let administrator-facing support operations silently mutate ledger history.

## 5. File upload safety
- Inspect existing upload paths and web server execution rules.
- Enforce size/type limits, inspect actual file content and decode image, randomize filename, and reject active content.
- Prevent PHP/script execution in upload folders.
- Keep private uploads out of public paths or serve through permission-checked handlers.
- Preserve prior specialist image on absent/failed replacement.
- Do not commit uploaded customer media or production data.

## 6. Secrets, privacy, and operations
- Never commit config/config.php, passwords, API keys, merchant ID/secret, production dumps, or private uploads.
- Use sanitized config/config.example.php with placeholders only.
- Use least-privilege DB users and separate read/write/admin permissions where practical.
- Use HTTPS and secure web server headers; disable production display_errors.
- Restrict log/backup access, define retention, and redact PII and tokens.
- Verify backup and restore, access logging, and incident response.
- Public demos must use synthetic data.

## 7. Security verification checklist
- Authentication/session review, account takeover boundaries, brute-force and recovery policy.
- Authorization matrix tests for customer, administrator, and any confirmed staff role.
- SQLi/XSS/CSRF/open redirect/upload path tests.
- Payment callback authenticity, amount mismatch, replay/idempotency and slot-loss recovery.
- Wallet negative-balance/concurrent-debit and manual-adjustment controls.
- Git/tracked-file secret and PII scan.
- Production configuration and backup restore rehearsal.

## 8. Current status
No application-source security findings can be responsibly claimed yet. This document describes required controls; actual vulnerability findings need file/line evidence after source extraction.
