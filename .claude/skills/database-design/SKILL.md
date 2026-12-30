---
name: database-design
description: Inspects and evolves the existing MariaDB schema with safe migrations, normalized relationships, constraints, indexes, and data integrity.
---

# Database design workflow

1. Extract and inspect schema only; keep operational data dumps private.
2. Record MariaDB version, storage engines, charset/collation, PK/FK constraints, indexes, enum values, and timestamp conventions.
3. Build a data dictionary and ER diagram grounded in actual schema.
4. Map affected queries and access patterns.
5. Propose additive migrations first; include preflight checks, backup guidance, forward migration, rollback limits, and reconciliation.
6. Enforce uniqueness for idempotency and business keys in the database, not only in application code.
7. Use decimal/integer types consistent with current money unit; never store financial values as floating point.
8. Test migrations on a copy of the schema and test rollback where safe.
9. Get Project Manager approval before changing shared table/field/status contracts.

Do not fabricate an ERD or table names before the archive's actual schema is available.
