# Testing strategy

Use the React source as a parity oracle only after pinning its commit and approving expected outputs. Save anonymized deterministic fixtures and expected pesewa integers; compare every row, not only totals. Do not rely on manual visual inspection for money correctness.

## Unit/domain tests
- Money parser: commas/whitespace, 0/1/2 decimals, invalid precision, negatives, max, format/pesewa boundaries.
- GRI defaults: enumerate every built-in line from `data/ledgerLines.ts`; override true/false, absent key, unknown/custom line.
- Remittance: zero, one pesewa, values around half-pesewa rounding boundaries, large safe amounts; ensure each component exactly matches reference.
- Weekly assessment: Monday/Sunday inclusivity, adjacent week, excluded ineligible/expense, additional income, multi-line allocation and tied largest remainders, total reconciliation.
- Quarters: leap year, month/year boundaries and inclusive ISO dates.
- Report/totals: every line, zero transactions, eligible GRI, positive manual remittance, partial manual override, computed fill, surplus and discrepancy fixture.
- Archive: excluded from active totals, restore exactly once, clear behavior and timestamp ordering.

## Repository and integration tests
Drift CRUD/transactions, rollback, migrations from each supported schema, stable IDs, corruption handling, line rename/history, outbox idempotency, retry, tombstones, conflict retention, local/cloud reconciliation and restore. Firebase emulator tests should cover auth, membership/approval, rules, admin Functions, integer amount validation and revoked access. Avoid production data.

## UI tests
Widget tests for login/profile gates, transaction form validation and draft preservation, line selection, period navigation, GRI report, report export flow, archive restore confirmation, offline/sync status, theme/text scaling and notification read/action. Integration flows: create income -> verify dashboard/GRI -> report -> archive/restore; offline create -> reconnect -> exactly one cloud record.

## Release checks
Run `dart format --set-exit-if-changed`, `flutter analyze`, `flutter test`, Android build and iOS build on supported macOS CI. Test small/large screen, VoiceOver/TalkBack, dark/light, denied permissions, no network, clock/timezone boundary, process restart and backup recovery. Record commands, versions and results. Never claim feature completion when its relevant tests have not run.
