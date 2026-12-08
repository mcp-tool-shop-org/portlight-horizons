# Contributing to Portlight Horizons

Thank you for your interest in contributing to **Portlight Horizons**.

## Prerequisites

- **Godot Engine 4.7+** (Standard GDScript build)
- **Python 3** (used by `scripts/verify.sh` to validate `data/world_content.json` and `data/canon_flavor.json`)
- **Node.js 22+** (for `site/` Astro + Starlight docs and `atlas` boundary checks)

## Local Setup & Verification

1. Clone the repository and open a branch from `main`:
   ```bash
   git clone https://github.com/mcp-tool-shop-org/portlight-horizons.git
   cd portlight-horizons
   git checkout -b feat/your-change
   ```

2. Run the headless Godot and world-content verification suite (`40` checks plus asset import and economy invariants):
   ```bash
   GODOT_BIN=godot bash scripts/verify.sh
   ```

3. Verify repository structural boundaries:
   ```bash
   npx --yes @dogfood-lab/atlas@1.28.0 check
   ```

4. If modifying `site/`, audit and build the Astro + Starlight site:
   ```bash
   cd site
   npm ci
   npm audit --omit=dev --audit-level=moderate
   npm run build
   ```

## Coding & Data Guidelines

- **GDScript (`scripts/`):** Keep simulation logic deterministic, fail-soft on corrupted saves or missing keys, and preserve offline zero-network-egress guarantees (no HTTP, WebSocket, or telemetry calls).
- **Content & Canon (`data/`, `docs/canon/`):** Keep `data/canon_flavor.json` pure ASCII and maintain 20-port flood-fill reachability and zero buy/sell same-port arbitrage invariants verified by `scripts/verify_suite.gd`.
- **Workflows (`.github/workflows/`):** Pin all third-party and GitHub-owned actions to full 40-character commit SHAs, set `persist-credentials: false`, and declare minimal `permissions`.

## Pull Request Process

1. Keep changes focused and verify `scripts/verify.sh` and `site/` checks pass locally.
2. Follow [Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, `docs:`, `chore:`).
3. Ensure all CI checks (`verify-godot`, `audit-site`, `CodeQL`) pass before merge.

## Reporting Bugs & Security Issues

- For gameplay or build bugs, open an issue with your Godot version, OS, reproduction steps, and headless verification output.
- For security vulnerabilities, follow [SECURITY.md](SECURITY.md) rather than opening a public issue.

## Licensing

By contributing code, you agree that your code contributions are licensed under the [MIT License](LICENSE). Original Salt Road visual artwork in `assets/art/` is licensed under CC BY 4.0 ([assets/art/LICENSE](assets/art/LICENSE)).
