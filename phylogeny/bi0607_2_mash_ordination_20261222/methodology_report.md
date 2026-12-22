# BI0607_2 retrospective Mash ordination

## Biological question

How do four correlated BI0607_2 assemblies from the same sequencing run compare with the saved 87-genome Vibrio panel and the existing *B. paralicheniformis* ATCC 9945a comparator?

## Inputs and method

- The original 87 genome IDs, paths, and labels were copied in order from `configs/multispecies_mash_panel.tsv`; the original Mash panel and its PCoA outputs were not modified.
- The four BI0607_2 FASTAs and the Bacillus FASTA came from `ani/abrcms_poster/ani/exact_depth_validation_20261112/fixed_reference_coverage_manifest.tsv`; exact-depth measurements came from `metrics/exact_depth_comparison_v2.tsv`.
- Reused the saved 87-genome Mash sketch collection and generated five new sketches with Mash 2.3 (`k=21`, `s=10000`). A combined sketch yielded all 8,464 directional pairs. The base 87-by-87 distances were checked against the saved matrix.
- PCoA uses classical multidimensional scaling (`cmdscale`) on the symmetric Mash distance matrix without a Euclidean correction, matching `scripts/plot_multispecies_mash_pcoa.R`. Axis percentages divide by the sum of positive eigenvalues.
- `mash dist` reports Mash distance, p-value, and shared sketch hashes. The shared-hash denominator is recorded per pair; zero shared hashes and distance saturation are explicitly counted.

## Ordination QC

- PCoA axis 1 eigenvalue: 1.68481109 (59.44% of positive eigenvalue sum).
- PCoA axis 2 eigenvalue: 0.532641187 (18.79% of positive eigenvalue sum).
- Negative eigenvalues: 38; their absolute sum is 18.16% of the absolute eigenvalue sum.
- Zero-shared-hash nonself pairs: 87; distance-one nonself pairs: 87.
- Maximum old-panel distance difference: 0 Mash units.

## BI0607_2 observations

| Condition | Assembly Mb | Contigs | N50 kb | BUSCO duplicated % | Mash distance to Bacillus (shared hashes) | Mash distance to Mullis 18023 (shared hashes) |
|---|---:|---:|---:|---:|---|---|
| original | 34.17 | 49312 | 1.2 | 89.66 | 0.081526 (992/10000 shared hashes) | 0.080534 (1015/10000 shared hashes) |
| 25x | 5.98 | 5563 | 164.0 | 0.86 | 0.021011 (4741/10000 shared hashes) | 0.328965 (5/10000 shared hashes) |
| 50x | 8.27 | 11168 | 56.0 | 6.03 | 0.029870 (3643/10000 shared hashes) | 0.306598 (8/10000 shared hashes) |
| 100x | 11.89 | 17581 | 0.9 | 18.97 | 0.041073 (2675/10000 shared hashes) | 0.265460 (19/10000 shared hashes) |

## Interpretation and limitations

The four BI0607_2 assemblies are technical comparisons of one sequencing run, not independent biological isolates. Mash sketch distance is sensitive to assembly size, fragmentation, contamination, missing sequence, repeated sequence, and sketch collisions; it is neither ANI nor aligned fraction. The original assembly is much larger and more fragmented than the subsampled assemblies, so coordinate shifts may reflect assembly composition and technical processing. A best Mash neighbor or colored point does not establish species identity or contamination origin. The historical Mullis 18023 genome is highlighted for context; shared biological provenance with BI0607_2 is unconfirmed. Negative eigenvalues show that the full Mash matrix is not perfectly Euclidean, so the first two PCoA axes approximate rather than exactly reproduce all pairwise distances. Inspect `focus_pairwise_distances.tsv`, its shared-hash fractions, reciprocal ANI/AF, and assembly QC together.

## Output contract

`metrics/mash_distance_matrix.tsv` is the validated 92-by-92 matrix; `metrics/pairwise_distances.tsv` has one row per directional pair including shared hashes; `metrics/focus_pairwise_distances.tsv` has the 15 unique focus pairs; `metrics/pcoa_coordinates.tsv` lists all 92 plotted assemblies; `metrics/ordination_eigenvalues.tsv` lists all eigenvalues. `figures/` contains PDF, SVG, and 300-DPI PNG for the labeled global PCoA, focused PCoA, and focus distance heatmap.

## Reproduction

From the project root: `python3 scripts/prepare_bi0607_2_mash_ordination.py` once to create the manifest, then `sbatch scripts/bi0607_2_mash_ordination.slurm` for the compute stage. The job refuses existing outputs. Use a new stage name if rerunning.
