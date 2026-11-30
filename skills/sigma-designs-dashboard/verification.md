# Verifying "matches the dashboard"

A design that claims to match the Sigma Dashboard needs evidence a reviewer can check. A mood statement is not evidence.

## 1. Reference render (before designing)

1. Production CSS: run `curl :8001/` to find the `/assets/index-*.css` name, download it, and compare its sha256 with `frontend/dist/assets/` in the reference tree. Record the hash.
2. Unauthenticated real render: the login page at 1440×900 and 390×844, in light and dark (`Emulation.setEmulatedMedia prefers-color-scheme`, and reduced motion so the animation is frozen).
3. Signed-in views need a real login. Use the vault or have the owner log in; never inject credentials or fabricate cookies. Until that is possible, build a **reference harness**: an HTML page that links the *served* CSS file and reproduces the JSX class structure of `Shell`, `Card`, `SectionHeader`, `StatCard`, `StatusPill`, `SegmentedControl` and `topic-card`, with synthetic text. Put a visible label on it ("REFERENCE HARNESS · served CSS · synthetic markup · not a product screenshot"). Capture desktop and mobile in light and dark.
4. Read the computed styles back from the harness. Expect card `border-radius: 18px`, body `font-size: 17px`, topbar radius `999px`, and topbar width `min(1320, vw−32)`.

## 2. Source-to-design map (deliverable)

Make a table with one row per design element: element → source selector/token and `file:line` → value → the canvas variable or layer that uses it → any accessibility substitution. Elements that must appear: topbar, brand orb, nav segments, view title, card, stat tile, status pill (each state), chip, primary / ghost / danger buttons, field, table header and row, progress, banner/empty state, sheet/dialog, mobile topbar.

## 3. Side-by-side

For each own screen, put the export next to the closest reference render at the same viewport. Check these:

- topbar pill shape and position;
- orb size and placement;
- capsule nav;
- 34px title;
- card radius and shadow;
- pill geometry;
- 17px body;
- the aurora is visible behind content, but no orb or aurora sits over data;
- the mobile reflow follows the ≤920 rules.

Any deviation must be either an accessibility substitution from `tokens-and-components.md` §4 or a product-content difference, and it has to be written down.

## 4. Honesty labels

- Reference harness images use synthetic markup over real CSS.
- Canvas exports are mock-ups with synthetic data.
- Neither proves the live React UI was re-skinned or that a signed-in browser check passed.

## 5. Rendered-DOM contrast (required before claiming "all text passes")

A sampled token-pair table cannot see inheritance boundaries or ancestor opacity. Before claiming readable text, run a DOM probe in a real browser, in light and dark, including every state variant that changes styling (archived, open sheet). Reference implementation: P2-4a `tools/readability_probe.js` driven by `tools/cdp_verify.py`.

- For each visible element that owns text, walk the actual ancestor chain. Alpha-composite each background (tints and `color-mix` included), then composite the text colour over the result.
- Apply every ancestor `opacity < 1` as a group, blending both text and background over the colour beneath that ancestor, innermost first.
- Thresholds: 4.5:1, or 3:1 for large text (24px and up, or 18.66px and up at weight 700 or more).
- Report real `:disabled` controls and `aria-hidden` decoration separately, with their ratios. Never fold them into the pass count, and never mark a live link as disabled to escape the rule.
- Known traps:
  - sheets portalled outside `.app-shell` miss the substitution;
  - whole-card `opacity` on interactive archived cards;
  - tints laid over the page bg rather than the surface;
  - selected-row tints;
  - text on a `background-image` gradient (or gradient-clipped text). A flat-colour probe compares it with the page bg and gets it wrong, in either direction, so flag it and measure it with pixel sampling;
  - states reached only through real pointer input. Drive `:hover`/`:active` with real CDP mouse events and measure each one. Forcing a class does not count.

## 6. Whole-view composition and field boundaries

Matching tokens does not prove the composition matches. Compare full views side by side. Check grouping containers (for example a separate connection banner, then one opaque section card that holds the heading, filters, grid and paging), header placement and stat-tile icon chips against the approved view. Field boundaries are non-text UI and need 3:1. Sample the rendered border pixels against the surface on both sides, because cascade specificity can silently swap the border.
