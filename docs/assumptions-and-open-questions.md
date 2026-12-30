# BEAUTIFUL — assumptions and open questions

**Purpose:** Keep unknown product and operational decisions visible. Defaults below are reversible engineering assumptions, not confirmed customer requirements.

| ID | Question / uncertainty | Current assumption | Impact | Owner / resolution evidence |
|---|---|---|---|---|
| OQ-01 | Where is the actual source checkout and how is docs/beautiful.rar accessed/extracted? | Main branch archive is authoritative source payload; inspect before edits. | Blocks source-level implementation, static analysis, and tests. | PM: extract archive and inventory all files/schema. |
| OQ-02 | Are 41 PHP, 6 JS, and 35 SQL table counts current? | Treat review document counts as reported, not verified. | Determines migration and test scope. | Database/QA: archive manifest and schema inspection. |
| OQ-03 | Which payment gateway and merchant account are selected? | Provider-independent interface; live integration disabled. | Blocks sandbox and production payments. | Product owner: provider, region, account, API docs, sandbox credentials through secure channel. |
| OQ-04 | Are existing bookings paid in full, deposit-only, or both? | Preserve current business behavior; add specified snapshots and methods. | Critical to financial invariants and cancellation/refund. | Product owner + Backend: current workflows and written policy. |
| OQ-05 | What do toman/rial values mean at each database and provider boundary? | Keep existing stored unit; normalize provider amount only with provider docs. | Prevents 10x conversion errors. | Database + Payment owner: sample schema/data dictionary and provider API unit. |
| OQ-06 | What booking hold duration and expiration scheduler are desired? | Use configured bounded TTL; do not choose a value without product approval. | Availability and slot leakage. | Product owner: SLA/UX policy and cron/worker availability. |
| OQ-07 | What are wallet top-up/booking minimums, maximums, and expiry policy? | No client-side policy; validate from approved server configuration. | Fraud, UX, financial exposure. | Product owner: limits/terms. |
| OQ-08 | How should cancellation, no-show, refund, and wallet cash-out work? | No cash-out or refund policy is inferred; append audit entries only as policy authorizes. | Financial/legal impact. | Product owner/legal/accounting: policy matrix and deadlines. |
| OQ-09 | What exact roles and permissions exist? | Do not invent specialist/staff role. Derive roles from authentication code. | Authorization and UI route map. | Security/PM: source-backed permission matrix. |
| OQ-10 | Are the Persian UI, RTL, timezone, and calendar conventions universal? | Preserve current locale behavior; apply RTL only where required. | Date/time display and booking semantics. | UI/PM: page inventory and locale policy. |
| OQ-11 | Which production host, PHP extensions, web server, and DB edition/version are available? | Stay compatible with documented PHP 8.2/MariaDB 10.4 until host is verified. | Deployment and migration feasibility. | Ops/owner: hosting control panel/runtime details. |
| OQ-12 | Which outbound channels (email/SMS/WhatsApp) send booking/payment notifications? | None assumed. | Recovery, notification and privacy requirements. | Product owner: provider and message templates. |
| OQ-13 | What are expected traffic, peak concurrency, and uptime? | Measure first; avoid infrastructure changes. | Capacity and performance targets. | Owner: expected load, usage windows, availability target. |
| OQ-14 | Is a customer data migration needed from the separate operational dump? | Keep it out of Git; process only in controlled private environment with authorization. | Migration, privacy, and recovery. | Data owner: approved migration plan and backup/retention. |
| OQ-15 | What currency and tax/discount treatment is displayed in booking receipts? | Preserve existing application rules; no new tax assumptions. | Invoice correctness. | Finance/product: pricing policy and examples. |
| OQ-16 | What public demo data and accounts are allowed? | Use synthetic records and clearly marked test-only payment mode. | Safe preview/review. | PM/Security: sanitized dataset and credentials lifecycle. |

## Blockers vs non-blockers
**Blocking source implementation:** OQ-01 and archive inspection; exact legacy schema/routes are unknown.  
**Blocking real payment integration:** OQ-03, OQ-05, sandbox credentials, and provider verification details.  
**Can proceed independently:** requirements traceability, codebase inventory tooling once source is present, UI/accessibility review, test harness planning, and schema-only inspection.  
**Must not be assumed:** hold TTL, cancellation/refund rules, wallet limits, cash-out, notifications, roles, or provider choice.

Review this table at each milestone. Resolve decisions with evidence and record cross-cutting choices as ADRs.
