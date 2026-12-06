# Documentation validation and Flutter foundation readiness

**Reviewed:** 2026-11-09  
**Scope:** Static review of every document in `docs/`, `AGENTS.md`, `CODEX_PROMPT.md`, the approved branding/configuration assets, and the React reference source. No React files or live Firebase services were changed or accessed.

## Owner-approved foundation decisions

- Local persistence: Drift over SQLite.
- Permanent Android application ID and iOS bundle identifier: `com.casioboi.wesleyLedgerMobile`, exact same value and casing on both platforms. It meets Android's documented identifier character/segment rules; Apple allows these characters and treats bundle IDs as case-insensitive. Preserve the approved casing in project files. See [Android identifier rules](https://developer.android.com/build/configure-app-module) and [Apple bundle ID rules](https://developer.apple.com/help/glossary/bundle-id/).

## Verified decisions and source behavior

- The mobile product is a standalone Flutter/Dart Android+iOS application. Riverpod and GoRouter are required by the current stage brief. The React application remains a read-only behavior/data reference.
- Existing auth is Firebase email/password. Registration creates a user metadata record with `approved: false`; registration collects society, circuit and diocese; protected access also checks approval, profile completeness and subscription. Admins may use a portal-choice route. Password reset exists.
- Active cloud data is scoped beneath the Firebase UID, with transaction subcollections plus profile/settings documents and a legacy blob path. Supabase appears as a dependency/recovery utility, not an active app-source backend. Archive is local-only in the inspected implementation. Live configuration, deployed rules and service operation were not audited.
- GHS values are represented as integer pesewas by the client parser. The standard GRI schedule is per-line: explicit override keys (including `false`) take precedence; otherwise only `defaultGriEligible === true` qualifies. Project offering `i1-6`, section 7 and balance brought forward default to ineligible; the source comment that sections 1–6 “typically” qualify is not the rule.
- For eligible GRI `G`, the source independently rounds Connexional `40%`, Diocese `9%`, Circuit `13%`, and Emergency `0.38 × 2% = 0.76%` with JavaScript `Math.round`. Weekly multi-line allocations floor each line's share, then distribute remaining pesewas by largest fractional remainder, preserving original line order for ties.
- Quarter totals and report rows fill the four designated remittance lines only when that line has no positive logged amount. Any positive manual amount, including a partial payment, suppresses the full computed amount for that line. Computed fills are presentation/totals values, not saved transactions. This matches both source functions; the accounting meaning still needs owner confirmation.
- These results were verified by source inspection of the React implementation, including `money.ts`, `ledgerLines.ts`, `griResolve.ts`, `remittance.ts`, `weeklyGriAssessment.ts`, `ledgerTotals.ts`, `aggregateQuarterReport.ts`, auth/profile/subscription guards, Firestore sync and rules. They are not a runtime or deployment audit.
- Existing React GRI tests: direct `node tests/weeklyGriAssessment.test.cjs` passed all 6 tests, covering remittance amounts, largest-remainder allocation, weekly boundaries, eligibility, draft income and empty weeks. The normal `npm test` command could not launch Node's test worker in this environment (`spawn EPERM`); the direct in-process run passed.

## Documentation inconsistencies corrected

- Clarified in `AGENTS.md` and `IMPLEMENTATION_ROADMAP.md` that this explicit kickoff authorizes documentation validation and a bounded foundation. Open accounting decisions block dependent financial behavior; backend/tenancy decisions block auth integration and sync. This resolves the conflict with the earlier blanket “no implementation before documentation approval” gate without waiving those decisions.
- Clarified in `TECHNICAL_ARCHITECTURE.md`, `DATA_MODEL.md`, `PROJECT_OVERVIEW.md` and `AGENTS.md` that Riverpod, GoRouter and Drift/SQLite are approved foundation choices, and documented the permanent platform identifier.
- The brand guide and feature documents consistently describe the owner-approved Open Record mark and welcome experience. They distinguish shipped React behavior from proposed mobile improvements. No notification inbox/push behavior is verified in React; its implementation must wait for a functioning data/delivery path and permission design.

## Outstanding decisions and required corrections before dependent features

1. **Accounting policy:** confirm GRI line eligibility schedule, whether any positive manual remittance suppresses a whole computed share, how estimated remittances appear as expenditure, and extreme-amount/rounding limits. Preserve current source behavior until approved.
2. **Backend and ownership:** confirm whether Firebase remains authoritative and whether each society is single-UID or shared among members. Review deployed Firebase rules/functions and security configuration before Flutter auth/sync work.
3. **Reference baseline:** pin a clean React reference commit and approve anonymized calculation/migration fixtures before claiming parity or migrating user records. The current checkout is dirty.
4. **Fonts:** Montserrat and Inter are design requirements, but licensed font files are not present in this workspace; choose a checked-in licensed source or an approved bundled-font package before final theme verification.

## Technical risks

- React uses JavaScript floating-point rates over integer pesewas, `Math.round`, and has no explicit safe-integer overflow protection for large aggregate totals. Preserve outputs with fixtures before any integer/rational rewrite.
- Firestore rules accept any nonnegative numeric `amountMinor`, not necessarily an integer; the client parser rounds. Import and server validation must normalize/reject fractional values deliberately.
- Several sync/migration paths coexist; source describes ID merges and empty-cloud guards but no full conflict version/tombstone protocol. Do not activate cloud sync without an approved protocol and data reconciliation plan.
- Profile labels do not prove society ownership or authorize multiple users. Do not infer membership from society/circuit/diocese names.
- Android tooling is partly installed but needs configuration. iOS builds require macOS with Xcode; they cannot be built on this Windows host.
- This workspace currently contains project documentation and branding assets only: no `pubspec.yaml`, Flutter source, `.git` repository, or `flutter`/`dart` executables. No app foundation can be created or verified until Flutter is installed and available in the shell.
- The React reference reports HEAD `cb53ebb883e9f4000eedafb6feb7cb5ac3538533`, but has a dirty working tree. Its uncommitted changes include `.gitignore`, Firebase rules/config, Android files, auth routes/provider/pages and admin code, plus recovery scripts/data. The inspected source is therefore the current working-tree state, not a reproducible clean commit; do not use that HEAD alone as the parity baseline.

## Environment inspection

- Windows host. Android Studio is installed at `C:\Program Files\Android\Android Studio`; Android SDK files exist at `C:\Users\Kwasi Anim\AppData\Local\Android\Sdk`. `platform-tools/adb.exe` and `emulator.exe` exist, but `adb` is not on PATH, Android SDK environment variables are unset, and `cmdline-tools/latest` is absent. No device is connected. An AVD named `Pixel_10_Pro_XL` is defined but not running.
- VS Code 1.145.2 is installed; Dart and Flutter extensions are installed.
- Git for Windows 2.56.0 is installed and global user name/email are configured. The owner supplied `https://github.com/casioboi/wesleyLedgerMobile.git`; GitHub reports it is public and empty. This workspace is now initialized locally on `main` with that URL as `origin`. It has no commits yet; all project files are untracked. No commit or push was performed.

## Exact steps to unblock the Flutter foundation

1. Install the current **stable Flutter SDK** using the Flutter VS Code extension flow or the official [manual Windows installation guide](https://docs.flutter.dev/install/manual). Extract it to a writable SDK location (for example `C:\src\flutter`) and add its `bin` directory to the user `PATH`; reopen VS Code and terminals.
2. In Android Studio > **SDK Manager** > **SDK Tools**, install **Android SDK Command-line Tools (latest)**. Confirm Android SDK Platform-Tools and an Android platform/build tools are installed. Set `ANDROID_HOME` and `ANDROID_SDK_ROOT` to `C:\Users\Kwasi Anim\AppData\Local\Android\Sdk`; add its `platform-tools` directory to `PATH`.
3. Run `flutter --version`, `dart --version`, `flutter doctor -v`, and `flutter doctor --android-licenses`; accept the required Android licenses. Resolve Android toolchain errors reported by `flutter doctor`.
4. Start the existing `Pixel_10_Pro_XL` emulator from Android Studio Device Manager (or `emulator -avd Pixel_10_Pro_XL`), then verify `adb devices -l`, `flutter emulators`, and `flutter devices` show it.
5. Use the approved Drift/SQLite database and configure both platforms with the exact identifier `com.casioboi.wesleyLedgerMobile`. Confirm font delivery, then scaffold the app and add only agreed foundation packages. On this Windows host, verify Android; arrange macOS/Xcode CI or a Mac for iOS builds.

Official Flutter setup references: [Windows Android setup](https://docs.flutter.dev/platform-integration/android/setup) and [adding Flutter to PATH](https://docs.flutter.dev/install/add-to-path).

## Recommended implementation order

1. Unblock Flutter/Android tooling. Review the initial untracked file set before the first commit; commit and push only when directed.
2. Configure approved Drift/SQLite and the permanent platform identifier; confirm font delivery and freeze the reference commit/calculation fixtures.
3. Scaffold the standalone Flutter app; add feature-first folders, Riverpod, GoRouter, Drift foundation, reusable design tokens/themes, approved logo, app icon/splash and the four-destination shell. Do not include auth/sync behavior or financial calculations in this foundation before their gates are satisfied.
4. Implement the auth and onboarding entry flow only after confirming backend configuration and access policy.
5. Implement local data/business logic after the accounting and persistence decisions; reproduce React fixtures before changing arithmetic.
6. Add cloud synchronization only after tenancy, backend, migration and conflict policies are approved; then test/build Android and run iOS on macOS CI.

## Readiness result

Documentation validation is complete, the gating inconsistency is corrected, and the database/platform identifier decisions are approved. The Flutter foundation remains **blocked by missing Flutter/Dart installation and configuration**. No Flutter scaffold, Flutter tests, dependency installation or platform build was attempted. The existing React GRI test passed when run directly; its normal npm test runner was blocked by `spawn EPERM`. The React reference remains unchanged.

## Current status addendum — 2026-12-06

The readiness result above is the historical 2026-11-09 snapshot and is superseded for current workspace state. Flutter/Dart are now installed, the Flutter app source and platform scaffolding exist, Firebase Auth/Firestore and a partial account transaction read are implemented, and the local Drift schema is version 2. Current owner decisions are Firebase backend, one account/UID per society, and admin-only account provisioning. Mobile self-registration is disabled. See `DEVELOPER_HANDOFF.md` for exact account paths, current verification, known risks, and the ordered next steps.

Current checks on 2026-12-06: 26 Flutter tests passed and `flutter analyze` reported no issues. Android debug build has been verified in the latest implementation work. iOS remains unbuilt on this Windows workstation. No real administrator-issued account was used for live sign-in verification; deployed Firebase rules/Functions and production data were not audited. The initial local Git repository still has no commits and its project files are untracked.
