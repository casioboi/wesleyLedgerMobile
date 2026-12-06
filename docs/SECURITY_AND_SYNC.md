# Security and synchronization

## Existing state
Firebase email/password auth, UID-scoped Firestore data, approval metadata, subscription gates, admin functions and default-deny Firestore rules were found. Current app caches an offline session in localStorage and uses Firestore persistent local cache. That cache/session design is a web/Capacitor implementation detail, not a secure Flutter recommendation. Rules permit owner operations for approved users and privileged admin reads; transaction rules validate required fields and numeric nonnegative amount but do not require integer amountMinor. Privileged writes are intended through Admin Functions. No audit of deployed rules/config or operational access was performed.

## Required mobile controls
- Store tokens only in platform-secure storage via supported Firebase SDK/session mechanisms; protect local DB with platform controls/encryption decision based on threat model. Never store passwords.
- Enforce authorization server-side for every society, membership, transaction, profile, subscription and admin operation. Client route guards are UX only.
- Owner decision: one Firebase UID/account owns one society. Shared-member access is not approved; do not infer membership from society/circuit/diocese labels. Minimize PII and scope admin access. Verify deployed rules enforce this UID-to-society ownership before production use.
- Validate integer pesewas, line-kind, date, ID, ownership and payload size on client and server. Keep secrets/config out of source and logs.
- Include audit trail for edits, archive/restore, deletes, permission changes and admin actions, with actor and server time where required.

## Sync protocol
1. Commit locally in a SQLite transaction with stable client-generated entity ID and outbox operation ID.
2. Push operations idempotently; server acknowledges canonical revision. Network retry uses same operation ID.
3. Pull remote changes with monotonic cursor/revision; apply transactionally. Mark deletes with tombstones until all devices/retention requirements permit cleanup.
4. Show pending, synced, retrying and needs-review states; never report saved remotely before acknowledgement.
5. On first login/migration, do not infer empty cloud means delete local. Merge by stable IDs and issue a count/sum reconciliation report.

## Conflict policy
Do not use blind last-write-wins for financial records. For same-record concurrent edits, retain both versions and require explicit review or a narrowly approved field merge. Represent delete/edit conflicts visibly. Profile/settings may use revision-aware last-write-wins only if approved; financial transactions require immutable history or audit. Keep conflict payloads recoverable and prevent double counting in active views.

## Backup and recovery
Provide export/backup with schema version, timestamp and integrity manifest; test restore into isolated data. Cloud backup is not equivalent to a user-controlled export. Define retention, encryption, key management and disaster recovery with backend owner. Test interrupted migration, duplicate retry, stale device, lost device, account revocation and restore. Never auto-clear archive or pending outbox to fix sync.

## Notifications
In-app notifications can be stored locally and synchronized. Local reminders require OS notification permission/scheduling and timezone handling. Push requires device token registration, opt-in/permission, backend sender, token revocation, retries and privacy-safe payloads. Sync warnings must derive from real queue/conflict state. Notification action links must re-check authorization.

## Current mobile implementation status — 2026-12-06

Firebase Auth/Firestore initialization, sign-in, account/profile/subscription reads, first-login profile/password UI, and a read-only dashboard transaction fetch have been added. Account documents currently follow the React paths `users_metadata/{uid}`, `users/{uid}/profile/default`, `subscriptions/{uid}`, `users/{uid}/transactions`, and legacy `user_ledger_data/{uid}`. This does not constitute production sync: local Drift writes are not reconciled with remote writes, and there is no approved outbox/conflict/migration protocol. The client-side legacy approval heuristic must be reviewed against deployed rules before production. See `DEVELOPER_HANDOFF.md` for risks and next steps.
