# Progress log

## 2026-12-28 — Initial workflow recorded

### Research direction
- Target: tyrosine hydroxylase (TH).
- Ligand: rosmarinic acid (RA).
- Goal: explore a possible RA–TH binding interaction relevant to dopamine biosynthesis.
- Interpretation caveat: docking is hypothesis-generating and cannot by itself show TH activation or increased dopamine.

### Environment/setup
- User's shell showed a Miniforge/Conda base environment using Python 3.14.
- A pip installation attempt for `numpy scipy rdkit vina meeko gemmi prody` failed while building Vina because Boost was not found in the environment.
- Recommended next step: create an isolated Python 3.11 Conda environment and install compatible packages from conda-forge. This environment was recommended, not yet confirmed as created or working.

### Commands discussed (execution not verified)
Receptor preparation:
```bash
mk_prepare_receptor.py -i TH_enzyme.pdb -o TH_receptor -p -v --box_size 20 20 20 --box_center 15.190 53.903 16.917
``

Ligand preparation:
```bash
mk_prepare_ligand.py -i RA_ligand.sdf -o RA_ligand.pdbqt
``

### Provisional grid
- Centre: X 15.190, Y 53.903, Z 16.917 Å.
- Dimensions: 20 × 20 × 20 Å.
- Must be validated against the actual TH structure and binding pocket.

### Pending verification
- Confirm Conda environment creation and package versions.
- Confirm provenance/identity of `TH_enzyme.pdb` and `RA_ligand.sdf`.
- Confirm receptor/ligand preparation outputs.
- Validate TH cofactors, catalytic metal and protonation choices.
- Validate docking box.
- Run Vina and save log/output.
- Analyze and visualize poses.

Update this log with dates, exact commands, versions, input accessions and observed outputs. Never mark a step complete until its output has been checked.
