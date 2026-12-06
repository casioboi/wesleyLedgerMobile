# React to Flutter migration map

| Capability | React source / observed behavior | Flutter target and parity evidence |
|---|---|---|
| App shell/routes | `App.tsx`, `layout/AppShell.tsx`; auth/profile/subscription guards | GoRouter route tree + guards; route and deep-link tests |
| Authentication | `context/AuthProvider.tsx`, `pages/AuthPage.tsx`; Firebase email/password/reset, offline session cache | Auth repository and secure credential/session integration; auth state and rejection tests |
| Profile | `ChurchProfileProvider.tsx`, `ChurchProfileSetupPage.tsx`, `churchProfileModel.ts`; society/circuit/diocese | Profile feature, ownership mapping decision; setup/validation tests |
| Transactions | `ledger/ledgerTypes.ts`, `LedgerProvider.tsx`, `EntriesPage.tsx`; income/expense, line, date, minor amount, note | Transaction feature/repository; CRUD, validation, offline/idempotence tests |
| Ledger | `pages/LedgerPage.tsx`, `ledgerTotals.ts`, `ledger/ledgerTotals.ts` | Grouped mobile ledger and totals; fixture parity tests including calculated remittance |
| Category schedule | `data/ledgerLines.ts`, `ManageCategoriesPage.tsx`, `customLinesStore.ts` | Seed built-ins and configurable lines preserving IDs; default and custom schedule tests |
| GRI eligibility | `gri/*`, `lib/griResolve.ts`; defaults plus explicit overrides | Domain policy/settings; every built-in default and override parity case |
| Weekly GRI | `lib/weeklyGriAssessment.ts`, `WeeklyGriAssessmentPreview.tsx` | Assessment service/view; Monday boundary, split, rounding ties tests |
| Remittances | `lib/remittance.ts` | Pure integer-money domain service with verified outputs; rounding and edge tests |
| Quarterly reports | `reports/aggregateQuarterReport.ts`, `ReportsPage.tsx`, preview components, `quarters.ts` | Report repository/use case; quarter boundaries, custom lines, manual override and discrepancy tests |
| PDF/share | `reports/exportReportPdf.ts` | Native PDF generation/share plugin or platform implementation; visual/export and permission tests |
| Archive | `ledger/ledgerArchiveStore.ts`, `ArchivePage.tsx` | Lifecycle/archive feature, cloud tombstone strategy; restore/clear/filter and sync tests |
| Local data | `ledger/*Store.ts`, profile/override/quarter/custom stores in localStorage | Drift SQLite schema/repositories; restart, transaction, migration and corruption tests |
| Cloud sync | `sync/firebaseLedgerSync.ts`, `firestoreSyncService.ts`, `useRealtimeCloudSync.ts`, `useLedgerCloudSync.ts` | Chosen backend adapter/outbox; duplicate, empty-cloud, concurrent edit/delete and offline tests |
| Access/subscription/admin | `RequireAuth.tsx`, `RequireProfile.tsx`, `RequireSubscription.tsx`, `portalAccess.ts`, `adminManagement.ts`, `functions/src/index.ts`, rules | Role/access design and trusted backend functions; authorization integration tests |
| Theme/UI | `theme/*`, `styles/theme.css`, CSS modules | Material 3 system in `UI_UX_DESIGN_SYSTEM.md`; accessibility, theme and responsive tests |
| Notifications | No verified center/push found | New product capability; backend/permission dependencies and delivery tests before UI claims |

## Required migration controls
Freeze a React reference commit and anonymized representative fixture set. Each financial fixture records exact transactions, eligibility overrides, expected line amounts, report totals and per-line rounding. Migration must be repeatable, preserve source IDs, reconcile record counts and minor-unit sums, and produce a reviewable exception report. Do not combine Firebase and Supabase; select a single authoritative backend after deployment/admin/security review. Existing subcollection sync coexists with legacy payload paths, so determine active deployed client version and data location before cutover.
