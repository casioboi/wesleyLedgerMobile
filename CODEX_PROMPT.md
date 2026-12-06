# Reusable Codex feature prompt

Use this template for future implementation work after the documentation has been reviewed and approved.

```text
Implement this Wesley Ledger Flutter feature: [feature and user outcome]

Before changing code:
1. Read AGENTS.md and the relevant docs, especially BUSINESS_LOGIC.md, FEATURE_SPECIFICATION.md, DATA_MODEL.md, SECURITY_AND_SYNC.md, UI_UX_DESIGN_SYSTEM.md, MIGRATION_MAP.md and TESTING_STRATEGY.md as applicable.
2. Inspect the current Flutter implementation and working tree. Do not overwrite unrelated work.
3. For parity behavior, inspect the exact React reference source identified in EXISTING_SYSTEM_ANALYSIS.md and verify source behavior. Do not modify the React project.

Requirements:
- Preserve existing verified behavior and terminology. Never invent a financial rule. Report conflicts or unclear behavior before resolving them.
- Use integer pesewas and the documented architecture/design system.
- Follow the binding premium fintech direction: navy primary, steel-blue secondary, muted-gold emphasis, Montserrat headings, Inter body; use the approved Home/Ledger/Reports/More bottom navigation and central Light/Dark/System themes. Build with reusable theme-aware components and accessible iconography; no emoji icons or default-template styling.
- Read `docs/BRAND_IDENTITY.md` before creating or integrating brand marks. Use the owner-approved Open Record vector masters and variants consistently; preserve proportions/colors/clear space, test small-size legibility and platform safe areas, and never use placeholders or the React asset as a replacement.
- Treat dashboard visuals as functional: show period summaries, income/expenditure, recent transactions, GRI, alerts and quick actions; charts must communicate labeled financial data. Notification controls must connect to a real in-app, local-reminder or push capability with its documented permission/backend behavior.
- Keep branded initialization, unauthenticated welcome landing, sign-in/reset form, first-time profile onboarding and authenticated dashboard as distinct states/screens. Inspect the auth and profile gates before changing routing. Returning verified users skip welcome; signed-out users see welcome; preserve approval, organization-profile and subscription checks. Account creation is administrator-only; do not add mobile self-registration. Handle password reset, network verification errors and expired sessions.
- Implement one focused feature with validation, loading/empty/error/offline states and appropriate tests.
- Keep data recoverable; use repository boundaries and safe sync semantics.
- Do not add unrelated dependencies or features.

Acceptance criteria:
- [observable criteria]
- [financial parity cases, if any]
- [platform/accessibility expectations]
- [landing/auth/onboarding states and returning-user behavior, if applicable]

When finished, run formatting, Flutter analysis, relevant tests and available platform checks. Report behavior, changed files, commands and exact results, deviations, and unresolved issues. Do not claim success for checks that were not run.
```
