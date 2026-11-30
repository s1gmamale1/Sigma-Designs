# Dashboard tokens and component recipes

All values were read from `sigma-dashboard/frontend/src/styles/*.css` and `components/*.tsx` on 2026-11-16, at reference commit `108b38f` plus the uncommitted working tree. Production serves `frontend/dist/assets/index-BQK5Y00l.css` (sha256 `0f9a0f4b…`, byte-identical to `GET :8001/assets/index-BQK5Y00l.css`), and its token values match these. Re-read the source before relying on any number.

## 1. Tokens (`styles/tokens.css`)

| Group | Light | Dark (`prefers-color-scheme: dark`) |
|---|---|---|
| `--label` | `#000` | `#fff` |
| `--label-secondary` / `-tertiary` / `-quaternary` | rgba(60,60,67, .6 / .3 / .18) | rgba(235,235,245, .6 / .3 / .18) |
| `--bg` | `#f2f2f7` | `#08070d` (velvet; never pure black) |
| `--surface` / `--surface-2` | `#fff` / `#f2f2f7` | `#1a1820` / `#262430` |
| `--fill` / `--fill-2` | rgba(120,120,128,.2 / .12) | rgba(120,120,128,.36) / rgba(118,118,128,.24) |
| `--separator` | rgba(60,60,67,.29) | rgba(84,84,88,.6) |
| `--accent` / `--on-accent` | `#007aff` (P3 `color(display-p3 0 .478 1)`) / `#fff` | `#0a84ff` |
| `--success` / `--warning` / `--danger` / `--teal` | `#248a3d` / `#b25000` / `#d70015` / `#2a9d8f` | `#30d158` / `#ff9f0a` / `#ff453a` / `#4fb3a6` |
| `--glass-fill` / `--glass-highlight` | rgba(255,255,255,.92) / rgba(255,255,255,.6) | rgba(28,28,30,.92) / rgba(255,255,255,.1) |
| `--shadow-1` | `0 1px 2px rgba(0,0,0,.04), 0 4px 16px rgba(0,0,0,.06)` | `.3` / `.4` alphas |
| `--shadow-float` | `0 8px 32px rgba(0,0,0,.12)` | `rgba(0,0,0,.55)` |
| Sigma palette | amber `#ff9a0f`, coral `#ff646a`, rose `#ef638a`, violet `#bc82f3`, azure `#67a7ff`, velvet `#08070d` | same |
| `--grad-sigma` | `linear-gradient(115deg, amber, coral 34%, violet 67%, azure)` | same |
| `--grad-cool` / `--grad-warm` | `120deg azure→violet` / `120deg amber→coral` | same |

**Type:** `--font: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif`. The scale is:

| Role | Size | Weight / tracking |
|---|---|---|
| Large title (`.title`, the view heading) | 34 | 700, −0.016em |
| Title (`.h2`) | 22 | 600, −0.01em |
| Headline | 17 | — |
| Body | 17 | line-height 1.4 |
| Callout | 16 | — |
| Subhead | 15 | — |
| Footnote | 13 | +0.025em |
| Caption | 12 | +0.05em; `.eyebrow` and `th` are uppercase 600 |
| Metric | 28 | 600 |

Numbers use `tabular-nums`.

**Space:** `--sp-1..8` = 4, 8, 12, 16, 24, 32, 48.

**Layout:** `--app-max-w: 1320px`, `--app-gutter: 32px`.

**Radius:**

| Token | Value |
|---|---|
| card | 18 |
| control | 12 |
| tile (login panel) | 20 |
| pill | 999 |
| checklist box | 5 |

**Motion:**

| Token | Value |
|---|---|
| `--spring-snappy` | `linear()` spring, 280 ms |
| `--spring-smooth` | 400 ms |
| `--ease-out` | `cubic-bezier(.2,.6,.2,1)` |
| `--ease-emph` | `cubic-bezier(.05,.7,.1,1)` |

Press feedback is `scale(.94–.97)`. Under `prefers-reduced-motion`, durations are 0.01 ms, the orb and aurora are frozen, and view entry becomes a 160 ms fade.

**Accessibility media queries:**
- `prefers-contrast: more` raises secondary text to .8 and the separator to .55 / .85.
- `prefers-reduced-transparency` makes glass fall back to `--bg`.

## 2. Components

| Component | Recipe (source) |
|---|---|
| **App shell** | `.app-shell` with a fixed `::before` aurora wallpaper, `inset: -20%`. The wallpaper is 4 radial blooms: azure 45% at 22/26, violet 40% at 80/22, coral 38% at 76/82, amber 30% at 18/80. It is blurred `34px saturate(125%)` (dark: `40px 150%`) and runs `app-aurora` for 64 s, alternating. (`decor.css`) |
| **Topbar** | `header.topbar.glass`, sticky at `top: 12px` with `margin: 12px auto 0` and `width: min(1320px, 100% − 32px)`. Grid `auto minmax(0,1fr) auto`, gap 12, padding `8px 16px`, **radius 999** (a floating pill). Glass is `--glass-fill` + `blur(20px) saturate(180%)` + inset top highlight + `--shadow-float`, with a `::after` overlay sheen `linear-gradient(180deg, #fff 22%→transparent 40%)` at opacity .5. (`components.css`, `decor.css`) |
| **Brand** | 30px `.sigma-orb` + text stack: an `.eyebrow` line ("Viper operations") over a `strong` 17/600 product name. On scroll the name crossfades to the view title (`is-collapsed`). Hidden at ≤920px. |
| **Nav** | `.segmented` capsule: fill-2 track, padding 4, gap 2, radius 999. The indicator is a `--surface` pill with `--shadow-1` that slides on spring-snappy. Items are at least 36 tall and 44 wide, 15px, 500 (600 active). In the topbar, labels are hidden and the nav is icon-only (lucide 18) with a `title`. |
| **Topbar actions** | The Today pill (40 tall, fill-2, accent 15/600, radius 999; hidden ≤920). The date stepper is a fill-2 capsule, radius 12, holding 44×44 icon buttons and a date input. The 44×44 sign-out icon button has radius 12. |
| **Content** | `main.content`, same width as the topbar, padding 32 (16 at ≤920). `h1.title.view-title`, margin `16 0 24`. An optional `.view-subtitle` at 13px muted. |
| **Grid** | `.view-grid`: 2 columns, gap 16; 1 column at ≤920. `.card--wide` spans the full row. `.topic-grid` uses `auto-fit minmax(260px,1fr)` with gap 12. |
| **Card** | `--surface`, radius 18, padding 16, shadow `inset 0 1px 0 --glass-highlight, --shadow-1`. A clickable card is a real `<button>` and gets `--shadow-float` on hover and `scale(.99)` when pressed. An archived card sits at opacity .6. |
| **Section header** | Flex row with space-between and margin-bottom 16. The optional `.eyebrow` sits above `h2.h2` (22/600). Actions go on the right. |
| **Stat tile** | Grid `44px 1fr`, radius 18, padding 16. The 44×44 icon chip has radius 12 and a cool-aurora tint (azure 20% → violet 16%). Label 15 secondary; value 28/600 tabular. |
| **Status pill** | Inline-flex, 24 tall, padding `0 10`, gap 6, radius 999, 13/600, with a 6px currentColor dot. Colours: success, warning and danger each on a 14–16% tint of themselves (no-show danger 22%). Neutral is label-secondary on fill-2; off/missing use tertiary. Unknown states (`no_record`, `not_yet_due`) are transparent with a 1px separator outline, dashed for no record. |
| **Chip** | `.topic-chip` is a category tag, 12px secondary on fill-2, padding `2px 8px`, radius 999. `.record-badge` is a 20-tall outlined capsule, 12/600 (dashed for "former"). |
| **Buttons** | Primary: 44 tall, padding `0 16`, radius 12, accent fill, 600; `.compact` is 38 / 15px. Ghost: fill-2 with accent text, radius 12. Danger: a danger fill. The login hero button is the only `--grad-sigma` fill (with a violet 32% glow). Disabled buttons sit at opacity .5. |
| **Fields** | `.field`: label 15/600 secondary, gap 6. Inputs are 44 tall, 1px separator border, radius 12, padding `8 12`, `--surface`, 17px. Focus is a 2px accent outline at offset 1. |
| **Table** | Cells padded 12 with a 1px separator bottom border. `th` is 12px caps +0.05em, 600, secondary. There is no bottom border on the last row. Avatars are 32px circles on `--fill`. |
| **Progress** | 6 tall, radius 999, track `--fill`, fill `--grad-cool`. It grows in on spring-smooth. |
| **Empty state** | Centred, at least 160 tall, a lucide `Inbox` 22 icon, secondary text. |
| **Sheet / dialog** | The overlay is rgba(0,0,0,.4). It is bottom-aligned below 700px and centred at 700px and above. The panel is `.card` + `--shadow-float`, `min(560px,100%)` wide (compact 440) and `max-height: min(88vh,760px)`. Head, body and foot are separated by hairlines, and the foot is sticky. It enters with `sheet-up` (translateY 24 + scale .98). |
| **Focus** | `:focus-visible` gets a 3px outline of 40% accent at offset 2, radius 12 (`base.css`). Fields use a 2px solid accent outline. |
| **Bubble orb** | `.sigma-orb`, `--orb` 30 (topbar) or 72 (login). It is a dark sphere `radial-gradient(125% 125% at 38% 30%, #2a2140, #120f1f 62%, #0a0814)` with a glow `0 2px 10px rgba(120,90,210,.38), 0 0 13px rgba(103,167,255,.26)`. `::before` adds 4 radial blobs (coral, azure, violet, amber) plus a conic ramp, under `blur(2px) saturate(140%)` and `mix-blend: screen`, spinning over 15 s. `::after` adds a specular highlight at 33/24 and a white rim at 82–100%. The whole orb breathes `scale 1→1.045` over 5.4 s. |
| **Login** | Same aurora, plus a vignette `radial-gradient(120% 92% at 50% 32%, transparent 38%, --bg)`. The glass panel is 420 wide, padding 32, radius 20 and `blur(30px)`. It holds the 72px orb, the `--grad-sigma` gradient title (the one gradient-text moment), fields and the hero button. |

## 3. Mobile (≤920px; sheets <700px)

- The topbar stays a floating pill, `calc(100% − 32px)` wide, with columns `minmax(0,1fr) auto`. Brand and Today are hidden; the nav is icon-only and scrolls horizontally rather than overlapping the actions.
- Content padding is 16. `view-grid` becomes one column. Stat tiles and cards keep radius 18 and padding 16.
- Observed in the source harness at 390px: with 9 icon tabs plus the date stepper, the nav column collapses almost to zero. A product with fewer tabs should keep at most 4–5 icon tabs, or move the date control, so that nothing is clipped. This is a layout fit inside the same language, not a new nav pattern.

## 4. Accessibility exceptions

Contrast was computed with WCAG 2.x relative luminance over the token values; the script is `contrast.py` in the platform evidence. A token table is only a sample: final claims must come from the rendered-DOM check in `verification.md` §5. These source tokens **fail** for small text, so an app that adopts this language keeps each token's role and geometry and swaps in only the text colour:

| Source use | Measured | Minimal correction (keep everything else) |
|---|---|---|
| `--label-secondary` light, 13–15px text | 3.44 on surface | `#5f5f66` (6.33) |
| Neutral pill text on fill-2 (light) | 3.24 | `#5f5f66` (5.51) |
| `--accent #007aff` as text, and white on an accent fill | 4.02 | `#0062cc` (5.80 both ways). In dark mode: text `#4da3ff` (6.69), fill `#0a6fd6` (white 4.93) |
| Success pill text on its 14% tint | 3.69 | `#1c6e31`: 5.31 over white, and 4.81 on the selected-table-row tint. The tint stays `#248a3d` at 14%. `#1f7835` (4.65) passed only over white and dropped to 4.20 on the row tint |
| Warning pill text on its 16% tint | 4.15 | `#9a4500`: 5.20 over white, and 4.70 when the tint sits on the page bg `#f2f2f7`. `#a64a00` dropped to 4.21 there |
| Danger pill text on its 14% / 22% tint | 4.16 / 3.58 | `#ca0014` (4.60) / `#b70012` (4.62) |
| Dark danger pill text | 4.43 | `#ff6961` (5.35) |
| `--separator` as an input or control border | 1.71 | `#8a8a8e` (3.44 non-text); dividers stay `--separator` |
| Dark `--separator` as an input or control border | 1.61 on `#1a1820` | `#6e6e74` (3.47 non-text). Parent-acknowledged geometry-preserving substitution (P2-4a review, 2026-11-16) |
| Dark avatar initials (label-secondary .6 on `--fill`) | 4.34–4.49 | alpha `.66` (≥4.89); light unchanged |
| **Archived card** `.topic-card--archived{opacity:.6}` on a card that is still a focusable link | chip 2.43 / 2.79, metadata 2.64 / 3.01 (light/dark, after compositing) | Drop the group opacity to `1`. Keep the archive hierarchy with a flat card (no shadow), a secondary-colour title and the readable "Archived" chip (secondary on fill-2), giving ≥5.50 / ≥5.11. Opacity dimming is allowed only on genuinely `disabled` controls (WCAG inactive-component exception), never on live links |

**Login brand surfaces (P2-4a correction, parent decision 2026-11-16).** Keep the `--grad-sigma` hero fill, glow and geometry, but set the hero button label to `#111` with no text-shadow: white on the gradient measures only 2.13–2.88. Gradient-clipped title text passes in dark mode but fails in light (2.11–2.86 < 3), so the light theme uses solid `--label` text. Measure both by sampling pixels across the whole gradient, not the end stops alone.

**Auth fields: watch specificity.** `login.css` `.login-panel input` (0,1,1) beats a single-class `.p-input` rule and brings back the weak `--separator` border (1.56–1.78). Scope the control rule as `.p-root .login-panel .p-input` and restate the focus and invalid borders after it.

**Interaction states are part of the check.** A secondary button that is opaque at rest can fall below 4.5 on `:hover`/`:active` when the generic hover fill shows through (412 recovery panel: 4.05 / 3.67). Keep the surface background in every state and signal hover with a ring instead.

**Scope the text substitution to every themed subtree, not only `.app-shell`.** Sheets and dialogs (`.sheet-overlay`) are rendered as siblings *after* the shell, so a substitution set only on `.app-shell` misses them, and their light eyebrows, metadata and footer fall back to 3.44. Set it on `.app-shell, .sheet-overlay` (and on any other portal root).

Everything else is kept as the source has it: radii, spacing, type sizes and weights, glass, orb, aurora, pill shapes, shadows and motion. Status is never colour alone, because the pill always carries its text label.

## 5. Mapping into a canvas (Pen or similar)

- Make the canvas variables source tokens, named after the CSS custom property (`label`, `label-secondary`, `surface`, `r-card`, …). Note any accessibility substitution beside the variable.
- Draw the aurora as 4 large blurred ellipses behind a full-bleed frame at the source alphas. Draw glass as `--glass-fill` plus a background blur of 20 and the float shadow. Draw the orb as a 30px circle with a conic/radial fill and a white specular dot. Canvas effects are approximations; the CSS is the authority, and the canvas must not invent new effects.
- Export at 1440×900 (desktop) and 390×844 (mobile). Put the matching reference render beside each export.
