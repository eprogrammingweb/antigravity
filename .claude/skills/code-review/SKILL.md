---
name: code-review
description: Reviews diffs for correctness, security, compatibility, maintainability, tests, and unintended scope changes.
---

# Code review workflow

1. Read task requirements, relevant ADRs, contracts, and full diff.
2. Trace changed code into callers, persistence, and external dependencies.
3. Prioritize correctness, data loss, authorization, security, concurrency, regressions, and performance.
4. For each finding include severity, exact file/line, triggering scenario, impact, and minimal remedy.
5. Check migrations are compatible and no secrets, customer data, generated binaries, or unrelated formatting churn were added.
6. Verify test coverage against requirement and execute checks when environment permits.
7. Distinguish confirmed defects from questions and stylistic suggestions.
8. Provide merge recommendation and unresolved risks.

Do not approve based only on tests passing; inspect business invariants and permission boundaries.
