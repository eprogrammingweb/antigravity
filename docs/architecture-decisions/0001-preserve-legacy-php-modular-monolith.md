# ADR-0001: Preserve the legacy PHP/MySQL application

- **Status:** Accepted as the lowest-risk provisional direction; re-evaluate after source inspection.
- **Date:** 2026-12-30
- **Decision owner:** Project Manager

## Context
The README and project documents identify BEAUTIFUL as an existing PHP/MySQL application. A compressed archive is the only visible application payload in main. There is no source-level evidence yet that a rewrite is necessary.

## Decision
Preserve the existing PHP/MySQL application and evolve it incrementally. Organize responsibilities into logical modules (presentation, identity/access, catalog, scheduling, pricing, wallet, payments, reporting, infrastructure) without forcing a new framework or separate services.

## Consequences
- Lowest disruption to the delivered product and shared-host deployment model.
- Legacy code conventions may constrain modularity and testability; improve incrementally after inventory.
- Actual package/module boundaries remain undefined until source inspection.
- A framework or service split requires measured evidence and a separate ADR.

## Revisit when
Archive inspection demonstrates an unmaintainable/security-incompatible foundation, or deployment/scale requirements cannot be met by the current runtime.
