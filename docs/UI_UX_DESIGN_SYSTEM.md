# Mobile UI/UX design system

Status: binding product decision for future Flutter work. Token values below operationalize the approved direction and are proposed starting values; they are not extracted React brand tokens. Build a premium fintech experience using Material 3 as foundation with custom, reusable composition. Avoid generic template appearance.

Use only the owner-approved Open Record logo variants documented in `BRAND_IDENTITY.md`. Place the mark with clear space and select light/reversed versions by background. Do not ship a placeholder or independently alter it.

## Tokens
- Primary navy `#17324D`; deep navy `#10263A`; on-primary `#FFFFFF`.
- Secondary light steel blue `#AFC4D6`; stronger secondary `#6F8FA8`; on-secondary `#14283A`.
- Muted gold accent `#C5A45D`; dark-theme gold `#D6B96F`; use sparingly for emphasis, key figures and selected details, never as broad body text on light backgrounds.
- Light background warm white `#F7F6F2`; surface `#FFFFFF`; soft neutral `#ECEFF1`; ink `#17212B`; muted text `#596775`; outline `#D7DEE4`.
- Semantic success `#28724D`, warning `#94620D`, error `#B33E3E`, info `#376A89`; never rely on color alone.
- Dark theme: charcoal background `#111820`, deep blue surface `#192633`, raised surface `#223342`, text `#EDF2F6`, muted text `#B0BDC8`, outline `#354858`; use steel blue and tuned gold with verified contrast. Design this palette intentionally rather than inverting light colors.

## Type and layout
Montserrat for display/headings, Inter for body/labels/numeric UI; bundle licensed font files or approved package assets. Scale: display 32/40, headline 26/34, title 20/28, subtitle 16/24, body 14/21, label 12/16; financial amounts use tabular figures. 4dp base spacing: 4, 8, 12, 16, 20, 24, 32, 40. Radius: 8 compact controls, 12 fields, 16 cards, 24 sheets. Elevation: 0 flat canvas, 1 low card, 2 raised interactive card, 4 modal/sheet; prefer subtle theme-aware borders over heavy shadows. Respect safe areas, text scaling, keyboard and minimum 48dp targets.

## Components and interaction
- Navigation: four primary bottom destinations: **Home** (dashboard), **Ledger** (entries and review), **Reports**, and **More** (profile, settings, categories, archive and account). Keep a prominent contextual Add transaction action reachable from Home/Ledger without making it a competing destination. A notification bell/inbox belongs in the app bar with an unread badge, not as an extra crowded tab. Use professional Material Symbols or one consistent icon family, never emoji; provide accessible labels, clear active indicator, polished inactive state, preserved tab/navigation state, and smooth transitions.
- Buttons: filled navy primary, steel-blue tonal secondary, outlined tertiary, text, destructive error; consistent pressed/disabled/loading states and success/error response.
- Inputs: labeled persistent captions, currency-aware input in GHS with two fractional digits, date picker, line selector grouped by section, optional note; inline error and preserved draft.
- Cards: warm surfaces, subtle 1dp border/shadow, 16dp padding; avoid dense decorative gradients. Dashboard shows current quarter, income, expenditure and net/surplus, GRI summary, recent transactions, important actionable alerts and quick actions. Show a balance only when its accounting definition is confirmed; do not imply a cash/bank balance from ledger surplus. Every chart answers a real question (for example, income versus expenditure by month or GRI assessment split), has period labels and accessible text equivalent; avoid decorative charts.
- Lists: clear section labels, amount aligned and tabular; transaction date/type/category; swipe actions only with accessible explicit alternatives and confirmation for destructive actions.
- Sheets/dialogs: drag handles, scroll-safe forms, explicit cancel/save; confirm destructive or irreversible operations with consequences.
- Motion: 180–280ms transitions, reduced-motion support, gentle success feedback; no animation that delays ledger save.
- Charts: labeled axes/period, accessible text summary, distinguish inflow/outflow and actual/computed remittance; empty state when no data.
- States: skeleton/compact progress, empty-state action, retryable error, saved/synced/offline badges. Reusable notification items need category, timestamp, read/unread state and relevant action. In-app inbox is app data/UI; local reminders require OS scheduling APIs and notification permission; remote push additionally requires device token lifecycle, user consent, backend sender/delivery/retry and authorization-safe deep links. Sync alerts must reflect actual outbox/conflict state. Do not build controls without functioning behavior.

## Reusable component set
Establish central theme extensions/tokens and reusable components before major feature screens: primary/secondary/icon buttons; financial summary and income/expense indicators; transaction row; chart frame/legend; form field and currency field; search/filter controls; notification item; bottom sheet/dialog; loading, empty, error and success feedback. Components must define light/dark, pressed, disabled, focus, loading and accessibility behavior. Persistent theme preference supports Light, Dark and System; animate changes briefly while respecting reduced-motion settings.

## Welcome, splash and authentication composition
Keep the branded initialization/splash, unauthenticated landing, sign-in/reset form, onboarding/profile setup and authenticated dashboard as separate states/screens. The splash is quiet and brief, with logo and accessible progress feedback while auth resolves; it must not force every returning user to tap through marketing content. The landing hero uses navy identity, purposeful gold emphasis, generous warm/charcoal surfaces, a concise church-finance headline, short value statement, and a refined illustrative ledger/dashboard preview (not fake live data). Sign In is the primary action. Account creation is administrator-only; do not show a Create Account action in the mobile app. About and Help appear only when their destination content and support path are implemented. Auth forms should remain focused and secure rather than being embedded into the landing hero. Onboarding uses a clear step heading/progress and concise organization fields for provisioned accounts. Adapt layout for compact phones, larger devices and text scaling; no horizontal overflow. Theme switch works consistently throughout these screens.

## Accessibility and polish
Meet WCAG contrast targets where applicable, semantic focus order, screen-reader labels, large text, no color-only indicators, localization-ready strings, currency/date formatting and haptics only when useful. Validate on small and large phones, Android/iOS safe areas, light/dark mode and 200% text scaling. Include skeleton, empty, error, success and offline/conflict states in design review.
