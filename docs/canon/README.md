# Portlight Horizons — Master Canon Index & Contract

- **Status:** Active. This file is the front door to every canon document under `docs/canon/` and the contract that governs how prose, data, and code relate.
- **Scope:** Source-of-truth precedence (§1), tag legend & house rules (§2), the complete canon directory (§3), and the factual data-to-runtime divergence ledger (§4).
- **See also:** [Master Design & Visual Canon Bible](./BIBLE.md) · [`data/world_content.json`](../../data/world_content.json) · [`data/canon_flavor.json`](../../data/canon_flavor.json)

---

## 1. Source-of-Truth Precedence

1. **[`data/world_content.json`](../../data/world_content.json) and `scripts/*.gd` are ground truth.** Whenever canon prose disagrees with authored data or executing code, the data and code win and the prose is wrong — file a correction against the document, never against the game.
2. **Canon adds no invented mechanics.** Documents may restate, derive, and worked-example the simulation, but a rule that exists only in prose is not a rule. Anything beyond data and code must carry a tag from §2.
3. **Authored-data vs live-code divergences are recorded, not resolved.** Where a data field exists but the runtime ignores or re-derives it, the ledger in §4 is the factual record; canon documents describe **code truth** and footnote the authored value.

## 2. Tag Legend & House Rules

| Tag | Meaning |
|---|---|
| `[invented]` | Imaginative lore grounded in no data or script — names, legends, tavern talk. May never contradict grounded facts. |
| `[proposal]` | A suggested future change or design reading. Not canon until implemented in data/code. |
| `[flavour, no mechanic]` | Narrative texture that references no simulation stat and must not be read as one. |

- **Currency is `silver`, only.** Every price, fee, wage, reward, and prize in canon and data is denominated in silver ([`data/canon_flavor.json`](../../data/canon_flavor.json) → `"currency": "silver"`); "gold" may appear only figuratively, never as a unit of account.
- **The character/portrait hold is lifted.** Per [BIBLE.md](./BIBLE.md) §1 (pillar 3) and §2, every playable captain, companion mate, harbour archetype, and named corsair renders as an expressive painterly portrait in the unified **`saltroad-v4`** house style (a `Qwen-Image-2512` LoRA).
- **Prompt hygiene.** No raw markdown headings, canon IDs, game stats, or metrics inside any generation prompt — prompts are 100% concrete visual prose ([BIBLE.md](./BIBLE.md) §2).

## 3. Canon Directory

| Document | Covers |
|---|---|
| [BIBLE.md](./BIBLE.md) | Master Design & Visual Canon Bible — the four pillars and the non-negotiable `saltroad-v4` visual art contract. |
| [regions.md](./regions.md) | Architecture, climate, light, and trade identity of the **5** seas. |
| [characters.md](./characters.md) | One-line character canon — 6 playable captains, 6 port archetypes, 6 mates, 4 corsairs. |
| [ports/README.md](./ports/README.md) | **20** port dossiers across the five regions — fees, markets, doors, connected lanes, lore. |
| [lanes/README.md](./lanes/README.md) | Sea Lanes Atlas — **43** charted routes in 6 regional atlases, the **5** wind belts, the **4** named ocean currents, and the sailing physics primer. |
| [discoveries/README.md](./discoveries/README.md) | **15** uncharted World Discoveries with fame and silver rewards. |
| [captains/README.md](./captains/README.md) | **6** playable captain dossiers plus selection-screen and modifier mechanics. |
| [mates/README.md](./mates/README.md) | **6** recruitable specialist officers plus tavern recruitment rules. |
| [npcs/README.md](./npcs/README.md) | **6** harbour archetypes behind the port doors — desks, voices, regional variations. |
| [corsairs/README.md](./corsairs/README.md) | **4** named corsair captains (plus 3 unnamed consorts), pursuit AI, and duel scaling. |
| [ships/README.md](./ships/README.md) | **4** purchasable hulls — rig polars, refit math, progression economics. |
| [economy/README.md](./economy/README.md) | The trade economy — price engine, fair unit curve, flood, cargo lots, daily ticks, wages, fame. |
| [economy/goods.md](./economy/goods.md) | Goods Almanac — all **18** trade goods across all 20 ports. |
| [economy/contracts.md](./economy/contracts.md) | Guild contract canon — all **24** authored templates plus the live generation rules. |
| [art_briefs.jsonl](./art_briefs.jsonl) | **58** approved v1 generation briefs — 20 ports, 6 captains, 6 NPCs, 6 mates, 4 corsairs, 12 buildings, 4 interiors. |
| [art_briefs_v2_expansion.jsonl](./art_briefs_v2_expansion.jsonl) | **24** approved v2 briefs — 15 discoveries, 4 corsair flagships, 5 regional weather/event plates. |
| [`data/canon_flavor.json`](../../data/canon_flavor.json) | **Runtime** flavor canon read by `scripts/canon_flavor.gd` — 3 arrival lines per port, 12 rumors per region, and parley/taunt/defeat lines per corsair. |

## 4. Data-to-Runtime Divergence Ledger (Factual Record Only)

> This ledger **documents** divergences between authored data and executing code; it does **not** license changing `data/world_content.json` or any script. Canon prose follows code truth and footnotes the authored values.

| # | Authored side | Live runtime behaviour | Documented in |
|---|---|---|---|
| 1 | `contracts[].reward_per_unit` and `contracts[].deadline_days` exist on all 24 templates in `data/world_content.json`. | `economy_manager.gd` (`_generate_port_contracts()`) reads neither: live reward = `round(qty × base_price × (1.28 + 0.35 × dist_mult)) + bonus_reward` and live deadline = `max(16, round(distance/360) + 14)` days — both derive from the good's `base_price` and the actual sailing distance (`bonus_reward` *is* read). | [economy/contracts.md](./economy/contracts.md) |
| 2 | `ships[].maneuver` exists in data (0.9 / 0.8 / 0.5 / 0.3). | `ship_controller.gd` and `naval_duel.gd` derive turn rate from `speed` instead (at sea: `clamp(1.55 + (speed − 3) × 0.36, 1.55, 4.1)` rad/s); the `maneuver` field is not read by the current helm code. | [ships/README.md](./ships/README.md) §3 |
| 3 | `ports[].port_fee` exists in data (3–10 silver) as posted harbour dues. | No script charges the fee on docking — it stands as posted dues only. | [economy/README.md](./economy/README.md) §9 |
| 4 | `disc_lost_caravel` carries `region: "Central Ocean"` in `data/world_content.json`. | A sixth region label used by no port or route — the Wreck of the Santa Luciana lies in the open water between the five sailable seas, and the discovery canon follows the data label verbatim. | [discoveries/README.md](./discoveries/README.md) |
| 5 | Approved brief ids: `npc_market_factor`, `npc_guild_clerk`, `npc_tavern_keeper`, `npc_quartermaster` in `art_briefs.jsonl`; captain briefs use `cap_*` ids. | Game asset paths use `assets/art/portraits/npc_market.png`, `npc_guild.png`, `npc_tavern.png` (loaded by `harbour_desk.gd`) and `npc_porter.png`, while captain portraits use `char_*` ids (`captains[].portrait_id` and `assets/art/portraits/char_*.png`). Only `npc_shipwright` and `npc_harbour_master` match exactly. | [npcs/README.md](./npcs/README.md) · [captains/README.md](./captains/README.md) |
