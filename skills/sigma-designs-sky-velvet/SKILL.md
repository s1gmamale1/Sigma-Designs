---
name: sigma-designs-sky-velvet
description: Use when designing, building, extending or reviewing a page in the Sky & Velvet style — a pain-first B2B marketing arc that opens on a clear photographic sky, drops into dark velvet with red and violet blooms for a timed "Sound familiar?" carousel of the buyer's pains, turns back to light with a "Let's fix this." moment, then answers each pain with a real product capture on 3D phones and tilting panels, under a floating glass nav, ending on one demo action. Red on ink, velvet and paper; Poppins; multilingual (uz/ru/en) and truth-first copy. Fits B2B landing pages, product-line launches, sales-deck screens and pages sold to a decision-maker (directors, owners). Also any page that must match the Akademiya AI (akademiya.ai) school site, or when such copy risks overclaiming or a page drifts into a generic SaaS look. Part of the sigma-designs family.
---

# Sky & Velvet

**The look in one line:** clouds part on a clear sky, the page drops into dark
velvet where the buyer recognises their own week, the lights come back on
with "Let's fix this.", and every pain is answered by the real product on a
real device.

| | |
|---|---|
| **Mood** | Empathetic, confident, honest. Sells by recognition, not by hype |
| **Surface** | Light → dark → light: sky photo over paper `#fbfcff`, velvet `#140d17` with red/violet blooms, a gradient turn back to paper |
| **Type** | Poppins 300–800 (Montserrat for Cyrillic); 800-weight tight-tracked headlines, 300-weight leads; system/Inter glass nav |
| **Signature** | Three-layer sky hero · timed pains carousel on velvet with path-traced plates · the "Let's fix this." turn · 3D phones and mouse-tilting screenshots · old-site glass nav that switches light/dark per section · one red action |
| **Use it for** | B2B landing pages, product-line launches, sales pages for a single decision-maker, pitch-deck screens that must match the site |
| **Not for** | Logged-in app UI (→ Glass Console), studio/agency sites (→ Sketchbook), full-dark WebGL showpieces (→ Living Glass), stat-heavy "trusted by" SaaS pages |

## Core principles

1. **Pain first, product second.** The buyer recognises their own week
   before seeing a feature: a short, concrete hook per pain ("Your teachers
   are still checking notebooks at 10 pm."), then each pain meets one Built
   answer with a real screen.
2. **Talk to the buyer.** The reader is the decision-maker (in the reference
   build, the school's director or owner). Speak about what they own. End-user
   features serve that story; they never lead it.
3. **Truth over polish.** Only Built capabilities. No invented stats, quotes,
   logos or outcomes; no "[DATA]" slots waiting for numbers. Not-built items
   never appear, not even as "coming soon". See `references/copy-and-truth.md`.
4. **One arc, light → dark → light.** A clear sky opens (the name and what it
   is), the page drops into dark velvet for "a normal week", the turn brightens
   to paper where the product answers, then the offer and the form.
5. **The real product, on real devices.** Real captures from in-house fixtures
   on 3D phones and tilted panels. Never browser frames, CSS-drawn mock
   screens, fake charts or stock photos.
6. **Alive, then calm.** One motion per moment (clouds part, blocks rise,
   devices lean to the mouse, the pains carousel plays on a timer). The server
   HTML hides nothing; reduced motion gets a still, complete page.
7. **Local language first.** Every string in every market language (reference
   build: uz primary, then ru, en). Poppins for Latin, Montserrat for Cyrillic.

## The arc (reference Home page)

| # | Section | Surface | Job |
|---|---|---|---|
| 1 | Sky hero: wordmark + product line + one red line | sky over paper | Name and what it is, in one second |
| 2 | "Sound familiar?" — 7 hooks, timer carousel, each card a path-traced plate | velvet + blooms | The buyer recognises the week |
| 3 | Turn: "Let's fix this." + the product introduction | velvet → paper | Lights on |
| 4 | Cures: pain recalled → Built answer → real capture | paper + sky wash | Proof by product |
| 5 | People: every other role that wins | paper | Who else wins |
| 6 | Offer band: the low-risk pilot, then the price | velvet | The low-risk offer |
| 7 | Demo form | paper | The one action |

Inner pages: velvet page header → paper rows (copy + capture) → steps → FAQ → offer band.

## Quick reference

- Tokens: velvet `#140d17`, velvet-2 `#1d1322`, red `#ec031d`, red-ink `#d0021a`, violet `#6a3df0`, ink `#151922`, paper `#fbfcff`, mist `#b3adbd`; ease `cubic-bezier(.16,1,.3,1)`. Drop-in: `assets/tokens.css`.
- Red text on light is always red-ink `#d0021a`; red on velvet is `#ff5a6e`; `#ec031d` is for fills and large text only.
- Dark surfaces carry `data-nav-theme="dark"`; the nav switches to dark glass over them.
- Reveal: `data-reveal="rise"` (block) or `"stagger"` (children); armed only below the fold after hydration; never nested.
- Captures: `PanelShot` / `PhoneShot`; phones render as a lazy three.js model, falling back to the CSS phone.
- One action, the demo ("Book a demo") — repeated in the nav, the offer band and the form, never joined by a competing marketing CTA ("Learn more", "See the product", "Start free"). Allowed secondary links: Sign in (nav), contact channels, and navigation.

## A new product line or a new page

Carry over unchanged: tokens, type, the glass nav, the light → dark → light
arc, the motion system, the product-visual rules and the truth discipline.
Change only the buyer, the pains (written as that buyer's scenes), the Built
list and the offer. The owner decisions in `references/copy-and-truth.md`
(price, pilot) belong to the school product; a new line ships no price, pilot
or capability claim until the owner gives its own Built list and offer.

## What's in this skill

```
sigma-designs-sky-velvet/
├── SKILL.md                   ← you are here: the style, the arc, quick reference, mistakes
├── assets/
│   └── tokens.css             ← colour tokens, blooms, buttons, nav glass (light + dark)
└── references/
    ├── tokens-and-type.md     ← colours, fonts, type scale, spacing, radii, shadows, glass, buttons, focus, contrast
    ├── page-anatomy.md        ← every section and page, the nav and the footer
    ├── motion-system.md       ← Lenis, reveals, sky, carousel, red button, nav motion, gotchas
    ├── product-visuals.md     ← panels, phones, tilt, the three.js phone, overlays, pain plates
    ├── copy-and-truth.md      ← voice, signature lines, owner decisions, never-claim lists, languages
    └── verification.md        ← the gate, browser matrix, pixel parity, review loop
```

| File | Read when |
|---|---|
| `assets/tokens.css` | Starting a build: paste it, then compose sections from `references/page-anatomy.md` |
| `references/tokens-and-type.md` | Colours, fonts, type scale, glass, buttons, spacing |
| `references/page-anatomy.md` | Building or reordering a section or page; nav and footer structure |
| `references/motion-system.md` | Any animation: Lenis, reveals, sky, carousel, red button, nav pill, contracts and gotchas |
| `references/product-visuals.md` | Showing the product: panels, phones, tilt, 3D phone, overlays |
| `references/copy-and-truth.md` | Writing or reviewing any line of copy, prices, claims, names, translations |
| `references/verification.md` | Before calling a page done: gate, browser matrix, pixel parity, review loop |

### Image assets

The sky and product images are not in this repo; ship the real ones from the
reference build's Frontend repo: `public/landing/img/hero-sky-base-1.webp`,
`hero-clouds-left-1.webp`, `hero-clouds-right-1.webp` (the hero sky, three
layers of one photo), `sky-deco-1…4.webp` (sky washes), the logo
`src/pages/landing/LandingLogo.tsx` (inline SVG), and product captures from
`public/landing/product/derived/`. A CSS stand-in for the sky is fine in a
throwaway prototype only, and never for the product screens.

## Common mistakes

| Mistake | Fix |
|---|---|
| Warm cream + serif + one indigo accent ("premium SaaS") | Red/ink/velvet/paper tokens, Poppins/Montserrat |
| Opening with a feature list before the name and the pains | Name + one owner-approved product line, then the pains |
| Pains as a grid of icon cards | One hook per beat, carousel on a timer, on velvet, each card with its 3D plate (`references/product-visuals.md` §6) |
| Stat counters, "[PILOT DATA]" placeholders, animated bar charts | No numbers without proof; show the real screen |
| Screenshots in browser chrome or drawn with CSS | Real capture in a tilted panel or a 3D phone |
| Scroll-jacked carousel or pinned scroll beats | Timer carousel; the page scroll never drives it |
| Hiding content until JS runs | Only below-the-fold blocks are armed, after hydration |
| Telegram, SMS, payments, self sign-up as features (reference build) | Not built; Telegram only as a contact channel |
| English-only or machine-translated copy shipped | Every language in the content file; native read before merge |

## Reference build (source of truth)

Distilled from the **Akademiya AI** school website (akademiya.ai; B2B school
platform sold to school directors). The implementation is the Akademiya
Frontend repo's `src/marketing/` (built on branch `feat/marketing-site`,
PR #221; not yet deployed, akademiya.ai still serves the old site) —
content/, components/, pages/, styles/, phone3d/, useSiteMotion.ts,
useTilt.ts — with truth guards in `src/pages/landing/truthPatterns.ts` and
the design contract in `DESIGN.md`. When this skill and the code disagree,
the code wins; update the skill.
