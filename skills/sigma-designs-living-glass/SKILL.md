---
name: sigma-designs-living-glass
description: Use when building or styling anything in the Living Glass style — a dark, luminous WebGL showpiece where colour exists only as light spilled on black velvet — living gradient orbs and soap bubbles with organic wobble, 3–4 independent sliding RGB rim lights, the 9-stop warm palette (amber → coral → rose → violet → azure), aurora or full-gradient atmospheres, emphasized-decelerate motion, cinematic scroll- or click-driven story beats, glassy synthesized UI sound, in-bubble text and gradient-edge cursors. Fits product reveals, launch pages, AI-feature showcases, interactive stories and hero moments. Also when the user asks for the Apple Intelligence / Image Playground look, "like the bubble you made", or when a WebGL story transition teleports, snaps, or dies after a navigation change. Part of the sigma-designs family.
---

# Living Glass

**The look in one line:** a living, breathing orb of light on black velvet —
every element self-animates on multi-second periods, colour is emission rather
than paint, and motion always arrives and never bounces.

| | |
|---|---|
| **Mood** | Cinematic, alive, quietly magical. Apple owns the surface, Google owns the motion |
| **Surface** | Velvet `#08070d` with 4 huge gaussian blooms from the 9-stop warm ramp, always dithered |
| **Type** | Secondary to light; text lives inside or beside the orb, coloured in-shader |
| **Signature** | Wobbling soap-bubble orb · 3–4 independent rim lights · eruption flares · story rails you cannot rush · synthesized glassy UI sound |
| **Use it for** | Product reveals, launch/hero pages, AI-feature showcases, interactive scroll stories, splash and onboarding moments |
| **Not for** | Working app screens with real data (→ Glass Console), conversion marketing pages (→ Sky & Velvet or Sketchbook), anything that must be calm, dense or fast to scan |

> Not for working app screens. A Sigma product UI that must match the Sigma Dashboard (glass pill topbar, small CSS bubble orb, opaque data cards) uses **sigma-designs-glass-console**, even when the owner says "bubble".

## Core principle

**Everything is alive, nothing is neon.** Every visible element self-animates
on multi-second periods (never strobes), color exists as *light spilled on
darkness* (never flat fills), and motion follows emphasized-decelerate
(arrive, don't bounce). Apple owns the surface, Google owns the motion.

## The law of the rim

The signature "AI glow" edge is **3–4 independent colored lights that slide,
pulse, and breathe along the edge** — NEVER one traveling highlight, NEVER a
static rainbow border, NEVER whole-edge hue rotation (reads as a mood ring).
This applies at every scale: hero orb, micro-bubbles, even the cursor.

## What's in this skill

```
sigma-designs-living-glass/
├── SKILL.md                    ← you are here: the style, quick numbers, mistakes
├── assets/
│   └── tokens.css              ← palette ramp, velvet, easings, glass chrome, dither note
└── references/
    ├── orb-recipe.md           ← the living bubble: wobble GLSL, 4 rim lights, shimmer, flares, orbiting sets, cursor
    ├── atmosphere.md           ← palette, background field, glass rules, in-bubble text
    ├── motion-language.md      ← easings, single-ease rule, rails, shared refs, envelopes, perf tiers
    ├── navigation-rails.md     ← playhead ownership, quantized scroll, phase handoffs, clamped clocks
    ├── sfx-palette.md          ← synthesized glassy voices, envelope feeds, mix law
    └── verification.md         ← video capture, debug HUD, RMS tables, the gotcha table
```

| File | Read when |
|---|---|
| `assets/tokens.css` | Starting a build: palette and easing constants for CSS and as a mirror for shader uniforms |
| `references/orb-recipe.md` | Building any living orb/bubble — silhouette wobble, the 4 rim lights, interior glass, shimmer, eruption flares, orbiting sets, cursor |
| `references/atmosphere.md` | Backgrounds, palette hexes, blooms-on-velvet vs full-gradient atmosphere, glass rules, in-bubble text |
| `references/motion-language.md` | Easings, single-ease rule, time-rails vs scroll-rails, shared-refs architecture, envelope shapes, entrance grammar, perf/tier discipline |
| `references/navigation-rails.md` | Driving the story position — who writes the playhead, quantized scroll, phase handoffs, jank-clamped clocks, reviving a held playhead |
| `references/sfx-palette.md` | Synthesized UI sounds — glassy voice recipes, envelope-driven feeds, mix law |
| `references/verification.md` | Proving the look/sound objectively — video capture, debug HUD, RMS tables, the gotcha table, process rules |

## Quick reference

- Palette ramp (9 stops, warm→cool): `#ff9a0f #e9922b #ff8578 #ff646a #ef638a #bc82f3 #8186c7 #67a7ff #98aeea`
- Silhouette wobble: Σ0.092 (±9.2% radius), 4 cross-axis sin lobes with phase offsets, periods 2.2–4.3s
- Rim lights: ω = [0.52, −0.69, 0.83, −0.47] rad/s (mixed directions), pulse periods 2.8–4.6s
- Easing: emphasized-decelerate `cubic-bezier(0.05, 0.7, 0.1, 1)` for all arrivals — applied EXACTLY ONCE
- Flare/pulse envelope: asymmetric gaussian — sharp rise (σ≈0.13s), soft decay (σ≈0.30s)
- Velvet floor: `#08070d`; always dither (`hash(px)/255`) or gradients band
- Tone-map interiors (`1 − exp(−c·1.5)`); never clamp to white
- Feed hand-driven tweens a clamped clock: `Σ min(Δt, 33ms)`
- Transitions/cutscenes: 1.6s; post-landing dwell 2s; camera dolly-only, fixed fov

## Common mistakes

| Mistake | Fix |
|---|---|
| One highlight orbiting the edge | 3–4 independent lights, mixed directions/speeds |
| Perfect circles | Organic wobble ≤10%, finite-difference normals |
| Bright saturated background | Color as light ON black velvet; corners stay dark |
| Symmetric pulse envelopes | Sharp attack, soft decay (solar flare, not sine) |
| Overlapping lights blow to white | Compress: `hot /= 1 + 0.85·max(sum−1, 0)`; cap white ≤0.55 |
| Text/effects "stuck onto" the bubble | Parent INTO its transform + slight liquid lag; mask by silhouette |
| Inner glows read as flat pale discs | `pow(dot(n,v), k)` is the failure mode — use `0.62·exp(−7e²) + 0.12d²` (e = 1−\|dot(n,v)\|) |
| Per-frame uniform writes have no visible effect | R3F cloned your `{value}` holder — rebind `material.uniforms` to the live object |
| In-bubble word glow is blocky/"low-poly pixels" | Bloom from the MIP chain (coarse trilinear taps), never a few coverage taps over a wide radius (they step into petals) — see references/atmosphere.md |
| In-bubble word is frozen/muddy/ghosted | Color in-SHADER not the raster (white mask + rotating palette conic, sat-lifted); kill chroma split on that plate |
| Transition "teleports" or snaps after a stutter | The tween ate a stalled frame's whole gap — clamp the clock you feed it, don't reach for lag smoothing |
| Effects die after switching from scroll to click/step navigation | The playhead is HELD — map each frozen effect to its representative position (references/navigation-rails.md Law 5), don't retune it |
| A visible step at a mode/phase change | An un-bridged continuous channel — capture and ease EVERY one across the seam |
| Motion measures smooth but arrives ahead of the camera | Double-ease — rails return raw linear, one consumer eases |
| Elements pop in at full size when a camera returns | Give them the birth envelope with a wall-clock input, and latch it so it plays once |
| A fast gesture blows through the whole story | Anti-rush at the input layer (quantize) or the position layer (sticky checkpoints) — references/navigation-rails.md Law 3 has both and how each fails |
| Scroll "does nothing, then jumps" | Input-quantizing gates are eating the deltas — the failure mode of that whole family; consider positional checkpoints instead |
| A scroll "freeze" that doesn't freeze | Returning `false` from a virtualScroll hook never `preventDefault`s — the browser scrolls natively underneath. Use the library's real `stop()` |

## Reference build

Distilled from a shipped, production Apple-Intelligence-styled WebGL
experience (React Three Fiber + custom GLSL + WebAudio). This skill is a set
of proven recipes with exact numbers, not a description of that site — use
them to produce the look on any project.
