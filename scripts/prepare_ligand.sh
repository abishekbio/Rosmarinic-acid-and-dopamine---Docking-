#!/usr/bin/env bash
set -euo pipefail

INPUT="${1:-RA_ligand.sdf}"
OUTPUT="${2:-RA_ligand.pdbqt}"

if [[ ! -f "$INPUT" ]]; then
  echo "ERROR: ligand input not found: $INPUT" >&2
  exit 1
fi

mk_prepare_ligand.py -i "$INPUT" -o "$OUTPUT"
echo "Ligand preparation command finished. Inspect protonation, stereochemistry and torsions."
