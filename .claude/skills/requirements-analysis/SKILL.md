---
name: requirements-analysis
description: Extracts and traces evidenced product requirements, roles, workflows, integrations, quality needs, and open questions for BEAUTIFUL.
---

# Requirements analysis workflow

1. Inventory repository recursively, including hidden files, archives, SQL schemas, README, deployment files, and tests. Record what was actually inspected.
2. Read every product specification. Reconcile conflicting claims by date and evidence; do not silently choose one.
3. Classify statements as confirmed requirement, existing behavior to verify, technical constraint, assumption, or open question.
4. Build a role/permission matrix from actual login and authorization code. Do not invent roles just because a table exists.
5. Map user journeys with entry conditions, decisions, success/failure outcomes, and data mutations.
6. Identify external providers and integration boundaries. Treat provider as unselected until named and verified.
7. Extract non-functional requirements: data protection, concurrency, availability, accessibility, localization, performance, and deployment.
8. Assign stable IDs and map each requirement to design artifacts, implementation tasks, and tests.
9. Record unresolved product/operational decisions in docs/assumptions-and-open-questions.md with owner, impact, and resolution criterion.
10. Update docs/requirements.md, docs/user-journeys.md, and docs/feature-matrix.md.

Acceptance: no requirement is presented as implemented without code/test evidence; material ambiguity is visible and traceable.
