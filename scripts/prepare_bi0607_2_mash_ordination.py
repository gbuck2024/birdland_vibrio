#!/usr/bin/env python3
"""Prepare a separate 87+4+1 Mash panel from validated project manifests.

Biological question: where do four correlated BI0607_2 assembly conditions fall
relative to the saved Vibrio panel and one existing Bacillus comparator?
Run from the project root. This script only reads manifests and creates small
stage metadata; the SLURM job performs all genome sketching and distances.
"""

import csv
import hashlib
import argparse
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BASE = ROOT / "phylogeny/multispecies_mash"
OLD_PANEL = ROOT / "configs/multispecies_mash_panel.tsv"
FIXED = ROOT / "ani/abrcms_poster/ani/exact_depth_validation_20261112/fixed_reference_coverage_manifest.tsv"
EXACT = ROOT / "ani/abrcms_poster/ani/exact_depth_validation_20261112/metrics/exact_depth_comparison_v2.tsv"
CONDITIONS = ("original", "25x", "50x", "100x")
REF_ID = "b_paralicheniformis_atcc_9945a"
PANEL_COLUMNS = ("genome_id", "genome_fasta", "source_group", "display_label")


def read_tsv(path):
    with path.open(newline="") as handle:
        reader = csv.DictReader(handle, delimiter="\t")
        if not reader.fieldnames or any(not field for field in reader.fieldnames):
            raise ValueError(f"Missing header in {path}")
        return list(reader)


def write_tsv(path, columns, rows):
    with path.open("x", newline="") as handle:
        writer = csv.DictWriter(handle, fieldnames=columns, delimiter="\t", extrasaction="ignore")
        writer.writeheader()
        writer.writerows(rows)


def source(path):
    if not path or Path(path).is_absolute() or ".." in Path(path).parts:
        raise ValueError(f"Expected a project-relative input path: {path!r}")
    full = ROOT / path
    if not full.is_file() or full.stat().st_size == 0:
        raise FileNotFoundError(f"Missing or empty input: {path}")
    return full


def sha256(path):
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for block in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def main():
    argument_parser = argparse.ArgumentParser(description=__doc__)
    argument_parser.add_argument("--stage", type=Path,
                                 default=Path("phylogeny/bi0607_2_mash_ordination_20261222"))
    args = argument_parser.parse_args()
    stage = args.stage if args.stage.is_absolute() else ROOT / args.stage
    for path in (OLD_PANEL, FIXED, EXACT, BASE / "panel.msh",
                 BASE / "metadata/mash_distance_matrix.tsv"):
        if not path.is_file() or path.stat().st_size == 0:
            raise FileNotFoundError(f"Missing existing input: {path}")
    old = read_tsv(OLD_PANEL)
    if len(old) != 87 or any(set(row) != set(PANEL_COLUMNS) for row in old):
        raise ValueError("Original Mash panel must have exactly 87 four-column rows")
    if len({row["genome_id"] for row in old}) != 87 or len({row["genome_fasta"] for row in old}) != 87:
        raise ValueError("Original Mash IDs or FASTA paths are duplicated")
    if "mullis2019_18023" not in {row["genome_id"] for row in old}:
        raise ValueError("Historical Mullis 18023 is missing from original panel")
    for row in old:
        source(row["genome_fasta"])
        if not (BASE / "sketches" / (row["genome_id"] + ".msh")).is_file():
            raise FileNotFoundError(f"Original sketch missing: {row['genome_id']}")

    fixed = [row for row in read_tsv(FIXED) if row.get("isolate") == "BI0607_2"]
    exact = [row for row in read_tsv(EXACT) if row.get("isolate") == "BI0607_2"]
    if len(fixed) != 4 or len(exact) != 4 or \
            {row["condition"] for row in fixed} != set(CONDITIONS) or \
            {row["condition"] for row in exact} != set(CONDITIONS):
        raise ValueError("Expected one BI0607_2 row per condition in each source")
    fixed = {row["condition"]: row for row in fixed}
    exact = {row["condition"]: row for row in exact}
    refs = {(row["reference_id"], row["reference_fasta"]) for row in fixed.values()}
    if len(refs) != 1 or next(iter(refs))[0] != REF_ID:
        raise ValueError("All BI0607_2 conditions must use the saved Bacillus reference")
    ref_path = next(iter(refs))[1]
    source(ref_path)
    additions = []
    selected = []
    for condition in CONDITIONS:
        row, metric = fixed[condition], exact[condition]
        if row["assembly_id"] != metric["assembly_id"] or row["reference_id"] != metric["reference_id"]:
            raise ValueError(f"Manifest and exact-depth row disagree for {condition}")
        source(row["assembly_fasta"])
        genome_id = f"BI0607_2_{condition}"
        additions.append(dict(genome_id=genome_id, genome_fasta=row["assembly_fasta"],
                              source_group="BI0607_2 condition", display_label=f"BI0607_2 {condition}"))
        selected.append(dict(genome_id=genome_id, condition=condition,
                             assembly_id=row["assembly_id"], assembly_fasta=row["assembly_fasta"],
                             reference_id=row["reference_id"], reference_fasta=ref_path,
                             assembly_bp=metric["assembly_bp"], contigs=metric["contigs"],
                             n50_bp=metric["n50_bp"], ani_forward_pct=metric["ani_forward_pct"],
                             af_forward=metric["af_forward"], af_reverse=metric["af_reverse"],
                             busco_duplicated_pct=metric["busco_duplicated_pct"]))
    additions.append(dict(genome_id=REF_ID, genome_fasta=ref_path,
                          source_group="Bacillus reference",
                          display_label="B. paralicheniformis ATCC 9945a"))
    panel = old + additions
    if len(panel) != 92 or len({row["genome_id"] for row in panel}) != 92 or \
            len({row["genome_fasta"] for row in panel}) != 92:
        raise ValueError("Extended panel must have 92 distinct IDs and FASTA paths")
    metadata = stage / "metadata"
    metadata.mkdir(parents=True, exist_ok=True)
    (stage / "logs/slurm").mkdir(parents=True, exist_ok=True)
    for path in (metadata / "panel.tsv", metadata / "selected_inputs.tsv", metadata / "source_checksums.tsv"):
        if path.exists():
            raise FileExistsError(f"Refusing to replace existing metadata: {path}")
    write_tsv(metadata / "panel.tsv", PANEL_COLUMNS, panel)
    write_tsv(metadata / "selected_inputs.tsv", tuple(selected[0]), selected)
    checksum_rows = [dict(input_path=str(path.relative_to(ROOT)), sha256=sha256(path))
                     for path in (OLD_PANEL, FIXED, EXACT, BASE / "metadata/mash_distance_matrix.tsv")]
    write_tsv(metadata / "source_checksums.tsv", ("input_path", "sha256"), checksum_rows)
    print(f"Prepared {len(panel)}-genome panel; {len(additions)} new sketches required; stage={stage.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
