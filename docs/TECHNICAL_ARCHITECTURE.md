# Technical architecture recommendation

## Recommendation
Use Flutter/Dart with feature-first organization, Riverpod for dependency/state wiring, GoRouter for navigation, repositories as domain-facing interfaces, and Drift over SQLite for local-first persistence. The owner approved Flutter, Riverpod, GoRouter and Drift for the foundation. The permanent Android application ID and iOS bundle identifier is `com.casioboi.wesleyLedgerMobile`; configure both platforms with this exact value. Keep money/calculation code pure Dart and independent of Flutter/plugins. These are foundation decisions, not current implementation.

## Suggested structure
`lib/app` (bootstrap, router, theme/theme preference); `lib/core` (money/date/errors/storage/design tokens/reusable widgets); `lib/features/{auth,profile,dashboard,transactions,ledger,categories,gri,reports,archive,settings,notifications}` each with `presentation/`, `domain/` (entities/use cases/repository interfaces), and `data/` (DTOs/repository implementations). Establish the central light/dark/system Material 3 ThemeData, token extension and shared component library before building major screens. `test/` mirrors domain and data boundaries; platform-specific code stays behind adapters.

## Data flow
Widget -> Riverpod controller/notifier -> use case/domain service -> repository interface -> Drift local source + sync outbox; remote adapter processes idempotent operations and returns canonical revisions. UI reads local state immediately, exposes sync metadata, and never waits for network to display a committed local entry. Domain calculation functions accept immutable records/config and return typed results.

Navigation is GoRouter with a state-preserving four-destination shell (Home, Ledger, Reports, More); nested destinations cover categories, archive, profile and settings. Notification center is an app-bar destination with unread state. Keep visual tokens/components centralized so features do not define divergent colors, typography or controls.

Auth-aware entry routing is a separate GoRouter redirect/state layer: resolving -> welcome when signed out -> auth mode -> authorization/approval -> required profile onboarding -> subscription check -> dashboard (or approved admin portal choice). Returning users with a valid verified session skip welcome. Handle Firebase auth state changes, network verification failures, sign-out/expiry and retained deep links explicitly. Do not assume that provider authentication alone implies approval or subscription access. Keep the landing and dashboard as separate route destinations.

## Backend choice
Firebase is the only backend evidenced as active in app runtime: Firebase Auth, Firestore, security rules and Admin Functions. Supabase is in dependencies/recovery scripts but not referenced by app source. Recommendation: initially retain Firebase to reduce migration/data risk, subject to review of production security rules, ownership model and service costs; do not combine Firebase+Supabase or begin a backend rewrite. If requirements/security/cost later favor Supabase, perform a separately approved migration with verified export, access policies and cutover plan. Backend confirmation is required before sync implementation.

## Offline and dependency boundaries
Drift provides relational queries, migrations and transactionality useful for local finance records. Store integer pesewas. Add repositories for local and remote; sync queue contains immutable, idempotent operations, retry/backoff, tombstones and conflict records. A local commit is distinct from cloud acknowledgement. Prefer existing platform packages only after checking maintenance, Android/iOS support, licensing and compatibility; avoid multiple state/navigation/DI libraries.

## Trade-offs
Riverpod/GoRouter/Drift are widely composable and testable but introduce learning and schema migration work. Firebase provides continuity with current auth/data but current per-user model may not meet shared-society access. Drift adds schema responsibility; local-first sync is more complex than cloud-only but supports poor connectivity and data capture. A backup/export path and recoverable migrations are mandatory.
