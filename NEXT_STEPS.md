# Next Steps

## 2026-12-22 BI0607_2 Mash ordination completed

- Job `1587996` completed with exit `0:0`; do not resubmit it into the occupied stage. Review the completed figures, pairwise table, and `output_review_20261222.md` under `phylogeny/bi0607_2_mash_ordination_20261222/`.
- For publication, replot into a new figure directory to resolve overlapping global labels and use an opaque white heatmap background. Compare Mash evidence with prior reciprocal ANI/AF and BUSCO; the four BI0607_2 assembly conditions are correlated technical comparisons. The 87 zero-shared Bacillus–Vibrio pairs and negative PCoA eigenvalues limit global geometry.

## 2026-12-22 Mash PCoA figure

- Use the final vector figure and caption in `phylogeny/multispecies_mash/pcoa_20261222_v4/`. The 87-row coordinate table and 12-row owned-isolate inventory document all plotted and excluded project samples.
- If exactly five *V. ostreicida* references are required, identify and validate a fifth assembly, then compute a new Mash distance matrix in a separate SLURM stage before rerunning PCoA. The saved matrix has only four, so a fifth point cannot be inferred from this ordination.
- Compare Buck/SRA placement with reciprocal ANI/aligned fraction and assembly QC before assigning species or interpreting close points as independent biological isolates.

## 2026-11-12 NB0507-14 Fig. 2

- Place the reviewed two-panel figure from `ani/abrcms_poster/ani/figures/nb0507_14_original_vs_25x_20261112_v5/` into the poster, preferably using its vector PDF or SVG. Keep `figure_caption.md` with the figure. The two panels share GC/log-coverage scales and broad Kraken2 colors; the inset expands low coverage in the 25× panel. Do not infer contaminant removal from the composition difference.

## 2026-11-12 ABRCMS poster figure review

- Place the completed original-versus-25× four-panel figure from `ani/abrcms_poster/ani/figures/assembly_original_vs_25x/` into the poster at its intended 15-inch width, using the SVG or PDF for print. Keep its caption and fixed-reference caveat with the figure; do not interpret the six paired comparisons as independent assembly replicates or a universal 25× optimum.

## 2026-11-12 After exact-depth validation

- Use `ani/abrcms_poster/ani/exact_depth_validation_20261112/metrics/exact_depth_comparison_v2.tsv` and `exact_depth_report_v2.md` for the completed 24-assembly comparison. The earlier unsuffixed table/report used PAF match estimates without CIGAR and underreported coverage; preserve them for audit but do not interpret their coverage values. All three depth ANI/AF matrices, the separate BI0607_2 *Bacillus* comparator, BUSCO markers, and CIGAR-corrected fixed-reference coverage are complete.
- Revisit the six provisional depth choices with the new BUSCO duplication and fixed-reference coverage columns, especially BI0607_2 and NB0507_14. Do not equate duplicated BUSCO markers with a numerical contaminant fraction or assign a species from one reference comparison. The nominal 25×/50×/100× conditions and the original full trimmed-read assembly are correlated data from each sequencing run.
- For BI0607_2, compare additional *Bacillus* references and inspect whether the putative *Bacillus* component has consistent read support; the 76-genome *Vibrio* panel gave no depth-assembly hit. For NB0507_14, compare alternative *Vibrio* species and the old-versus-new read evidence before interpreting the *V. diabolicus* comparator result. Consider a dedicated CheckM2 analysis if a compatible tool and database become available; BUSCO duplication is only a contamination signal.
- Confirm final poster depth choices against per-contig read mapping, assembly errors, and isolate provenance. Record any revised selection in a new decision manifest rather than replacing the prior `selected_depth.tsv`.

## 2026-11-12 Four-condition ANI/AF matrices prepared

- This preparation was subsequently executed and validated; see the completed exact-depth section above. The original and three depth stages each contain checked 82×82 ANI/AF matrices. Do not resubmit their arrays over existing outputs. Interpret 25×/50×/100× as nominal subsampling targets.

## 2026-11-12 Multi-species tree figure review

- Review the revised, zoomable SVG/PDF under `phylogeny/multispecies_mash/figures/species_labeled_20261112_v2/`. The `tip_style.tsv` maps every reference color to its recorded species. Compare the 11 labeled Buck/SRR positions with reciprocal ANI/AF and assembly QC before interpreting species or close branches; the Mash/NJ tree still has one negative branch.

## 2026-11-11 ABRCMS depth comparison after downsampling

- Downsampling `1564907` and assembly `1564986` are complete: all 18 assembly tasks exited 0 and their required FASTA, parameters, and SPAdes logs are nonempty. Assembly quality still needs comparison.
- The first post-assembly submission `1565059` failed at sample-ID validation before any condition output was created. The validator was repaired, and corrected array `1565077` completed all 18 tasks.
- The corrected array `1565077` completed all 18 tasks at exit 0 with the required per-condition coverage and taxonomy files. Finalization `1565565` has also completed; no further processing job is needed before depth comparison.
- Finalization job `1565565` completed with 18 assembly and read-base rows and 142,493 combined master-contig rows. These tables fed the depth comparison below.
- The 18-depth comparison and six provisional choices are in `ani/abrcms_poster/ani/gc_coverage_kraken_depth_20261111/metrics/selected_depth.tsv` and `depth_comparison_report.md`. The GC-versus-log-coverage/Kraken2 point plots for those choices are in `figures/selected_gc_coverage_20261112/`; density distributions remain in `figures/depth_comparison_reviewed/`. The subsequent exact-depth ANI/AF, fixed-reference coverage, and BUSCO checks are reported in the completed validation section above; review them before confirming the low-confidence BI0607_2 and NB0507_14 choices or species labels.
- Review metrics and each per-condition master table before selecting one depth per isolate for the poster plots. The stage README gives the input/output contract and limitations.

## 2026-11-11 Multi-species Vibrio tree stage

- From `/work/VibrioVulnificus/gbuck/20260105_Buck-wgs`, submit `sbatch scripts/multispecies_mash_tree.slurm`. Do not submit from the home directory: Slurm must resolve this project root through `SLURM_SUBMIT_DIR`.
- After Slurm reports exit 0, verify 87 tips, 7,569 directional Mash distances, `phylogeny/multispecies_mash/metadata/tree_qc.tsv`, and the Newick/PDF/PNG outputs. Inspect any negative NJ branches and check Buck/SRR positions against ANI and assembly QC before interpreting the tree.
- Treat this Mash/NJ result as exploratory genome similarity. A cross-species conserved-marker maximum-likelihood analysis would be a separate follow-up stage.

## 2026-11-02 Frozen Phase II cluster biology

- Review `comparison_nb0507_14_resequencing/phase_ii_cluster_biology/biology_20261102/report.md`, the five source TSVs, and the two composition SVGs. The exact Kraken2 counts and assembled bp for every cluster are in `kraken_composition.tsv`; GC, length, and self-mapping coverage five-number summaries are in `feature_distributions.tsv`.
- Compare the candidate-rich clusters with completed old-versus-new read-mapping evidence and the pending independent 31-mer analysis. Interpret the Kraken2 assignments as provisional and account for old-assembly self-mapping bias and candidate selection by Kraken2.
- The analysis is already complete. Do not submit its default SLURM run over `biology_20261102/`; use a distinct `RUN_ID` only if a fresh run is needed, as documented in the stage README.

## 2026-11-02 Phase II feature ablation prepared

- The four-model NB0507-14 ablation workflow is ready under `comparison_nb0507_14_resequencing/phase_ii_feature_ablation/`. It uses the same validated 13,807-contig master table and transforms as the baseline, with the 41 candidate IDs reserved for post-fit evaluation. No ablation job has been submitted.
- Submit `sbatch scripts/nb0507_14_phase_ii_feature_ablation.slurm` from the project root. The batch script loads the locally verified Python dependency module and R module. Use a new `RUN_ID` if its default output directory already exists.
- After SLURM exit 0, verify `COMPLETE`, all 28 model/k metrics, 386,596 assignment rows, 42 pairwise ARI rows, candidate counts totaling 41 for each model/k, and eight PDFs. Review silhouette, cluster sizes, ARI, and plots; compare candidate distribution with independent read evidence before biological interpretation.

## 2026-11-02 Phase II K-means baseline prepared

- `scripts/nb0507_14_phase_ii_kmeans.py` and `.slurm` are ready for the 13,807 downsampled old NB0507-14 contigs. The curated metrics table matches the original self-mapping table byte for byte (SHA-256 `35b90fdaa2c48c98aff4251aefaa83b6ecff919c5a880e08b62ccedbbbd22caa`). No clustering job has been submitted.
- Supply a compute-node Python with NumPy, scikit-learn, and Matplotlib, create the log directory, then submit from the project root as shown in `comparison_nb0507_14_resequencing/phase_ii_kmeans/README.md`. The default run directory is `phase_ii_kmeans/baseline_seed20261102/`; choose a new `RUN_ID` for any rerun.
- After job exit 0, verify `COMPLETE`, the provenance hashes, 13,807 feature rows, 96,649 assignment rows, all cluster-size totals, and 41 candidate counts for each k. Review silhouette estimates, cluster sizes, and plots before choosing any downstream model; validate interpretations against independent read evidence.

## 2026-11-02 Independent 31-mer validation prepared

- The separate `comparison_nb0507_14_resequencing/reyranella_validation/kmer_validation/` stage is ready. It uses the previously audited depth-matched old and new FASTQs and the full old assembly to define exclusive canonical 31-mer markers. No whole-dataset counting job has been submitted or completed.
- Run the synthetic test and submit from the project root:

```bash
python3 -m unittest discover -s scripts -p 'test_reyranella_kmer_validation.py' -v
mkdir -p comparison_nb0507_14_resequencing/reyranella_validation/kmer_validation/logs
sbatch scripts/reyranella_kmer_validation.slurm
```

- After a successful SLURM exit, check the 82-row `reports/candidate_31mer_support.tsv`, two-row `metrics/input_audit.tsv`, and marker classes. Compare read-pair counts, sequenced/usable bases, and marker fractions before interpretation. See the stage README for definitions and limitations.

## 2026-11-02 Depth-matched Reyranella mapping completed

- Full-old-read job `1558466` completed successfully (`COMPLETED`, exit `0:0`); its outputs remain under `comparison_nb0507_14_resequencing/reyranella_validation/read_mapping/`. Do not resubmit that job or overwrite those outputs.
- Depth-matched job `1559028` completed (`COMPLETED`, exit `0:0`) in `read_mapping_depth_matched/`. Both BAMs passed `samtools quickcheck`; both full-reference coverage tables contain 13,807 rows, the candidate report has 41 rows, and the class summary and input audit each have two rows.
- Next, compare the full-old-read and matched-depth reports, considering ≥5× breadth, proper-pair support, and MAPQ classes. Matched pair counts do not ensure equal sequenced bases. Do not resubmit either job over its existing outputs.

## 2026-10-31 NB0507-14 figure follow-up

- The old full, old downsampled, and new assemblies are now visible together in assembly, coverage, GC-versus-coverage, and contig Kraken2 figures under `comparison_nb0507_14_resequencing/figures/`.
- If read-level composition is needed for all three, submit the downsampled read Kraken2 classification commands in `comparison_nb0507_14_resequencing/README.md`, then rerun the summarizer. The current Kraken2 figures use contig classifications and are complete without this optional job.
- Continue any outstanding ANI and SNP comparison work through the stage README before final biological interpretation.

## 2026-10-09 NB0507-14 matched-isolate resequencing comparison

- The old-full, old-downsampled, and new comparison is under `comparison_nb0507_14_resequencing/`.
- Downsampling, downsampled assembly, and self-mapping outputs are present. Check the stage README for any remaining FastANI, SNP, or optional read Kraken2 work before treating the interpretation as final.
- After new stage outputs are available, regenerate summaries and figures:

```bash
python3 scripts/summarize_nb0507_14_resequencing.py
module load R/gcc11/4.4.0
Rscript scripts/plot_nb0507_14_resequencing.R
```

## 2026-10-03 SRA multi-reference BWA-MEM comparison

- SRA-only single-reference BWA-MEM job `1506133` completed successfully and `alignment_sra/metrics/alignment_summary.tsv` is available.
- Five SRA isolates mapped around `24.70%` to `27.34%` to the saved `V. vulnificus` reference, while `SRR37852097_L7` mapped at `91.55%`.
- Next, run the SRA multi-reference BWA-MEM comparison to determine whether the lower-mapping isolates fit another candidate `Vibrio` reference better.
- Submit from the project root with:

```bash
sbatch \
  -o multi_reference_alignment_sra/logs/slurm/bwa_multiref_%A_%a.out \
  -e multi_reference_alignment_sra/logs/slurm/bwa_multiref_%A_%a.err \
  --export=ALL,SAMPLE_MANIFEST=configs/alignment_manifest_sra.tsv,REFERENCE_MANIFEST=configs/multi_reference_reference_manifest.tsv,STAGE_DIR=multi_reference_alignment_sra \
  --array=0-29 \
  scripts/bwa_align_multiref_array.slurm
```

- After completion, summarize with:

```bash
SAMPLE_MANIFEST=configs/alignment_manifest_sra.tsv REFERENCE_MANIFEST=configs/multi_reference_reference_manifest.tsv STAGE_DIR=multi_reference_alignment_sra python3 scripts/summarize_multiref_alignment_metrics.py
```

- GC-versus-coverage self-mapping is prepared in `configs/blobtoolkit_self_mapping_manifest_sra.tsv`, but it cannot run until SRA assemblies exist under `assembly_sra/assemblies/<sample_id>/contigs.fasta`.

## 2026-10-08 SRA Kraken2 classification and self-mapping preparation

- Kraken2 classification is appropriate now because it uses the completed SRA trimmed read pairs directly and does not require assemblies.
- Submit SRA Kraken2 classification from the project root with:

```bash
sbatch \
  -o kraken2_classification_sra/logs/slurm/kraken2_classify_%A_%a.out \
  -e kraken2_classification_sra/logs/slurm/kraken2_classify_%A_%a.err \
  --export=ALL,MANIFEST_FILE=configs/kraken2_classification_manifest_sra.tsv,STAGE_DIR=kraken2_classification_sra \
  --array=0-5 \
  scripts/kraken2_classify_array.slurm
```

- After the Kraken2 array completes, summarize with:

```bash
sbatch \
  -o kraken2_classification_sra/logs/slurm/kraken2_summary_%j.out \
  -e kraken2_classification_sra/logs/slurm/kraken2_summary_%j.err \
  --export=ALL,KRAKEN2_CLASSIFICATION_MODE=summary,MANIFEST_FILE=configs/kraken2_classification_manifest_sra.tsv,STAGE_DIR=kraken2_classification_sra \
  scripts/kraken2_classify_array.slurm
```

- SRA self-mapping for GC-versus-coverage plots is too early until SPAdes contigs exist. First submit SRA SPAdes:

```bash
sbatch \
  -o assembly_sra/logs/slurm/spades_assembly_%A_%a.out \
  -e assembly_sra/logs/slurm/spades_assembly_%A_%a.err \
  --export=ALL,MANIFEST_FILE=configs/assembly_manifest_sra.tsv,STAGE_DIR=assembly_sra \
  --array=0-5 \
  scripts/spades_assembly_array.slurm
```

- After SRA SPAdes completes and `assembly_sra/assemblies/<sample_id>/contigs.fasta` files exist, submit self-mapping:

```bash
sbatch \
  -o ambiguous_isolate_resolution/blobtoolkit_sra/logs/slurm/self_mapping_%A_%a.out \
  -e ambiguous_isolate_resolution/blobtoolkit_sra/logs/slurm/self_mapping_%A_%a.err \
  --export=ALL,MANIFEST_FILE=configs/blobtoolkit_self_mapping_manifest_sra.tsv,STAGE_ROOT=ambiguous_isolate_resolution/blobtoolkit_sra \
  --array=0-5 \
  scripts/blobtoolkit_self_mapping_array.slurm
```

## 2026-10-08 SRA ANI matrix preparation

- The SRA ANI matrix path is prepared as a rectangular fastANI stage comparing six SRA SPAdes contig assemblies against the saved 76-genome `Vibrio` reference panel.
- Submit comparisons from the project root with:

```bash
sbatch \
  -o ani/sra_vs_reference_panel/logs/slurm/fastani_matrix_%A_%a.out \
  -e ani/sra_vs_reference_panel/logs/slurm/fastani_matrix_%A_%a.err \
  --export=ALL,STAGE_DIR=ani/sra_vs_reference_panel,QUERY_MANIFEST=configs/ani_query_manifest_sra.tsv,REFERENCE_MANIFEST=configs/reference_sequence_manifest.tsv \
  --array=0-5 \
  scripts/fastani_matrix_array.slurm
```

## 2026-10-08 SRA reciprocal ANI/AF and GC x coverage follow-up

- Run the reverse fastANI direction needed for reciprocal AF with:

```bash
sbatch \
  -o ani/sra_reciprocal_reference_to_sra/logs/slurm/fastani_reciprocal_%A_%a.out \
  -e ani/sra_reciprocal_reference_to_sra/logs/slurm/fastani_reciprocal_%A_%a.err \
  --export=ALL,STAGE_DIR=ani/sra_reciprocal_reference_to_sra,QUERY_MANIFEST=configs/ani_reciprocal_reference_query_manifest_sra.tsv,REFERENCE_MANIFEST=configs/ani_query_manifest_sra.tsv \
  --array=0-4 \
  scripts/fastani_matrix_array.slurm
```

- After the reverse fastANI array completes, summarize the reverse matrix and combine reciprocal AF:

```bash
sbatch \
  -o ani/sra_reciprocal_reference_to_sra/logs/slurm/fastani_reciprocal_summary_%j.out \
  -e ani/sra_reciprocal_reference_to_sra/logs/slurm/fastani_reciprocal_summary_%j.err \
  --export=ALL,ANI_MODE=matrix,STAGE_DIR=ani/sra_reciprocal_reference_to_sra,QUERY_MANIFEST=configs/ani_reciprocal_reference_query_manifest_sra.tsv,REFERENCE_MANIFEST=configs/ani_query_manifest_sra.tsv \
  scripts/fastani_matrix_array.slurm

python3 scripts/summarize_sra_reciprocal_ani_af.py
```

- To build SRA GC x coverage plots with contig taxonomy overlays, first add BlobToolKit coverage JSON and classify SPAdes contigs:

```bash
sbatch \
  -o ambiguous_isolate_resolution/blobtoolkit_sra/logs/slurm/add_self_coverage_%A_%a.out \
  -e ambiguous_isolate_resolution/blobtoolkit_sra/logs/slurm/add_self_coverage_%A_%a.err \
  --export=ALL,MANIFEST_FILE=configs/blobtoolkit_self_mapping_manifest_sra.tsv,STAGE_ROOT=ambiguous_isolate_resolution/blobtoolkit_sra \
  --array=0-5 \
  scripts/blobtoolkit_add_self_coverage_array.slurm

sbatch \
  -o ambiguous_isolate_resolution/blobtoolkit_sra/logs/slurm/kraken2_contigs_%A_%a.out \
  -e ambiguous_isolate_resolution/blobtoolkit_sra/logs/slurm/kraken2_contigs_%A_%a.err \
  --export=ALL,MANIFEST_FILE=configs/blobtoolkit_self_mapping_manifest_sra.tsv,STAGE_ROOT=ambiguous_isolate_resolution/blobtoolkit_sra \
  --array=0-5 \
  scripts/kraken2_contig_classify_array.slurm
```

- After both arrays complete, build the master contig table and plots:

```bash
python3 scripts/build_blobtoolkit_master_contig_tables.py \
  --manifest configs/blobtoolkit_self_mapping_manifest_sra.tsv \
  --stage-root ambiguous_isolate_resolution/blobtoolkit_sra \
  --combined-output ambiguous_isolate_resolution/blobtoolkit_sra/metrics/all_samples.master_contig_table.tsv

module load R/gcc11/4.4.0
MASTER_CONTIG_TABLE=ambiguous_isolate_resolution/blobtoolkit_sra/metrics/all_samples.master_contig_table.tsv \
BLOBTOOLKIT_DIR=ambiguous_isolate_resolution/blobtoolkit_sra \
Rscript scripts/plot_blobtoolkit_gc_coverage_all_samples.R

MASTER_CONTIG_TABLE=ambiguous_isolate_resolution/blobtoolkit_sra/metrics/all_samples.master_contig_table.tsv \
BLOBTOOLKIT_DIR=ambiguous_isolate_resolution/blobtoolkit_sra \
Rscript scripts/plot_blobtoolkit_gc_coverage_top_species.R
```

- After all six comparison tasks complete, summarize with:

```bash
sbatch \
  -o ani/sra_vs_reference_panel/logs/slurm/fastani_matrix_summary_%j.out \
  -e ani/sra_vs_reference_panel/logs/slurm/fastani_matrix_summary_%j.err \
  --export=ALL,ANI_MODE=matrix,STAGE_DIR=ani/sra_vs_reference_panel,QUERY_MANIFEST=configs/ani_query_manifest_sra.tsv,REFERENCE_MANIFEST=configs/reference_sequence_manifest.tsv \
  scripts/fastani_matrix_array.slurm
```

## 2026-10-03 SRA raw FastQC submission

- The raw FastQC workflow accepts `FASTQC_INPUT_GLOB` for reproducible input selection. Running `sbatch scripts/fastqc.slurm` still scans top-level `fq_raw/*.fq.gz`, so it will include both the original Buck read pairs and the new SRA-linked read pairs.

## 2026-09-22 SRA read download and pipeline intake

- Review `configs/sra_accessions.txt` before downloading and edit it if additional SRA run accessions should be added.
- Confirm SRA Toolkit is available before resubmitting. The current installed image is `containers/sra-tools.sif`; the script also accepts `containers/sratoolkit.sif` or an explicit `SRA_SIF=/path/to/image.sif`.
- Submit `sbatch scripts/download_sra.sh` only when network/download time and storage quota are appropriate. The script stages raw downloaded reads in `sra_download/`, creates organized links in `fq_raw/sra_202609/`, and creates top-level relative `fq_raw/${SRR}_L7_1.fq.gz` and `fq_raw/${SRR}_L7_2.fq.gz` compatibility links for the existing pipeline.
- After download completion, rerun `bash scripts/prepare_trimmomatic_inputs.sh` so the new SRA-linked raw read pairs are added to `trimmomatic/metrics/trimmomatic_input_manifest.tsv`.
- Submit raw FastQC and trimming through the existing workflow. Do not run compute-heavy QC or trimming directly on the login node.

## 2026-08-24 Top-species BlobToolKit GC-content versus coverage plot review

- Review the per-sample `*_top_species_gc_coverage_log10.pdf` plots under `ambiguous_isolate_resolution/blobtoolkit/<SHORT_ID>/figures/` as the primary views for separating the top three species-level `Vibrio` contig-hit labels, remaining `Other Vibrio` contigs, and the three most frequent non-Vibrio classified contig-hit labels in each sample.
- Use the matching `*_top_species_gc_coverage_linear.pdf` plots as secondary views for absolute high-coverage context.
- Compare isolates with `ambiguous_isolate_resolution/blobtoolkit/metrics/figures/all_samples_top_species_gc_coverage_log10_faceted.pdf` and the matching linear overview.
- Review `ambiguous_isolate_resolution/blobtoolkit/metrics/top_species_gc_coverage_highlight_summary.tsv` alongside the figures to confirm which top `Vibrio` species and non-Vibrio hit labels were selected for each sample.
- Regenerate the full highlighted figure set from the project root with:

```bash
module load R/gcc11/4.4.0
Rscript scripts/plot_blobtoolkit_gc_coverage_top_species.R
```

## 2026-08-24 Six-sample BlobToolKit GC-content versus coverage plot review

- Review the per-sample `*_master_gc_coverage_log10.pdf` plots under `ambiguous_isolate_resolution/blobtoolkit/<SHORT_ID>/figures/` as the primary exploratory population-structure views, because they use original positive coverage values with `scale_y_log10()` and omit only zero-coverage contigs.
- Use the matching `*_master_gc_coverage_linear.pdf` files as secondary views for absolute high-coverage context.
- Compare isolates with `ambiguous_isolate_resolution/blobtoolkit/metrics/figures/all_samples_gc_coverage_log10_faceted.pdf`; this overview uses the same broad taxon colors, point-size mapping, and fixed facet scales across all six samples.
- Regenerate the full figure set from the project root with:

```bash
module load R/gcc11/4.4.0
Rscript scripts/plot_blobtoolkit_gc_coverage_all_samples.R
```

## 2026-08-23 BI0607_2 GC-content versus coverage plot review

- Use `ambiguous_isolate_resolution/blobtoolkit/BI0607_2/figures/BI0607_2_gc_coverage_log10.pdf` as the primary plot for checking distinct contig populations, because the saved coverage summary indicates a wide coverage spread.
- Use `ambiguous_isolate_resolution/blobtoolkit/BI0607_2/figures/BI0607_2_gc_coverage_linear.pdf` only as a secondary view for absolute high-coverage context.
- Review `ambiguous_isolate_resolution/blobtoolkit/BI0607_2/metrics/BI0607_2_gc_coverage_taxon_summary.tsv` alongside the plot. Current broad groups show `Reyranella` contigs at high GC and high median coverage, `Vibrio` contigs around 47% GC but low median coverage, and `Bacillus` contigs around 47% GC with higher median coverage than the `Vibrio` group.
- Regenerate the plots from the project root with:

```bash
module load R/gcc11/4.4.0
Rscript scripts/plot_bi0607_2_gc_coverage.R
```

## 2026-08-22 BI0607_2 BlobToolKit taxonomy classification ready for manual submission

- Review `scripts/kraken2_bi0607_2_spades_contigs.slurm`.
- Submit only when ready with `sbatch scripts/kraken2_bi0607_2_spades_contigs.slurm`.
- After completion, verify `ambiguous_isolate_resolution/blobtoolkit/BI0607_2/taxonomy/Buck_BI0607_2_WKDL250009588-1A_233TFCLT4_L7.spades_contigs.kraken2.tsv` and `.kreport.tsv` exist and are non-empty before importing taxonomy into BlobToolKit.

## 2026-08-20 BI0607_2 BlobToolKit self-contig coverage BAM ready for SLURM

- Submit the prepared self-mapping job from the project root with:

```bash
sbatch scripts/blobtoolkit_bi0607_2_self_mapping.slurm
```

- After the job completes, verify that the expected outputs exist under `ambiguous_isolate_resolution/blobtoolkit/BI0607_2/`, especially the coordinate-sorted BAM, `.bai`, `quickcheck`, `flagstat`, `idxstats`, and `reference_name_check` files.
- Confirm that `metrics/Buck_BI0607_2_WKDL250009588-1A_233TFCLT4_L7.self_contigs.reference_name_check.txt` reports a pass before using the BAM for BlobToolKit coverage analysis.
- Use the sorted BAM for coverage analysis because it is mapped against `assembly/assemblies/Buck_BI0607_2_WKDL250009588-1A_233TFCLT4_L7/contigs.fasta`, not an external reference genome.

## 2026-08-15 ANI matrix heatmap review

- Review `ani/reference_panel_plus_unknown_matrix/figures/reference_panel_plus_unknown_matrix_genome_heatmap.pdf` for the full genome-by-genome ANI pattern across the 82-genome reference-plus-unknown panel. Cells with `AF < 0.50`, where `AF = fragment_mappings / query_fragments`, are now grayed out.
- Review `ani/reference_panel_plus_unknown_matrix/figures/reference_panel_plus_unknown_matrix_species_max_heatmap.pdf` for the species-level max ANI summary.
- Regenerate the figures from the project root with:

```bash
module load R/gcc11/4.4.0
Rscript scripts/plot_fastani_matrix_heatmap.R
```

- Use `ani/reference_panel_plus_unknown_matrix/metrics/fastani_matrix_long.tsv`, `fastani_alignment_fraction_matrix.tsv`, and `fastani_genome_matrix_af_ge_0_50.tsv` for detailed Buck unknown nearest-neighbor interpretation, especially same-species support near or above the usual `95-96%` ANI range with adequate genome coverage.
- Use `ani/reference_panel_plus_unknown_matrix/metrics/buck_reciprocal_ani_af_summary.tsv` as the concise six-isolate table for reporting reciprocal ANI and AF support.

## 2026-07-01 unresolved-isolate vcg screening ready for manual submission

- Treat the ambiguous-isolate `vcg` screen as summarized. The saved summary at `ambiguous_isolate_resolution/vcg_mining/results/vcg_best_hits_summary.tsv` reports `best_hit_found=no` for `Buck_BI0607_1`, `Buck_BI0607_2`, and `Buck_NB0507_14`.
- Use this result conservatively alongside the existing Kraken2, multi-reference alignment, and taxon-filtered reassembly evidence. The missing `vcgC`/`vcgE` hits support keeping these isolates out of the confirmed `Vibrio vulnificus` branch, but this single-gene screen is not a standalone species assignment.
- If this branch is revisited, check whether weaker BLAST parameters or a broader virulence-gene panel are scientifically justified before rerunning; do not lower thresholds just to force a hit.

## 2026-05-27 Expanded V. vulnificus RAxML tree plotting follow-up

- Regenerate the annotated RAxML support tree figures from the project root with `module load R/gcc11/4.4.0 && Rscript scripts/plot_expanded_vv_raxml_tree.R`.
- Review `phylogeny/expanded_vv_46/tree/raxmlng/expanded_vv_46_raxml_tree.pdf` for publication/report layout and use the PNG for quick sharing or notebook inclusion.
- Treat the duplicated ATCC tips in the current support tree as a point to review before final interpretation, because both `atcc_27562.fna` and `atcc_27562.fna.ref` map to the same manifest row.

## 2026-05-26 Expanded V. vulnificus Parsnp phylogeny follow-up

- Review `phylogeny/expanded_vv_46/README.md` and `configs/expanded_vv_46_genome_manifest.tsv` before submitting the expanded-panel Parsnp job.
- The input staging step has already been run successfully, but it can be regenerated from the project root with `bash scripts/prepare_expanded_vv_parsnp_inputs.sh`.
- SLURM job `1325452` failed only because Parsnp 2.1.5 rejected an empty pre-existing `phylogeny/expanded_vv_46/alignment/parsnp/` output directory. `scripts/parsnp_expanded_vv_46.slurm` has been repaired to remove that empty directory before invoking Parsnp while still refusing to overwrite non-empty output.
- Submit Parsnp only when ready with `sbatch scripts/parsnp_expanded_vv_46.slurm`; this is the compute-heavy step and should run through SLURM.
- After Parsnp completes, verify the expected outputs under `phylogeny/expanded_vv_46/alignment/parsnp/`: `parsnp.xmfa`, `parsnp.tree`, `parsnp.snps.mblocks`, and `parsnp.ggr`.
- Do not run IQ-TREE or RAxML-NG yet. Placeholder commands are saved in `phylogeny/expanded_vv_46/metadata/downstream_tree_commands.sh` for later use after the Parsnp alignment is reviewed and converted/prepared for tree building.

## 2026-05-04 vcg single-gene tree follow-up

- Treat `scripts/build_vcg_fasttree.sh` as the saved reproducible entry point for regenerating the vcg single-gene FastTree output from `vcg_mining/alignment/all_vcg_sequences.aligned.fasta`.
- Rerun the tree and PDF visualization from the project root with:

```bash
cd /work/VibrioVulnificus/gbuck/20260105_Buck-wgs
module load fasttree/2.1.11
bash scripts/build_vcg_fasttree.sh
module load R/gcc11/4.4.0
Rscript scripts/plot_vcg_tree.R
```

- Use `vcg_mining/tree/all_vcg_sequences.fasttree.nwk` as the Newick tree for later R visualization and `vcg_mining/tree/all_vcg_sequences.fasttree.pdf` as the current quick-look tree figure.
- Keep the interpretation limited to vcg single-gene relationships. This tree supports the expected close relationship between `Buck_BS0607_9_vcgE` and `Buck_NB0507_8_vcgE` relative to `Buck_CB0707_82_vcgC`, but it is not a whole-genome phylogeny.
- If this tree is included in a report, label it as a preliminary vcg single-gene tree and cite the alignment source `vcg_mining/alignment/all_vcg_sequences.aligned.fasta`.

## 2026-05-04 vcg alignment inspection follow-up

- Treat `scripts/review_vcg_alignment.py` as the saved reproducible inspection step for the current MAFFT output, and rerun it with `PYTHONDONTWRITEBYTECODE=1 python3 scripts/review_vcg_alignment.py` if the aligned FASTA changes.
- Use `vcg_mining/alignment_review/vcg_pairwise_differences.tsv` and `vcg_mining/alignment_review/vcg_alignment_review.md` as the current quick-look summary of vcg sequence similarity and variable sites before any downstream tree-building or broader comparative analysis.
- Keep this stage focused on alignment inspection only; defer phylogenetic tree construction until you decide on the next vcg comparison or reporting step.

## 2026-05-04 vcg alignment follow-up after MAFFT run

- Treat `scripts/align_vcg_mafft.sh` as the saved reproducible entry point for rerunning the nucleotide alignment from the project root with `bash scripts/align_vcg_mafft.sh`.
- Confirm that `vcg_mining/alignment/all_vcg_sequences.aligned.fasta` remains the current alignment built from `vcg_mining/extracted_sequences/all_vcg_sequences.fasta` and that `vcg_mining/logs/mafft_vcg.err` stays available as the runtime log for troubleshooting.
- Use the aligned FASTA as the starting point for the next downstream vcg comparison step, such as alignment inspection, simple polymorphism review, or preparation for any phylogenetic analysis you plan to add later in the workflow.

## 2026-05-04 vcg extraction follow-up after script repair

- Use `bash scripts/extract_vcg.sh` from the project root after `vcg_mining/results/vcg_best_hits_summary.tsv` is present; the script now reads that summary by default, resolves `samtools` reproducibly, and no longer requires `seqkit`.
- Treat any existing sample-level FASTA already present in `vcg_mining/extracted_sequences/` as completed work during reruns, because the repaired script now skips those rows instead of regenerating them.
- Verify that the expected extracted FASTA files exist under `vcg_mining/extracted_sequences/` and that `vcg_mining/extracted_sequences/all_vcg_sequences.fasta` is rebuilt from the available per-sample FASTA files after each rerun.
- If you want a completely clean, from-scratch extraction set with uniform headers and filenames, archive or move any older legacy FASTA files out of `vcg_mining/extracted_sequences/` before rerunning the script so only current-format outputs are combined.

## 2026-05-01 vcg mining stage prepared for 3 confirmed subsampled assemblies

- Add the required nucleotide reference FASTA at `vcg_mining/references/vcg_reference_alleles.fasta` before any submission. Include the intended `vcgC` and `vcgE` allele sequences with stable FASTA headers, because the workflow will fail immediately if that file is missing or empty.
- Review `configs/vcg_mining_manifest.tsv` if you want to expand beyond the current initial set, but the prepared manifest currently targets `Buck_BS0607_9_WKDL250009588-1A_233TFCLT4_L7_50x`, `Buck_CB0707_82_WKDL250009588-1A_233TFCLT4_L7_25x`, and `Buck_NB0507_8_WKDL250009588-1A_233TFCLT4_L7_100x`.
- When the vcg reference FASTA is ready, submit `sbatch --array=0-2 scripts/vcg_mining_array.slurm` so each selected scaffold assembly is searched once with `blastn` against the saved vcg allele set.
- After the array completes, submit `sbatch --export=ALL,VCG_MODE=summary scripts/vcg_mining_array.slurm` to write `vcg_mining/results/vcg_best_hits_summary.tsv`.
- Verify that one raw BLAST table appears for each sample under `vcg_mining/results/` and that the summary file reports exactly one best hit row per sample using the requested BLAST columns.

## 2026-05-01 ANI substage prepared for the 3 best subsampled assemblies

- Review `assembly_filtered_subsampled_isolate/metrics/assembly_summary.tsv` one last time if you want to challenge the chosen representatives, but the current planned ANI set is `Buck_BS0607_9_WKDL250009588-1A_233TFCLT4_L7_50x`, `Buck_CB0707_82_WKDL250009588-1A_233TFCLT4_L7_25x`, and `Buck_NB0507_8_WKDL250009588-1A_233TFCLT4_L7_100x`.
- Confirm that `containers/fastani_latest.sif` exists, then submit `scripts/fastani_array.slurm` with `STAGE_DIR=ani/subsampled_best_assemblies` and `QUERY_MANIFEST=configs/ani_query_manifest_subsampled_best_assemblies.tsv` so the 3 selected scaffold assemblies are compared against the intended saved `Vibrio` reference set without touching any prior ANI outputs.
- After the ANI array completes, submit the same script in `ANI_MODE=summary` to write `ani/subsampled_best_assemblies/metrics/ani_summary.tsv` and `ani/subsampled_best_assemblies/metrics/ani_matrix.tsv`.
- Confirm that 3 raw outputs appear under `ani/subsampled_best_assemblies/outputs/` and that the summary and matrix files appear under `ani/subsampled_best_assemblies/metrics/`.
- Interpret `>=95-96% ANI` to `v_vulnificus` as the strongest planned assembly-level confirmation that the selected subsampled representatives are consistent with `Vibrio vulnificus`.

## 2026-05-01 Subsampling stage prepared for submission

- Submit the new fixed-depth subsampling array with `sbatch --array=0-8 scripts/subsample_vibrio_reads_array.slurm` so each of the 3 target samples is downsampled once at `25x`, `50x`, and `100x` from the completed Kraken2-filtered paired FASTQ inputs.
- After the subsampling array completes, submit `sbatch --export=ALL,SUBSAMPLE_MODE=summary scripts/subsample_vibrio_reads_array.slurm` to generate `kraken2_vibrio_subsampled_reads/metrics/subsampling_summary.tsv`.
- Verify that all 9 expected subsampled paired FASTQ outputs exist under `kraken2_vibrio_subsampled_reads/subsampled_reads/` and confirm from the summary TSV that each `actual_read_pairs` value matches its saved `target_read_pairs`.
- If the summary looks clean, submit `sbatch --export=ALL,MANIFEST_FILE=configs/assembly_manifest_vulnificus_candidates_filtered_subsampled.tsv,STAGE_DIR=assembly_filtered_subsampled_isolate --array=0-8 scripts/spades_assembly_array.slurm`.
- After the subsampled SPAdes array completes, submit `sbatch --export=ALL,SPADES_MODE=summary,MANIFEST_FILE=configs/assembly_manifest_vulnificus_candidates_filtered_subsampled.tsv,STAGE_DIR=assembly_filtered_subsampled_isolate scripts/spades_assembly_array.slurm`.
- Compare `assembly_filtered_subsampled_isolate/metrics/assembly_summary.tsv` against `assembly_filtered_isolate_rerun/metrics/assembly_summary.tsv`, `assembly_isolate_rerun/metrics/assembly_summary.tsv`, and `assembly/metrics/assembly_summary.tsv`, focusing on whether the fixed-depth subsets move scaffold totals and fragmentation closer to an expected isolate-scale `5.2 Mb` genome.
- Keep `Buck_BI0607_2_WKDL250009588-1A_233TFCLT4_L7` and `Buck_NB0507_14_WKDL250009588-1A_233TFCLT4_L7` out of this depth-test path unless later results justify an expanded sample set.

## 2026-05-01 Filtered-read assembly decision point

- Treat the filtered-read `--isolate` rerun as complete and use `assembly_filtered_isolate_rerun/metrics/assembly_summary.tsv` as the current assembly decision point for the 3 strongest `Vibrio vulnificus` candidates.
- Do not move these filtered assemblies directly into ANI, annotation, or virulence-gene mining yet, because scaffold totals remain inflated at about `13.5 Mb`, `11.0 Mb`, and `10.1 Mb`, still well above an isolate-scale `5.2 Mb` genome.
- Prioritize a controlled subsampling test on the filtered paired FASTQ files for `Buck_BS0607_9_WKDL250009588-1A_233TFCLT4_L7`, `Buck_CB0707_82_WKDL250009588-1A_233TFCLT4_L7`, and `Buck_NB0507_8_WKDL250009588-1A_233TFCLT4_L7`.
- Build a new stage-specific workflow that subsamples each filtered read pair set to approximate `25x`, `50x`, and `100x` coverage assuming a `5.2 Mb` genome, while preserving read pairing and writing all outputs into a new dedicated stage directory.
- Use approximate retained-pair targets of about `436,242` pairs for `25x`, `872,483` pairs for `50x`, and `1,744,966` pairs for `100x` if trimmed read lengths stay near `149 bp`.
- After subsampling, run `SPAdes --isolate` separately on each depth level for each of the 3 samples and save all manifests, parameters, and completion checks in the new stage directory rather than reusing `assembly_filtered_isolate_rerun/`.
- Compare the subsampled assembly summaries against `assembly_filtered_isolate_rerun/metrics/assembly_summary.tsv`, `assembly_isolate_rerun/metrics/assembly_summary.tsv`, and `assembly/metrics/assembly_summary.tsv`, focusing on total bases, contig and scaffold counts, N50, longest scaffold, and whether the assemblies move closer to the expected isolate genome size.
- Treat `Buck_BS0607_9_WKDL250009588-1A_233TFCLT4_L7` as the highest-risk sample in the subsampling test, because its filtered SPAdes log still reports unreliable k-mer model warnings even after Kraken2-guided filtering.
- Keep `Buck_BI0607_2_WKDL250009588-1A_233TFCLT4_L7` and `Buck_NB0507_14_WKDL250009588-1A_233TFCLT4_L7` out of this focused `Vibrio vulnificus` subsampling path, because the saved Kraken2 and alignment evidence still does not support them as comparably clean `Vibrio vulnificus` isolates.

## 2026-04-28 Kraken2-guided Vibrio filtering prepared

- Submit `sbatch --array=0-2 scripts/kraken2_vibrio_filter_array.slurm` to retain only Kraken2-classified `Vibrio` genus-or-below read pairs for `Buck_BS0607_9_WKDL250009588-1A_233TFCLT4_L7`, `Buck_CB0707_82_WKDL250009588-1A_233TFCLT4_L7`, and `Buck_NB0507_8_WKDL250009588-1A_233TFCLT4_L7`.
- After the filtering array completes, submit `sbatch --export=ALL,KRAKEN2_VIBRIO_FILTER_MODE=summary scripts/kraken2_vibrio_filter_array.slurm` to generate `kraken2_vibrio_read_filtering/metrics/kraken2_vibrio_filtering_summary.tsv`.
- Review retained-pair counts and retained percentages before rerunning SPAdes, because a very low retained fraction would indicate that the Kraken2-guided narrowing step may be too aggressive for one or more samples.
- If the retained-read summary looks reasonable, submit `sbatch --export=ALL,MANIFEST_FILE=configs/assembly_manifest_vulnificus_candidates_filtered.tsv,STAGE_DIR=assembly_filtered_isolate_rerun --array=0-2 scripts/spades_assembly_array.slurm`.
- After the filtered-read assembly array completes, submit `sbatch --export=ALL,SPADES_MODE=summary,MANIFEST_FILE=configs/assembly_manifest_vulnificus_candidates_filtered.tsv,STAGE_DIR=assembly_filtered_isolate_rerun scripts/spades_assembly_array.slurm`.
- Compare `assembly_filtered_isolate_rerun/metrics/assembly_summary.tsv` against both `assembly/metrics/assembly_summary.tsv` and `assembly_isolate_rerun/metrics/assembly_summary.tsv`, focusing on total assembly size, contig count, scaffold count, and N50 before deciding which assemblies should feed ANI and downstream annotation.

## 2026-03-27 FastQC extraction and interpretation

- Build a reusable SLURM array script for paired-end trimming with adapter clipping and quality-tail trimming.
- Preserve read pairing and write trimmed outputs plus stdout/stderr logs into new step-specific directories.
- After trimming, rerun FastQC and compare reverse-read PolyG, GC-content, and overrepresented-sequence behavior before proceeding to SPAdes.

## 2026-03-28 Trimmomatic ready for submission

- Submit `/work/VibrioVulnificus/gbuck/20260105_Buck-wgs/scripts/trimmomatic_array.slurm` with `sbatch --array=0-5` so each copied sample pair is trimmed once.
- Check job status and the first SLURM stdout/stderr files in `/work/VibrioVulnificus/gbuck/20260105_Buck-wgs/trimmomatic/logs/slurm` within 1-2 minutes of submission.
- Verify that paired and unpaired outputs are written for each sample under the `trimmomatic` step directory before starting post-trim FastQC.
- Run FastQC on the trimmed paired reads and compare reverse-read PolyG, per-base quality, and adapter content against the pre-trim FastQC review.
## 2026-04-09 Post-trim FastQC extraction and interpretation

- Build a reusable SLURM assembly workflow for the six trimmed paired-end samples, preferably as an array job with per-sample stdout/stderr logs.
- Run SPAdes on `trimmomatic/trimmed_reads/*_paired.fq.gz` and capture assembly metrics into a new step-specific directory.
- Review assembly size, contig count, N50, and coverage-related metrics before proceeding to annotation and gene-target analysis.

## 2026-04-12 Alignment review completed

- Prioritize de novo assembly on all 6 trimmed paired samples because reference-based alignment rates vary sharply across isolates, from `1.05%` to `88.12%`.
- Treat `Buck_BI0607_2_WKDL250009588-1A_233TFCLT4_L7` and `Buck_NB0507_14_WKDL250009588-1A_233TFCLT4_L7` as reference-mismatch outliers because they show both low mapped-read percentages and very poor proper-pairing rates against the current `Vibrio vulnificus` reference.
- Build additional reference-alignment tests against other candidate Vibrio species, especially `Vibrio alginolyticus` and `Vibrio parahaemolyticus`, to determine whether the poorly paired samples map more cleanly to a different species-level reference.
- Compare mapped percentage, properly paired percentage, and contig-level `idxstats` distributions across the alternative references before deciding whether those samples belong in the same downstream reference-based analysis set.
- If reference-based analysis continues for the strongest current matches, start with `Buck_BS0607_9_WKDL250009588-1A_233TFCLT4_L7`, `Buck_CB0707_82_WKDL250009588-1A_233TFCLT4_L7`, and `Buck_NB0507_8_WKDL250009588-1A_233TFCLT4_L7`, which all show high mapping and strong proper-pairing against the present reference.
- Submit or prepare the SPAdes stage next, keeping outputs in a new assembly-specific directory and documenting all parameters used.

## 2026-04-13 Multi-reference alignment review completed

- Use `multi_reference_alignment/metrics/multi_reference_alignment_summary.tsv` and `multi_reference_alignment/metrics/multi_reference_alignment_mapped_pct_matrix.tsv` as the decision point for the next biological split in the workflow.
- Prioritize de novo assembly for all 6 trimmed paired samples so downstream annotation, gene mining, and phylogenetics do not depend on a single reference species assumption.
- Treat `Buck_BS0607_9_WKDL250009588-1A_233TFCLT4_L7`, `Buck_CB0707_82_WKDL250009588-1A_233TFCLT4_L7`, `Buck_NB0507_8_WKDL250009588-1A_233TFCLT4_L7`, and likely `Buck_BI0607_1_WKDL250009588-1A_233TFCLT4_L7` as the strongest current `Vibrio vulnificus` candidates for any optional follow-up reference-based analysis.
- Treat `Buck_NB0507_14_WKDL250009588-1A_233TFCLT4_L7` as a likely non-`Vibrio vulnificus` isolate or mixed-signal sample because it maps best to `Vibrio alginolyticus` rather than the current `Vibrio vulnificus` reference.
- Flag `Buck_BI0607_2_WKDL250009588-1A_233TFCLT4_L7` for extra scrutiny during assembly and annotation because its mapped-read percentage stays near `1%` across all tested references, consistent with severe reference mismatch, contamination, or low-complexity data.
- Prepare the SPAdes stage next in a new assembly-specific directory with a reusable SLURM script, saved parameters, and an explicit manifest so the step is ready for cluster submission without running heavy work on the login node.

## 2026-04-14 Kraken2 bacteria database prepared for submission

- Stage a Singularity image with `kraken2-build` available and submit `scripts/kraken2_build_bacterial_db.slurm` from the project root when cluster resources and storage quota are confirmed.
- Review `kraken2_db/README.md` before submission and adjust `KRAKEN2_SIF`, `MIN_PROJECT_FREE_GB`, `MIN_TMP_FREE_GB`, or `KRAKEN2_CLEAN_AFTER_BUILD` only if local HPC policy or quota requires different guardrails.
- After the build finishes, confirm that `kraken2_db/db/hash.k2d`, `kraken2_db/db/opts.k2d`, and `kraken2_db/db/taxo.k2d` exist and inspect the small text records in `kraken2_db/metadata/` for recorded parameters and disk-usage snapshots.
- Use the completed Kraken2 database as a broader taxonomic check for the ambiguous isolates, especially `Buck_NB0507_14_WKDL250009588-1A_233TFCLT4_L7` and `Buck_BI0607_2_WKDL250009588-1A_233TFCLT4_L7`, while continuing to prepare the SPAdes stage in parallel.

## 2026-04-17 Kraken2 database build verified

- Treat the Kraken2 bacteria database as ready for downstream classification because `kraken2_db/db/hash.k2d`, `kraken2_db/db/opts.k2d`, and `kraken2_db/db/taxo.k2d` now exist and the successful job `1319269` completed end-to-end.
- Use the database first on the ambiguous isolates, especially `Buck_BI0607_2_WKDL250009588-1A_233TFCLT4_L7` and `Buck_NB0507_14_WKDL250009588-1A_233TFCLT4_L7`, to test whether a broader bacterial taxonomic screen clarifies the weak or conflicting alignment results.
- Keep `kraken2_db/metadata/kraken2_build_verification_2026-04-17.md` with the run records, because the successful build still logged one transient FTP fetch failure and two gzip-corrupt downloaded genome files during library processing.
- Rebuild the database only if downstream Kraken2 results suggest the missing or corrupt source genomes are likely to affect interpretation; otherwise keep momentum and proceed to sample classification plus assembly preparation.
- Continue preparing the SPAdes assembly stage in parallel so assembly, annotation, and gene-mining work do not wait on further database rebuilding unless the classification results justify it.

## 2026-04-17 Post-Kraken2 summary decision point

- Use `kraken2_classification/metrics/kraken2_classification_summary.tsv` together with `multi_reference_alignment/metrics/multi_reference_alignment_summary.tsv` as the current project-level split point before assembly.
- Prioritize SPAdes preparation for all 6 trimmed paired samples so taxonomic interpretation does not rely only on read-level classifiers or a small reference panel.
- Treat `Buck_BS0607_9_WKDL250009588-1A_233TFCLT4_L7`, `Buck_CB0707_82_WKDL250009588-1A_233TFCLT4_L7`, and `Buck_NB0507_8_WKDL250009588-1A_233TFCLT4_L7` as the strongest current `Vibrio vulnificus` candidates for downstream annotation and virulence-gene review.
- Carry `Buck_BI0607_1_WKDL250009588-1A_233TFCLT4_L7` forward as a likely non-`vulnificus Vibrio` isolate because Kraken2 now favors `Vibrio cidicii` over `Vibrio vulnificus`.
- Carry `Buck_NB0507_14_WKDL250009588-1A_233TFCLT4_L7` forward as a `Vibrio` sample with unresolved species identity because both reference alignment and Kraken2 remain mixed at the species level.
- Carry `Buck_BI0607_2_WKDL250009588-1A_233TFCLT4_L7` forward as the highest-priority contamination or mislabeling check because it remains a severe outlier in alignment and now classifies mainly to `Bacillus` rather than `Vibrio`.
- Before assembly submission, add a reusable SPAdes manifest plus SLURM script, define assembly output directories, and record expected metrics to verify completion without running heavy work on the login node.

## 2026-04-18 SPAdes stage prepared for submission

- Submit `scripts/spades_assembly_array.slurm` with `sbatch --array=0-5` so each trimmed paired sample assembles once into `assembly/assemblies/<sample_id>/`.
- Confirm within 1-2 minutes that the array has started cleanly by checking `assembly/logs/slurm/` for the first stdout/stderr files and verifying that each task resolved the SPAdes executable correctly on the cluster.
- After the array completes, submit `sbatch --export=ALL,SPADES_MODE=summary scripts/spades_assembly_array.slurm` to generate `assembly/metrics/assembly_summary.tsv`.
- Review assembly size, contig count, scaffold count, N50, longest contig, and GC percentage before moving into annotation and gene-target analysis.

- Keep `Buck_BI0607_2_WKDL250009588-1A_233TFCLT4_L7` flagged as the highest-scrutiny assembly for contamination or non-target biology during post-assembly interpretation.

## 2026-04-18 ANI stage prepared for submission

- After `assembly/assemblies/<sample_id>/contigs.fasta` exists for all 6 samples, submit `scripts/fastani_array.slurm` with `sbatch --array=0-5` so each assembled genome is compared once against the saved reference set.
- Confirm within 1-2 minutes that the ANI array has started cleanly by checking `ani/logs/slurm/` and verifying that each task resolved `containers/fastani_latest.sif` or the intended override container cleanly on the cluster.
- After the array completes, submit `sbatch --export=ALL,ANI_MODE=summary scripts/fastani_array.slurm` to generate `ani/metrics/ani_summary.tsv` and `ani/metrics/ani_matrix.tsv`.
- Use ANI values near or above `95-96%` against `v_vulnificus` as the strongest assembly-level support for likely `Vibrio vulnificus`.
- Treat samples with species-level ANI to a different reference as likely other `Vibrio` species, and treat sub-threshold or no-hit samples as outliers or unresolved pending broader post-assembly review.

## 2026-04-20 Assembly rerun decision point

- Prioritize an isolate-oriented SPAdes rerun for only `Buck_BS0607_9_WKDL250009588-1A_233TFCLT4_L7`, `Buck_CB0707_82_WKDL250009588-1A_233TFCLT4_L7`, and `Buck_NB0507_8_WKDL250009588-1A_233TFCLT4_L7`, because they remain the strongest current `Vibrio vulnificus` candidates across Kraken2 and reference alignment.
- Keep `Buck_BI0607_2_WKDL250009588-1A_233TFCLT4_L7` out of the main `Vibrio vulnificus` rerun path because the combined Kraken2 and alignment evidence still supports contamination, mislabeling, or non-target biology.
- Keep `Buck_NB0507_14_WKDL250009588-1A_233TFCLT4_L7` out of the focused rerun because it remains a mixed or unresolved `Vibrio` sample with stronger support for non-`vulnificus` identity than for `Vibrio vulnificus`.
- Submit the rerun with `sbatch --export=ALL,MANIFEST_FILE=configs/assembly_manifest_vulnificus_candidates.tsv,STAGE_DIR=assembly_isolate_rerun --array=0-2 scripts/spades_assembly_array.slurm`.
- Confirm within 1-2 minutes that `assembly_isolate_rerun/logs/slurm/` contains clean startup logs showing the intended manifest, stage directory, and `--isolate` extra argument.
- After the rerun completes, submit `sbatch --export=ALL,SPADES_MODE=summary,MANIFEST_FILE=configs/assembly_manifest_vulnificus_candidates.tsv,STAGE_DIR=assembly_isolate_rerun scripts/spades_assembly_array.slurm`.
- Compare `assembly_isolate_rerun/metrics/assembly_summary.tsv` against the original `assembly/metrics/assembly_summary.tsv`, focusing on total assembly size, contig count, scaffold count, N50, and the number of sequences at least `1000 bp` before deciding whether ANI and annotation should use the rerun outputs.
## 2026-05-05 SNP phylogeny branch ready for manual submission

- Review `snp_phylogeny/README.md` and `configs/snp_manifest.tsv` before submitting any cluster jobs.
- Run `bash scripts/prepare_snp_reference.sh` from the project root to validate the existing ATCC 27562 reference indexes; this should mostly report that indexes already exist.
- Submit BWA alignment only when ready with `sbatch --array=0-2 scripts/bwa_snp_align_array.slurm`.
- After all three alignment tasks finish, validate `snp_phylogeny/bam/*.sorted.bam`, `.bai`, and `.flagstat.txt` before submitting FreeBayes.
- Submit FreeBayes only after BAM validation with `sbatch --array=0-2 scripts/freebayes_snp_call_array.slurm`.
- After all three VCFs exist, build the first-pass core SNP alignment with `python3 scripts/filter_snps_and_build_alignment.py`, then build the approximate ML tree with `bash scripts/build_snp_fasttree.sh`.
- Interpret the first-pass tree only as a within-project comparison of the three confirmed *Vibrio vulnificus* isolates; do not add Mullis et al. data until the external-data comparison branch is explicitly designed.

## 2026-05-05 Ambiguous isolate taxonomic-filtering branch ready for manual submission

- Review `ambiguous_isolate_resolution/taxonomic_filtering/README.md` and `configs/taxon_filter_manifest.tsv` before submitting any cluster jobs.
- Submit the filtering array only when ready with `sbatch --array=0-2 scripts/filter_taxon_reads_array.slurm`; this uses existing Kraken2 per-read outputs and does not rerun Kraken2.
- After filtering finishes, inspect `ambiguous_isolate_resolution/taxonomic_filtering/metrics/*.filter_summary.tsv` and confirm retained read-pair counts before downsampling.
- Submit downsampling with `sbatch --array=0-2 scripts/downsample_taxon_filtered_reads_array.slurm`, then submit reassembly with `sbatch --array=0-2 scripts/spades_taxon_filtered_array.slurm`.
- After SPAdes finishes, run `python3 scripts/summarize_taxon_filtered_assemblies.py` and interpret whether each assembly collapses toward a plausible 4-6 Mb bacterial genome size.

## 2026-05-05 Mullis 2019 expanded reference scaffold ready for manual download

- Review `reference/expanded_vv/README.md` and `reference/expanded_vv/metadata/mullis2019_genome_downloads.tsv` before downloading external genomes.
- Download the resolved Mullis et al. 2019 genomes only when ready with `bash scripts/download_mullis2019_genomes.sh`.
- Validate the expanded reference scaffold and downloaded gzip files with `bash scripts/validate_mullis2019_genomes.sh`.
- Keep the expanded set under `reference/expanded_vv/`; do not mix these genomes into the current main `reference/` root or the active 3-isolate SNP pipeline.

## 2026-05-26 Mullis 2019 FastANI validation manifest ready

- Use `configs/ani_reference_manifest_mullis2019_plus_buck_atcc.tsv` as the FastANI reference manifest when comparing the selected Buck assemblies against the downloaded Mullis et al. 2019 genomes, the 3 Buck validation assemblies, and ATCC 27562.
- For the current best 3 Buck assemblies, submit the comparison as a separate stage so older ANI outputs stay untouched: `sbatch --export=ALL,STAGE_DIR=ani/mullis2019_plus_buck_atcc_validation,QUERY_MANIFEST=configs/ani_query_manifest_subsampled_best_assemblies.tsv,REFERENCE_MANIFEST=configs/ani_reference_manifest_mullis2019_plus_buck_atcc.tsv --array=0-2 scripts/fastani_array.slurm`.
- After the array completes, summarize the same stage with `sbatch --export=ALL,ANI_MODE=summary,STAGE_DIR=ani/mullis2019_plus_buck_atcc_validation,QUERY_MANIFEST=configs/ani_query_manifest_subsampled_best_assemblies.tsv,REFERENCE_MANIFEST=configs/ani_reference_manifest_mullis2019_plus_buck_atcc.tsv scripts/fastani_array.slurm`.
- Interpret the summary cautiously: the current generic FastANI summarizer labels only reference ID `v_vulnificus` as likely *Vibrio vulnificus*, so Mullis-specific best hits should be read from `best_reference_id`, `best_ani_pct`, and the raw ANI values rather than the generic `species_interpretation` label.

## 2026-05-27 Expanded RAxML-NG figure ready for review

- Review `phylogeny/expanded_vv_46/tree/raxmlng/expanded_vv_46_raxml_tree.pdf` or `.png` for final visual approval before using it in reports or manuscripts.
- Keep using `scripts/plot_expanded_vv_raxml_tree.R` to regenerate the figure if tree rooting, metadata, VCG calls, or isolate inclusion changes.

## 2026-05-27 Expanded 46-genome vcg-marker workflow ready for compute execution

- Review `phylogeny/expanded_vv_46/vcg_tree/README.md` before running the vcg-marker workflow.
- Run BLAST mining, MAFFT, and FastTree only in a SLURM batch job or interactive compute allocation, not on the login node.
- Execute the workflow stepwise with `bash scripts/mine_expanded_vv_vcg.sh`, `bash scripts/extract_expanded_vv_vcg_sequences.sh`, `bash scripts/align_expanded_vv_vcg_mafft.sh`, `bash scripts/build_expanded_vv_vcg_fasttree.sh`, then `module load R/gcc11/4.4.0` and `Rscript scripts/plot_expanded_vv_vcg_tree.R`.
- Submit the full workflow directly with `sbatch scripts/run_expanded_vv_vcg_tree_workflow.slurm`, or run `bash scripts/run_expanded_vv_vcg_tree_workflow.sh` inside an appropriate compute allocation.
- After mining, inspect `phylogeny/expanded_vv_46/vcg_tree/metadata/expanded_vv_46_vcg_calls.tsv` to confirm the known Buck calls are preserved: `BS0607_9 = vcgE`, `CB0707_82 = vcgC`, and `NB0507_8 = vcgE`.
- Compare `phylogeny/expanded_vv_46/vcg_tree/figures/expanded_vv_46_vcg_tree.pdf` against `phylogeny/expanded_vv_46/tree/raxmlng/expanded_vv_46_raxml_tree.pdf` to distinguish vcg-marker grouping from whole-genome relatedness.

## Reference accession intake workflow

- Treat `configs/reference_sequence_manifest.tsv` as the current project-wide dictionary of reference sequences available under `reference/`.
- Current non-Mullis/non-core reference additions include *Vibrio vulnificus*, *Vibrio parahaemolyticus*, *Vibrio alginolyticus*, *Vibrio diabolicus*, *Vibrio ostreicida*, *Vibrio cidicii*, and *Vibrio navarrensis* genomes in species-specific directories under `reference/`.
- For each new accession, confirm the accession metadata against NCBI before downloading, then place outputs in a clearly named subdirectory under `reference/` rather than mixing new files into existing stages.
- After each new reference download, update `configs/reference_sequence_manifest.tsv` with a stable `reference_id`, relative FASTA path, reference format, and provenance note.
- Run `bash scripts/validate_reference_manifest.sh` after each manifest update to verify paths, gzip integrity, and indexes for plain FASTA files.

## ANI matrix heatmap workflow ready for manual submission

- Review `ani/reference_panel_matrix/README.md` before submitting jobs.
- Resubmit the repaired full reference-panel-plus-six-Buck matrix after failed job `1465273` with `sbatch --export=ALL,STAGE_DIR=ani/reference_panel_plus_unknown_matrix,QUERY_MANIFEST=configs/reference_sequence_manifest.tsv,REFERENCE_MANIFEST=configs/reference_sequence_manifest.tsv,EXTRA_QUERY_MANIFEST=configs/ani_unknown_query_manifest.tsv,EXTRA_REFERENCE_MANIFEST=configs/ani_unknown_query_manifest.tsv --array=0-81 scripts/fastani_matrix_array.slurm`.
- Confirm within 1-2 minutes that the new array logs no longer report `reference_list_file: unbound variable` and that raw FastANI TSV files begin appearing in `ani/reference_panel_plus_unknown_matrix/outputs/`.
- Use the same runner to run the focused six-Buck-vs-reference-panel matrix as `ani/unknown_vs_reference_panel/`.
- After each FastANI array completes, run the `ANI_MODE=matrix` summary submission, then render heatmaps with `scripts/plot_fastani_matrix_heatmap.R`.
