# Flutter Foundation Implementation Plan

> **Execution:** Inline in the existing repository; it has no commits yet, so a linked worktree cannot be based on a committed baseline. Only add or change files needed for the approved scaffold.

**Goal:** Create the approved Android/iOS Flutter foundation with the permanent identifier, approved architecture packages, shared theme, branded shell, and an initial Drift database boundary.

**Architecture:** Use Flutter/Dart, Riverpod, GoRouter with an indexed navigation shell, and Drift/SQLite. Keep the scaffold independent of Firebase/auth flows, financial rules, and live data until their documented gates are approved.

**Tech Stack:** Flutter 3.47.9, Dart 3.13.7, Material 3, `flutter_riverpod`, `go_router`, `drift`, `drift_flutter`, `drift_dev`, `build_runner`, and the existing `flutter_launcher_icons.yaml` configuration.

**Spec:** `docs/TECHNICAL_ARCHITECTURE.md`, `docs/UI_UX_DESIGN_SYSTEM.md`, `docs/BRAND_IDENTITY.md`, `docs/IMPLEMENTATION_ROADMAP.md`, `AGENTS.md`.

## Global Constraints

- Android application ID and iOS bundle identifier: exactly `com.casioboi.wesleyLedgerMobile`.
- Use navy `#17324D`, steel blue `#AFC4D6`, muted gold `#C5A45D`, warm light surfaces, and a separately designed dark palette.
- Use Montserrat for headings and Inter for body text; include the font licenses when bundling assets.
- Keep existing documentation and branding assets intact; use the approved Open Record assets.
- Do not implement authentication, organization permissions, backend sync, or financial calculations in this foundation.
- Do not add or run tests in this task; verify using formatter/analyzer and Android build commands instead.

## Review Focus

- Generated platform identifiers match the approved casing in Android Gradle configuration, Kotlin package/activity, and all iOS build configurations.
- Navigation shell preserves the four approved destinations and uses accessible, non-emoji icons.
- Theme token use is centralized and both light/dark surfaces are defined without fake financial data.
- Drift has generated bindings and opens a named, empty initial schema without inventing tables or finance behavior.
- Existing project documentation, brand files, and launcher icon configuration remain present and unchanged except for a dated environment/foundation status addendum.

---

### Task 1: Generate the Android and iOS Flutter project

**Files:**
- Create Flutter platform folders, `pubspec.yaml`, `lib/main.dart`, analysis config, and platform metadata in the repository root.
- Modify generated Android application ID/namespace/activity package, iOS `PRODUCT_BUNDLE_IDENTIFIER`, and app display names.
- Preserve all existing root files and `assets/branding`.

- [ ] Scaffold with `flutter create --empty --no-pub --no-overwrite --platforms=android,ios` using a lowercase Dart project name, then configure exact platform IDs.
- [ ] Inspect generated identifiers and ensure each Android/iOS app target uses `com.casioboi.wesleyLedgerMobile`.

### Task 2: Add approved architecture and brand dependencies

**Files:**
- Modify `pubspec.yaml` with Riverpod, GoRouter, Drift, Drift Flutter, Drift generator/build runner, and launcher icon generator dependencies.
- Register existing brand and licensed font assets.
- Generate platform launcher icons from the existing approved configuration.

- [ ] Resolve current compatible package versions from pub.dev.
- [ ] Run `flutter pub get` and the existing launcher icon generator.

### Task 3: Add the shared app shell, theme, and database boundary

**Files:**
- Create `lib/app/`, `lib/core/theme/`, `lib/core/database/`, and feature-first `lib/features/` structure.
- Implement Material 3 light/dark themes from approved tokens, a four-destination indexed shell, named placeholder destinations without sample finance values, and a minimal generated Drift database provider/schema boundary.

- [ ] Implement `WesleyLedgerApp` under a Riverpod `ProviderScope` and route through GoRouter.
- [ ] Implement Home, Ledger, Reports, and More branches with `StatefulShellRoute.indexedStack`.
- [ ] Implement the empty version-1 `AppDatabase` boundary and generate Drift code.
- [ ] Keep authenticated landing/dashboard behavior out of this foundation until the auth stage.

### Task 4: Document foundation status and verify the scaffold

**Files:**
- Create `README.md` with local setup/run commands.
- Append a dated foundation/readiness update to `docs/DOCUMENTATION_VALIDATION_REPORT.md` without deleting its historical findings.

- [ ] Run `dart format` on new Dart sources.
- [ ] Run `flutter analyze` and `flutter build apk --debug`.
- [ ] Review `git status` and platform identifiers; do not commit or push.
