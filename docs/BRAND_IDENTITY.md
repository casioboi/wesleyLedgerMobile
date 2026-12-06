# Wesley Ledger brand identity

**Status:** Brand palette and personality are approved. The owner approved **The Open Record** concept on 2026-11-09. Editable SVG masters, raster exports, favicon sizes and launcher source artwork have been produced and visually reviewed. The Flutter launcher generator has not been run because this workspace does not yet contain a Flutter app scaffold. Do not alter the separate React reference.

## Brand essence
Wesley Ledger is a professional financial stewardship tool for Methodist Church Ghana societies. It should feel precise, stable, transparent and calm, with a modern fintech finish and a restrained church reference. Avoid generic bank tropes, ornate crests, clip art, stock imagery, AI-style gradients and excessive religious symbolism.

## Approved logo concept: The Open Record
Evolve the existing W-and-cross recognition into a compact geometric **open ledger folio**. Two carefully balanced page planes create a distinctive W silhouette; a central spine organizes the mark like a bound financial record. A small, proportionate cross emerges from the spine/page negative space as a quiet Methodist reference, not a separate pasted-on icon. The mark should read first as a distinctive W/folio, second as a structured record, with the cross discoverable rather than dominant. Use flat solid geometry so the symbol survives at favicon and launcher-icon sizes. Avoid literal coins, arrows, calculators, bar charts, shields and decorative flourishes.

This concept was approved by the owner. It follows the brand brief and existing React mark (`frontend/public/wesleyLedger-logo.png`, inspected read-only) without copying or editing that reference.

## Approved palette
Use the official UI tokens consistently; logo-specific colors are selected from this palette.

| Token | Hex | Logo use |
|---|---|---|
| Primary navy | `#17324D` | Main symbol/wordmark on light backgrounds |
| Deep navy | `#10263A` | Dark surfaces and strongest monochrome |
| Secondary light steel blue | `#AFC4D6` | Secondary page plane or dark-background mark detail |
| Steel blue | `#6F8FA8` | Supporting details, use only where contrast is sufficient |
| Muted gold | `#C5A45D` | Small spine/cross emphasis, never dominant |
| Warm white | `#F7F6F2` | Approved light field |
| White | `#FFFFFF` | Reversed mark on navy/charcoal |
| Charcoal | `#111820` | Approved dark field |

The mark must also work as a single solid navy or white shape. Do not rely on gold for tiny detail below sizes where it remains visible. No gradients, shadows, glows or opacity effects.

## Typography
Use Montserrat for headings and wordmark, Inter for body text, consistent with the approved app design system. The wordmark is title case **Wesley Ledger**, with deliberate kerning and a moderate semibold weight. Preserve a clear gap between the icon and name; do not squeeze or distort the wordmark. Keep the symbol independent of text for platform icons.

## Required variants and planned asset paths
Editable SVG masters:

```text
assets/branding/svg/wesley_ledger_primary.svg
assets/branding/svg/wesley_ledger_horizontal.svg
assets/branding/svg/wesley_ledger_symbol.svg
assets/branding/svg/wesley_ledger_symbol_monochrome.svg
assets/branding/svg/wesley_ledger_reversed.svg
```

Raster exports (transparent except where platform mask/background is specified):

```text
assets/branding/png/wesley_ledger_primary.png
assets/branding/png/wesley_ledger_horizontal.png
assets/branding/png/wesley_ledger_symbol.png
assets/branding/png/wesley_ledger_symbol_reversed.png
assets/branding/png/wesley_ledger_symbol_monochrome.png
assets/branding/png/wesley_ledger_light.png
assets/branding/png/wesley_ledger_dark.png
assets/branding/favicon/favicon.svg
assets/branding/favicon/favicon-{16,32,48,64}.png
assets/branding/favicon/favicon.ico
assets/branding/app_icons/android/*
assets/branding/app_icons/ios/AppIcon-1024.png
assets/branding/previews/{light,dark}-lockup.png
```

The primary lockup is the stacked/compact brand signature; horizontal lockup serves headers and report covers. No unapproved tagline is part of the logo. Symbol-only serves app icon, favicon and compact navigation. Monochrome and reversed files are variants derived from the same vector geometry. `assets/branding/app_icons/android/launcher_icon.png` is the square icon source; Android also has separate adaptive foreground/background artwork. `flutter_launcher_icons.yaml` points at these assets. Do not produce platform icon artwork by shrinking the wordmark lockup.

## Proportion, clear space and minimum sizes
- Keep icon proportions fixed; never stretch, skew, rotate or crop the mark.
- Minimum clear space is one quarter of the symbol height on every side; use at least one full folio-spine width around the symbol in very compact placements.
- Symbol: target legibility at 16, 24, 32, 48 and 64 px. At 16 px simplify/remove interior ledger rules and micro-cross detail if needed; preserve the W/folio silhouette.
- Wordmark lockup: minimum 120 px wide digitally; use the horizontal version at 160 px and above. Do not display fine symbol details below their verified size.
- App launcher safe area: keep all essential geometry in the central 72% square; Android adaptive foreground must remain legible when circular, squircle and rounded-square masks are applied. The foreground artwork contains its own transparent safe area, so the supplied generator configuration uses zero additional inset. Use separate approved background fill; never bake crop-dependent decorations into the adaptive foreground.

## Backgrounds and use
- Light surfaces: full-color navy/steel/gold or monochrome navy.
- Dark navy/charcoal: reversed white or a contrast-tested light steel/white variant with a restrained gold accent.
- Do not put the mark on busy photography or low-contrast steel-on-warm-white combinations.
- Use the same approved variant on splash, welcome landing, auth, dashboard, profile/settings, notifications, reports and launcher. Place consistently and preserve clear space.

## Incorrect use
Do not change palette, add gradients/shadows, substitute fonts, alter wordmark case/spacing, rearrange symbol pieces, use emoji or an unrelated icon, place tiny cross/detail below legibility, add a denomination/coin/chart, put the mark on a busy field, or export a stretched/cropped raster. Do not call assets production-ready until the small-size, theme, transparency, contrast and platform-mask checks are complete.

## Design method and quality review
UI/UX Pro Max search recommended a minimal geometric / Swiss-style approach for a professional finance interface. Its icon dataset did not return a relevant brand-specific result after a retry; the logo should therefore be custom vector geometry rather than a borrowed generic icon. Existing React asset was inspected only as prior art; it is a raster W/cross mark with blue tonal fills and is not edited or copied directly.

The final light/dark lockups, 16/32/48/64 px favicon exports, iOS square icon and Android adaptive foreground were visually reviewed. The lockups use warm white and charcoal fields; the adaptive icon uses an independent navy background and a centered foreground with transparent padding. The same folio geometry is retained across variants, with the small favicon preserving the simplified W/folio silhouette. SVG masters remain editable. This review covers supplied source artwork; generated platform catalogs still need to be produced once the Flutter app exists.

The root `flutter_launcher_icons.yaml` is ready for that app scaffold. Add `flutter_launcher_icons: ^0.14.4` under `dev_dependencies`, run `flutter pub get`, then run `dart run flutter_launcher_icons` from the Flutter app root. Web favicon HTML changes apply only if Flutter web is enabled. Raster exports can be regenerated with `tooling/export_brand_rasters.ps1`; the multi-resolution ICO is built by `tooling/build_favicon_ico.py`.
