# BEAUTIFUL — user journeys

**Status:** Workflow baseline inferred from written specifications; validate each step against archived source and product owner expectations.

## Actors (provisional)
- Visitor/customer: discovers a salon service and requests an appointment.
- Administrator: manages salon configuration, specialists, and operational booking/payment information.
- Payment provider: external system used only after provider selection.
- Specialist/staff: possible operational actor; existence and permissions are not confirmed in current browsable files.

Do not turn this provisional actor list into an RBAC design until source roles are inspected.

## J-01 Customer booking with gateway payment
1. Customer discovers an available service/specialist/time using server-supplied availability.
2. Customer selects service and time.
3. Server recalculates trusted price/deposit values and checks capacity inside a database transaction.
4. Server creates a unique temporary booking hold with an expiry.
5. Customer chooses gateway payment (or split payment where wallet balance is available).
6. Application creates a pending payment and redirects to the selected provider.
7. Provider returns control and/or sends callback.
8. Server validates callback authenticity and performs provider-side verification; it checks merchant identity, transaction reference, amount, and currency/unit.
9. Server starts a transaction and rechecks that the hold is valid and belongs to the booking.
10. If capacity still exists, booking is confirmed and financial snapshots are reconciled. If capacity was lost, booking remains unconfirmed and the verified payment is credited to the same customer's wallet.
11. Customer sees an explicit result and updated booking/wallet state.

Failure/alternate paths:
- Provider decline/timeout/invalid verification: no booking confirmation and no wallet top-up.
- Duplicate callback: return the already-recorded result without another ledger posting.
- Expired hold: release the hold and do not confirm booking.
- Amount/reference mismatch: reject and raise an auditable reconciliation/security event.
- Return page visited without verified callback: do not infer payment success.

## J-02 Wallet-only booking payment
1. Customer has a wallet account.
2. Customer chooses wallet as method.
3. Server locks/checks wallet balance and booking hold in one transaction.
4. Server debits at most the amount due and appends a uniquely keyed ledger entry.
5. Booking is confirmed only if slot ownership and payment requirements are satisfied.
6. Customer sees updated wallet balance, ledger entry, and booking receipt.

Failure paths: insufficient balance, stale/expired hold, repeated submit, and database rollback leave the wallet and booking consistent.

## J-03 Split wallet and gateway payment
1. Server computes the amount due and available wallet funds.
2. Wallet contribution is capped at the smaller of wallet balance and amount due.
3. Remaining amount is requested from the selected gateway.
4. The flow records pending gateway payment and a reservation hold.
5. On verified success, a transaction reconciles wallet debit, gateway payment, and booking confirmation.
6. On gateway failure/cancel/timeout, wallet debit is rolled back or atomically compensated.

Exact sequencing and funds-reservation model must be finalized in an ADR before implementation.

## J-04 Wallet top-up
1. Customer enters a top-up amount within configured limits (limits not yet specified).
2. Server creates a pending top-up/payment record and redirects to provider.
3. Only valid provider verification credits the wallet via a unique ledger posting.
4. Replayed callbacks do not credit again.
5. Customer can view the resulting balance and transaction history.

## J-05 Administrator configures deposits and social links
1. Authorized administrator opens salon settings.
2. Administrator selects percentage or fixed deposit mode and enters a valid value.
3. Server validates bounds and persists only valid submitted settings.
4. Unrelated setting changes do not reset deposit or social fields.
5. Authorized administrator updates Instagram/Telegram destinations; server validates host allowlist.
6. Public footer safely renders escaped destinations.

Exact admin UI and setting bounds are open questions.

## J-06 Administrator reviews booking financials
1. Authorized administrator opens booking list/detail/report.
2. System displays total price, deposit snapshot, paid amount, and remaining balance.
3. Values reconcile with the underlying payment and wallet ledger entries.
4. Historical booking snapshots remain unchanged after future configuration updates.

## J-07 Administrator edits specialist profile image
1. Authorized administrator opens specialist edit form.
2. If no new image is chosen, saving keeps the existing image path.
3. If a valid new image is uploaded, the new validated path replaces the old path.
4. If upload fails or file is invalid, the old path is retained and a safe error is shown.

## J-08 Expired hold release and recovery
1. Booking hold reaches its deadline without successful verified payment.
2. Server marks/reconciles the hold as expired and releases slot capacity.
3. A later provider callback cannot confirm a slot no longer reserved by that booking.
4. If the payment is nevertheless verified, the value is credited to the customer's wallet once, rather than producing a double booking.

## Required validation before UI implementation
- Confirm exact actor identities and permissions from authentication code.
- Confirm current discovery, availability, booking, cancellation, and rescheduling journeys.
- Confirm existing payment state model and whether wallet/deposit enhancements already exist in archive.
- Confirm customer messaging/receipt channels and localization behavior.
