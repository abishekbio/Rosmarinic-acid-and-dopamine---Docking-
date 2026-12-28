# Rosmarinic Acid and Dopamine: Molecular Docking

A computational project exploring the potential interaction of rosmarinic acid (RA) with tyrosine hydroxylase (TH), the rate-limiting enzyme in catecholamine biosynthesis.

> **Scientific scope:** Molecular docking can generate hypotheses about ligand–protein binding. A docking score or pose alone cannot demonstrate that RA increases dopamine synthesis, changes TH activity, or has a biological effect. Those claims require appropriate biochemical and experimental validation.

## Project status

This repository records the workflow and progress discussed so far. Commands below have been drafted, but their successful execution and output files have **not yet been independently verified**.

| Component | Current status |
|---|---|
| Research question: RA–TH interaction | Defined as a hypothesis |
| Docking software: AutoDock Vina | Selected; installation needs verification |
| Preparation: Meeko | Selected; installation needs verification |
| Molecular toolkit: RDKit | Selected; installation needs verification |
| TH structure file (`TH_enzyme.pdb`) | Filename referenced; structure/provenance not yet documented |
| RA ligand file (`RA_ligand.sdf`) | Filename referenced; structure/provenance not yet documented |
| Receptor preparation command | Drafted; output not verified |
| Ligand preparation command | Drafted; output not verified |
| Docking grid | Provisional centre and dimensions specified |
| Docking run and analysis | Not yet completed |

## Provisional docking setup

The following grid values were supplied for an initial run. They must be checked against the selected TH structure and the intended binding site before interpreting any result.

| Parameter | Value |
|---|---:|
| Centre X | 15.190 Å |
| Centre Y | 53.903 Å |
| Centre Z | 16.917 Å |
| Size X | 20 Å |
| Size Y | 20 Å |
| Size Z | 20 Å |

## Planned workflow

1. **Validate the target structure:** record PDB ID/source, species, chain, resolution, missing residues, alternate conformations, cofactors, metals and any bound ligand.
2. **Prepare the receptor:** decide how to handle waters, cofactors and the catalytic iron; add hydrogens and assign protonation states appropriately.
3. **Prepare rosmarinic acid:** confirm chemical identity, stereochemistry, protonation/tautomer state and 3D geometry; generate and minimize conformers.
4. **Validate the binding site:** use a co-crystallized ligand or literature-supported active-site residues where possible. Confirm grid coordinates in the same coordinate frame as the receptor.
5. **Dock:** run Vina with documented version, exhaustiveness, seed and search-space settings.
6. **Analyze poses:** inspect interactions and distances, compare poses/runs, and consider control ligands or redocking where suitable.
7. **Visualize and report:** create reproducible PyMOL views and document limitations.
8. **Validate experimentally:** docking predictions need biochemical assays, such as TH activity measurements, before biological conclusions can be made.

## Draft preparation commands

Run these only after installing and verifying the tools, and after confirming the input files are in the working directory.

Receptor:
```bash
mk_prepare_receptor.py -i TH_enzyme.pdb -o TH_receptor -p -v \
  --box_size 20 20 20 \
  --box_center 15.190 53.903 16.917
``

Ligand:
```bash
mk_prepare_ligand.py -i RA_ligand.sdf -o RA_ligand.pdbqt
``

## Draft Vina command

Use only after both PDBQT files exist and the search box has been validated:

```bash
vina \
  --receptor TH_receptor.pdbqt \
  --ligand RA_ligand.pdbqt \
  --center_x 15.190 --center_y 53.903 --center_z 16.917 \
  --size_x 20 --size_y 20 --size_z 20 \
  --exhaustiveness 16 \
  --out RA_TH_docked.pdbqt \
  --log RA_TH_docking.log
``

## Suggested repository layout

```text
.
├── README.md
├── docs/
│   ├── methodology.md
│   └── progress_log.md
├── scripts/
│   ├── prepare_receptor.sh
│   ├── prepare_ligand.sh
│   └── run_vina.sh
├── environment/
│   └── environment.yml
├── data/
│   ├── protein/       # Keep large/raw structure files out of Git if needed
│   └── ligand/
├── results/
│   └── README.md
└── visualization/
    └── README.md
```

## Reproducibility and data policy

- Record source URLs, accession/PDB IDs, download dates and chain identifiers for structures.
- Record software versions and all preparation/docking parameters.
- Do not commit large databases, raw sequencing data, private data, or files whose licenses do not permit redistribution.
- Keep original input structures unchanged; store prepared files separately.
- Report unsuccessful runs and limitations rather than presenting planned steps as completed.

## References and software

- [AutoDock Vina documentation](https://autodock-vina.readthedocs.io/)
- [Meeko documentation](https://meeko.readthedocs.io/)
- [RDKit documentation](https://www.rdkit.org/docs/)
- [PyMOL documentation](https://pymol.org/)

## License

No license has been selected yet. Add a license only after deciding how you want others to use and redistribute this work.
