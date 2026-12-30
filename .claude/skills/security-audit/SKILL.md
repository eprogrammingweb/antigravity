---
name: security-audit
description: Performs an evidence-based threat review of PHP/MySQL application code, sessions, authorization, uploads, payments, secrets, and deployment.
---

# Security audit workflow

1. Establish scope and inspect source, configuration examples, SQL, dependencies, upload locations, and deployment layout.
2. Trace trust boundaries; create a threat list for anonymous users, customers, specialists, administrators, and external providers as roles are confirmed.
3. Check authentication, session fixation, cookie flags, password hashing, authorization, and object ownership.
4. Check prepared SQL, context-aware HTML escaping, CSRF, open redirects, file uploads, unsafe URL fetching, and error disclosure.
5. Check money/booking workflows for server-side computation, transactionality, locking, replay, idempotency, and audit trails.
6. Search tracked files and logs for secrets and personal data without copying values into output.
7. Rate findings by severity, likelihood, impact, and exploitable path; include exact file/line references.
8. Propose minimal fixes and tests. Retest each finding after remediation.
9. Record residual risks in docs/security-architecture.md and release report.

Never place secrets or operational customer data in test fixtures, commits, logs, or generated documentation.
