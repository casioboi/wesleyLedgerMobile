# Wesley Ledger Mobile

Flutter foundation for the Wesley Ledger financial stewardship app for Methodist Church Ghana societies.

## Current status

This repository has moved beyond the initial foundation: Firebase email/password sign-in, admin-only account access, first-login profile/password setup, a partial Firebase-backed dashboard read, and local Drift transaction storage are present. This is not yet a production-ready ledger or synchronization implementation. Read [docs/DEVELOPER_HANDOFF.md](docs/DEVELOPER_HANDOFF.md) before continuing; it records owner decisions, current behavior, verification, risks, and the next work sequence.

## Toolchain

- Flutter 3.47.9 / Dart 3.13.7 or compatible stable releases
- Android Studio and Android SDK for Android builds
- macOS with Xcode for iOS builds

## Run on Android

```powershell
flutter pub get
flutter run -d <device-id>
```

The configured Android emulator is `Pixel_10_Pro_XL`. Start it in Android Studio Device Manager or with `emulator -avd Pixel_10_Pro_XL`.

## Drift code generation

```powershell
dart run build_runner build
```

The current Drift schema is version 2 and contains the initial local ledger-transactions table. It is not yet a complete, approved financial data model. Preserve migration compatibility and store GHS amounts as integer pesewas.

## Platform identifiers

- Android application ID: `com.casioboi.wesleyLedgerMobile`
- iOS bundle identifier: `com.casioboi.wesleyLedgerMobile`

## Implemented scope and limits

The app contains a theme-aware branded shell with Home, Ledger, Reports and More navigation, Riverpod, GoRouter, Firebase Auth/Firestore account lookup, admin-only sign-in, missing-profile onboarding, and a partial Firebase dashboard read. The account-to-ledger migration, full ledger CRUD, financial calculations/parity, and cloud synchronization are not complete. Account creation remains an administrator task; do not add public sign-up.

Montserrat and Inter font files are bundled under the SIL Open Font License; their license texts are in `assets/fonts/`.
