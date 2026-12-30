# BEAUTIFUL — database design

**Status:** Logical design requirements only. No physical ERD or migration is approved until the archived schema is inspected.

## 1. Existing schema evidence
Existing project docs report a 35-table MariaDB 10.4.32 schema and a schema-only installer file db/beautiful.sql inside the RAR package. The separate operational dump reportedly contains customer names/contact details and logs; it must not be added to public Git. Exact table names, columns, engines, keys, indexes, and foreign keys are not visible in the main branch.

## 2. Inspection deliverable
After archive extraction, record for each table:
- Name, purpose, engine, charset/collation.
- Primary/foreign/unique keys and delete/update behavior.
- Columns, nullability, defaults, timestamp conventions, enum/status values.
- Indexes and known query patterns.
- Data sensitivity and retention considerations.

Produce a source-backed ER diagram and data dictionary before schema changes.

## 3. Logical data responsibilities
Map onto existing tables if suitable; do not create duplicate concepts without need.

| Logical entity | Purpose / invariants |
|---|---|
| Customer/account | Authenticated customer identity and wallet ownership. Use existing canonical customer key. |
| Service/specialist/schedule | Existing catalog and capacity model; exact relationships must be discovered. |
| Booking | Customer, selected service/specialist/slot, state, total price and financial snapshots. |
| Booking hold | Unique temporary ownership of a slot, expires at a server-controlled time, cannot be reused after finalization. |
| Deposit settings | Percentage or fixed amount; defaults apply on install only, never overwrite stored settings during page load. |
| Payment | Internal immutable reference, provider transaction reference, amount/unit, pending/verified/failed state, timestamps, idempotency key. |
| Wallet account | One authoritative account per customer (or equivalent invariant). Cached balance, if used, must reconcile transactionally to ledger. |
| Wallet transaction | Append-only debit/credit ledger with type, amount, reference, idempotency key, status, timestamps. |
| Audit/reconciliation event | Payment mismatch, duplicate callback, refund/compensation, manual adjustment with actor/reason. |

The specification explicitly calls the proposed wallet tables wallet_accounts and wallet_transactions. These names are recommendations, not claims that they already exist.

## 4. Monetary constraints
- Preserve the current unit (documents say toman) until actual schema and gateway documentation establish the exact unit conversion.
- Use integer minor/business units or exact DECIMAL; never FLOAT/DOUBLE.
- Enforce amount > 0 where relevant and prevent negative balance unless policy explicitly permits it.
- Store total, deposit mode/value snapshot, required deposit, paid, and remaining amount on booking or a normalized immutable financial snapshot.
- Ensure all amounts in one transaction share an explicit unit and currency.
- A future deposit configuration change must never rewrite historical snapshots.

## 5. Wallet ledger invariants
- Ledger rows are append-only for ordinary application operations; corrections use a compensating entry, not update/delete.
- Every financial mutation carries unique idempotency key and reference to booking/payment/top-up/adjustment.
- Enforce a unique constraint on idempotency key at the appropriate scope.
- A debit cannot overdraw an account unless the confirmed business policy permits it.
- Account row and ledger entry are updated/inserted in one transaction if a cached balance is maintained.
- Never trust balance or direction sent by the browser.
- Admin adjustment requires explicit permission, actor identity, reason, and audit event.
- Reconcile account balance to ledger in QA/operations.

## 6. Booking hold and concurrency
- Inspect existing slot model first; do not duplicate or bypass it.
- Represent hold owner, booking identity, slot identity, and expiration.
- Prevent two active holds/confirmed bookings from occupying the same exclusive capacity.
- Use transactional locks and database constraints as defense in depth.
- Expiration is a state transition, not only a client-side countdown.
- Post-verification recheck must lock and compare hold owner and expiry before confirming.

## 7. Migrations
- Use versioned SQL migrations consistent with actual project conventions.
- Add only compatible nullable/defaulted columns first where possible; backfill/reconcile before tightening constraints.
- Record preflight checks, backup instructions, forward migration, rollback limits, expected locks/downtime, and validation queries.
- Test against a copy of the exact schema and expected MariaDB version.
- Never run unreviewed migrations on a production database.
- Operational data migration requires explicit authorization and a secure private workspace; never copy it to public fixtures.

## 8. Indexes
Do not prescribe index names/columns before examining queries. Review index coverage for:
- availability lookup by specialist/service/date/time;
- active holds and expiry scan;
- bookings by customer/date/state;
- payment lookup by internal/provider reference and idempotency key;
- wallet ledger by account/time/reference;
- reporting filters that are actually used.

Verify plans with EXPLAIN and realistic test data. Consider write amplification and MariaDB 10.4 limitations.

## 9. Approval
Database Architect drafts schema changes; Backend and Security review financial/auth invariants; Project Manager approves shared contracts; QA runs migration and rollback checks.
