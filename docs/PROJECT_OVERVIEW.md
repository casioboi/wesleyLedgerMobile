# Project overview

## Product
Wesley Ledger supports church financial administrators in recording society income and expenditure, organizing entries against Methodist ledger lines, assessing GRI, tracking remittances, reviewing quarterly position, and preparing reports. Its value is consistent records and a transparent path from transactions to stewardship reports.

## Users and outcomes
Primary users are society treasurers/stewards and authorized church administrators. They need to record a dated amount against a meaningful income/expenditure line, check period totals, understand GRI assessments, and share a report. The source app also has account approval/subscription and administrative workflows. Owner decision: one account/UID represents one society; account provisioning is administrator-only. Shared members/roles per society are not currently in scope.

## Platforms and direction
The new product is a standalone Flutter/Dart application for Android and iOS. React is a behavioral and data-model reference only. The mobile product should improve capture speed, legibility, navigation, accessibility, useful offline operation and notification feedback while retaining verified calculations and church terminology. Its binding visual direction is premium fintech: navy, steel blue, muted gold and warm neutral surfaces, with Montserrat headings and Inter body text. Its owner-approved custom **Open Record** logo must be used consistently for splash, welcome, auth, dashboard, reports and platform icons. See `BRAND_IDENTITY.md`. It must not require the React app or its hosting to run.

Approved foundation choices: Riverpod, GoRouter and Drift over SQLite. Use `com.casioboi.wesleyLedgerMobile` as the permanent Android application ID and iOS bundle identifier. Preserve the exact value on both platforms.

## Product principles
1. Financial figures are traceable to source entries and explicit rules.
2. A saved transaction remains identifiable and recoverable; sync status is visible.
3. Mobile workflows are optimized for one-handed entry and review.
4. Reports distinguish recorded values from computed remittance estimates.
5. Features whose behavior is not evidenced remain decisions, not hidden assumptions.
6. Reusable components and accessible dual themes keep the experience consistent and trustworthy.

## Welcome and first-time journey
The product has three distinct entry states: a brief branded initialization screen while auth/session state resolves; a premium welcome landing page for unauthenticated users; and the authenticated financial dashboard for users who pass account gates. Returning existing users skip new-account setup. Account creation is an administrator-only task; the mobile app does not offer self-registration. Users sign in with their provisioned email/password account. An admin-provisioned account with a missing profile completes society, circuit and diocese details and changes the issued password at first login. Existing populated accounts should go directly to their account. The implementation and legacy-account heuristic require real-account testing and server-rule review; see `DEVELOPER_HANDOFF.md`.

## Scope boundary
Parity targets include authentication/profile gates, ledger entry, lines/categories, GRI eligibility/assessment, quarterly reports, archive/restore, settings, cloud account/sync, PDF output and administrative/subscription behavior where approved. Push notifications, reminders, audit history, conflict-review UI and enhanced analytics are proposed improvements and need product/backend decisions.
