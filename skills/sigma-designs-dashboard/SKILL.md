---
name: sigma-designs-dashboard
description: Use when designing, mocking up or re-skinning a Sigma working product UI that must match the Sigma Dashboard — its floating glass pill topbar, the small iridescent Sigma bubble orb, segmented pill controls, 18px rounded cards, semantic status pills, system type at 17px body, velvet dark and soft light aurora wallpaper — including the Sigma project platform, internal tools and admin screens. Also when the owner says "match the dashboard", "the bubble design matches this one" or "same style as the Sigma Dashboard". Part of the sigma-designs family.
---

# Sigma Designs: Dashboard (working-product language)

This language comes from the live Sigma Dashboard (`s1gmamale1/Sigma-Dashboard`, served at `127.0.0.1:8001`). It is an Apple-faithful work tool. A calm, legible app sits on a softly lit aurora wallpaper. Sigma's brand shows in a **few small places**: the bubble orb, one gradient title, and one hero button. It does not cover the data.

**Source is the truth, not this file.** Before you design, read the reference tree's current files and compare them with the numbers here. If they differ, the source wins and you update this skill. Paths in the reference tree:

| What | Path (in `sigma-dashboard/frontend/src/`) |
|---|---|
| Tokens (colour, type, space, radius, material, motion, Sigma palette) | `styles/tokens.css` |
| Reset, focus ring, `.title` / `.h2` / `.eyebrow` / `.muted` | `styles/base.css` |
| Topbar, segmented control, card, stat, pill, buttons, field, table, progress, sheet | `styles/components.css` |
| Bubble orb, glass sheen, card hairline, aurora wallpaper, hero button | `styles/decor.css` |
| Login showcase | `styles/views/login.css` |
| JSX structure | `components/{Shell,Card,SegmentedControl,StatusPill,StatCard,SectionHeader,EmptyState,ViperOrb}.tsx` |
| What production actually serves | `frontend/dist/assets/index-*.css` (compare its sha256 with `GET /assets/…` on :8001) |

## Core rules

1. **Match the product; do not invent a theme.** Use the exact tokens: card radius 18, control 12, tile 20, pill 999; app max width 1320; 8pt spacing `4/8/12/16/24/32/48`; body 17 / subhead 15 / footnote 13 / caption 12 caps +0.05em; large title 34 bold; title 22 semibold; metric 28 semibold; system font stack. A "denser" 14px / 8px-radius / sidebar enterprise look is **not** this language.
2. **Chrome is glass and content is opaque.** Glass (`--glass-fill` at 92% plus `blur(20px) saturate(180%)`, an inset top highlight and `--shadow-float`) is used only on the floating topbar, sheets and the login panel. Cards, tables and task data sit on opaque `--surface` with `--shadow-1` and an inset 1px `--glass-highlight`.
3. **The bubble is a small signature, not a hero.** The `.sigma-orb` is a dark glass sphere. On top of it sit a screen-lit conic gradient (amber, coral, rose, violet, azure) with four blobs, a fixed specular highlight and a rim. It breathes on a 5.4 s period and spins on 15 s. It appears in exactly these places:
   - the topbar brand, 30px;
   - the login mark, 72px;
   - the assistant (Viper) orb.

   Never put it over task data, never make it a giant animated background, and never add neon rims.
4. **The aurora is a wallpaper.** Four radial blooms (azure, violet, coral, amber at 30–45%) are blurred 34px (40px in dark) and drift over 64 s. They are `position: fixed` behind `.app-shell`. Content scrolls over them, and the opaque cards keep text legible.
5. **Gradients 0–1× per surface.** Use `--grad-sigma` text only for the login title, and the `--grad-sigma` filled button only for the single hero action (login Sign in). Progress bars use `--grad-cool`. Everything else uses `--accent` blue or the semantic colours.
6. **Pills and segments are capsules.** The view nav is a `.segmented` capsule (fill-2 track, 4px padding, white indicator with `--shadow-1`, spring-snappy slide). Status is a `.pill`: 24px tall, 10px horizontal padding, 13px semibold, a 6px dot, and the semantic colour on a 14–22% tint. Unknown or no-record states use an outlined pill (dashed for no record) and must never look like an absence.
7. **Mobile is the same language, re-flowed.** At ≤920px the brand and the Today button hide and the nav becomes icons only. Grids go to one column and content padding becomes 16px. Sheets slide up from the bottom below 700px.
8. **Accessibility holds.** A few source tokens fail WCAG as small text (see `tokens-and-components.md` §A11y). Keep each token's role and geometry, and swap in only the documented darker text hex. Write that exception down; do not use it as an excuse to re-theme.

## Reference files

| File | Read when |
|---|---|
| `tokens-and-components.md` | Before drawing anything. Exact values, component recipes, mobile rules, dark theme, accessibility exceptions, and how to map them into Pen or another canvas |
| `verification.md` | Before you claim a design "matches the dashboard". This file covers the side-by-side procedure, the computed-style checks and the evidence a reviewer expects |

## Common mistakes

| Mistake | Fix |
|---|---|
| Left sidebar, flat white header, 14px body, 6–8px radii ("dense enterprise") | Floating glass pill topbar, segmented capsule nav, 17px body, 18px cards |
| A brand-new palette, neon edges, a full dark WebGL showpiece | Use the dashboard tokens. Living glass is a different child skill and does not apply to app screens |
| Giant bubbles or orbs behind tables | One 30px orb in the topbar; the aurora stays a blurred wallpaper |
| Square status badges or outlined text tags | `.pill` capsules with a dot and a tinted fill; `.topic-chip` for categories |
| Glass on cards or tables | Glass is for chrome only; cards are opaque `--surface` |
| Saying "inspired by the dashboard" | Give a token-by-token source map with file references (see `verification.md`) |
