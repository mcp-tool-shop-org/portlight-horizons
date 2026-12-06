# Portlight Horizons — Master Design & Visual Canon Bible

- **Status:** Active Canonical Source of Truth (`E:/AI/portlight-horizons`)
- **Inspiration:** *Uncharted Waters: New Horizons* (Koei, SNES 1994) reimagined in the modern **Salt Road** painted early-modern maritime aesthetic.
- **Supersedes:** Legacy split between `portlight-bounty/docs/PORTING-PLAN.md` (text-panel chart) and `style-dataset-lab/projects/salt-road/canon/salt-road-art-contract.md`. Both gameplay and visual art live together here.

---

## 1. The Core Experience (Four Pillars)

1. **The Vast Living Ocean (`24,576 × 18,432` world sea):**
   - You steer your own ship across 5 interconnected seas (*North Atlantic*, *Mediterranean*, *West African Coast*, *East Indies*, *South Seas*) with real Hadley/Monsoon wind belts, 4 visible flowing ocean currents, ship-rig polar aerodynamics (tacking upwind vs flying on a broad reach), separate **Water & Food** survival resources, moving cyclonic storms, and hunting pirate fleets.
2. **Walkable Oblique Port Towns (Salt Road Grammar):**
   - Dropping anchor lets your captain step off the gangplank onto a fixed, viewer-facing oblique harbour street — stone quays, leaning limewashed warehouses with hoist beams, moored ships, walking townsfolk, and real-time directional harbor sunlight.
   - Walk directly into visible doors: **Market**, **Tavern**, **Shipyard**, **Merchant Guild**, and **Harbour Pier**.
3. **Expressive Painted Characters (Character Hold Lifted):**
   - **Legacy character/portrait holds are permanently lifted.** Every playable captain, companion mate, tavern keeper, market factor, shipwright, and named corsair rival has an expressive weathered painterly portrait in the unified **`saltroad-v4`** house style.
4. **Trade, Discovery & Naval Danger:**
   - 18 regional trade goods with fair unit-by-unit pricing, Merchant Guild delivery contracts, **15 uncharted World Discoveries** hidden in the fog of war, ship refits (Cargo / Cabins / Guns), and tactical broadside/boarding encounters.

---

## 2. Visual Art Contract (Non-Negotiable Rules)

Inherited directly from `salt-road-art-contract.md` (Director's `2026-07-30` brief):

- **House Style:** `saltroad-v4` (`Qwen-Image-2512` LoRA trained on 73 approved environment plates + 20 approved figure/portrait plates).
- **Mandatory Generation Formula:**
  `saltroad style, <pure visual scene/subject, lighting, materials>, visible brushstrokes, painterly worked surface`
- **Hard Prompt Hygiene Rule (Learned from `b4` Failure):**
  - **NEVER** pass raw Markdown headings, canon IDs (`C:7196`), sRGB/luma metrics, game stats, or meta-instructions into a `Qwen-Image` prompt. Prompts are 100% concrete visual prose.
- **Material & Palette Discipline (~15 values per material family):**
  - Limewash façades are a patchwork of near-miss ochre tones (`#c9a877`, `#a86b4c`), never flat identical boxes.
  - Wet quay stone (`#5f6b70`) vs dry stone (`#a99e8c`), tarred timber (`#2b2521`), weathered oak (`#8a6f4e`), oxide brick (`#8c4a35`), sailcloth (`#d8cfba`), hemp (`#b09468`).
  - Directional light is the one added axis (raking morning/dusk sun, lantern glow at night — never fake airbrushed shading).
- **Hard Bans (`NOT THAT`):**
  - No anime, no glossy 3D plastic renders, no fantasy magic/glowing runes, no cartoon pirate clichés, no overlaid text/captions/UI frames in generated art.
  - Character full-body plates for rigging stay empty-handed in neutral A-pose; chest/half portraits keep weathered historical early-modern maritime attire.

---

## 3. Master Canon Directory

The complete canon library lives beside this file under `docs/canon/`. [README.md](./README.md) is the master index and contract — source-of-truth precedence, the tag legend, and the data-to-runtime divergence ledger.

- [Master Canon Index & Contract](./README.md)
- [Regional Architecture, Climate & Trade Canon](./regions.md)
- [Characters, Playable Captains, Mates & Rival Corsairs Canon](./characters.md)
- [Port Dossier Canon — the 20 harbours](./ports/README.md)
- [Sea Lanes Atlas — 43 lanes, 5 wind belts, 4 currents](./lanes/README.md)
- [Uncharted Discoveries — 15 world marvels](./discoveries/README.md)
- [Playable Captains — roster canon](./captains/README.md)
- [Recruitable Tavern Mates — officer canon](./mates/README.md)
- [Port NPC Archetypes — the six faces of every harbour](./npcs/README.md)
- [Rival Corsairs — the rogues' gallery](./corsairs/README.md)
- [Vessels of the Salt Road — fleet canon](./ships/README.md)
- [Trade Economy overview](./economy/README.md) · [Goods Almanac — 18 goods](./economy/goods.md) · [Guild Contracts — 24 templates](./economy/contracts.md)
- [Approved art briefs, v1 — 58 entries](./art_briefs.jsonl) · [v2 expansion — 24 entries](./art_briefs_v2_expansion.jsonl)
