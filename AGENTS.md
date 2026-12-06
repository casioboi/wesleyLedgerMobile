# Wesley Ledger Flutter project instructions

## Identity and scope
Wesley Ledger is a financial stewardship ledger for Methodist Church Ghana societies. This workspace is the intended location for the separate Flutter/Dart Android+iOS mobile application. The React application is a read-only reference implementation at `C:\Users\Kwasi Anim\OneDrive - Ghana Communication Technology University\Desktop\Dev_Projects\WesleyLedger`; never edit it from this project. The owner approved Firebase as backend, one account/UID per society, and admin-only account provisioning. Mobile self-registration is prohibited. Existing accounts with records must not be sent through new-account setup or approval again; admin-provisioned accounts with missing profile data complete profile setup and replace the issued password at first login. Accounting decisions remain gates for financial behavior/parity. Deployed Firebase rules, account classification, migration, and sync must be reviewed before production use.

## Read before work
Use `docs/DEVELOPER_HANDOFF.md` as the current implementation checkpoint. Profile-complete existing users skip setup; accounts missing required society profile fields complete setup at sign-in. Existing ledger records must bypass new-account approval, but do not use record presence to bypass required profile completion.
Always read this file and the relevant documents under `docs/` before changing behavior. Start with `PROJECT_OVERVIEW.md` and `TECHNICAL_ARCHITECTURE.md`; use `FEATURE_SPECIFICATION.md` for user behavior, `BUSINESS_LOGIC.md` for every financial rule, `DATA_MODEL.md` for persistence, `SECURITY_AND_SYNC.md` for accounts and sync, `UI_UX_DESIGN_SYSTEM.md` for interface work, `MIGRATION_MAP.md` for parity, and `TESTING_STRATEGY.md` for acceptance. Use `IMPLEMENTATION_ROADMAP.md` to sequence work. `EXISTING_SYSTEM_ANALYSIS.md` identifies the authoritative reference sources. `CODEX_PROMPT.md` is a reusable task prompt, subordinate to this file.

## Engineering requirements
- Flutter and Dart, Android and iOS. Use feature-first modules, Riverpod, GoRouter, repository boundaries, and separate presentation, domain, and data code as specified in the architecture document.
- Use Drift over SQLite for local persistence. The permanent Android application ID and iOS bundle identifier is `com.casioboi.wesleyLedgerMobile`; preserve this exact value on both platforms.
- Preserve existing terminology and verified behavior. Never infer a financial formula from a label. Check the reference source and document any discrepancy or intentional behavior change before coding it.
- Represent GHS in integer pesewas (`amountMinor`), never binary floating point. Use checked integer arithmetic and explicit rounding rules.
- Follow the binding premium fintech design system in `docs/UI_UX_DESIGN_SYSTEM.md`: navy primary, light steel blue secondary, muted gold accent, Montserrat headings, Inter body, approved bottom navigation, and intentionally designed light/dark/system themes. Build reusable components before feature screens; do not copy the web layout or default Flutter template styling.
- Follow `docs/BRAND_IDENTITY.md` for the approved palette and logo assets. Use the owner-approved Open Record mark/variants consistently; never substitute a placeholder, emoji, arbitrary icon, or modify proportions/colors. Keep editable SVG masters and test small-size/platform-mask legibility before calling assets production-ready. Do not alter the React reference logo.
- Keep initialization splash, unauthenticated welcome landing, sign-in/reset, required organization-profile onboarding, and authenticated dashboard as distinct auth-aware states. Account creation is admin-only; never add user self-registration to the mobile app. Returning verified users skip welcome; preserve approval, profile-completeness, subscription and admin routing gates documented in `FEATURE_SPECIFICATION.md`.
- Treat money and church records as sensitive. Do not hardcode credentials. Each account owns one society; enforce that ownership at the trusted backend, minimize local exposure, and do not silently overwrite or discard financial records during sync.
- Keep the Flutter app independent at runtime from React. No WebView wrapper or dependency on the React deployment.
- Keep changes focused and modular. Do not remove features without explicit product approval. Add meaningful validation and error states.
- Write unit tests for business rules and repository tests for persistence/sync; add widget/integration coverage for user-critical flows. Run formatter, analyzer, and relevant tests before reporting completion. Never claim tests passed without output evidence.
- Do not add dependencies without explaining why. Keep secrets out of Git and review `git status` before finishing. Do not commit or push unless asked.

## Change procedure
1. Inspect the current Flutter project and applicable docs; inspect the exact React implementation for parity work.
2. State assumptions and unresolved source ambiguities in the work summary. Do not silently resolve conflicting calculation paths.
3. Implement one reviewable feature at a time with tests. Preserve offline data and migration compatibility.
4. Run targeted tests, `dart format`, `flutter analyze`, and relevant platform/build checks when available.
5. Report changed files, behavior, commands/results, deviations and remaining questions. Documentation review is a gate before app implementation begins.

## Evidence status
The initial docs were generated from a source inspection on 2026-11-09. Findings labeled Verified are directly visible in source. Proposed items are recommendations, not existing functionality. Source-level inspection is not a runtime/security audit; validate the live deployment and policy configuration before production use.
