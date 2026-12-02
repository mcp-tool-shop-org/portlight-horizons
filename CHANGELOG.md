# Changelog

All notable changes to **Portlight Horizons** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

## [0.1.0.0.0] - 2026-12-02

### Added
- **6 Playable Age-of-Sail Captains (`CaptainSelect`):** Lorenzo Conti (*The Guild Merchant*, Porto Novo), Mateo Vale (*The Chart Navigator*, Silva Bay), Henrik Lind (*The Northern Privateer*, Stormwall), Tariq Al-Mansur (*The Spice Factor*, Al-Manar), Vasco Duarte (*The Coast Runner*, Palm Cove), and Ernst Vermeer (*The Royal Cartographer*, Jade Port), each with distinct starting ships, home harbours, treasuries, and gameplay modifiers.
- **Vast `24,576 × 18,432` Navigable World Sea:** 5 ocean regions (Mediterranean, North Atlantic, West Africa, East Indies, South Seas), 20 coastal ports verified 100% reachable by flood-fill, realistic polar sail physics, Hadley/Monsoon wind belts, 4 ocean current highways, 5 dynamic cyclonic storms, 12 AI merchant vessels, 7 hunting corsairs, and parchment Fog of War with Full Atlas (`[M]`).
- **18-Good Fair Trade Economy & Exploration:** Monotonic unit-by-unit port pricing (`quote_buy` / `quote_sell`) with zero buy/sell arbitrage, FIFO cargo lots, timed Merchant Guild delivery contracts, **15 Uncharted World Discoveries** via `[Q]` Spyglass, 4 ship classes with Cargo/Cabins/Guns refits, and Trade / Discovery / Naval Fame tracks.
- **Walkable Painted 2.5D Harbours & 58 Bespoke Salt Road Paintings:** 20 unique painted harbour panoramas (`assets/art/ports/`) with calibrated per-port perspective stone-quay walk paths and moonlit night lighting, 22 character portraits (`assets/art/portraits/`), 4 illustrated interior headers (`assets/art/interiors/`), 12 regional quay building modules (`assets/art/modules/`), and 6 recruitable shipboard specialist Mates in port taverns.
- **Tactical 2.5D Wind-Aware Naval Duels:** Real-time broadside cannon volleys (`[Space]` / click), wind-relative turning and speed, grapple & boarding (`[B]`), and prize silver/cargo capture against named rival corsairs (`Scarlet Ana`, `Sergeant Kruze`, `Typhoon Mei`, `Old Coral`).
- **Atomic 3-Slot Save System & Audio:** 3 manual save slots + harbour dock autosave (`user://saves/`) with `.bak` rotation and DEFLATE-compressed fog maps, plus 7 maritime UI and voyage sound effects.
- **Verification & Documentation:** Headless verification suite (`--verify-only`), GitHub Actions CI (`ci.yml`), Astro landing page, searchable Starlight handbook, and 8-language README suite.
