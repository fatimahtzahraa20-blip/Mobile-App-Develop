---
name: Care Sanctuary
colors:
  surface: '#f8f9ff'
  surface-dim: '#cbdbf5'
  surface-bright: '#f8f9ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#eff4ff'
  surface-container: '#e5eeff'
  surface-container-high: '#dce9ff'
  surface-container-highest: '#d3e4fe'
  on-surface: '#0b1c30'
  on-surface-variant: '#444653'
  inverse-surface: '#213145'
  inverse-on-surface: '#eaf1ff'
  outline: '#757684'
  outline-variant: '#c4c5d5'
  surface-tint: '#3755c3'
  primary: '#00288e'
  on-primary: '#ffffff'
  primary-container: '#1e40af'
  on-primary-container: '#a8b8ff'
  inverse-primary: '#b8c4ff'
  secondary: '#006a61'
  on-secondary: '#ffffff'
  secondary-container: '#86f2e4'
  on-secondary-container: '#006f66'
  tertiary: '#003d28'
  on-tertiary: '#ffffff'
  tertiary-container: '#00563a'
  on-tertiary-container: '#5bcf9e'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#dde1ff'
  primary-fixed-dim: '#b8c4ff'
  on-primary-fixed: '#001453'
  on-primary-fixed-variant: '#173bab'
  secondary-fixed: '#89f5e7'
  secondary-fixed-dim: '#6bd8cb'
  on-secondary-fixed: '#00201d'
  on-secondary-fixed-variant: '#005049'
  tertiary-fixed: '#85f8c4'
  tertiary-fixed-dim: '#68dba9'
  on-tertiary-fixed: '#002114'
  on-tertiary-fixed-variant: '#005137'
  background: '#f8f9ff'
  on-background: '#0b1c30'
  surface-variant: '#d3e4fe'
typography:
  headline-lg:
    fontFamily: Inter
    fontSize: 30px
    fontWeight: '700'
    lineHeight: 38px
  headline-md:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
  headline-sm:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  title-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '600'
    lineHeight: 26px
  title-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '600'
    lineHeight: 24px
  body-lg:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  body-sm:
    fontFamily: Inter
    fontSize: 13px
    fontWeight: '400'
    lineHeight: 18px
  label-lg:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '600'
    lineHeight: 20px
  label-md:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
  label-sm:
    fontFamily: Inter
    fontSize: 11px
    fontWeight: '600'
    lineHeight: 14px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  gutter: 1rem
  margin: 1rem
  space-xs: 0.25rem
  space-sm: 0.5rem
  space-md: 1rem
  space-lg: 1.25rem
  space-xl: 1.5rem
---

## Brand & Style

This design system establishes a warm, empowering, and organized health sanctuary. It removes the cold, sterile clinical detachment typical of legacy electronic health records, replacing it with the calm, focused clarity of a high-end personal productivity tool.

### Design Movements & Aesthetics
- **Modern Tactical Clean:** Razor-sharp structural alignment paired with soft, inviting surfaces.
- **Tonal Layering & Soft Elevation:** Layered cards with whisper-soft ambient shadows rather than stark flat borders or harsh outlines.
- **Humanized Utility:** Visual tone balances the absolute precision required for critical health data with reassuring, approachable tactility.

### Emotional Response
Users should feel an immediate sense of relief, agency, and clarity. Navigating medications, lab records, and immunization timelines should feel orderly, safe, and deliberate, never overwhelming or bureaucratic.

## Colors

The palette balances authoritative clinical trust with restorative, human-centric vitality.

- **Primary (`#1E40AF` - Deep Azure Sapphire):** Anchors navigation bars, key interactive buttons, strong headers, and active states. Represents clinical authority and rigorous trust.
- **Secondary (`#0D9488` - Deep Sea Teal):** Drives diagnostic categorization, trend indicators, analytical widgets, and secondary actions.
- **Tertiary / Success (`#059669` - Vitality Mint):** Indicates normal lab ranges, completed dosages, verified records, and stable vital readings.
- **Alert / Attention (`#D97706` / `#E11D48`):** Gentle amber for scheduled reminders or borderline vitals; soft coral for critical contraindications and immediate flags. Never used for pure decoration.
- **Surfaces & Canvases:**
  - Base Canvas: `#F8FAFC` (Soft Slate White)
  - Card & Container Surface: `#FFFFFF` (Pure Crisp White)
  - Subtle Recessed Insets: `#F1F5F9` (Muted Slate Fill)
  - Structural Borders: `#E2E8F0` (Ultra-clean Slate Border)
- **Neutrals:**
  - Primary Text: `#0F172A` (Slate 900)
  - Secondary Text: `#475569` (Slate 600)
  - Muted Metadata / Placeholders: `#94A3B8` (Slate 400)

## Typography

The typography uses Inter across all levels to maintain high legibility at dense data intervals (dosages, reference ranges, and diagnostic codes).

- **Numerical Clarity:** All clinical measurements, timestamps, and numerical figures should use tabular lining figures where applicable to align multi-row biometric data cleanly.
- **Hierarchy Rules:**
  - High-level summaries (patient overview, screen titles) use `headline-*` weights.
  - Section headers within records (e.g., "Active Prescriptions", "Immunization Records") use `title-lg` and `title-md`.
  - Clinical descriptions, doctor notes, and narrative summaries use `body-*`.
  - Badges, status chips, timeline dates, and measurement units strictly use `label-*` tokens.

## Layout & Spacing

The layout is built for fluid touch interaction on mobile devices, with adaptive scaling for tablet screens.

### Grid & Margins
- **Mobile (<600dp):** Fluid column model anchored by an outer margin of `16px` (`margin: 1rem`) and gutters of `12px` to `16px`. Content spans 100% of the interior width within padded containers.
- **Tablet (600dp - 1024dp):** Two-pane layout with fixed `24px` margins and `16px` gutters. Left pane houses chronological feeds or index lists; right pane renders expanded record detail.

### Spacing Rhythm & Touch Discipline
- **Touch Target Integrity:** Every interactive trigger (chips, list tiles, checkboxes, action triggers) must preserve an uncompromised minimum bounding box of `48px x 48px`.
- **Card Padding:** Content within cards must use `space-lg` (`1.25rem` / `20px`) on vertical and horizontal axes to ensure lab values and medication instructions do not feel cramped.
- **Separation Rhythm:** Stack related metadata groupings using `space-xs` and `space-sm`. Isolate distinct record modules with `space-md` or `space-xl`.

## Elevation & Depth

Visual hierarchy uses clean multi-stop surface contrast supported by diffused ambient light, avoiding heavy, dark drop-shadows.

### Elevation Levels
- **Level 0 (Canvas Base):** Background `#F8FAFC`. Zero elevation, pure flat context.
- **Level 1 (Record Cards & Content Tiles):** Surface `#FFFFFF`, surrounded by a hair-thin border of `1px solid #E2E8F0` and an ambient shadow: `box-shadow: 0 2px 8px -2px rgba(15, 23, 42, 0.04), 0 1px 3px -1px rgba(15, 23, 42, 0.02)`.
- **Level 2 (Interactive Floating States & Active Filters):** Surface `#FFFFFF`, elevated with `box-shadow: 0 8px 16px -4px rgba(15, 23, 42, 0.06), 0 2px 6px -2px rgba(15, 23, 42, 0.03)`.
- **Level 3 (Modals, Bottom Sheets & Sticky Drawers):** Surface `#FFFFFF`, elevated with `box-shadow: 0 20px 25px -5px rgba(15, 23, 42, 0.08), 0 8px 10px -6px rgba(15, 23, 42, 0.04)`.
- **Level 4 (Sticky Primary Actions & Floating Add Bars):** Persistent sticky action containers floating over scrolling content using subtle frosted backdrop blur (`backdrop-filter: blur(12px)`) at `85%` opacity, bounded by a top border of `#E2E8F0`.

## Shapes

The shape system uses balanced, modern curves that soften technical health data while preserving a professional, structured container.

- **Primary Cards & Record Sheets:** Radii adhere strictly to `16px` to `20px` (`rounded-lg` to `rounded-xl`).
- **Interactive Buttons & Form Fields:** Radii set to `12px` to provide an intentional, tactile shape distinct from fully circular components.
- **Badges, Filter Chips & Status Indicators:** Fully rounded pill-shapes (`9999px`) to immediately signal category metadata and toggles.
- **Sheet Surfaces:** Top corners of bottom modal sheets use `24px` radius.

## Components

### Buttons
- **Primary Action:** Solid Sapphire (`#1E40AF`) with `#FFFFFF` text. Minimum height `48px`. Pressed state shifts to `#1D4ED8`. Elevation flat on rest, subtle lift on touch.
- **Secondary Action:** Outlined with `1.5px solid #E2E8F0`, surface `#FFFFFF`, text `#0F172A`.
- **Destructive Action:** Soft tinted surface `#FEF2F2` with `#DC2626` text, transitioning to solid crimson on confirmation dialogs.

### Chips & Badges
- **Status Badges:** Small, compact pills (`label-sm`).
  - *Stable/Normal:* `#ECFDF5` background, `#059669` text.
  - *Pending/Review:* `#FFFBEB` background, `#D97706` text.
  - *Critical/Attention:* `#FEF2F2` background, `#E11D48` text.
- **Filter Chips:** Height `36px` with minimum touch envelope of `48px`. Unselected: `#F1F5F9` surface with `#475569` text. Selected: `#1E40AF` surface with `#FFFFFF` text.

### Medical Record Cards
- Base surface of pure white `#FFFFFF` wrapped in `1px solid #E2E8F0` with `16px` border-radius.
- Internal vertical header: category icon contained in a `36px` soft tinted circular or squircle container on the left, primary condition/record title (`title-md`) in the center, and date/status chip on the right.
- Separator lines within cards must use `#F1F5F9` with `12px` horizontal padding inset.

### Lists & Timelines
- Chronological health events utilize an offset vertical timeline rail (`2px` line in `#E2E8F0`) accented with category-colored nodes (`8px` circular dots).
- List items must maintain `56px` minimum height, using right-aligned disclosure chevrons (`#94A3B8`) to indicate navigational depth.

### Checkboxes & Radio Buttons
- Bounding touch target: `48px x 48px`. Visual selector size: `22px x 22px`.
- Checkboxes use `6px` rounded corners; radio controls use concentric circles.
- Unselected state uses `#CBD5E1` border; selected state fills with `#1E40AF` displaying a crisp white icon indicator.

### Input Fields
- Height `52px` with internal vertical center alignment.
- Border `1px solid #CBD5E1` resting on `#FFFFFF` fill. Transitions to `2px solid #1E40AF` on focus with no noisy outer glow.
- Clear contextual label floating top or permanently docked in `label-md` Slate 600 above field.

### Bottom Navigation & Sticky Bars
- Persistent bottom navigation: 4 to 5 icons maximum (e.g., Records, Timeline, Medications, Vitals, Profile).
- Background `#FFFFFF` with top border `1px solid #E2E8F0`. Height `64px` plus device safe-area inset.
- Active item uses `#1E40AF` color and a subtle `4px` indicator dot underneath.