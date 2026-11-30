---
name: tuff-designs
description: Use when the user says "Tuff Designs" (formerly "Sigma Designs"), asks for one of the Tuff Designs styles without naming which, or needs to pick a visual language for a new page, app screen, landing or showpiece. Routes to the four styles — Glass Console (calm Apple-grade app UI, glass chrome over opaque cards, aurora wallpaper, small bubble orb), Living Glass (dark WebGL showpiece, living gradient orbs and rim lights on velvet, glassy UI sound), Sky & Velvet (pain-first B2B marketing arc: clear-sky hero, dark velvet pains carousel, "Let's fix this" turn, real 3D phones) and Sketchbook (graph-paper studio site: outlined grotesk headlines, handwritten kickers, sketch-to-reality slider). This is the hub of the tuff-designs family.
---

# Tuff Designs

Four complete design styles, each distilled from a real build into recipes
with exact numbers. Pick one, open its `SKILL.md`, and follow it. **Never mix
two styles on one page.**

## The styles

| Style | Skill | In one line | Use it for |
|---|---|---|---|
| **Glass Console** | `tuff-designs-glass-console` | Calm Apple-grade work tool: glass for chrome, opaque 18px cards for data, an aurora wallpaper, the brand as a 30px breathing orb | Dashboards, admin and internal tools, ops consoles, any logged-in product screen |
| **Living Glass** | `tuff-designs-living-glass` | A living orb of light on black velvet: wobbling soap bubbles, 3–4 sliding rim lights, the 9-stop warm ramp, motion that arrives and never bounces, glassy synthesized sound | Product reveals, launch/hero pages, AI-feature showcases, interactive scroll stories |
| **Sky & Velvet** | `tuff-designs-sky-velvet` | Light → dark → light: a clear-sky hero, a velvet "Sound familiar?" pains carousel, the "Let's fix this." turn, then the real product on 3D phones; one red action | B2B landing pages sold to a decision-maker, product-line launches, sales pages |
| **Sketchbook** | `tuff-designs-sketchbook` | A graph-paper notebook where the scribble becomes the product: outlined grotesk headlines that ink in, tilted handwritten kickers on a yellow marker, a sketch-to-reality slider | Software studios, agencies, services and process pages, portfolios, idea-to-product stories |

### At a glance

| | Glass Console | Living Glass | Sky & Velvet | Sketchbook |
|---|---|---|---|---|
| Canvas | Light `#f2f2f7` / velvet `#08070d` + aurora | Velvet `#08070d` + 4 blooms | Sky photo, paper `#fbfcff`, velvet `#140d17` | Paper `#f3f4f8` + 40px grid |
| Accent | Blue `#007aff` + semantic | 9-stop warm ramp | Red `#ec031d` | Violet `#5a3ee6`, yellow marker `#ffd43b` |
| Type | System, 17px body | Light-first, text in-shader | Poppins 300–800 | Schibsted Grotesk + Kalam |
| Medium | CSS / React | WebGL (GLSL) + WebAudio | React + three.js phones | Static HTML |
| Reference build | Sigma Dashboard | A shipped WebGL experience | Akademiya AI school site | Sparkle Express studio site |

## Routing

Check top to bottom; the first match wins.

| The brief says | Route |
|---|---|
| An app/product screen with real data, "match the dashboard", Sigma Dashboard, the platform, admin, internal tool — even if it says "bubble" | **Glass Console**. Its bubble is a 30px CSS orb, not a WebGL hero |
| A studio, agency or services site, "from idea to reality", sketch-to-ship, graph paper, handwriting, Sparkle Express | **Sketchbook** (even when the page shows Akademiya AI as portfolio work) |
| A B2B marketing page that sells by naming the buyer's pains, a light page with one dark chapter, schools/directors, Akademiya AI | **Sky & Velvet** |
| A full-dark showpiece, living orbs/bubbles, rim lights, the 9-stop warm palette, a WebGL atmosphere or story, the Apple Intelligence look | **Living Glass** |
| Still ambiguous | Ask one question: "a working app screen, a pain-first product page, a studio site, or a full-dark living-glass showpiece?" |

Red/violet blooms on velvet appear in both Living Glass and Sky & Velvet, and a
small glass bubble appears in both Glass Console and Living Glass — those cues
alone route nowhere; route on what the page *is for*.

## Every style has the same tree

```
tuff-designs-<style>/
├── SKILL.md        ← the style in one line, mood/surface/type/signature, use-for / not-for,
│                     core rules, quick numbers, common mistakes, reference build
├── assets/
│   └── tokens.css  ← drop-in custom properties + the signature recipes (plus any style files)
└── references/     ← deep dives: tokens, components/anatomy, motion, copy, verification
```

## Shared across the family

- **Proof over taste.** Living Glass and Sky & Velvet were verified in a
  browser with measured numbers; Glass Console was read from source and its
  tokens matched against the CSS production serves; Sketchbook was read from
  its source and checked against the live site files, not browser-measured.
  Keep verifying — each style has a verification reference.
- **Alive, never noisy.** Motion carries meaning on multi-second periods;
  reduced motion gets a calm, complete page.
- **Real over drawn.** Real light and real product; no placeholders posing as
  the thing, no invented stats, clients or quotes.
- **The source wins.** Each style names its reference build. When the build
  and the skill disagree, the build is right; update the skill.
