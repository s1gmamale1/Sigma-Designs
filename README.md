# Tuff Designs 🫧

Five complete design styles, packaged as [Claude Code](https://claude.com/claude-code)
(and Codex) skills. Each one is distilled from a real build into recipes with
exact numbers — tokens, type scales, component recipes, motion curves, copy
rules and a verification procedure — so an agent can reproduce the style on a
new project instead of guessing at it.

One hub skill, `tuff-designs`, lists every style and routes a brief to the
right one.

## The styles

### Glass Console — `tuff-designs-glass-console`

> A calm, Apple-grade work tool. Glass for the chrome, opaque cards for the data.

A floating glass pill topbar with a segmented capsule nav, 18px opaque cards,
24px status pills with a dot, 17px system type and tabular metrics, all over a
slow, blurred four-colour aurora wallpaper. The brand shrinks to one 30px
breathing iridescent orb, one gradient title and one hero button. Light and
velvet-dark themes, documented WCAG fixes.

**Use it for:** dashboards, admin and back-office screens, internal tools, ops
consoles, any logged-in product UI.
**Reference build:** the Sigma Dashboard.

### Living Glass — `tuff-designs-living-glass`

> A living orb of light on black velvet. Everything is alive; nothing is neon.

Wobbling soap-bubble orbs with 3–4 independent sliding rim lights, eruption
flares and in-bubble text; atmospheres of huge dithered blooms from a 9-stop
warm ramp (amber → coral → rose → violet → azure); emphasized-decelerate motion
that arrives and never bounces; scroll or click story rails you cannot rush;
glassy synthesized UI sound that rides the same envelopes as the light.

**Use it for:** product reveals, launch and hero pages, AI-feature showcases,
interactive scroll stories, splash and onboarding moments.
**Reference build:** a shipped Apple-Intelligence-styled WebGL experience.

### Sky & Velvet — `tuff-designs-sky-velvet`

> Clouds part, the lights go down on the buyer's pains, then come back on with the product.

A light → dark → light marketing arc: a photographic clear-sky hero, a velvet
chapter with red and violet blooms where a timed "Sound familiar?" carousel
names the buyer's week, the "Let's fix this." turn back to paper, then each
pain answered by a real capture on a 3D phone or a mouse-tilting panel. Red on
ink, velvet and paper; Poppins; a glass nav that flips light/dark per section;
one red action; multilingual, truth-first copy.

**Use it for:** B2B landing pages sold to a single decision-maker, product-line
launches, sales pages and matching pitch-deck screens.
**Reference build:** the Akademiya AI school website.

### Sketchbook — `tuff-designs-sketchbook`

> A graph-paper notebook where the scribble becomes the product.

Cool paper with a 40px grid, huge tightly tracked Schibsted Grotesk headlines
with one outlined line that inks in, handwritten Kalam kickers tilted −1.5° on
a yellow marker stroke, a sketch-to-reality drag slider (hand-drawn wireframe
vs finished render), an outlined-word marquee with yellow sparks, one violet
action on navy ink. Static, self-hosted, honest — no invented clients or stats.

**Use it for:** software studios, agencies and freelancers, services and
"build with us" pages, process pages, portfolios, idea-to-product stories.
**Reference build:** the Sparkle Express studio site.

### Paper Desk — `tuff-designs-paper-desk`

A compact workspace for finding a record and acting on it. Glass is reserved for navigation; forms, charts and records use opaque paper or velvet surfaces. The primary red palette and the Fresh Lime and Glacier & Ink alternatives share one layout and one set of interaction states.

Use it for a repair queue, an inventory directory, a finance statement or an approval flow. Its patterns cover chart denominators, accessible drill-downs, persistent filters and uncertain saves. [Skill and CSS recipes](skills/tuff-designs-paper-desk/SKILL.md)

## Pick a style

| If you're building… | Use |
|---|---|
| A dense queue, approval workflow or record-based analytics workspace | **Paper Desk** |
| A floating app console with a capsule rail and small orb | **Glass Console** |
| A cinematic, full-dark showpiece or hero moment | **Living Glass** |
| A product page that sells by naming the buyer's pains | **Sky & Velvet** |
| A studio, agency or services site | **Sketchbook** |

|  | Glass Console | Living Glass | Sky & Velvet | Sketchbook | Paper Desk |
|---|---|---|---|---|---|
| Canvas | Light `#f2f2f7` / velvet `#08070d` + aurora | Velvet `#08070d` + blooms | Sky, paper `#fbfcff`, velvet `#140d17` | Paper `#f3f4f8` + grid | Paper or velvet, opaque records |
| Accent | Blue `#007aff` + semantic | 9-stop warm ramp | Red `#ec031d` | Violet `#5a3ee6` + yellow marker | Red, lime or teal |
| Type | System, 17px body | Light-first, in-shader text | Poppins | Schibsted Grotesk + Kalam | System sans, 14px body |
| Medium | CSS / React | WebGL + WebAudio | React + three.js | Static HTML | Web and native |

Never mix two styles on one page. When a brief is ambiguous, the hub asks one
question rather than guessing.

## Repo layout

Every style has the same shape: `SKILL.md` (the style, rules, quick numbers,
common mistakes, reference build), `assets/` (drop-in `tokens.css` and any
style files) and `references/` (the deep dives).

```
skills/
├── tuff-designs/                      # hub: lists every style, routes a brief
│   └── SKILL.md
├── tuff-designs-glass-console/
│   ├── SKILL.md
│   ├── assets/
│   │   └── tokens.css                 # light + dark tokens, glass, card, pill, aurora, orb
│   └── references/
│       ├── tokens-and-components.md   # every token and component, mobile, a11y fixes, canvas mapping
│       └── verification.md            # side-by-side proof procedure
├── tuff-designs-living-glass/
│   ├── SKILL.md
│   ├── assets/
│   │   └── tokens.css                 # 9-stop ramp, velvet, easings, glass chrome
│   └── references/
│       ├── orb-recipe.md              # wobble GLSL, 4 rim lights, shimmer, flares, cursor
│       ├── atmosphere.md              # palette, background field, glass, in-bubble text
│       ├── motion-language.md         # easings, rails, shared refs, envelopes, perf tiers
│       ├── navigation-rails.md        # playhead ownership, quantized scroll, phase handoffs
│       ├── sfx-palette.md             # synthesized glassy voices, envelope feeds, mix law
│       └── verification.md            # video capture, debug HUD, RMS tables, gotchas
├── tuff-designs-sky-velvet/
│   ├── SKILL.md
│   ├── assets/
│   │   └── tokens.css                 # colours, blooms, turn gradient, buttons, glass nav
│   └── references/
│       ├── tokens-and-type.md         # colours, fonts, type scale, spacing, glass, contrast
│       ├── page-anatomy.md            # every section and page, nav, footer
│       ├── motion-system.md           # Lenis, reveals, sky, carousel, nav motion
│       ├── product-visuals.md         # panels, phones, tilt, three.js phone, pain plates
│       ├── copy-and-truth.md          # voice, never-claim lists, languages
│       └── verification.md            # gate, browser matrix, pixel parity
├── tuff-designs-paper-desk/
│   ├── SKILL.md
│   ├── assets/tokens.css
│   └── references/patterns-and-checks.md
└── tuff-designs-sketchbook/
    ├── SKILL.md
    ├── assets/
    │   ├── tokens.css                 # tokens, fonts, grid, outline headline, kicker, buttons, spark
    │   └── marker-underline.svg       # the yellow hand-drawn marker stroke
    └── references/
        ├── visual-system.md           # tokens, grid, type, outline headlines, cards, marquee
        ├── pages-and-copy.md          # site map, section order, voice, truth rules
        ├── motion-and-interactions.md # reveals, ink-fill, marquee, slider, tabs, brief builder
        └── build-and-verify.md        # generator, preview, deploy, checklist
```

Photographs, product captures and font files are not in this repo; each
style's `SKILL.md` names where its reference build keeps them.

## Install

```bash
git clone https://github.com/s1gmamale1/Tuff-Designs.git
cd Tuff-Designs && ./install.sh   # symlinks every skill into ~/.claude/skills and ~/.agents/skills
```

For Codex alone, run `./install.sh --codex-only`. It links the whole family in `~/.agents/skills`, which Codex sessions share across projects. It also checks `${CODEX_HOME:-~/.codex}/skills` for legacy installs and moves a recognized old copy to the adjacent `skills-backup` directory. Fresh sessions pick up the new discovery names; an already-running agent can read the installed `SKILL.md` directly.

Re-runnable; update later with `git pull && ./install.sh` (or use `--codex-only` again). Per skill and target:

- symlink already pointing at this repo: left as is (`ok (linked)`)
- symlink pointing elsewhere or dangling: replaced (`relinked (was -> <old>)`)
- a symlink under a retired name (any `sigma-designs*` name, or
  `akademiya-ai-school-design` / `sparkle-express-design`) that points at this
  checkout in its current or former layout: removed (`removed renamed`). Links to other checkouts are preserved, including dangling links
- an old copied `sigma-designs` folder (the July single-skill version:
  `name: sigma-designs` plus `orb-recipe.md`): moved to
  `~/.claude/skills-backup/sigma-designs.pre-family-<timestamp>`
  (`~/.agents/skills-backup` for Codex), outside the skills dir because backups
  inside it still load as skills
- any other real file or folder, including one under a retired name: left alone
  with `skip (not ours): <path>` (a real folder under a retired name may still
  load as a stale duplicate; delete it yourself if it is an old copy)

Per-project install instead: copy `skills/<style>` (and `skills/tuff-designs`
for the hub) into `<project>/.claude/skills/`.

Then ask for the look — "a Glass Console admin screen", "a Sky & Velvet
landing for our new product", "Tuff Designs hero" — and the right skill loads.

### Renamed in 2026-12

The repo was **Sigma Designs** (`s1gmamale1/Sigma-Designs`; GitHub redirects
the old URL) and the styles were first named after the projects they came from.

| Old skill name | Current skill name |
|---|---|
| `sigma-designs` | `tuff-designs` (hub) |
| `sigma-designs-dashboard` | `tuff-designs-glass-console` |
| `sigma-designs-living-glass` | `tuff-designs-living-glass` |
| `akademiya-ai-school-design`, then `sigma-designs-sky-velvet` | `tuff-designs-sky-velvet` |
| `sparkle-express-design`, then `sigma-designs-sketchbook` | `tuff-designs-sketchbook` |
| `sigma-designs-glass-console` | `tuff-designs-glass-console` |

Briefs that name the reference builds ("match the Akademiya site", "like
Sparkle Express", "match the dashboard") and the old name ("Sigma Designs")
still route to the right style.

## License

MIT — take the bubbles, make something beautiful.
