#!/usr/bin/env bash
set -euo pipefail

mkdir -p src/core src/render src/audio data test

cat << 'EOF' > package.json
{
  "name": "pai-sho-holonomy-specimen",
  "version": "0.1.0-spec",
  "private": true,
  "type": "module",
  "description": "Zero-dependency Pai Sho board specimen & White Lotus cellular sheaf model (Post-Episode 3 Viewing Freeze).",
  "scripts": {
    "test": "node --test test/*.mjs"
  },
  "engines": {
    "node": ">=20.0.0"
  },
  "license": "MIT"
}
EOF

cat << 'EOF' > data/paisho-baseline-ep3.json
{
  "meta": {
    "project": "pai-sho-holonomy-specimen",
    "max_episode": "S01E03",
    "spoiler_lock": true,
    "code_generation_freeze": true
  },
  "canonical_tiles": [
    "white_lotus",
    "jade",
    "jasmine",
    "lily",
    "wheel",
    "boat",
    "knotweed",
    "rock"
  ],
  "white_lotus_invariants": [
    "transnational_non_sectarian_fellowship",
    "steganographic_basepoint_gambit",
    "decentralized_cell_degeneracy"
  ]
}
EOF

for file in \
  src/core/pai_sho_board.js \
  src/core/sheaf_harmony.js \
  src/core/white_lotus_hypergraph.js \
  src/render/board_canvas.js \
  src/audio/tea_chime_audio.js \
  index.html \
  CONTRIBUTING.md
do
  cat << EOF > "$file"
// 🚧 UNDER CONSTRUCTION — POST-EPISODE 3 VIEWING PAUSE ⏸️🍵
// Module: $file
// Status: Code generation intentionally frozen at Avatar: Seven Havens S01E03.
// Lineage: Avatar Studios | Flyxion (2026) | Borealiscodes (ndh-game-dev-kit)
EOF
done

cat << 'EOF' > test/test-spoiler-guard.mjs
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";

test("Spoiler Quarantine & Freeze: paisho-baseline-ep3.json is capped at S01E03", () => {
  const raw = fs.readFileSync(new URL("../data/paisho-baseline-ep3.json", import.meta.url), "utf8");
  const parsed = JSON.parse(raw);

  assert.equal(parsed.meta.max_episode, "S01E03", "Data substrate must not exceed S01E03");
  assert.equal(parsed.meta.spoiler_lock, true, "Spoiler lock must remain enabled");
  assert.equal(parsed.meta.code_generation_freeze, true, "Viewing pause freeze must remain documented");
  assert.doesNotMatch(raw, /S01E0[4-9]|S01E1[0-3]|Book 2/i, "Post-Episode 3 references forbidden");
});
EOF

echo "Pai Sho specimen scaffold complete. Run 'npm test' to verify the S01E03 spoiler lock."
