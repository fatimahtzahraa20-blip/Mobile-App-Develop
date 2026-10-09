---
name: Clinical Precision
colors:
  surface: '#faf8ff'
  surface-dim: '#d2d9f4'
  surface-bright: '#faf8ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f2f3ff'
  surface-container: '#eaedff'
  surface-container-high: '#e2e7ff'
  surface-container-highest: '#dae2fd'
  on-surface: '#131b2e'
  on-surface-variant: '#42474f'
  inverse-surface: '#283044'
  inverse-on-surface: '#eef0ff'
  outline: '#727780'
  outline-variant: '#c2c7d1'
  surface-tint: '#2d6197'
  primary: '#00355f'
  on-primary: '#ffffff'
  primary-container: '#0f4c81'
  on-primary-container: '#8ebdf9'
  inverse-primary: '#a0c9ff'
  secondary: '#006c4a'
  on-secondary: '#ffffff'
  secondary-container: '#82f5c1'
  on-secondary-container: '#00714e'
  tertiary: '#522900'
  on-tertiary: '#ffffff'
  tertiary-container: '#733c00'
  on-tertiary-container: '#ffa658'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#d2e4ff'
  primary-fixed-dim: '#a0c9ff'
  on-primary-fixed: '#001c37'
  on-primary-fixed-variant: '#07497d'
  secondary-fixed: '#85f8c4'
  secondary-fixed-dim: '#68dba9'
  on-secondary-fixed: '#002114'
  on-secondary-fixed-variant: '#005137'
  tertiary-fixed: '#ffdcc3'
  tertiary-fixed-dim: '#ffb77d'
  on-tertiary-fixed: '#2f1500'
  on-tertiary-fixed-variant: '#6e3900'
  background: '#faf8ff'
  on-background: '#131b2e'
  surface-variant: '#dae2fd'
typography:
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 38px
    letterSpacing: -0.025em
  headline-lg-mobile:
    fontFamily: Inter
    fontSize: 26px
    fontWeight: '700'
    lineHeight: 32px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 26px
    letterSpacing: -0.015em
  headline-sm:
    fontFamily: Inter
    fontSize: 17px
    fontWeight: '600'
    lineHeight: 22px
    letterSpacing: -0.01em
  body-lg:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
    letterSpacing: -0.005em
  body-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
    letterSpacing: 0em
  body-md-medium:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '500'
    lineHeight: 20px
    letterSpacing: 0em
  body-sm:
    fontFamily: Inter
    fontSize: 13px
    fontWeight: '400'
    lineHeight: 18px
    letterSpacing: 0em
  label-lg:
    fontFamily: Inter
    fontSize: 13px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.01em
  label-md:
    fontFamily: Inter
    fontSize: 11px
    fontWeight: '600'
    lineHeight: 14px
    letterSpacing: 0.04em
  label-sm:
    fontFamily: Inter
    fontSize: 10px
    fontWeight: '600'
    lineHeight: 12px
    letterSpacing: 0.06em
  data-metric:
    fontFamily: Inter
    fontSize: 22px
    fontWeight: '700'
    lineHeight: 26px
    letterSpacing: -0.02em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  gutter: 1rem
  gutter-mobile: 0.75rem
  margin: 1.25rem
  margin-mobile: 1rem
  space-xs: 0.25rem
  space-sm: 0.5rem
  space-md: 0.75rem
  space-lg: 1rem
  space-xl: 1.5rem
---

## Brand & Style

This design system establishes an ultra-professional, clinical-grade interface for high-density medical records across iOS and Flutter. Rooted in the visual precision of diagnostic tools and elite institutional health systems, the experience prioritizes authoritative clarity, diagnostic fidelity, and calm efficiency. Every surface, stroke, and typographic scale is calculated to minimize cognitive friction for patients navigating critical health metrics, longitudinal laboratory trends, and physician-signed care plans.

The design movement combines Modern Corporate ergonomics with rigorous Swiss clinical functionalism:
- Pristine, neutral-slate foundations that eliminate harsh glare while sustaining medical contrast requirements.
- Zero decorative embellishment: no toy-like gradients, no playful rounded cartoons, and no oversized decorative iconography.
- High-density information architecture utilizing compact tabular alignments, precise monospace data anchors, and explicit validation states.
- Authoritative presence evoking institutional trust, peer-reviewed accuracy, and privacy compliance.

## Colors

The palette is engineered for clinical precision, situational awareness, and strict visual hierarchy. It rejects hyper-saturated consumer accents in favor of institutional depth and muted diagnostic indicators.

### Functional Roles & Application Rules

- **Primary Canvas Background (`#f8fafc` - Slate 50):** The base structural ground for all screen viewports, navigation wells, and inactive background spaces.
- **Surface Elevation (`#ffffff` - Pristine White):** Dedicated strictly to interactive and analytical content containers: cards, modal sheets, and data tables.
- **Primary Brand / Action (`#0f4c81` - Deep Clinical Cobalt):** Reserved for primary navigation anchors, authorized interactive CTAs, signed medical records badges, and core structural identifiers.
- **Diagnostic Emerald (`#059669` - Clinical Emerald):** Signals verified lab results within reference ranges, active pharmaceutical prescriptions, synced telemetry, and signed encounter records. Pair with `#ecfdf5` for container fills and `#a7f3d0` for borders.
- **Diagnostic Amber (`#d97706` - Clinical Amber):** Flags borderline metrics, pending lab evaluations, conditional doctor follow-ups, and unacknowledged medication changes. Pair with `#fffbeb` for container fills and `#fde68a` for borders.
- **Diagnostic Crimson (`#dc2626` - Critical Alert):** Exclusively reserved for out-of-range critical panic values, acute contraindications, allergy tags, and emergency provider actions. Pair with `#fef2f2` for container fills and `#fecaca` for borders.
- **Structural Slate Outlines (`#e2e8f0` - Slate 200):** Applied universally as crisp 1px borders across all card perimeters, dividing rules, and data matrix boundaries.
- **Metadata Slate (`#64748b` - Slate 500):** Exclusively applied to timestamping, reference intervals, NPI codes, ICD-10 notes, and secondary telemetry units.

## Typography

Typography delivers institutional rigor, legibility under stressful conditions, and scannable tabular alignment. Inter is deployed with contextual letter spacing and strict font weight rules.

- **Tabular Numerics (`tnum`):** All biometric statistics, lab values, dosages, heart rates, dates, and ICD codes must have OpenType tabular figures (`font-variant-numeric: tabular-nums`) enabled. This prevents horizontal layout jitter across real-time feeds and keeps columnar clinical matrices aligned.
- **Hierarchy Rules:** Large title displays are restricted to top-level category screens (e.g., "Health Records", "Diagnostic Panels"). Internal cards and child rows rely on `headline-sm` and `body-md-medium` for dense, scannable data layouts.
- **Micro-labels (`label-md`, `label-sm`):** Rendered in uppercase with subtle letter tracking (`0.04em` to `0.06em`) for anatomical tags, reference range limits (e.g., `NORMAL: 3.5 - 5.0 MEQ/L`), timestamp metadata, and provider credentials.

## Layout & Spacing

The layout model is tailored for rapid handheld review on iOS and Flutter devices, using a structured fluid grid optimized for high data density.

- **Grid Architecture:** Fluid single-column stack on standard mobile viewports (<600px), transitioning to an asymmetric two-column clinical dashboard on tablets and wider viewports (38% overview ledger, 62% longitudinal chart detail).
- **Horizontal Screen Padding:** 16px (`1rem`) on standard handhelds, scaling to 20px (`1.25rem`) on larger devices. Content spans edge-to-edge minus margins, creating a disciplined clinical border-box.
- **Rhythm & Stacking:** Structural cards are separated by a strict 12px (`0.75rem`) vertical spacing cadence. Within clinical cards, inner sub-rows and lab metric breakdowns adhere to an 8px (`0.5rem`) or 4px (`0.25rem`) micro-spacing grid.
- **Safe Area Insets:** Strict enforcement of native platform safe areas: iOS dynamic island and home indicator offsets remain clean of interactive touch targets, utilizing subtle slate background fills rather than floating elements.

## Elevation & Depth

This design system avoids heavy shadows, saturated glows, and floating layers. Depth is constructed through structural surface containment and low-contrast borders.

- **The Clinical Plane:** The UI operates primarily on two physical levels: Ground Surface (`#f8fafc`) and Component Cards (`#ffffff`).
- **Precision Outlines:** All cards, modal dialogs, and segmented controls feature a razor-sharp 1px border (`#e2e8f0`). Cards sit directly on the ground plane without heavy drop shadows.
- **Restrained Elevation:** On floating sticky headers or active iOS bottom sheets, a minimal shadow is permitted: `0 1px 3px 0 rgba(15, 23, 42, 0.04), 0 1px 2px -1px rgba(15, 23, 42, 0.04)`.
- **Divider Separation:** Sub-elements inside cards are separated by a single 1px hairline border (`#f1f5f9`), avoiding visual clutter while preserving row distinction.

## Shapes

The geometry strikes a balance between professional discipline and modern ergonomics:

- **Cards & Data Groups:** Standardized to `8px` (`0.5rem`) corner radiuses (`roundedness: 2`). This keeps the perimeter crisp and organized when multiple records are stacked consecutively on small screens.
- **Status Pills & Micro Chips:** Set to `4px` or `6px` radiuses rather than bubbly stadium/pill contours, maintaining a structured, clinical feel.
- **Inputs & Text Fields:** Built with `8px` corner radiuses and 1px crisp `#cbd5e1` borders, matching the surrounding card anatomy.
- **Modal Sheets & Overlays:** The top corners of bottom sheets use `12px` to follow native iOS sheet mechanics without excessive roundness.

## Components

### Clinical Data Cards
- Background: `#ffffff`. Border: 1px solid `#e2e8f0`. Radius: 8px.
- Internal padding: 12px horizontally, 12px vertically (`space-md`).
- Header row contains test/record name in `body-md-medium`, flanked by a right-aligned timestamp or diagnostic status badge.
- Inner rows contain tabular data with metric label in `body-sm` (`#64748b`) and test value in `data-metric` (`#0f172a`).

### Buttons
- **Primary:** Solid `#0f4c81` fill, `#ffffff` text, 8px radius, height: 44px (touch-target compliant). Text in `label-lg`. Active tap state dims to `#0d3d68`.
- **Secondary / Actionable:** `#ffffff` fill, 1px solid `#cbd5e1`, `#0f172a` text. Active state shifts background to `#f8fafc`.
- **Destructive:** `#fef2f2` fill, 1px solid `#fecaca`, `#dc2626` text.

### Clinical Status Chips
- Height: 20px to 24px. Radius: 4px. Padding: 2px 6px. Font: `label-sm` (uppercase, bold).
- **Verified / In-Range:** `#ecfdf5` fill, `#a7f3d0` border, `#065f46` text.
- **Pending / Action Needed:** `#fffbeb` fill, `#fde68a` border, `#92400e` text.
- **Critical / Panic Alert:** `#fef2f2` fill, `#fecaca` border, `#991b1b` text.
- **Neutral / Administrative:** `#f1f5f9` fill, `#e2e8f0` border, `#475569` text.

### Form Inputs & Selectors
- Background: `#ffffff`. Border: 1px solid `#cbd5e1`. Radius: 8px. Height: 44px.
- Placeholder text in `#94a3b8`. Focus state applies a 1px halo ring in `#0f4c81` with zero drop shadow.

### Native Mobile Chrome & Navigation
- **Top Navigation Bar:** Native iOS / Flutter frosted banner. Fill: `#f8fafc` with 90% opacity and 12px backdrop-blur. Bottom stroke: 1px `#e2e8f0`. Left item: Back arrow with record domain title. Right item: Actionable provider contact or export icon.
- **Bottom Navigation Dock:** High-clarity 50px dock. Icons: 20px single-tone vector glyphs (`#64748b`), switching to `#0f4c81` when active, accompanied by 10px uppercase tracking labels.

### Reference Interval Indicators
- A horizontal micro-bar (4px height, `#e2e8f0` background) displaying an acceptable diagnostic bandwidth (`#cbd5e1`). An indicator pip (6px x 6px `#0f4c81` or `#dc2626`) shows the patient's measured point relative to standard laboratory norms.