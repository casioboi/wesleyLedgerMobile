# Existing system analysis

**Reference:** `C:\Users\Kwasi Anim\OneDrive - Ghana Communication Technology University\Desktop\Dev_Projects\WesleyLedger`. Findings below are source verified unless marked otherwise. Inspection was static; secrets/config values and live service behavior were not evaluated.

## Stack and structure
- Root npm workspace points to `frontend`; root depends on `@supabase/supabase-js`.
- `frontend/package.json`: React 19, TypeScript 5.9, Vite 8, React Router 7, Firebase 12, Capacitor 8, Framer Motion, html2canvas/jsPDF, Electron. It can target web, Android through Capacitor, and Windows Electron. It is not a Flutter app.
- Entry: `frontend/src/main.tsx` -> `App.tsx`. Providers wrap routes: theme, toast, church profile, GRI eligibility, auth, ledger, cloud sync. Routes gate auth, profile, and subscription.
- Domain/store modules: `ledger/`, `data/`, `gri/`, `lib/`, `reports/`, `sync/`, `context/`; screen components are in `pages/`.

## Feature map
- Dashboard: `pages/DashboardPage.tsx`; period totals and summaries.
- Entry/ledger/review: `pages/EntriesPage.tsx`, `pages/LedgerPage.tsx`, `pages/LedgerReviewPage.tsx`; state and operations in `ledger/LedgerProvider.tsx`, `useLedger.ts`, `ledgerTransactionsStore.ts`, `ledgerTotals.ts`.
- Chart lines/customization: `data/ledgerLines.ts`, `pages/ManageCategoriesPage.tsx`, `ledger/customLinesStore.ts`.
- GRI: `gri/GriEligibilityProvider.tsx`, `useGriEligibility.ts`, `griOverridesStore.ts`, `lib/griResolve.ts`, `lib/weeklyGriAssessment.ts`.
- Reports/PDF: `pages/ReportsPage.tsx`, `reports/aggregateQuarterReport.ts`, `WeeklyGriAssessmentPreview.tsx`, `DetailedIncomePreview.tsx`, `DetailedExpenditurePreview.tsx`, `exportReportPdf.ts`.
- Archive: `pages/ArchivePage.tsx`, `ledger/ledgerArchiveStore.ts`.
- Account/profile/settings: `pages/AuthPage.tsx`, `context/AuthProvider.tsx`, `pages/ChurchProfileSetupPage.tsx`, `lib/churchProfileModel.ts`, `pages/SettingsPage.tsx`, `components/CloudAccountSection.tsx`.
- Access/admin: `routes/RequireAuth.tsx`, `RequireProfile.tsx`, `RequireSubscription.tsx`, `lib/portalAccess.ts`, `lib/adminManagement.ts`, `pages/DevConsolePage.tsx`, `functions/src/index.ts`.

## Data, auth and services
- Active auth is Firebase Authentication email/password (`context/AuthProvider.tsx`); signup creates `users_metadata/{uid}` with `approved:false`. Offline session cache is in localStorage. App also gates routes on approval/subscription and profile completeness.
- Firestore is configured in `firebase.ts`, with persistent local cache. `sync/firestoreSyncService.ts`, `firebaseLedgerSync.ts`, `useRealtimeCloudSync.ts`, and `LedgerCloudSync.tsx` implement/retain sync strategies and legacy migration. Firestore rules define per-user `users/{uid}/transactions`, `profile`, `settings`; legacy `user_ledger_data`; metadata, subscription and audit collections; default deny. Rules validate transaction required fields and nonnegative numeric amount.
- Browser stores use localStorage: transactions, archive, profile, settings, custom lines and GRI overrides. Capacitor network/filesystem/share APIs support connectivity and report/backup flows. LocalStorage is not encrypted secure storage.
- Supabase is a root/frontend dependency and `restore_from_supabase.cjs` exists, but source searches found no Supabase client usage in `frontend/src`; treat it as recovery tooling/unused runtime dependency pending confirmation, not an app backend.
- `functions/src/index.ts` uses Firebase Admin/Firestore for privileged account, profile, subscription and audit operations. `firestore.rules` says subscription writes and activity logs are trusted-backend-only.

## Money and operation
`lib/money.ts` defines 100 pesewas/GHS, parses up to two decimals (with a max) and formats integer minor units. Transactions require id, local calendar `dateIso`, kind, lineId, amountMinor, createdAt, and optional note. `data/ledgerLines.ts` is the standard category schedule; custom state can add/rename lines. GRI eligibility defaults and user overrides feed assessment/report rules.

GRI remittance percentages are implemented in `lib/remittance.ts`: Connexional 40%, Diocese 9%, Circuit 13%, emergency 2% of 38% of GRI. `weeklyGriAssessment.ts` groups eligible income by line, computes whole-assessment shares and allocates rounded remainders by largest fractional remainder. `aggregateQuarterReport.ts` computes quarter values and substitutes a calculated remittance on each designated line only if that individual line has no positive recorded expenditure. `ledgerTotals.ts` adds calculated amounts for the same four designated lines when no positive logged amount exists. Under the same records, eligibility and period, the two approaches appear to reconcile: one adds virtual fills to total expenditure, the other materializes them in report rows. The semantic distinction remains important: these are computed report/totals values, not saved transactions. Confirm whether a partial positive manual amount should suppress the full computed share, as current code does.

## Periods, reports, archive and interface
- Periods are calendar quarters, inclusive ISO local date strings; weekly assessment uses Monday-Sunday local calendar weeks (`lib/quarters.ts`, `weeklyGriAssessment.ts`). Active quarter is user-selected/persisted.
- Quarterly report exposes detailed income/expense lines, totals, surplus and GRI income. Export renders a DOM snapshot to A4 PDF; native Capacitor saves in Documents and invokes share; browser saves download.
- Archive supports filtering, restore and clear-all confirmation. Archive storage is local; source sync path primarily handles active transactions/profile/settings, so cross-device archive parity is unverified.
- CSS modules and theme context/storage/styles provide light/dark web themes. Routes and components are desktop/web oriented; mobile design must be rethought. No dedicated in-app notification center/push implementation found.

## Limitations and migration risks
1. Competing legacy/current sync hooks and migration paths create risk around merge semantics and source of truth.
2. Cloud merge is ID-based. Empty-remote guards and local-only preservation reduce data loss but no explicit conflict versions/tombstones are modeled; edits/deletes on concurrent devices need careful parity analysis.
3. Browser localStorage is not a relational encrypted database and can fail/quota; some write errors are swallowed.
4. GRI rounding is floating rate math over integers with Math.round/floor and per-line allocation; reproduce exact deterministic result, then consider rational integer formulas only with parity tests.
5. Existing profile ownership is UID, not explicitly shared society/multiple-user ownership.
6. Subscription and approval checks depend on live rules/functions and configuration not audited here.
7. React source is mutable; pin a commit/hash before final parity sign-off.

## Inspected but not exhaustively reviewed
Source files listed above and relevant stores/calculations/rules/config were read. Every UI validation detail, all category labels, styles, cloud deployment settings, runtime behavior, historical migration data, Supabase recovery scripts, full admin UX, and production Firebase configuration still require focused inspection. This document does not assert those uninspected behaviors.
