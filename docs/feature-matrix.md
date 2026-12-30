# BEAUTIFUL — feature matrix

**Status key:** Specified = documented requirement; Reported = claimed in project docs but not source-verified; Unknown = source/product discovery required; Not started = no implementation evidence in current branch tree. Statuses do not mean runtime tests passed.

| ID | Feature | Current evidence/status | Owner | Acceptance evidence |
|---|---|---|---|---|
| FR-001 | Service discovery | Reported product purpose; detailed behavior unknown | Frontend / Backend | Screens and server queries inspected; browser flow |
| FR-002 | Appointment booking | Reported; current booking implementation not inspected | Backend / Database | Successful booking and concurrency test |
| FR-003 | Specialist image edit | Required to preserve existing image | Backend / QA | No-change, replacement, invalid upload tests |
| FR-004 | Instagram/Telegram settings | Reported existing behavior; validation required | Backend / Security | Domain allowlist and rendered-link tests |
| FR-010 | Adjustable deposit | Specified | Backend / UI | Percentage/fixed validation and persistence tests |
| FR-011 | Booking money snapshots | Specified | Backend / Database | Historical snapshot regression |
| FR-012 | Customer wallet view/history | Specified | Frontend / Backend | Balance/history reconciliation |
| FR-013 | Append-only wallet ledger | Specified | Database / Backend / Security | Unique ledger posting and audit test |
| FR-014 | Wallet-only settlement | Specified | Backend | Balance, locking, rollback tests |
| FR-015 | Gateway settlement | Specified; provider unselected | Backend / Security | Sandbox verification, disabled-live-mode proof |
| FR-016 | Split settlement | Specified | Backend / Database | Failure compensation and reconciliation tests |
| FR-017 | Wallet top-up | Specified | Backend | Pending/verify/credit and duplicate callback tests |
| FR-018 | Idempotent callbacks | Specified | Backend / Security | Replay tests |
| FR-019 | Temporary slot holds | Specified; current mechanism reported | Backend / Database | Concurrent hold tests |
| FR-020 | Hold expiry | Specified | Backend | Deadline and release tests |
| FR-021 | Capacity recheck after payment | Specified | Backend / Database | Lost-slot credit-to-wallet test |
| FR-022 | Financial admin reporting | Specified | Frontend / Backend | Values reconcile with ledger |
| FR-023 | Safe social URLs | Specified | Backend / Security | Allowlist, escaping, rel attributes |
| FR-030 | Server-side authority | Non-negotiable security requirement | All | Negative client-tampering tests |
| FR-031 | Secret isolation | Non-negotiable security requirement | Security / Ops | Repository and deployment audit |
| FR-032 | Live payment release gate | Explicit requirement | PM / Security / QA | Provider selected, sandbox evidence, approval |
| FR-033 | Personal-data minimization | Explicit requirement | Security / Ops | Tracked-file and fixture audit |
| FR-034 | Image edit fallback safety | Explicit requirement | Backend / QA | Failure does not clear old path |

## Release gates
- Do not mark any feature “implemented” based on this matrix alone.
- Each feature must have source references, tests, and a QA result before the matrix status changes to verified.
- External payment remains blocked until provider and merchant setup are supplied and sandbox evidence exists.
