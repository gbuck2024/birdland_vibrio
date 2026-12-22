# BI0607_2 retrospective Mash ordination

## Biological question

How do the original, nominal 25×, 50×, and 100× BI0607_2 assemblies compare with one another, the historical Mullis 18023 assembly, the existing 87-genome Vibrio panel, and the separately saved *Bacillus paralicheniformis* ATCC 9945a reference?

The four BI0607_2 conditions derive from the same sequencing run. They are technical assembly comparisons, not independent isolates. The Mash PCoA is an exploratory genome-similarity display, not a species call, contamination estimate, or phylogeny.

## Inputs and provenance

`metadata/panel.tsv` retains the 87 rows of `configs/multispecies_mash_panel.tsv` in their original order and adds four BI0607_2 assembly FASTAs plus the Bacillus comparator. `metadata/selected_inputs.tsv` maps each added assembly to its exact FASTA and prior exact-depth measurements. The four paths and reference path were read from `ani/abrcms_poster/ani/exact_depth_validation_20261112/fixed_reference_coverage_manifest.tsv`; values were cross-checked against `metrics/exact_depth_comparison_v2.tsv`. `metadata/source_checksums.tsv` records hashes of the source manifests and saved matrix. The original 87-genome Mash combined sketch is reused. Nothing in `phylogeny/multispecies_mash/` is replaced.

## Method

The SLURM job sketches only the five added FASTAs with Mash 2.3, `k=21`, sketch size `s=10000`, then pastes them with the saved 87-genome sketch. It calculates all 92×92 directional Mash distances. The summarizer validates unique IDs, complete pair coverage, symmetry, diagonal zeros, shared-hash counts, and agreement of the 87×87 submatrix with the saved matrix. The plotter uses classical multidimensional scaling (`cmdscale`) as in `scripts/plot_multispecies_mash_pcoa.R`, exporting all eigenvalues and coordinates without Euclidean correction. It highlights historical Mullis 18023 with a gold ring.

The focused distance heatmap compares the four assembly conditions, the Bacillus comparator, and Mullis 18023. Each cell records Mash distance and shared sketch hashes. Low or zero shared hashes limit distance interpretation. Assembly size, fragmentation, mixed material, and sketch sampling can alter Mash distance; compare the focused table with reciprocal ANI/AF and assembly QC.

## Run status and reproduction

SLURM job `1587996` completed with exit code `0:0` on 2026-12-22. The saved matrix, reports, and figures are present. The `COMPLETE` file is a zero-byte success marker; validate the job exit status and the required outputs as well. The original 87-genome matrix agrees exactly with the corresponding block of the new matrix.

The original submission command was:

```bash
sbatch scripts/bi0607_2_mash_ordination.slurm
```

The job refuses prior outputs or a prior run lock. To repeat the experiment, make a separately named stage and adjust the stage path in the batch script; never replace this one. Its explicit resources are partition `normal`, 4 hours, 8 CPUs, and 32 GB memory. SLURM stdout/stderr go to `logs/slurm/` with the job ID.

## Verified outputs and QC

The completed run has 92 coordinate rows, 8,464 directional pair rows, a symmetric 92×92 matrix, 15 unique focus pairs, all eigenvalues, and PDF/SVG/PNG figures. `metrics/mash_distance_qc.tsv` reports 87 nonself pairs with zero shared hashes and saturated distance 1. See `output_review_20261222.md` for interpretation and a visual review. The global PCoA labels overlap in the crowded reference cluster, and the distance heatmap PNG has a transparent background; use the focused PCoA and source tables for close reading. `metadata/new_input_checksums.tsv`, version files, and parameters record the run.
