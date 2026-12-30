# BEAUTIFUL — implementation roadmap

**Status:** Work plan; progress reflects only repository documentation/configuration work completed on the engineering branch.

## Milestone 0 — Repository and team foundation
**Status: Complete (repository artifacts verified).**
- [x] Locate connected repository and inspect visible file tree.
- [x] Read README and all four existing Persian documents.
- [x] Create dedicated branch chore/engineering-team-foundation.
- [x] Add project instructions, seven department agents, twelve reusable skills, and conservative project hook.
- [x] Verify all 37 expected paths in the committed branch tree and confirm hook executable mode (100755).
- [x] Fetch key agent, skill, settings, requirements, and roadmap files back from the branch for verification.
- [x] Check project agent/skill/settings/hook file conventions against current Claude Code documentation.
- [ ] Execute Claude Code itself against this repository and verify agent discovery/hook execution in an installed Claude Code session.

## Milestone 1 — Extract and inventory existing application
**Status: Blocked by archive access in current execution environment.**
- Retrieve docs/beautiful.rar to a local working copy.
- Inspect manifest, source tree, PHP/JS counts, assets, SQL schema, dependencies, and deployment config.
- Verify PHP/MariaDB versions and all reported 35 tables.
- Keep operational dump and customer records private.
- Establish actual local PHP + MariaDB environment and run baseline tests/lint if safe.

## Milestone 2 — Requirements and current-state design
- [x] Draft requirements, journeys, feature matrix, assumptions/open questions based on documents.
- [ ] Verify roles/permissions and existing workflows against code.
- [ ] Map existing routes, forms, API/AJAX contracts, data entities, and UI screens.
- [ ] UI designer produces source-backed specs; security/database/QA agents provide discovery reviews.
- [ ] PM approves updated architecture and contracts; record changes as ADRs.

## Milestone 3 — Foundation and database changes
- Confirm backup and migration strategy.
- Add schema migrations only after compatibility design and PM approval.
- Verify current slot locking, state transitions, and storage engines.
- Design wallet/payment ledger migration with unique idempotency constraints.
- Add config defaults safely without overwriting existing persisted values.

## Milestone 4 — Backend workflows
- Implement server-calculated deposit and immutable booking financial snapshots.
- Implement expiring booking hold and transactional capacity recheck.
- Implement wallet account/ledger and wallet-only debit.
- Implement provider-neutral payment adapter boundary; provider choice remains a blocker.
- Implement idempotent top-up/payment callback verification and slot-loss credit-to-wallet.
- Keep live gateway mode disabled until sandbox evidence and explicit approval.

## Milestone 5 — Frontend
- Implement approved UI system and responsive/RTL screens in current rendering architecture.
- Connect to approved backend contracts.
- Add booking/wallet/payment/receipt and admin financial views supported by confirmed requirements.
- Add loading/empty/error/success states and accessible forms.

## Milestone 6 — QA and security
- Add unit/integration/browser tests consistent with actual stack.
- Exercise payment/wallet failure and replay paths with fake adapter and sandbox (when available).
- Run concurrency and regression tests.
- Perform security audit and fix release-blocking findings.

## Milestone 7 — Performance and release
- Measure baseline, identify bottlenecks, optimize, and remeasure.
- Finalize environment example, install/upgrade docs, backup/restore, monitoring, smoke test, rollback.
- Test deployment rehearsal on target PHP/MySQL host.
- Produce truthful QA/security/performance report and known limitations.

## Dependencies and stop conditions
- Source extraction blocks implementation against legacy code and schema.
- Gateway provider/merchant onboarding blocks live gateway enablement.
- Product decisions in docs/assumptions-and-open-questions.md block affected financial policy but not independent inspection/documentation.
- Do not mark milestone complete without artifacts and executed verification evidence.

## Execution evidence
- Engineering foundation commit: `dfc59916fd0c8234db392d0b700cf8c78e6c9e04`.
- Branch tree was retrieved and showed all added paths; key files were fetched back from GitHub.
- No application runtime, migration, unit, integration, browser, concurrency, security scanner, or performance tests were executed in this environment.
