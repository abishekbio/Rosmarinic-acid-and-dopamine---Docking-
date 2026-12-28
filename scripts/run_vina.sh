#!/usr/bin/env bash
set -euo pipefail

RECEPTOR="${1:-TH_receptor.pdbqt}"
LIGAND="${2:-RA_ligand.pdbqt}"
OUTPUT="${3:-RA_TH_docked.pdbqt}"
LOG="${4:-RA_TH_docking.log}"

for f in "$RECEPTOR" "$LIGAND"; do
  if [[ ! -f "$f" ]]; then
    echo "ERROR: required file not found: $f" >&2
    exit 1
  fi
done

# Provisional grid only: validate against the TH structure and binding pocket.
vina \
  --receptor "$RECEPTOR" \
  --ligand "$LIGAND" \
  --center_x 15.190 --center_y 53.903 --center_z 16.917 \
  --size_x 20 --size_y 20 --size_z 20 \
  --exhaustiveness 16 \
  --out "$OUTPUT" \
  --log "$LOG"

echo "Docking finished. Review $LOG and inspect poses before interpretation."
