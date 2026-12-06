# Rui Campos — Archipelago Pilot

## Stat Block (ground truth: `data/world_content.json` → `mates[]`)

| Field | Value |
|---|---|
| id | `comp_rui_campos` |
| Name | Rui Campos |
| Role | Archipelago Pilot |
| Regions (tavern appearance) | East Indies, South Seas |
| Hire cost (one-time signing bonus) | 230 silver |
| Daily wage | 5 silver |
| speed_bonus | 0.06 |
| sell_bonus | 0.0 |
| lookout_bonus | 0.12 |
| storm_resist | 0.08 |
| combat_bonus | 0.0 |
| morale_bonus | 0.0 |
| stealth_bonus | 0.28 |
| portrait_id | `comp_rui_campos` |

Exact JSON bio: *"Weather-beaten strait pilot in heavy night cloak. Cuts corsair detection radius by 28% and threads shoals effortlessly."*

**Mechanical translation:** `stealth_bonus 0.28` is *subtracted* from the captain's `pirate_stealth` in `get_pirate_spot_mult()` (`scripts/economy_manager.gd`), shrinking the 620 px corsair spot radius of `ai_fleet.step_fleet()`: a neutral captain drops to 0.72 (~446 px); Vasco Duarte's 0.68 would fall to 0.40 but the function clamps at the **0.45 floor** (~279 px) — the quietest the engine allows. The supporting kit: `lookout_bonus 0.12` (see trouble sooner), `storm_resist 0.08`, `speed_bonus 0.06` — the full toolbox of a man whose trade is arriving unannounced. East Indies and South Seas taverns only; 230 silver to sign, 5 silver/day.

## Tavern Recruitment Vignette `[invented]`

Spice Narrows barely admits to being a port: a hidden anchorage folded into the archipelago, terraced stone landings descending to a lantern-lit cove, red-and-gold light smeared across still jade water after the evening shower ([../regions.md](../regions.md), East Indies; port registry).
The tavern is a teak veranda on stilts.
Nobody on it looks at the harbour mouth — except one man under the eave, in a heavy oiled night cloak despite the warmth, iron lantern unlit at his feet, watching the channel the way other men watch a card game they have money on.

"Junk, lateen-rigged, nine men, overloaded aft," Rui Campos says as a shadow crosses the cove.
"She'll touch the bar and lie about it tomorrow." She touches the bar.
He doesn't smile; it wasn't a performance, just the channel talking and him translating.

Buy him tea — he doesn't drink before a night passage, and for Campos every passage is potentially a night passage — and he'll offer the only credentials that matter out here: the straits he knows by sound.
The hiss a current makes over coral at half-tide.
Which lantern colors the Syndicate's watchers burn, and which coves hold black water deep enough to hide a hull from them.
He has piloted pearl shells out of Typhoon Anchorage between gales and threaded the Dragon's Gate approaches with his lantern shuttered, and the one thing he will not discuss is who he did it for.
"The strait doesn't ask," he says, "so I stopped answering."

Two hundred thirty, five a day.
"What you're buying, captain: the pirates see you a third later, the shoals never see you at all, and when the weather turns" — he taps the cloak — "I've already turned first.
Decide before the tide does."

## Shipboard Banter `[invented]`

1. (Shoals) "Half a cable to port... now. Hear the water change? Coral under the keel sings higher than sand. Learn the song or buy the man who knows it."
2. (Night running) "Shutter the stern lantern, voices below a whisper. The strait is kind to the quiet and keeps the loud as ballast."
3. (On corsairs) "Red pennant off the point — relax. She watches six hundred paces of sea and we are needle-thin on a dark swell. Hold this line and we're nothing but weather to her."
4. (Currents) "Don't fight that current, helm — borrow it. It runs two knots our way for the next league, and it doesn't charge wages."
5. (To Dr. Brandt) "Doctor, keep them calm tonight. Fear breathes loud, and tonight I need this ship as quiet as your sickbay after lights-out."
6. (Storm) "The anchorage behind that reef holds in any blow, but the mouth lies — go in on the third swell, never the first. Trust me or trust the rocks."
7. (To the captain) "The chart says channel; the chart was drawn in dry season by a man in a hurry. We go the long way and stay a ship."
8. (Rare confession) "Why the cloak in this heat? Because the night I earned it, everyone dressed for the weather drowned. I dress for the sea's opinion, not the sky's."

## Portrait Continuity (saltroad-v4)

- Game `portrait_id: comp_rui_campos` matches the approved brief id `comp_rui_campos` in `docs/canon/art_briefs.jsonl` (batch `b2_portraits`).
- **Brief descriptors (approved):** weathered Iberian archipelago pilot in his forties at chest height; hooded dark oiled storm cloak and knit wool cap; warm lantern glow from below; quiet alert expression; plain cool grey studio ground; misty harbour light.
- **characters.md visual identity:** weather-beaten strait pilot in heavy oiled night cloak with iron lantern ([../characters.md](../characters.md) §3).
- BIBLE rules apply ([../BIBLE.md](../BIBLE.md)): `saltroad style, <visual prose>, visible brushstrokes, painterly worked surface`; prompts carry zero canon IDs, stats, or markdown; weathered early-modern maritime attire; no anime, glossy 3D, or cartoon-pirate clichés.
