#!/usr/bin/env python3
"""Exercise the R export path on a synthetic 92-genome matrix, not real Mash results.

Run after loading R/gcc11/4.4.0. Uses temporary files and never touches the
prepared analysis stage. This checks plot code and output contracts only.
"""

import csv
import shutil
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PANEL = ROOT / "phylogeny/bi0607_2_mash_ordination_20261222/metadata/panel.tsv"
SELECTED = ROOT / "phylogeny/bi0607_2_mash_ordination_20261222/metadata/selected_inputs.tsv"
BASE = ROOT / "phylogeny/multispecies_mash/metadata/mash_distance_matrix.tsv"


def write(path, columns, rows):
    with path.open("w", newline="") as handle:
        writer = csv.writer(handle, delimiter="\t")
        writer.writerow(columns)
        writer.writerows(rows)


def main():
    with PANEL.open(newline="") as handle:
        panel = list(csv.DictReader(handle, delimiter="\t"))
    with BASE.open(newline="") as handle:
        base = list(csv.DictReader(handle, delimiter="\t"))
    ids = [row["genome_id"] for row in panel]
    assert len(ids) == 92 and len(base) == 87
    old = {(row["genome_id"], other): float(row[other]) for row in base for other in ids[:87]}

    def distance(q, r):
        if q == r:
            return 0.0
        if (q, r) in old:
            return old[q, r]
        if q.startswith("BI0607_2_") and r.startswith("BI0607_2_"):
            return 0.012
        if q in ids[87:] and r in ids[87:]:
            return 0.025
        return 0.20

    with tempfile.TemporaryDirectory(prefix="bi0607_2_mash_plot_smoke_") as tmp:
        stage = Path(tmp)
        (stage / "metadata").mkdir()
        (stage / "metrics").mkdir()
        shutil.copyfile(PANEL, stage / "metadata/panel.tsv")
        shutil.copyfile(SELECTED, stage / "metadata/selected_inputs.tsv")
        write(stage / "metrics/mash_distance_matrix.tsv", ["genome_id"] + ids,
              [[q] + [distance(q, r) for r in ids] for q in ids])
        rows = []
        for q in ids:
            for r in ids:
                shared = 10000 if q == r else 100
                rows.append((q, r, distance(q, r), 0.001, shared, 10000, shared / 10000, 0))
        columns = ("query_id", "reference_id", "mash_distance", "p_value",
                   "shared_hashes", "sketch_hashes", "shared_fraction", "zero_shared_hashes")
        write(stage / "metrics/pairwise_distances.tsv", columns, rows)
        focus = set(ids[87:] + ["mullis2019_18023"])
        write(stage / "metrics/focus_pairwise_distances.tsv", columns,
              [row for row in rows if row[0] in focus and row[1] in focus and row[0] < row[1]])
        write(stage / "metrics/mash_distance_qc.tsv", ("metric", "value"),
              (("zero_shared_nonself_pairs", 0), ("distance_one_nonself_pairs", 0),
               ("max_old_panel_distance_delta", 0)))
        subprocess.run(["Rscript", "scripts/plot_bi0607_2_mash_ordination.R", str(stage)],
                       cwd=ROOT, check=True)
        assert len(list(csv.DictReader((stage / "metrics/pcoa_coordinates.tsv").open(),
                                       delimiter="\t"))) == 92
        assert len(list(csv.DictReader((stage / "metrics/ordination_eigenvalues.tsv").open(),
                                       delimiter="\t"))) >= 2
        expected = [stage / "methodology_report.md"] + [
            stage / "figures" / (stem + "." + ext)
            for stem in ("all_genomes_pcoa", "bi0607_2_focus_pcoa", "bi0607_2_focus_distances")
            for ext in ("pdf", "svg", "png")]
        assert all(path.is_file() and path.stat().st_size > 0 for path in expected)
    print("Synthetic 92-genome R export smoke test passed")


if __name__ == "__main__":
    main()
