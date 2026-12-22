# BI0607_2 Mash output review — 2026-12-22

## Verification

SLURM job `1587996` and its batch step completed with exit code `0:0` in 20 seconds. The log reports successful distance validation and figure generation. The output has 92 PCoA rows, 8,464 directional pair rows, and 15 unique focused pairs. The original 87-by-87 Mash distance block agrees exactly with the saved panel (`max_old_panel_distance_delta = 0`). The `COMPLETE` marker exists but is zero bytes; the exit code and required outputs provide the completion evidence.

## Observation

The nominal 25× BI0607_2 assembly has Mash distance 0.0210113 to the saved *B. paralicheniformis* ATCC 9945a reference (4,741/10,000 shared hashes). Its distance to historical Mullis 18023 is 0.328965 (5/10,000). The original full-read assembly has distance 0.0815263 to Bacillus (992/10,000) and 0.0805344 to Mullis 18023 (1,015/10,000). These values are from the named comparisons in `metrics/focus_pairwise_distances.tsv`; consult that table for all six focus genomes and full precision.

## Limitations

The four BI0607_2 conditions are correlated assemblies from the same sequencing run. The original assembly is 34.17 Mb with 49,312 contigs, compared with 5.98 Mb and 5,563 contigs at 25×. Assembly composition and fragmentation can substantially alter Mash sketches; the distances cannot establish taxon identity, contamination origin, or a biological relationship to Mullis 18023. Eighty-seven nonself pairs have zero shared hashes and Mash distance 1. The PCoA has 38 negative eigenvalues; its first two axes explain 59.44% and 18.79% of the positive eigenvalue sum, not of all distance variation.

## Figure review

The focused PCoA has individually readable labels. The global PCoA has overlapping labels around the crowded reference cluster, so it is not publication ready. The focused distance heatmap PNG has an RGBA transparent background (pixel 0,0 is transparent black), which appears black in some viewers and lowers axis-label contrast. Keep the current files as the original run record; make any revised visual exports in a new directory. The source distance and coordinate TSVs remain suitable for downstream analysis.
