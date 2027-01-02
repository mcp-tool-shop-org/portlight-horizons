# portlight-horizons: how it works

Mapped at 2027-01-02 from commit 90ca975 by Atlas 1.28.0.

## What this is

9 parts, mostly GDScript (17 files), Astro (2), CSS (2), JavaScript (2), TypeScript (2) and shell (1). Work enters through 5 doors; the busiest is CI, which reaches 3 parts. It deploys a site to GitHub Pages. People run the game.

## What changed since 2027-01-02 (93d4336)

- CI now also runs scenes/main_sea.tscn.
- 2 files changed content, across 1 part.

## What comes in

1. **CI.** On a pull request; on a push to main except when only **/*.md or docs/** change; or by hand. Runs scenes/main_sea.tscn, scripts/verify.sh, site/astro.config.mjs and 2 more.
2. **Deploy site to GitHub Pages.** On a push to main touching 2 paths; or by hand. Runs site/astro.config.mjs and site/src/.
3. **CodeQL.** On a pull request to main; on a push to main; on a schedule (`23 14 * * 1`), Monday at 14:23 UTC; or by hand. Runs no file this map can see.
4. **OpenSSF Scorecard.** On a `branch_protection_rule` event; on a schedule (`23 21 * * 3`), Wednesday at 21:23 UTC; or by hand. Runs no file this map can see.
5. **the game** (what Godot runs). Starts scenes/main_sea.tscn.

## What happens through CI

1. The workflow runs scenes/main_sea.tscn in scenes, scripts/verify.sh in scripts, and site/astro.config.mjs and site/src/ in the site.
   1. Inside scripts/main_sea.gd, `_ready` does, in order:
      1. `new`
      2. `new`
      3. `new`
      4. `new`
      5. `new`
      6. `new`
      7. `new`
      8. `new`
      9. `new`
      10. `new`
      11. `new`
      12. `new`, and 3 more
   2. **`run_all`** runs, in order: `new`, `new` and `save_manager.gd` (10 steps).
2. It writes to scripts/.

## Who reads the results

- **scripts/** is read by scenes/main_sea.tscn.

## The other doors

**Deploy site to GitHub Pages** runs site/astro.config.mjs and site/src/, and deploys the site.

**CodeQL** runs no file this map can see and scans code with CodeQL.

**OpenSSF Scorecard** runs no file this map can see and uploads a SARIF report to code scanning.

**the game** (what Godot runs) starts scenes/main_sea.tscn, reaches scripts, and writes to scripts/.

## What breaks what

- **scripts** is imported by 1 part (scenes) and sits on the path of 2 doors.
- **scenes** is imported by no other part and sits on the path of 2 doors.
- **the site** is imported by no other part and sits on the path of 2 doors.

## What tends to change together

No two source files changed together often enough to name.

Window: 180 days; a pair counts from 3 shared commits, since the window holds fewer than 30 qualifying commits.

## What no test touches

- **scripts** is imported by no test.

site/tests/focusable-scroll.test.mjs runs in no workflow.

## Written but never read

Every written place has a reader.

## Helpers that look duplicated

No two parts export a helper that looks alike.

## Generated, never hand-edited

- **scripts/** is written by scripts/main_sea.gd, except scripts/ai_fleet.gd, scripts/captain_select.gd, scripts/discovery_layer.gd, scripts/economy_manager.gd, scripts/naval_duel.gd, scripts/port_marker.gd, scripts/port_town.gd, scripts/save_manager.gd, scripts/sea_atmosphere.gd, scripts/sea_hud.gd, scripts/ship_controller.gd, scripts/storm_system.gd, scripts/verify_suite.gd and scripts/world_map_data.gd, which it reads and people write.

## Hand-authored

People write .github/, assets/, docs/, the repository root, shaders/ and site/. The data in data/ is written by no code this map names; 6 writes with paths built at run time may land here.

## Where to start

.github/workflows/ci.yml → scenes/main_sea.tscn → scripts/main_sea.gd → scripts/ → scripts/ai_fleet.gd

Read those in order to follow one pull request end to end.

## What this map cannot see

- 6 writes and 12 reads use paths built at run time and are not named here.
- 1 write and 1 read go to the player's data directory (user://), not to this repository.
- Statistics confidence is low: fewer than 30 qualifying commits in the window, and fewer than 25 source files reach 10 revisions.

Regenerate with `npx --yes @dogfood-lab/atlas map`.
