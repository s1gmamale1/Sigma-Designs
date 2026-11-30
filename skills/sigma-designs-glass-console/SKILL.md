---
name: sigma-designs-glass-console
description: Use when designing, mocking up, building or re-skinning a working product screen in the Glass Console style — calm Apple-grade app UI where glass is reserved for chrome (a floating pill topbar, sheets, the login panel) and every piece of data sits on opaque 18px cards over a slow blurred aurora wallpaper, with segmented capsule nav, semantic status pills, 17px system type and one small iridescent bubble orb as the brand mark. Fits dashboards, admin panels, internal tools, ops consoles and project platforms. Also when the owner says "match the dashboard", "same style as the Sigma Dashboard" or "the bubble design matches this one" about an app screen with real data. Part of the sigma-designs family.
---

# Glass Console

**The look in one line:** a calm, legible work tool on a softly lit aurora
wallpaper — glass for the chrome, opaque cards for the data, and the brand
reduced to a 30px breathing bubble, one gradient title and one hero button.

| | |
|---|---|
| **Mood** | Quiet, precise, Apple-faithful. The app gets out of the way of the data |
| **Surface** | Light `#f2f2f7` / dark velvet `#08070d`, four blurred blooms drifting over 64 s |
| **Type** | System stack, 17px body, 34/700 large title, 28/600 tabular metrics |
| **Signature** | Floating glass pill topbar · segmented capsule nav · 24px status pills with a dot · the 30px Sigma orb |
| **Use it for** | Dashboards, admin and back-office screens, internal tools, ops/accountability consoles, any logged-in product UI |
| **Not for** | Marketing pages (→ Sky & Velvet or Sketchbook), full-screen WebGL showpieces (→ Living Glass), dense enterprise grids with sidebars and 14px type |

## Core rules

1. **Match the tokens; do not invent a theme.** Card radius 18, control 12, tile 20, pill 999; app max width 1320; 8pt spacing `4/8/12/16/24/32/48`; body 17 / subhead 15 / footnote 13 / caption 12 caps +0.05em; large title 34 bold; title 22 semibold; metric 28 semibold; system font stack. A "denser" 14px / 8px-radius / sidebar enterprise look is **not** this style. Drop-in values: `assets/tokens.css`.
2. **Chrome is glass and content is opaque.** Glass (`--glass-fill` at 92% plus `blur(20px) saturate(180%)`, an inset top highlight and `--shadow-float`) is used only on the floating topbar, sheets and the login panel. Cards, tables and task data sit on opaque `--surface` with `--shadow-1` and an inset 1px `--glass-highlight`.
3. **The bubble is a small signature, not a hero.** The `.sigma-orb` is a dark glass sphere. On top of it sit a screen-lit conic gradient (amber, coral, rose, violet, azure) with four blobs, a fixed specular highlight and a rim. It breathes on a 5.4 s period and spins on 15 s. It appears in exactly these places:
   - the topbar brand, 30px;
   - the login mark, 72px;
   - the assistant orb.

   Never put it over data, never make it a giant animated background, and never add neon rims.
4. **The aurora is a wallpaper.** Four radial blooms (azure, violet, coral, amber at 30–45%) are blurred 34px (40px in dark) and drift over 64 s. They are `position: fixed` behind `.app-shell`. Content scrolls over them, and the opaque cards keep text legible.
5. **Gradients 0–1× per surface.** Use `--grad-sigma` text only for the login title, and the `--grad-sigma` filled button only for the single hero action (login Sign in). Progress bars use `--grad-cool`. Everything else uses `--accent` blue or the semantic colours.
6. **Pills and segments are capsules.** The view nav is a `.segmented` capsule (fill-2 track, 4px padding, white indicator with `--shadow-1`, spring-snappy slide). Status is a `.pill`: 24px tall, 10px horizontal padding, 13px semibold, a 6px dot, and the semantic colour on a 14–22% tint. Unknown or no-record states use an outlined pill (dashed for no record) and must never look like an absence.
7. **Mobile is the same language, re-flowed.** At ≤920px the brand and the Today button hide and the nav becomes icons only. Grids go to one column and content padding becomes 16px. Sheets slide up from the bottom below 700px.
8. **Accessibility holds.** A few source tokens fail WCAG as small text (see `references/tokens-and-components.md` §4). Keep each token's role and geometry, and swap in only the documented darker text hex. Write that exception down; do not use it as an excuse to re-theme.

## What's in this skill

```
sigma-designs-glass-console/
├── SKILL.md                          ← you are here: the style, rules, mistakes
├── assets/
│   └── tokens.css                    ← drop-in custom properties (light + dark) and the orb/aurora/glass recipes
└── references/
    ├── tokens-and-components.md      ← every token, every component recipe, mobile, a11y exceptions, canvas mapping
    └── verification.md               ← side-by-side proof that a screen matches, evidence a reviewer expects
```

| File | Read when |
|---|---|
| `assets/tokens.css` | Starting a build: paste it, then compose components from `references/tokens-and-components.md` |
| `references/tokens-and-components.md` | Before drawing anything. Exact values, component recipes, mobile rules, dark theme, accessibility exceptions, and how to map them into Pen or another canvas |
| `references/verification.md` | Before you claim a design "matches". The side-by-side procedure, the computed-style checks and the evidence a reviewer expects |

## Common mistakes

| Mistake | Fix |
|---|---|
| Left sidebar, flat white header, 14px body, 6–8px radii ("dense enterprise") | Floating glass pill topbar, segmented capsule nav, 17px body, 18px cards |
| A brand-new palette, neon edges, a full dark WebGL showpiece | Use these tokens. Living Glass is a different style and does not apply to app screens |
| Giant bubbles or orbs behind tables | One 30px orb in the topbar; the aurora stays a blurred wallpaper |
| Square status badges or outlined text tags | `.pill` capsules with a dot and a tinted fill; `.topic-chip` for categories |
| Glass on cards or tables | Glass is for chrome only; cards are opaque `--surface` |
| Saying "inspired by the dashboard" | Give a token-by-token source map with file references (see `references/verification.md`) |

## Reference build (source of truth)

Distilled from the live **Sigma Dashboard** (`s1gmamale1/Sigma-Dashboard`, served at `127.0.0.1:8001`). The source wins over this file: before you design, read its current files, compare them with the numbers here, and update this skill if they differ.

| What | Path (in `sigma-dashboard/frontend/src/`) |
|---|---|
| Tokens (colour, type, space, radius, material, motion, Sigma palette) | `styles/tokens.css` |
| Reset, focus ring, `.title` / `.h2` / `.eyebrow` / `.muted` | `styles/base.css` |
| Topbar, segmented control, card, stat, pill, buttons, field, table, progress, sheet | `styles/components.css` |
| Bubble orb, glass sheen, card hairline, aurora wallpaper, hero button | `styles/decor.css` |
| Login showcase | `styles/views/login.css` |
| JSX structure | `components/{Shell,Card,SegmentedControl,StatusPill,StatCard,SectionHeader,EmptyState,ViperOrb}.tsx` |
| What production actually serves | `frontend/dist/assets/index-*.css` (compare its sha256 with `GET /assets/…` on :8001) |
