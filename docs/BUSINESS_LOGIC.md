# Business logic and parity rules

Status: source-verified as of 2026-11-09; static inspection. Money examples use GHS and pesewas. Do not alter formulas without accounting approval.

## Currency and transactions
`frontend/src/lib/money.ts`: 1 GHS = 100 pesewas. Input trims whitespace and commas, accepts digits with optional `.` and zero to two decimals, rejects negatives/invalid input and values above GHS 999,999,999.99, then returns rounded minor units. Output rounds the supplied number to an integer and formats GHS and two fractional digits with `en-GH`. Transaction amount is nonnegative integer `amountMinor`; kind is `income` or `expenditure`. Dates are local-intent `YYYY-MM-DD` strings. No receipt/reference field exists in the core transaction type; note is optional.

## Lines and GRI eligibility
Standard schedule is `frontend/src/data/ledgerLines.ts`. Income lines have default eligibility; expense lines do not. The schedule comment says sections 1–6 typically qualify and section 7 plus balance brought forward do not, but per-line booleans are authoritative (not the comment). Project offering `i1-6` is false, standard lines in 1–6 are not uniformly eligible. `griResolve.ts` applies an explicit boolean override if its key exists, otherwise the line's `defaultGriEligible === true`; unknown/custom line with no true property defaults false. Custom line payload stores line definitions; verify whether the UI exposes eligibility for added lines before porting.

## GRI/remittance formula
For eligible GRI amount `G` in pesewas, `remittanceFromGriMinor` first clamps to nonnegative rounded integer. Each aggregate is independently rounded using JavaScript `Math.round`:

- Connexional = round(40% × G)
- Diocese = round(9% × G)
- Circuit = round(13% × G)
- Emergency = round(2% × 38% × G) = round(0.76% × G)

These shares total 62.76% of G before rounding. Remaining society balance is G minus total rounded shares. This is not the same as 2% of G.

## Weekly assessment
`weeklyGriAssessment.ts` selects income transactions whose date falls inclusively within Monday-Sunday range and whose current line eligibility resolves true. Optional additional income is added by eligible line. It emits only positive income line groups. Total GRI is summed before remittance rounding. Each component's aggregate rounded target is then allocated among lines: floor each line's exact proportional share, distribute leftover pesewas by descending fractional remainder, then original line order for ties. Per-line assessment is sum of components; per-line balance is income minus assessment. Weekly totals sum allocated lines, so their component amounts reconcile to aggregate remittance target. Dates use local calendar construction; week number uses ISO-week logic.

## Quarter totals and report discrepancy
Calendar quarters: Q1 Jan–Mar, Q2 Apr–Jun, Q3 Jul–Sep, Q4 Oct–Dec; range endpoints are inclusive local ISO dates. `ledgerTotals.ts` totals raw income and raw expenditure, computes GRI using current eligibility, then adds calculated remittance amounts for each remittance line with no positive logged amount to reported expenditure; calculated values are added to existing total expenditure rather than represented as recorded transactions.

`reports/aggregateQuarterReport.ts` aggregates each transaction by line. It renders logged line total when >0; otherwise designated remittance line gets its computed amount. Designated IDs are `e8-1` Connexional, `e8-2` Diocese, `e8-3` Circuit, `e8-5` Emergency. Positive manual logged expenditure takes precedence for that line only; a partial logged payment suppresses the full calculated amount. Other remittance entries (e.g. Lay Movement Appeal `e8-4`, Bible Week `e8-6`) remain normal recorded expenditures. Report total is sum of rendered rows, and surplus is income less rendered expenses.

**Semantic point requiring decision:** In `ledgerTotals.ts`, a manually recorded positive remittance is already in raw expenditure; absent remittance shares are added. In the report, each absent share is rendered in that row, then summed once. These appear to reconcile if the same records/period/eligibility apply. Dashboard `expenditureMinor` is an adjusted total, despite its name, and report rows are virtual values, not transactions. Confirm whether one positive manual amount should suppress an entire calculated line (current behavior) and how users should understand calculated versus actual remittances. No arithmetic disagreement between these two functions was established in source inspection.

## Rounding and data integrity
Amounts are minor units, but rates currently use floating point for fractional pesewas then `Math.round` or floor-and-largest-remainder. Reproduce outputs exactly with parity fixtures before replacing implementation. Inputs and Firestore rules allow nonnegative amounts; rule checks numeric, not integer, while client parsers round. Mobile/backend should require integer pesewas. Potential JavaScript safe-integer overflow at very large aggregate totals is not handled explicitly.

## Operations and overrides
Adding/editing a transaction and its exact form validation should be ported only after inspecting `EntriesPage.tsx`/`LedgerProvider.tsx` and recording each behavior. Archive adds `archivedAt`; archived transactions should not contribute to active totals, restore returns them to active ledger. Current manual remittance behavior is a report/totals convention, not an automatic transaction write. No verified quarterly closing or fiscal-year rule beyond calendar quarters was found.

## Confirmation items
Accounting owner should approve the per-line GRI schedule, partial remittance override semantics, total/report discrepancy handling, rounding at extreme amounts, and whether remittance forecasts are shown as actual expenditure. Do not change these in migration without approval.
