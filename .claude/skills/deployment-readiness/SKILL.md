---
name: deployment-readiness
description: Prepares repeatable PHP/MariaDB deployment, secrets, migration, backup/restore, monitoring, and rollback procedures.
---

# Deployment readiness workflow

1. Inspect hosting environment, PHP extensions/version, MariaDB version, web server, document root, cron needs, and filesystem permissions.
2. Separate public assets from application code, private uploads, logs, configuration, and secrets.
3. Provide a sanitized example configuration only; never commit live credentials, merchant secrets, or operational dumps.
4. Define schema installation/upgrade steps with preflight checks, backups, and rollback limitations.
5. Test backup and restore, not just backup creation.
6. Configure HTTPS, secure cookies, least-privilege DB credentials, production error handling, log rotation, and monitoring.
7. Keep payment sandbox and production credentials/endpoints separate. Keep live payments disabled until release approval.
8. Define deployment, smoke-test, rollback, and incident steps.
9. Record exact tested environment and known host limitations.

Do not claim production readiness without a successful deployment rehearsal and restore test.
