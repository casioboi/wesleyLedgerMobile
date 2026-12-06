# Data model

## Existing React entities
Source: `frontend/src/ledger/ledgerTypes.ts`, `customLinesStore.ts`, `lib/churchProfileModel.ts`, `wesleyLedgerPayload.ts`, Firestore rules and sync service.

| Entity | Fields observed | Notes |
|---|---|---|
| LedgerTransaction | `id:string`, `dateIso:string`, `kind:income\|expenditure`, `lineId:string`, `amountMinor:number`, `note?:string`, `createdAt:string` | GHS integer pesewas by convention; date is local `YYYY-MM-DD`; currently no updatedAt/owner/sync state in core type. |
| ArchivedLedgerTransaction | transaction fields + `archivedAt:string` | Separate local archive store. |
| ChurchProfile | `society:string`, `circuit:string`, `diocese:string`, `updatedAt:string` | Current cloud tree is per UID; no society ID. |
| LedgerLineDef | `id`, `sectionId`, `sectionTitle`, `label`, `defaultGriEligible?` | Built-in and custom schedule; user overrides stored separately. |
| CustomLinesPayload | `addedIncomeLines[]`, `addedExpenditureLines[]`, `renamedLines:Record<id,label>` | settings payload. |
| LedgerSettings | active quarter, `griOverrides`, `customLines?` | Firestore settings doc; exact runtime schema in `firestoreSyncService.ts`. |
| User metadata | uid, email, displayName, createdAt, approved | Firestore `users_metadata/{uid}`. |
| Subscription/audit | backend-managed account/subscription and activity records | See functions; exact fields are implementation-specific. |

## Proposed Flutter domain model
Use immutable typed entities and explicit converters. Recommended entities:
- `Society(id, name, circuit, diocese, createdAt, updatedAt)`; migration map initially associates old user profile with one generated society but requires ownership decision.
- `Membership(userId, societyId, role, status, grantedAt, revokedAt?)`; do not assume multiple users share data until backend rules/product confirm.
- `LedgerTransaction(id, societyId, kind, lineId, amountMinor:int, occurredOn:LocalDate, note?, createdAtUtc, updatedAtUtc, createdBy, revision, deletedAt?)`.
- `LedgerLine(id, societyId?, kind, sectionId, sectionTitle, label, defaultGriEligible, active, revision)`; preserve stable IDs and historical display snapshots where needed.
- `GriEligibilityOverride(societyId, lineId, eligible, updatedAt, updatedBy)`.
- `QuarterSettings(societyId, year, quarter)` and app preferences separately.
- `ArchivedTransaction` should preferably be transaction lifecycle state/event (archive timestamp/actor) rather than a second unrelated copy; preserve legacy archive import.
- `SyncOutbox(operationId, entityType, entityId, operation, baseRevision, payload, createdAt, attempts, lastError)` and `SyncCursor(scope, cursor, lastSyncedAt)`.
- `AuditEvent(id, societyId, actorId, action, entityType, entityId, before/after reference or safe digest, occurredAt, source)` where backend audit is required.
- `Notification(id, ownerId, category, title, body, createdAt, readAt?, actionType?, actionRef?, deliveryState?)`; proposed feature, not existing entity.

## Persistence types and constraints
**Approved local database:** Drift over SQLite. Persist monetary values in SQLite `INTEGER` columns as pesewas; never use `REAL`.

Use SQLite integer for `amount_minor` (pesewas), never REAL. Guard range and aggregate overflow. Store local business date as ISO date text without timezone conversion; store event timestamps in UTC ISO-8601 or integer epoch consistently. IDs are UUID/ULID generated client-side for offline creation; do not reuse labels as IDs. Foreign keys enforce society/line relationships. Add unique `(society_id,id)` and idempotency `operation_id`. Keep `created_at` immutable; represent edits through updated timestamp/revision/audit trail.

## Relationships and tenancy
Proposed: Society 1—many transactions, lines and members; line 1—many transactions; user many-to-many societies via Membership; overrides reference society+line. Existing implementation instead scopes data under Firebase UID and profile/default settings documents. Shared society accounts are a product/backend migration decision and must not be inferred from church profile labels.

## Migration mapping
Read legacy integer `amountMinor` as pesewas. Validate integral/nonnegative (legacy rules say numeric and client rounds on parse), preserve source ID, date string, kind, line ID, note, createdAt. Map archive separately, profile to membership/society only after ownership assignment, custom line/rename settings preserving IDs, GRI overrides as explicit keys. Retain unknown line IDs and show an unresolved category until reconciled; never drop. Record source record key and migration batch for idempotence.
