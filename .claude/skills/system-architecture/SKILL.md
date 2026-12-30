---
name: system-architecture
description: Produces a repository-grounded application architecture, boundaries, deployment model, ADRs, and milestone plan.
---

# System architecture workflow

1. Inspect runtime and dependency manifests, PHP entry points, routing, service boundaries, persistence, templates/assets, scheduled jobs, uploads, and deployment instructions.
2. Map the current system before proposing changes. Prefer a modular monolith that preserves PHP/MySQL compatibility unless measured evidence requires otherwise.
3. Define responsibility boundaries for presentation, application workflows, domain rules, persistence, and provider adapters. Map each boundary to existing files or mark it proposed.
4. Define critical workflows and transaction boundaries, especially booking holds, wallet postings, and callback verification.
5. Define deployment, secrets, logs, backups, restore, monitoring, and rollback using actual hosting constraints.
6. Identify architecture risks and alternatives. Record material choices as numbered ADRs.
7. Keep API and schema contracts in one authoritative document. Require Project Manager review before parallel implementation.
8. Update docs/system-architecture.md and docs/implementation-roadmap.md.

Do not introduce a new framework, queue, cache, service, or database engine without evidence and an approved decision.
