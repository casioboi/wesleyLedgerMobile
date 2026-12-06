# Implementation roadmap

The owner-approved decisions are Firebase as backend, one account/UID per society, and admin-only account provisioning. The app foundation and an initial Firebase auth/profile/dashboard-read slice now exist. Accounting policy and a reproducible React baseline remain hard gates for financial parity. Deployed Firebase rules, safe legacy-account classification, data migration, and conflict policy remain gates for production access and cloud writes. See `DEVELOPER_HANDOFF.md` for current implementation details and the resume checklist.

## Current status — 2026-12-06

- Phase 1: Flutter shell, branding, themes, navigation and initial Drift schema are implemented; review/device/platform polish remains.
- Phase 1A: Firebase sign-in, admin-only entry, profile/password first-login flow, access routes and loading UI are implemented as an initial slice. Not verified with a real administrator-provisioned account; not production-ready until auth/rules/legacy behavior is reviewed.
- Phase 2: local transaction schema/repository foundation exists; complete CRUD, archive lifecycle, migration tests and account data import remain.
- Phases 3–6: not started. Financial parity, approved sync, reports, admin/notifications and release gates remain blocked by their documented decisions.
- Latest checks: 26 Flutter tests passed; `flutter analyze` reported no issues. Android debug build had succeeded in the prior work session; rebuild after further source changes. iOS has not been built on this Windows host.
- See `DEVELOPER_HANDOFF.md` for current code paths, risks, and exact next steps.

## Phase 0 — Decisions and baseline
**Resolved:** Firebase remains the backend; one account/UID represents one society; account provisioning is admin-only. **Still open:** pin a clean React reference baseline, approve calculation/migration fixtures, and settle the accounting ambiguities listed below. Deployed rules and conflict/migration policy must be reviewed before production cloud writes.
Objectives: freeze parity source and settle material ambiguities. Tasks: pin React commit; build anonymized fixtures; confirm GRI schedule, manual override, totals discrepancy, offline account policy and report needs. Firebase backend and one-account-per-society tenancy are resolved. Deliverables: signed decisions, data inventory, risk register. Acceptance: each remaining unresolved item has owner and disposition. Tests: expected calculation fixtures reviewed by finance owner.

## Phase 1 — Flutter foundation and design system
Objectives: build the cross-platform shell and approved premium visual foundation before feature screens. Tasks: create Flutter project and CI/build configs; use Drift over SQLite; configure Android and iOS with `com.casioboi.wesleyLedgerMobile`; establish Riverpod, GoRouter and state-preserving Home/Ledger/Reports/More shell; implement central navy/steel-blue/muted-gold tokens, Montserrat/Inter type scale, spacing/radii/elevation; design both light and dark Material 3 themes plus persistent Light/Dark/System preference; build reusable button, icon button, summary card, transaction row, chart frame, input, notification item, sheet/dialog and loading/empty/error/success components; set accessibility, reduced-motion and feedback standards; add logging, localization/date/money core and secure config. Deliverable: Android/iOS shell plus documented component library. Acceptance: no major screens until token/theme/components are reviewed; platform identifiers match the approved value; contrast checked in both themes; navigation labels/state and theme persistence verified. Tests: theme/token/component widget tests, router, money parsing/format, text scaling and basic accessibility checks.

## Phase 1A — Auth entry and onboarding
Objectives: deliver the first-run journey before financial feature screens. Tasks: implement branded initialization, distinct responsive welcome landing, sign-in/password-reset states, Firebase auth-state routing, approval/subscription gates, required society/circuit/diocese onboarding for admin-provisioned accounts, retry/error/session-expiry states and returning-user bypass. Account creation is admin-only and is not a mobile self-service flow. Deliverable: complete access path to dashboard without ledger functionality. Acceptance: signed-out users land on welcome; valid returning users skip it; admin-provisioned accounts complete required profile and communicate pending approval where applicable; profile/access gates cannot be bypassed; both themes and compact/large screens work. Tests: auth-router state matrix, sign-in/profile validation, reset/error, offline verification, profile completeness, accessibility and reduced motion.

## Phase 2 — Local data and ledger core
Tasks: Drift schema/migrations, seeded lines, transaction CRUD, profile/settings, archive lifecycle, repository interfaces. Deliverable: usable offline ledger. Acceptance: restart persistence, no duplicate IDs, explicit archive/restore. Tests: CRUD, validation, migration, totals, corrupted/empty DB behavior.

## Phase 3 — Financial domain parity
Tasks: eligibility overrides, weekly GRI, remittance and quarter aggregation, report models, discrepancy-approved semantics. Deliverable: calculation/report previews. Acceptance: exact expected fixture parity and traceable calculated values. Tests: boundary dates, largest remainder ties, zero/negative/max, manual partial remittance, custom lines.

## Phase 4 — Authentication and cloud synchronization
Tasks: Firebase adapter unless backend decision changes, secure auth, membership/access, outbox, conflict UI, migration/import, observability. Deliverable: safe multi-device sync. Acceptance: no data loss/duplication on offline/retry/conflict and authorization enforced server-side. Tests: rules/functions integration, revoked account, empty cloud, concurrent edits/deletes, restore.

## Phase 5 — Reports, PDF and polished UX
Tasks: build dashboard summaries, meaningful charts, recent transactions, GRI, period and quick actions; report preview/export/share; refined forms and notification inbox; apply shared component library; accessibility, empty/loading/error/success states, offline cues and theme-aware chart/navigation surfaces. Deliverable: release-quality mobile workflows. Acceptance: design review on iOS/Android in both themes and report reconciliation; no decorative chart or dead notification control. Tests: widget interactions, golden checks where maintained, export smoke/accessibility, theme and navigation state.

## Phase 6 — Admin, notifications and release readiness
Tasks: approved admin functions, in-app inbox, local reminders/push if funded, analytics privacy, backup/recovery, release signing and store compliance. Deliverable: production release candidate. Acceptance: security review, restore drill, permission and notification opt-in, support documentation. Tests: end-to-end role matrix, delivery/token lifecycle, performance and device matrix.
