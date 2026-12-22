#!/usr/bin/env python3
"""Validate a complete Mash 92x92 run and export pairwise/shared-hash tables.

Input: stage metadata/panel.tsv and five-column Mash `distances.tsv`.
Outputs: matrix, directional pairwise table, six-genome focus table, and QC.
Run only after the Mash SLURM computation; refuse replacement of outputs.
"""

import csv
import math
import argparse
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BASE_MATRIX = ROOT / "phylogeny/multispecies_mash/metadata/mash_distance_matrix.tsv"
FOCUS = ["BI0607_2_original", "BI0607_2_25x", "BI0607_2_50x", "BI0607_2_100x",
         "b_paralicheniformis_atcc_9945a", "mullis2019_18023"]


def read_tsv(path):
    with path.open(newline="") as handle:
        return list(csv.DictReader(handle, delimiter="\t"))


def write_tsv(path, header, rows):
    with path.open("x", newline="") as handle:
        writer = csv.writer(handle, delimiter="\t")
        writer.writerow(header)
        writer.writerows(rows)


def parse(raw_path, panel):
    paths = {str((ROOT / row["genome_fasta"]).resolve()): row["genome_id"] for row in panel}
    if len(paths) != len(panel):
        raise ValueError("Duplicate resolved FASTA path in panel")
    pairs = {}
    with raw_path.open(newline="") as handle:
        reader = csv.reader(handle, delimiter="\t")
        for line_no, fields in enumerate(reader, 1):
            if len(fields) != 5:
                raise ValueError(f"Mash line {line_no}: expected five fields")
            q = paths.get(str((ROOT / fields[0]).resolve()))
            r = paths.get(str((ROOT / fields[1]).resolve()))
            if q is None or r is None:
                raise ValueError(f"Mash line {line_no}: path absent from panel")
            key = (q, r)
            if key in pairs:
                raise ValueError(f"Repeated Mash pair: {key}")
            try:
                dist, pvalue = float(fields[2]), float(fields[3])
                numerator, denominator = map(int, fields[4].split("/"))
            except (ValueError, TypeError) as exc:
                raise ValueError(f"Mash line {line_no}: invalid measurement") from exc
            if not (math.isfinite(dist) and 0 <= dist <= 1 and math.isfinite(pvalue)
                    and 0 <= pvalue <= 1 and 0 <= numerator <= denominator <= 10000):
                raise ValueError(f"Mash line {line_no}: measurement outside valid range")
            pairs[key] = (dist, pvalue, numerator, denominator)
    if len(pairs) != len(panel) ** 2:
        raise ValueError(f"Expected {len(panel)**2} directional pairs, got {len(pairs)}")
    ids = [row["genome_id"] for row in panel]
    missing = [(q, r) for q in ids for r in ids if (q, r) not in pairs]
    if missing:
        raise ValueError(f"Missing Mash pairs, first: {missing[0]}")
    maximum_asymmetry = max(abs(pairs[q, r][0] - pairs[r, q][0]) for q in ids for r in ids)
    if maximum_asymmetry > 1e-8:
        raise ValueError(f"Mash matrix is asymmetric: {maximum_asymmetry}")
    if any(pairs[i, i][0] != 0 for i in ids):
        raise ValueError("Mash diagonal is not zero")
    return ids, pairs, maximum_asymmetry


def check_baseline(ids, pairs):
    original = read_tsv(BASE_MATRIX)
    old_ids = ids[:87]
    if len(original) != 87 or [row["genome_id"] for row in original] != old_ids:
        raise ValueError("Saved 87-genome matrix does not match extended panel prefix")
    delta = max(abs(float(row[r]) - pairs[row["genome_id"], r][0])
                for row in original for r in old_ids)
    if delta > 1e-6:
        raise ValueError(f"Recomputed old-panel distances differ from saved matrix: max={delta}")
    return delta


def main():
    argument_parser = argparse.ArgumentParser(description=__doc__)
    argument_parser.add_argument("--stage", required=True, type=Path)
    args = argument_parser.parse_args()
    stage = args.stage if args.stage.is_absolute() else ROOT / args.stage
    panel = read_tsv(stage / "metadata/panel.tsv")
    if len(panel) != 92 or len({r["genome_id"] for r in panel}) != 92:
        raise ValueError("Expected a 92-row unique-ID panel")
    ids, pairs, asymmetry = parse(stage / "distances.tsv", panel)
    if ids[87:91] != FOCUS[:4] or ids[91] != FOCUS[4] or FOCUS[5] not in ids[:87]:
        raise ValueError("Added genome order or historical Mullis ID is wrong")
    baseline_delta = check_baseline(ids, pairs)
    metrics = stage / "metrics"
    metrics.mkdir(exist_ok=True)
    targets = [metrics / name for name in ("mash_distance_matrix.tsv", "pairwise_distances.tsv",
                                           "focus_pairwise_distances.tsv", "closest_original_panel_genomes.tsv",
                                           "mash_distance_qc.tsv")]
    if any(path.exists() for path in targets):
        raise FileExistsError("A summarized output exists; refusing replacement")
    write_tsv(targets[0], ["genome_id"] + ids,
              [[q] + [f"{pairs[q, r][0]:.9g}" for r in ids] for q in ids])
    header = ["query_id", "reference_id", "mash_distance", "p_value", "shared_hashes",
              "sketch_hashes", "shared_fraction", "zero_shared_hashes"]
    def measurement(q, r):
        dist, pvalue, shared, total = pairs[q, r]
        return [q, r, f"{dist:.9g}", f"{pvalue:.9g}", shared, total,
                f"{shared / total:.9g}" if total else "", int(shared == 0)]
    write_tsv(targets[1], header, [measurement(q, r) for q in ids for r in ids])
    write_tsv(targets[2], header, [measurement(FOCUS[i], FOCUS[j])
                                   for i in range(len(FOCUS)) for j in range(i + 1, len(FOCUS))])
    nearest = []
    for q in FOCUS[:5]:
        candidates = sorted(ids[:87], key=lambda r: (pairs[q, r][0], r))
        for rank, r in enumerate(candidates[:5], 1):
            nearest.append([q, rank] + measurement(q, r)[1:])
    write_tsv(targets[3], ["query_id", "rank"] + header[1:], nearest)
    upper = [pairs[ids[i], ids[j]] for i in range(len(ids)) for j in range(i + 1, len(ids))]
    zero = sum(item[2] == 0 for item in upper)
    saturated = sum(item[0] == 1 for item in upper)
    write_tsv(targets[4], ["metric", "value"],
              [["genomes", len(ids)], ["directional_pairs", len(pairs)],
               ["unique_nonself_pairs", len(upper)], ["max_distance_asymmetry", asymmetry],
               ["max_old_panel_distance_delta", baseline_delta], ["zero_shared_nonself_pairs", zero],
               ["distance_one_nonself_pairs", saturated], ["min_shared_hashes_nonself", min(i[2] for i in upper)],
               ["max_shared_hashes_nonself", max(i[2] for i in upper)]])
    print(f"Validated {len(ids)} genomes, {len(pairs)} directional pairs, {zero} zero-shared pairs")


if __name__ == "__main__":
    main()
