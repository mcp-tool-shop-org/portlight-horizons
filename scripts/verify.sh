#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "==> Validating data/world_content.json"
python3 -c "
import json, pathlib
d = json.loads(pathlib.Path('data/world_content.json').read_text(encoding='utf-8'))
assert len(d['goods']) == 18, len(d['goods'])
assert len(d['ports']) == 20, len(d['ports'])
assert len(d['ships']) == 4, len(d['ships'])
assert len(d['captains']) == 6, len(d['captains'])
assert len(d['mates']) == 6, len(d['mates'])
assert len(d['discoveries']) == 15, len(d['discoveries'])
print('JSON_CONTENT_OK')
"

GODOT_CMD="${GODOT_BIN:-godot}"
if ! command -v "$GODOT_CMD" >/dev/null 2>&1; then
  echo "ERROR: Godot 4.7+ binary not found on PATH (set GODOT_BIN=/path/to/godot)" >&2
  exit 1
fi

echo "==> Importing Godot project assets headlessly"
"$GODOT_CMD" --headless --import --path . --quit-after 45

echo "==> Running Portlight Horizons headless verification gate"
OUT="$("$GODOT_CMD" --headless --path . --quit-after 45 -- --verify-only 2>&1)"
echo "$OUT"
echo "$OUT" | grep -q "status=PASS"
echo "VERIFY_OK"
