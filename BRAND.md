---
schema_version: 1
org: lowmagic
style_id: lowmagic
construction_mode: pure_svg
color_mode: ink_plus_accent
master_viewbox: "0 0 120 120"
surfaces:
  light: ["#FFFFFF", "#F6F3EC", "#FCFBF7"]
  dark: ["#131211", "#1B1A18", "#0D1117"]
ink:
  light: "#1A1918"
  dark: "#E8E4DA"
requires_light_dark_variants: true
contact_sheet_check_sizes_px: [30, 16]
favicon_viewbox: "0 0 120 120"
favicon_ico_sizes_px: [16, 32]
og_card_size_px: [1200, 630]
og_card_surface: "#1B1A18"
readme_mark_width_px: 120
---

# Brand Specification: `lowmagic`

Authoritative visual identity specification for `github.com/lowmagic` and `lowmag.cc`.

> **Separation of Concerns:** This file is **Brand Spec (Data)**—aesthetic grammar, palette, SVG constraints, asset targets, and review criteria. The generation, rendering, and verification **Engine** lives in `goetics/ars/skills/assets/SKILL.md`, which consumes this file alongside per-repo caller inputs (`slug`, `display_name`, `description`, and `mechanism`) without org-specific branching.

## 1. Identity & Tone

**Core Principle:** Draw the mechanism in ink. Give the accent a job.

Describe the tool in one short sentence with a concrete verb. Draw the smallest arrangement of geometric shapes that makes that verb visible. Assign the single accent color strictly to the active element—what changes, moves, responds, passes, or gets selected—never to decorative trim.

- **Org mark boundary:** The `lowmagic` organization lockup owns the melted candle with amber flame (`#C98A12` light / `#F2B33D` dark) above the lowercase `lowmagic` wordmark. Project marks use mechanical or diagrammatic metaphors—no candles, flames, occult motifs, or embedded wordmarks.
- **Namespace boundary:** Keep abstract silhouettes and compact mechanical diagrams in `lowmagic`. Figurative woodcut beasts, daemons, parasites, and carved contour hatching belong to `goetics`.

## 2. Palette & Ink Rules

Every standalone mark uses **strictly two colors per file**: one base ink plus one functional project accent hue pair.

| Role | Hex | Primary Surfaces | Notes |
| :--- | :--- | :--- | :--- |
| **Light-theme ink** (`*-mark-light.svg`) | `#1A1918` | `#FFFFFF`, `#F6F3EC`, `#FCFBF7` | Warm near-black ink. |
| **Dark-theme ink** (`*-mark-dark.svg`) | `#E8E4DA` | `#131211`, `#1B1A18`, `#0D1117` | Aged bone / rag ink. |
| **Project accent** (1 hue pair) | *Per-project* | Tuned per light/dark surface | Dark-mode stays luminous without vibrating; light-mode holds crisp contrast on white and warm paper. |

- **Functional accent rule:** The accent must answer *"The colored part is ___"* with an active mechanism (never trim or decoration). The active element must still read in grayscale via shape, position, scale, or negative space.
- **Rare opacity tints:** Opacity tints of the two base colors are allowed only when tied to a specific mechanism (e.g., `hypertrace` `0.45` unverified edges; `ideamachine` `0.08`/`0.2` spark core).
- **Open accent hue zones** (well separated from all 13 registered marks in Section 5): **burnt rust/terracotta**, **slate-cyan / steel-teal**, **olive / chartreuse**, and **deep slate-indigo**.

## 3. SVG & Technical Constraints

- **Canonical grid:** `viewBox="0 0 120 120" width="120" height="120"`. Minor optical shifts (`-4 0 128 128` on `compa`, `0 6 120 120` on `chimera-tts`) are allowed when an asymmetric silhouette needs optical centering.
- **Two construction archetypes** (matched optical weight at `30 × 30` px):
  1. **Silhouette + Cutout:** One bold solid mass or interlocking pair (`compa`, `corral`, `chimera-tts`, `pen16`, `pigsty`) punctured by clean negative-space cutouts (`fill-rule="evenodd"` or `<mask maskUnits="userSpaceOnUse">`). An organic initial (`C` in `compa` and `corral`) is fine if it emerges naturally; never force lettering.
  2. **Compact Diagram:** Circles, arcs, straight segments, bars, and terminal nodes (`prometheus-tsdb-reader`, `ideamachine`, `hearsay`, `hypertrace`, `backtalk`, `beanmachine`, `smells`). Use `2.5–4` unit strokes (`stroke-linecap="round" stroke-linejoin="round"`) for multi-branch/radial diagrams, or `5–7.5` unit strokes for single-object line glyphs.
- **Production mode (`pure_svg`):** Author clean geometric vector primitives directly on the `120 × 120` grid—do not raster-trace. Draft 3 structurally distinct monochrome concepts for the contact sheet first, wait for selection, then assign the functional accent hue pair.
- **Forbidden ornament:** Tile frames on standalone marks, decorative rings/borders, gradients, drop shadows, faux texture, or generic AI sparkles.
- **Universal SVG hygiene:**
  - Pure self-contained vector: zero `<image>` bitmaps, `<script>`, external `@font-face`, live `<text>` nodes, CSS drop shadows, or `<filter>` blurs.
  - Transparent ground & real cutouts: never paint a solid background rectangle inside standalone marks; punch interior holes with compound `<path fill-rule="evenodd">` or `<mask maskUnits="userSpaceOnUse">`.
  - Accessibility: include `role="img" aria-label="<Name>"` and explicit `width`/`height` on standalone marks.

## 4. Asset Targets

Standard `assets/` bundle produced for a `lowmagic` repository:

| Artifact | Path | Spec |
| :--- | :--- | :--- |
| **Master mark (dark)** | `assets/<slug>-mark-dark.svg` | `120 × 120`, `#E8E4DA` ink + dark-theme accent on transparent ground, `role="img" aria-label="<Name>"`. |
| **Master mark (light)** | `assets/<slug>-mark-light.svg` | `120 × 120`, `#1A1918` ink + light-theme accent on transparent ground; identical geometry and `viewBox`. |
| **Adaptive favicon** | `assets/favicon.svg` + `assets/favicon.ico` | `120 × 120` mark using `@media (prefers-color-scheme: dark)` to switch `#1A1918`/`#E8E4DA` ink and light/dark accent; thicken diagram strokes if any drop below `1 px` at `16 × 16`. `favicon.ico` bundles `16×16` and `32×32` renders on `#1B1A18` ground. |
| **Social / OpenGraph card** | `assets/og-card.svg` + `assets/og-card.png` | `1200 × 630` (`viewBox="0 0 1200 630"`). Dark ground `#1B1A18`, dark-theme mark (`~300 × 300`) on the left, repo slug + 1-line description converted to outlined `<path>` geometry (`#E8E4DA` at `100%` / `75%` opacity; zero live `<text>` nodes) on the right, optional `1 px` `#E8E4DA` (`25%` opacity) hairline rule. Export crisp `1200 × 630` PNG for GitHub social preview. |
| **README header wiring** | Snippet in `README.md` | Adaptive `<picture>` switching on `prefers-color-scheme: dark`, width `120 px` centered. Use `alt="<Name>"` when standalone, or `alt=""` when adjacent to a visible heading naming the repo. |
| **Optional Tier 2 (on request)** | `assets/<slug>-icon.svg`, `assets/<slug>-lockup-{light,dark}.svg` | App tile: `#1A1918` rounded square (`rx="27"` on `120 × 120`), dark-theme mark scaled to ~76–80% inside (+ PNGs `180`, `192`, `512`). Stacked README lockup: `viewBox="0 0 300 216"`, mark centered above outlined `<path>` lowercase wordmark (zero `<text>` nodes). |

**Canonical README `<picture>` wiring snippet:**

```html
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/<slug>-mark-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="assets/<slug>-mark-light.svg">
    <img alt="<Name>" src="assets/<slug>-mark-light.svg" width="120">
  </picture>
</p>
```

## 5. Reference Registry

Existing verified marks establishing visual weight and palette separation:

| Project | Surface | Archetype | Light Accent | Dark Accent | Ink Structure & Accent Job |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `lowmagic` (org) | `lowmag.cc` | Silhouette + lockup | `#C98A12` | `#F2B33D` | Melted candle + wordmark; accent lights flame and floating spark. |
| `compa` | `lowmag.cc` | Interlocking masses | `#119A79` | `#3FC4A0` | Two speech bubbles whose negative-space gap forms a `C`; accent is the responding bubble. |
| `prometheus-tsdb-reader` | `lowmag.cc` | Blocks + trace | `#1D6FD8` | `#5CA8FF` | Jagged time-series trace cutting across two TSDB blocks; accent pins the final sample dot. |
| `ideamachine` | `lowmag.cc` | Radial spokes | `#E09A00` | `#FFD15C` | Uneven dot-tipped spokes radiating from center; accent lights the core. |
| `hearsay` | `lowmag.cc` | Concentric arcs | `#FF5A1F` | `#FF5A1F` | Broken concentric acoustic rings; accent isolates center dot and innermost broken ring. |
| `corral` | `lowmag.cc` | Mass + cutouts | `#B7801C` | `#E0A83A` | Horseshoe `C` punched with 5 round slots; accent fills the one active slot near the opening. |
| `hypertrace` | `lowmag.cc` | Branching tree | `#2E8A3E` | `#8FD694` | Muted search branches (`0.45` opacity); accent traces the verified path to a square node. |
| `backtalk` | `lowmag.cc` | Mesh + horn | `#6B52F0` | `#8F7BFF` | Triangulated node-mesh head with ringed eye; accent fills the pupil and speaking horn/jaw. |
| `chimera-tts` | `lowmag.cc` | Profile + trace | `#D63F9E` | `#FF73CF` | Solid head profile with speech/input bars; accent traces the internal vocal-tract airway. |
| `pen16` | Repo only | Mass + trace | `#D33A52` | `#E8475F` | Round lock plate with keyhole + angled lockpick; accent marks the pick's grip dot. |
| `pigsty` | Repo only | Mass + cutouts | `#D4446A` | `#F27999` | Pig snout with ears and slot left nostril; accent fills the right-nostril checkmark badge. |
| `beanmachine` * | Repo only | Pegs + histogram | `#2563EB` | `#3B82F6` | Galton pegs over 5 distribution bars; accent highlights the single falling bean. |
| `smells` * | Repo only | Line glyph + fill | `#C026D3` | `#D946EF` | Benzene-ring atomizer flacon; accent fills the perfume pool and 3-dot mist triangle. |

*\*Known legacy drift to avoid repeating: `beanmachine` and `smells` used `128 × 128` + `#1A1A1A`/`#E5E2D9` without `role`/`aria-label`; `pen16` painted its keyhole in `#FFFFFF`/`#1A1918` instead of a transparent mask cutout.*

## 6. Review Rubric

All items must pass before committing generated assets:

- [ ] **Accent sentence:** Finish *"The colored part is ___."* If the answer is *"trim"* or *"decoration"*, reassign it.
- [ ] **Palette separation:** New accent hue separates cleanly from all 13 registered marks in Section 5.
- [ ] **Grayscale survival:** Render in monochrome (`#1A1918` only). Does the active feature still read via shape, position, scale, or negative space?
- [ ] **`30 × 30` px parity:** Render beside `compa`, `hypertrace`, and `chimera-tts` at `30 × 30` px on `#FCFBF7` (light) and `#1B1A18` + `#0D1117` (dark). Visual weight must match—neither spiderweb nor heavy blot.
- [ ] **`120 × 120` & `16 × 16` check:** Inspect `120 px` for clipped caps, stray vertices, or haloed cutouts; verify `16 px` silhouette survival (emit thickened `favicon.svg` if diagram strokes drop under `1 px`).
- [ ] **OG card audit:** `og-card.svg` uses `#1B1A18` ground, `#E8E4DA` ink + project dark accent, and outlined `<path>` typography (zero live `<text>` nodes).
- [ ] **Name-swap test:** Swap the slug with another `lowmagic` repo. If the drawing fits just as well, sharpen the mechanism.
- [ ] **SVG hygiene:** Pure vector, real `evenodd`/`<mask>` cutouts, `role="img" aria-label`, zero `<image>`/`<script>`/`<text>`/`<filter>`.

## 7. Reusable Brief Template

> Design a `lowmagic` SVG asset bundle (`assets/<slug>-mark-dark.svg`, `assets/<slug>-mark-light.svg`, adaptive `assets/favicon.svg` + `assets/favicon.ico`, and `assets/og-card.svg` + `assets/og-card.png`) for **`[slug]`** following `lowmagic/.github/BRAND.md`.
> The tool **`[concrete verb + object]`**.
> Show **`[physical silhouette or diagram]`** and assign the accent (chosen from an open hue zone in Section 5) to **`[specific active element]`**.
> Match visual weight at `30 × 30` px against **`[two reference marks]`** on `#FCFBF7` and `#1B1A18`/`#0D1117`.
> Present a 3-logo monochrome contact sheet (`A`, `B`, `C` at `120 × 120`, `30 × 30`, and `16 × 16` px) passing the grayscale and name-swap tests first, wait for selection, then emit `120 × 120` SVGs (`#1A1918` / `#E8E4DA` ink, `role="img" aria-label="..."`, transparent mask/`evenodd` cutouts), adaptive favicon, `1200 × 630` OG card, and README `<picture>` snippet with one sentence stating what the accent does.
