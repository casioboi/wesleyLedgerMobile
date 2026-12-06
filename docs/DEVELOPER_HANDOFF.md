# Developer Handoff

**Updated:** 2026-12-06  
**Purpose:** Current source-of-truth checkpoint for a developer resuming Wesley Ledger Mobile. Read this before changing auth, account data, or financial behavior.

## Project State

This is the standalone Flutter Android/iOS application. The React project at `C:\Users\Kwasi Anim\OneDrive - Ghana Communication Technology University\Desktop\Dev_Projects\WesleyLedger` is read-only and remains the behavior/data reference. Flutter 3.47.9 and Dart 3.13.7 are installed. Android emulator `emulator-5554` has been used for visual checks. iOS builds require macOS/Xcode and have not been run.

The repository is on `main`, connected to `https://github.com/casioboi/wesleyLedgerMobile.git`, but has **no commits yet**. All files are currently untracked. Do not commit or push without owner direction.

## Owner Decisions

- Firebase remains the backend.
- One Firebase account/UID represents one society. Shared users or multi-member society access is not part of the current policy.
- Account creation is admin-only. The mobile app must not offer self-service sign-up.
- Admin-provisioned accounts may have an empty church profile. First sign-in must complete the society, circuit, and diocese profile and replace the administrator-issued password.
- Existing profile-complete users skip profile setup. Accounts missing required society fields complete setup at sign-in. Existing ledger records must not be held for new-account approval or subscription setup again.
- Use the approved Open Record logo, navy/steel-blue/muted-gold brand system, Montserrat headings, and Inter body type.
- Financial parity remains gated on owner-approved accounting decisions and a reproducible React baseline.

## Implemented

- Flutter shell: Riverpod, GoRouter, Home/Ledger/Reports/More navigation, Drift local transaction table (schema version 2), and Light/Dark/System preference.
- Firebase client initializes project `wesleyledger` in `lib/main.dart`; dependencies include Firebase Core, Auth, and Firestore.
- Welcome and branded sign-in screens are implemented. The sign-in screen has no social login and no public account-creation action. Password reset is offered from sign-in.
- Sign-in uses Firebase email/password and has a 20-second timeout. Account verification has a 20-second bound. The branded route-loading page currently waits 350 ms (or zero when reduced motion is enabled) before navigating.
- First-login profile screen requests society/circuit/diocese and a new password. It writes profile data to Firestore and calls Firebase Auth `updatePassword`.
- Account lookup reads:
  - `users_metadata/{uid}` for `approved`.
  - `users/{uid}/profile/default` for society/circuit/diocese.
  - `subscriptions/{uid}` for subscription state.
  - `user_ledger_data/{uid}` and `users/{uid}/transactions` to detect legacy records.
- Home dashboard reads transaction records from `users/{uid}/transactions`, falling back to `user_ledger_data/{uid}.payload.transactions`. It shows income, expenditure, net, and recent transactions from those fetched rows. It is not yet a full parity dashboard.
- Demo transaction seeding and fabricated GRI/trend values were removed.
- Tests currently cover auth routing/state, Drift persistence/repository, design tokens/shared components, and theme preference.

## Current Verification

Most recent checks on 2026-12-06:

- `flutter test`: all 26 tests passed.
- `flutter analyze`: no issues found.
- Most recent Android debug APK build was successful in the preceding implementation session; rebuild after further source changes.
- Android build emits a Flutter warning that `firebase_auth` and `firebase_core` currently use Kotlin Gradle Plugin integration that may need migration in a future Flutter release.
- No valid administrator-issued account was used to verify a successful live Firebase login or compare live account records against the dashboard.
- Deployed Firebase rules, Functions, project security settings, and production data were not audited.

## Important Risks / Incomplete Work

1. **Legacy approval heuristic is permissive.** In `AuthController._loadAccount`, a missing metadata document/`approved` field OR an existing legacy ledger record currently marks the account established, approved, and subscribed. That may be required for known legacy users, but absence of metadata alone can also satisfy the heuristic. Confirm a safer positive legacy-account criterion and test it before production.
2. **Profile and password update are not atomic.** The app changes the Firebase password and then writes the profile. A profile-write failure can leave the password changed while onboarding is incomplete. Admin account creation in the React Function currently creates the Auth user without returning a temporary password/reset link. Define and implement a secure credential handoff and a server-verifiable first-login/password-change marker.
3. **Account record display is partial.** The dashboard maps `lineId` into its display label and does not yet load society identity, profile details, ledger line definitions, quarter settings, GRI overrides, or settings. Firebase records may display IDs instead of the exact user-facing labels. More pages and ledger/reports are still placeholders; local CRUD is not wired to cloud records.
4. **No production sync protocol.** There is no approved outbox, conflict handling, reconciliation/migration, account restore, or cloud-write flow in Flutter. Do not write to financial collections or claim sync/parity until those are designed and tested.
5. **Firebase rules must be verified against this app.** Client route guards are UX only. Confirm server authorization, legacy-account access, and whether first-login profile writes are permitted before using production accounts.
6. **Financial rules remain unapproved.** Do not add GRI, remittance, totals, reports, or financial summary calculations until accounting decisions and anonymized expected fixtures are approved.
7. **iOS remains unverified** because this workstation is Windows.

## Recommended Resume Order

1. Review the current diff/files and choose a safe first commit only when the owner directs it. The current branch has no baseline commit.
2. Fix and test account classification: known existing society accounts bypass new-account approval only under an explicit, auditable criterion; newly provisioned `approved:false` accounts remain blocked. Include missing metadata, missing subscription, existing profile, legacy blob, and subcollection cases.
3. Align the actual account onboarding contract with the admin Function. Decide whether admin sends a password or a password-reset link; add a server-owned first-login marker and make password-change completion recoverable if profile persistence fails.
4. Use a valid admin-provisioned test account to verify sign-in, existing-account routing, profile setup, approval/subscription gates, and reset/change-password behavior. Do not put credentials in source or logs.
5. Reconcile Firestore transaction shapes and ledger line IDs/labels. Load exact profile and settings into account screens; write repository tests with anonymized fixtures before any sync writes.
6. Close accounting policy and pin a clean React commit with expected fixtures before implementing financial calculations/parity.
7. Design and review local-to-cloud migration, server rules, outbox, idempotency, conflicts, deletion/tombstones, and restore before enabling synchronization.
8. Re-run `dart format`, `flutter analyze`, `flutter test`, and `flutter build apk --debug`; run iOS build on macOS CI when available.

## Key Files

- `lib/main.dart`: Firebase initialization and project client options.
- `lib/features/auth/application/auth_controller.dart`: Firebase auth, Firestore account/profile/subscription lookup, legacy heuristic, profile/password update.
- `lib/features/auth/application/auth_state.dart`: account and access state.
- `lib/app/router/app_router.dart`: splash, auth, profile, approval, subscription, and authenticated route gates.
- `lib/features/auth/presentation/route_loading_screen.dart`: branded interstitial navigation.
- `lib/features/home/data/account_data_repository.dart`: Firestore transactions and legacy blob reads.
- `lib/features/home/presentation/home_screen.dart`: current partial financial overview.
- `lib/core/database/app_database.dart`: local Drift schema and migration.
- `docs/IMPLEMENTATION_ROADMAP.md`: phase sequence and gates.
- `docs/DOCUMENTATION_VALIDATION_REPORT.md`: original 2026-11-09 documentation/source inspection plus current status addendum.
