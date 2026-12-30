# BEAUTIFUL — API and service specification

**Status:** Behavioral contract baseline. Concrete routes, HTTP methods, payload names, and JSON response envelopes are intentionally not invented; inspect the archive first.

## 1. Existing interface inventory required
Inspect PHP page handlers, forms, AJAX/fetch calls, session checks, callback endpoints, redirects, and response conventions. Record exact path/method/request/content type/response and caller. Preserve the existing server-rendered conventions unless an actual API boundary exists.

## 2. Contract principles
- Every operation has an explicit actor and authorization rule.
- Every input is server-validated; output is escaped/encoded for its context.
- Price, deposit, balance, permission, and slot capacity are server-derived.
- State transitions are explicit and guarded by the current state.
- Financial operations use idempotency and transactional persistence.
- Errors are safe and user-presentable; internal exceptions/secrets are never exposed.
- Use CSRF protection for state-changing browser form/session requests.
- Provider-specific callback shape is deferred until a gateway is selected.

## 3. Logical operations to map to existing routes
### Booking availability and hold
Input: service, specialist, date/time or canonical slot reference, customer session.  
Server behavior: validate service/specialist relationship; calculate availability; inside transaction ensure capacity and create a unique expiring hold.  
Output: booking/hold reference, expiry, computed trusted price/deposit, and available payment methods.  
Errors: validation error, unauthorized, slot unavailable, hold conflict, persistence failure.

### Deposit settings (administrator)
Input: deposit mode (percentage/fixed) and corresponding value.  
Authorization: verified administrative permission.  
Validation: percentage bounds and fixed-amount bounds must be decided; reject irrelevant/missing mode values.  
Behavior: persist only fields actually submitted; defaults must not overwrite previously stored settings on load/save of unrelated preferences.  
Output: saved settings safe for admin UI.

### Payment initialization
Input: internal booking/hold reference and selected method; browser does not submit authoritative amount or wallet balance.  
Server behavior: load booking and price snapshot, validate hold state, compute amount due, create pending payment and server-side provider request.  
Output: provider redirect/session info only; do not disclose merchant secret.

### Payment callback/return
Input: provider-specific signed/opaque return data.  
Server behavior: authenticate/verify with provider server-to-server; compare merchant, internal/payment reference, amount/unit, provider result; idempotently record verification result; recheck hold/capacity in transaction.  
Success: confirm booking and settle ledger, or credit verified payment to same customer's wallet once if the slot was lost.  
Failure: no booking confirmation and no wallet credit.  
Errors/mismatch: record reconciliation event and return safe status.

### Wallet top-up
Input: top-up amount within product-approved limits.  
Behavior: create pending payment. Only valid provider verification posts one wallet credit. Idempotency enforced by database key.

### Wallet payment/split
Input: internal booking reference and method choice.  
Behavior: server locks wallet account, computes debit up to available balance, coordinates gateway remainder, and commits/compensates atomically. Exact reservation sequence awaits provider and product policy review.

### Customer wallet/booking summary
Output: authorized own-account balance, ledger entries, booking total, deposit snapshot, paid amount, remaining amount, and settlement status. Avoid leaking another customer's data.

### Specialist image update
Input: profile fields plus optional image upload.  
Behavior: retain existing image if no new upload; replace only after a fully validated upload succeeds; failed/invalid upload must not clear current path.

### Social settings
Input: Instagram/Telegram URLs.  
Behavior: allowlist valid hostnames, safe URL parsing, store persistently, escape output, open with safe rel attributes.

## 4. Financial state model (logical; align to legacy enums)
Payment lifecycle: pending → verified/paid OR failed/expired. A verified payment is final once. No direct pending→booking-confirmed transition.
Booking lifecycle: preserve existing states, adding hold/expired only if no equivalent exists. A hold may become confirmed only if valid and still owned after verification.
Wallet posting: one uniquely keyed credit/debit/compensation event. Correct errors via compensation, not duplicate mutation.
Do not implement these labels verbatim if existing canonical statuses differ; record an ADR and mapping.

## 5. Provider adapter contract (proposed, provider-neutral)
A server-side adapter should expose equivalent capabilities for:
- create payment request(authoritative amount, internal reference, callback URL);
- verify provider transaction(provider return/reference, expected amount, expected unit);
- optionally void/refund where supported and approved;
- parse/normalize provider errors without exposing sensitive data.

Provider-specific signature algorithms, endpoint names, parameter names, amount units, timeouts, and retry rules must come only from the selected provider's official documentation.

## 6. Error semantics
Define stable error categories after the actual route style is inventoried: validation, authentication, authorization, conflict/unavailable slot, expired hold, payment pending, payment rejected, provider unavailable, duplicate/replayed event, and internal error. Do not return stack traces, SQL error text, secrets, or customer data.
