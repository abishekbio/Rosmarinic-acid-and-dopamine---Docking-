#!/usr/bin/env bash
set -euo pipefail

INPUT="${1:-TH_enzyme.pdb}"
OUTPUT_PREFIX="${2:-TH_receptor}"

if [[ ! -f "$INPUT" ]]; then
  echo "ERROR: receptor input not found: $INPUT" >&2
  exit 1
fi

# Verify the box centre against the intended binding pocket before running.
mk_prepare_receptor.py \
  -i "$INPUT" \
  -o "$OUTPUT_PREFIX" \
  -p -v \
  --box_size 20 20 20 \
  --box_center 15.190 53.903 16.917

echo "Receptor preparation command finished. Inspect generated files before docking."
