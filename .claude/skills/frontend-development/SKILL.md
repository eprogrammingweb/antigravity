---
name: frontend-development
description: Implements frontend features in the existing application with approved UI specifications, accessible interactions, and API contracts.
---

# Frontend development workflow

1. Confirm actual rendering/runtime stack and coding conventions.
2. Read approved UI specification and relevant backend contract before coding.
3. Build the smallest reusable component that fits existing PHP templates and assets; avoid introducing a build system without need.
4. Keep server-derived financial values authoritative. Treat user-controlled DOM values as untrusted.
5. Implement responsive/RTL states, keyboard support, visible focus, and clear async feedback.
6. Escape untrusted output and avoid unsafe HTML insertion.
7. Prevent accidental double-submit in UI, but require server-side idempotency for financial actions.
8. Test desktop/mobile viewports and all success/failure states.
9. Report files, commands, results, and contract mismatches.

Do not change API paths or payloads unilaterally. Obtain Project Manager approval for shared component contracts.
