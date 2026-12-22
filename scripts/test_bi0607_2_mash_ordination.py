#!/usr/bin/env python3
"""Small parser tests for complete, malformed, and asymmetric Mash pairs."""

import csv
import importlib.util
import tempfile
from pathlib import Path


def load_module():
    path = Path(__file__).with_name("summarize_bi0607_2_mash_ordination.py")
    spec = importlib.util.spec_from_file_location("mash_summary", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main():
    module = load_module()
    with tempfile.TemporaryDirectory() as temporary:
        root = Path(temporary)
        names = [root / f"genome_{i}.fasta" for i in range(3)]
        for name in names:
            name.write_text(">synthetic\nACGTACGTACGT\n")
        panel = [{"genome_id": f"g{i}", "genome_fasta": str(name)}
                 for i, name in enumerate(names)]
        raw = root / "distances.tsv"

        def emit(skip=None, asym=False):
            with raw.open("w", newline="") as handle:
                writer = csv.writer(handle, delimiter="\t")
                for i in range(3):
                    for j in range(3):
                        if (i, j) == skip:
                            continue
                        distance = 0 if i == j else 0.1 + 0.01 * abs(i - j)
                        if asym and (i, j) == (1, 0):
                            distance += 0.01
                        writer.writerow((names[i], names[j], distance, 0.001, "9/10"))

        emit()
        ids, pairs, asymmetry = module.parse(raw, panel)
        assert ids == ["g0", "g1", "g2"]
        assert len(pairs) == 9 and asymmetry == 0
        assert pairs["g0", "g1"][2:] == (9, 10)
        emit(skip=(1, 2))
        try:
            module.parse(raw, panel)
        except ValueError as exc:
            assert "Expected 9 directional pairs" in str(exc)
        else:
            raise AssertionError("Missing pair was accepted")
        emit(asym=True)
        try:
            module.parse(raw, panel)
        except ValueError as exc:
            assert "asymmetric" in str(exc)
        else:
            raise AssertionError("Asymmetric Mash distances were accepted")
    print("Mash parser synthetic tests passed")


if __name__ == "__main__":
    main()
