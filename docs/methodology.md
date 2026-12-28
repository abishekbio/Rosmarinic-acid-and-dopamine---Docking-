# Methodology

## Research question

Does rosmarinic acid (RA) have a plausible binding mode with tyrosine hydroxylase (TH)?

TH catalyzes the conversion of L-tyrosine to L-DOPA and is a key enzyme in catecholamine biosynthesis. The docking study is exploratory: it tests a structural binding hypothesis, not whether RA activates TH or increases dopamine.

## 1. Target structure

Record before preparation:

- PDB accession and download URL
- Organism, construct, chain and residue numbering
- Experimental method and resolution (if applicable)
- Bound ligands, catalytic iron, cofactors and structural waters
- Missing residues/atoms, mutations and alternate conformations

TH is a metalloenzyme. Do not automatically delete the catalytic iron or relevant cofactors. Standard Vina scoring may not fully represent metal coordination or enzyme chemistry. Document any retained/removed components and justify the choice.

## 2. Ligand structure

For RA, record a trusted source/accession (for example, PubChem CID), canonical/isomeric SMILES, stereochemistry, protonation state, tautomer and 3D-generation/minimization method. Inspect the SDF before conversion. Test plausible protonation states if justified by the assay pH.

## 3. Binding-site definition

Prefer a validated co-crystal ligand or a literature-supported TH active-site definition. Map residues to the exact structure and chain used. If using a predicted pocket, state the method and uncertainty. Confirm that the box centre is in the receptor coordinate frame and encloses the intended pocket without being unnecessarily large.

Current provisional box: centre (15.190, 53.903, 16.917) Å; dimensions 20 × 20 × 20 Å. These coordinates are unvalidated.

## 4. Preparation

Prepare receptor and ligand with documented software versions and settings. Inspect hydrogens, atom types, charges, rotatable bonds, stereochemistry and output coordinates. Keep a copy of each unmodified input.

## 5. Docking

Record Vina version, scoring function, exhaustiveness, number of modes, energy range, random seed, grid centre and dimensions. Use repeat runs/seeds where appropriate. Do not select a pose solely because it has the most negative score.

## 6. Pose and interaction analysis

Inspect the top-ranked poses in PyMOL or another molecular viewer. Report interacting residues, atom-to-atom distances, hydrogen bonds, hydrophobic contacts, aromatic interactions and any metal proximity. Use consistent geometric definitions and distinguish predicted contacts from experimentally established interactions.

Compare with a known TH ligand/inhibitor or a suitable control where feasible. Redocking a co-crystallized ligand can help assess whether the preparation and docking setup reproduce a known pose.

## 7. Interpretation and validation

Docking scores are approximate scoring-function outputs, not measured binding free energies or proof of inhibition/activation. A predicted RA–TH pose does not establish increased dopamine production. Follow-up could include purified-enzyme TH activity assays, concentration-response experiments, appropriate positive/negative controls and orthogonal binding/biophysical assays.

## Current parameter record

| Parameter | Value | Status |
|---|---:|---|
| Box centre X/Y/Z | 15.190 / 53.903 / 16.917 Å | User-supplied; verify |
| Box size X/Y/Z | 20 / 20 / 20 Å | User-supplied; verify |
| Exhaustiveness | 16 | Proposed command only |
