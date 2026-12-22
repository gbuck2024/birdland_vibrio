#!/usr/bin/env Rscript
# Plot a separate 92-genome Mash PCoA using the same cmdscale/ggplot2 approach
# as scripts/plot_multispecies_mash_pcoa.R. Run after distance summarization.
suppressPackageStartupMessages({
  if (!requireNamespace("ggplot2", quietly = TRUE) ||
      !requireNamespace("ggrepel", quietly = TRUE))
    stop("ggplot2 and ggrepel are required")
})
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L) stop("Usage: Rscript scripts/plot_bi0607_2_mash_ordination.R STAGE_DIR")
stage <- args[[1]]
panel_path <- file.path(stage, "metadata/panel.tsv")
matrix_path <- file.path(stage, "metrics/mash_distance_matrix.tsv")
pair_path <- file.path(stage, "metrics/pairwise_distances.tsv")
focus_path <- file.path(stage, "metrics/focus_pairwise_distances.tsv")
selected_path <- file.path(stage, "metadata/selected_inputs.tsv")
for (path in c(panel_path, matrix_path, pair_path, focus_path, selected_path))
  if (!file.exists(path) || file.info(path)$size == 0) stop("Missing input: ", path)
figures <- file.path(stage, "figures")
dir.create(figures, recursive = TRUE, showWarnings = FALSE)
outputs <- c(file.path(stage, "metrics/pcoa_coordinates.tsv"),
             file.path(stage, "metrics/ordination_eigenvalues.tsv"),
             file.path(stage, "methodology_report.md"),
             unlist(lapply(c("all_genomes_pcoa", "bi0607_2_focus_pcoa", "bi0607_2_focus_distances"),
                           function(x) file.path(figures, paste0(x, c(".pdf", ".svg", ".png"))))))
if (any(file.exists(outputs))) stop("One or more ordination outputs exist; refusing replacement")

panel <- read.delim(panel_path, check.names = FALSE, stringsAsFactors = FALSE)
dm <- read.delim(matrix_path, row.names = 1, check.names = FALSE)
ids <- panel$genome_id
if (nrow(panel) != 92L || anyDuplicated(ids) || !identical(rownames(dm), ids) ||
    !identical(colnames(dm), ids)) stop("Panel and matrix IDs/order disagree")
d <- as.matrix(dm)
storage.mode(d) <- "double"
if (anyNA(d) || any(!is.finite(d)) || any(d < 0) || max(abs(d - t(d))) > 1e-8 ||
    max(abs(diag(d))) > 1e-8) stop("Invalid symmetric Mash distance matrix")
ordination <- cmdscale(as.dist(d), k = 2L, eig = TRUE, add = FALSE)
eig <- ordination$eig
if (length(eig) < 2L || any(!is.finite(eig)) || any(eig[1:2] <= 0))
  stop("PCoA lacks two positive axes")
positive_sum <- sum(eig[eig > 1e-12])
variance <- 100 * eig[1:2] / positive_sum
negative <- eig[eig < -1e-12]
negative_share <- 100 * sum(abs(negative)) / sum(abs(eig))
coords <- data.frame(panel, pcoa1 = ordination$points[, 1],
                     pcoa2 = ordination$points[, 2], stringsAsFactors = FALSE)
ref <- coords$source_group == "NCBI reference"
species_from_path <- function(path) {
  match <- regmatches(path, regexpr("v_[a-z]+", path))
  if (!nzchar(match)) stop("Cannot read reference species from ", path)
  paste0("V. ", sub("^v_", "", match))
}
coords$reference_species <- ""
coords$reference_species[ref] <- vapply(coords$genome_fasta[ref], species_from_path, "")
coords$plot_group <- ifelse(coords$source_group %in% c("Buck isolate", "SRR isolate"),
                            "Our Buck / SRA", ifelse(coords$source_group == "Mullis reference",
                            "Mullis et al. (2019)", ifelse(coords$source_group == "BI0607_2 condition",
                            "BI0607_2 conditions", ifelse(coords$source_group == "Bacillus reference",
                            "B. paralicheniformis comparator", coords$reference_species))))
palette <- c("Our Buck / SRA" = "#C62828", "BI0607_2 conditions" = "#D22875",
             "Mullis et al. (2019)" = "#6A3D9A",
             "B. paralicheniformis comparator" = "#263238",
             "V. alginolyticus" = "#D18A00", "V. cidicii" = "#007F86",
             "V. diabolicus" = "#208B57", "V. navarrensis" = "#B75A82",
             "V. ostreicida" = "#7B8236", "V. parahaemolyticus" = "#2C69BC",
             "V. vulnificus" = "#8B5A2B")
shapes <- c("Buck isolate" = 16, "SRR isolate" = 17,
            "Mullis reference" = 15, "NCBI reference" = 21,
            "BI0607_2 condition" = 18, "Bacillus reference" = 8)
if (any(!coords$plot_group %in% names(palette)) ||
    any(!coords$source_group %in% names(shapes))) stop("Unexpected plot group")
coords$plot_group <- factor(coords$plot_group, levels = names(palette))
coords$source_group <- factor(coords$source_group, levels = names(shapes))
coords$highlight <- coords$genome_id == "mullis2019_18023"
write.table(coords[, c("genome_id", "display_label", "source_group", "plot_group",
                       "reference_species", "genome_fasta", "highlight", "pcoa1", "pcoa2")],
            outputs[1], sep = "\t", quote = FALSE, row.names = FALSE, na = "")
write.table(data.frame(axis = seq_along(eig), eigenvalue = eig,
                       sign = ifelse(eig > 1e-12, "positive", ifelse(eig < -1e-12,
                                      "negative", "near_zero")),
                       fraction_of_positive_sum_pct = ifelse(eig > 0, 100 * eig / positive_sum, NA)),
            outputs[2], sep = "\t", quote = FALSE, row.names = FALSE, na = "")

# Preserve every name with the established PCoA styling. The dense V. vulnificus
# group gets spaced callouts; all other labels use ggrepel leader lines.
crowded <- coords$source_group == "Mullis reference" |
  coords$reference_species == "V. vulnificus" |
  coords$genome_id %in% c("Buck_BS0607_9", "Buck_CB0707_82", "Buck_NB0507_8", "SRR37852097_L7")
callout <- coords[crowded, ]
callout <- callout[order(callout$pcoa2, callout$genome_id), ]
callout$side <- rep(c("left", "right"), length.out = nrow(callout))
center <- median(callout$pcoa1)
callout$label_x <- ifelse(callout$side == "left", center - 0.042, center + 0.042)
callout$label_hjust <- ifelse(callout$side == "left", 1, 0)
callout$label_y <- ave(seq_len(nrow(callout)), callout$side,
                       FUN = function(i) seq(max(callout$pcoa2) + 0.036,
                                              min(callout$pcoa2) - 0.036,
                                              length.out = length(i)))
set.seed(20261222)
base_theme <- ggplot2::theme_classic(base_size = 12) +
  ggplot2::theme(plot.title = ggplot2::element_text(face = "bold", size = 18),
                 legend.position = "bottom", legend.box = "vertical",
                 legend.title = ggplot2::element_text(face = "bold"),
                 plot.caption = ggplot2::element_text(size = 9, hjust = 0),
                 plot.margin = ggplot2::margin(15, 25, 15, 15))
main <- ggplot2::ggplot(coords, ggplot2::aes(pcoa1, pcoa2)) +
  ggplot2::geom_hline(yintercept = 0, colour = "#DDDDDD", linewidth = 0.25) +
  ggplot2::geom_vline(xintercept = 0, colour = "#DDDDDD", linewidth = 0.25) +
  ggplot2::geom_segment(data = callout,
                        ggplot2::aes(xend = label_x, yend = label_y),
                        linewidth = 0.2, colour = "#A6A6A6") +
  ggplot2::geom_point(ggplot2::aes(colour = plot_group, shape = source_group),
                      size = 3.1, stroke = 0.65) +
  ggplot2::geom_point(data = coords[coords$highlight, ], shape = 21,
                      fill = NA, colour = "#E8B300", size = 7, stroke = 1.2) +
  ggplot2::geom_text(data = callout,
                     ggplot2::aes(x = label_x, y = label_y,
                                  label = display_label, hjust = label_hjust),
                     colour = "#222222", size = 2.8) +
  ggrepel::geom_text_repel(data = coords[!crowded, ],
                          ggplot2::aes(label = display_label), colour = "#222222",
                          size = 2.9, box.padding = 0.5, point.padding = 0.25,
                          min.segment.length = 0, segment.colour = "#888888",
                          segment.size = 0.25, max.overlaps = Inf, force = 2,
                          max.iter = 200000, max.time = 45, seed = 20261222) +
  ggplot2::scale_colour_manual(values = palette, drop = FALSE,
                               name = "Genome set / reference species") +
  ggplot2::scale_shape_manual(values = shapes, drop = FALSE, name = "Source") +
  ggplot2::coord_equal(clip = "off") +
  ggplot2::labs(title = "BI0607_2 assembly conditions in the expanded Mash panel",
                subtitle = "87 saved Vibrio-panel genomes + four related BI0607_2 assemblies + one Bacillus comparator",
                x = sprintf("PCoA 1 (%.1f%% of positive eigenvalue sum)", variance[1]),
                y = sprintf("PCoA 2 (%.1f%% of positive eigenvalue sum)", variance[2]),
                caption = "Mash k=21, sketch size=10,000. Gold ring: historical Mullis 18023.\nBI0607_2 conditions are technical comparisons from one sequencing run; ordination is exploratory.") +
  base_theme +
  ggplot2::guides(colour = ggplot2::guide_legend(nrow = 2, byrow = TRUE),
                  shape = ggplot2::guide_legend(nrow = 1))

focus_ids <- c("BI0607_2_original", "BI0607_2_25x", "BI0607_2_50x", "BI0607_2_100x",
               "b_paralicheniformis_atcc_9945a", "mullis2019_18023")
focus <- coords[match(focus_ids, coords$genome_id), ]
if (anyNA(focus$genome_id)) stop("A focus genome is absent")
focus_plot <- ggplot2::ggplot(coords, ggplot2::aes(pcoa1, pcoa2)) +
  ggplot2::geom_point(colour = "#D3D8DC", size = 2) +
  ggplot2::geom_point(data = focus, ggplot2::aes(colour = plot_group, shape = source_group),
                      size = 5, stroke = 1) +
  ggplot2::geom_point(data = focus[focus$highlight, ], shape = 21, fill = NA,
                      colour = "#E8B300", size = 9, stroke = 1.3) +
  ggrepel::geom_label_repel(data = focus, ggplot2::aes(label = display_label),
                           size = 4.1, fill = "white", label.size = 0.2,
                           box.padding = 0.8, point.padding = 0.5,
                           max.overlaps = Inf, seed = 20261222) +
  ggplot2::scale_colour_manual(values = palette, drop = FALSE, guide = "none") +
  ggplot2::scale_shape_manual(values = shapes, drop = FALSE, guide = "none") +
  ggplot2::coord_equal(clip = "off") +
  ggplot2::labs(title = "BI0607_2 conditions and two named comparators",
                subtitle = "Positions use the same 92-genome PCoA axes; remaining genomes are gray",
                x = sprintf("PCoA 1 (%.1f%%)", variance[1]),
                y = sprintf("PCoA 2 (%.1f%%)", variance[2]),
                caption = "Four BI0607_2 assemblies derive from one sequencing run. Gold ring marks historical Mullis 18023.") +
  base_theme

pairs <- read.delim(pair_path, stringsAsFactors = FALSE)
ii <- match(paste(rep(focus_ids, each = length(focus_ids)), rep(focus_ids, times = length(focus_ids))),
            paste(pairs$query_id, pairs$reference_id))
if (anyNA(ii)) stop("Missing focus distance pairs")
heat <- pairs[ii, ]
heat$query_id <- factor(heat$query_id, levels = rev(focus_ids))
heat$reference_id <- factor(heat$reference_id, levels = focus_ids)
heat$cell <- sprintf("%.3f\n%d/%d", heat$mash_distance,
                     heat$shared_hashes, heat$sketch_hashes)
heat_plot <- ggplot2::ggplot(heat, ggplot2::aes(reference_id, query_id, fill = mash_distance)) +
  ggplot2::geom_tile(colour = "white", linewidth = 1) +
  ggplot2::geom_text(ggplot2::aes(label = cell), size = 3.5, lineheight = 0.85) +
  ggplot2::scale_fill_gradient(low = "#F7FBFF", high = "#B2182B", name = "Mash distance") +
  ggplot2::coord_equal() +
  ggplot2::labs(title = "BI0607_2 and comparator Mash distances",
                subtitle = "Cell text: Mash distance and shared sketch hashes / compared sketch hashes",
                x = NULL, y = NULL,
                caption = "Historical Mullis 18023 is a comparison label, not a confirmed matching isolate.\nA zero shared-hash count or distance near 1 limits fine-scale interpretation.") +
  ggplot2::theme_minimal(base_size = 12) +
  ggplot2::theme(axis.text.x = ggplot2::element_text(angle = 30, hjust = 1),
                 plot.title = ggplot2::element_text(face = "bold"),
                 panel.grid = ggplot2::element_blank())

save_three <- function(plot, stem, width, height) {
  ggplot2::ggsave(file.path(figures, paste0(stem, ".pdf")), plot,
                  width = width, height = height, units = "in", device = grDevices::cairo_pdf)
  ggplot2::ggsave(file.path(figures, paste0(stem, ".svg")), plot,
                  width = width, height = height, units = "in", device = grDevices::svg)
  ggplot2::ggsave(file.path(figures, paste0(stem, ".png")), plot,
                  width = width, height = height, units = "in", dpi = 300)
}
save_three(main, "all_genomes_pcoa", 24, 18)
save_three(focus_plot, "bi0607_2_focus_pcoa", 13, 9)
save_three(heat_plot, "bi0607_2_focus_distances", 12, 10)

selected <- read.delim(selected_path, stringsAsFactors = FALSE)
if (!identical(selected$condition, c("original", "25x", "50x", "100x")))
  stop("Selected condition order is wrong")
qc <- read.delim(file.path(stage, "metrics/mash_distance_qc.tsv"), stringsAsFactors = FALSE)
qc_value <- function(key) qc$value[match(key, qc$metric)]
named <- function(q, r) {
  x <- pairs[pairs$query_id == q & pairs$reference_id == r, ]
  if (nrow(x) != 1L) stop("Missing named pair: ", q, " / ", r)
  sprintf("%.6f (%d/%d shared hashes)", x$mash_distance, x$shared_hashes, x$sketch_hashes)
}
lines <- c("# BI0607_2 retrospective Mash ordination", "",
  "## Biological question", "",
  "How do four correlated BI0607_2 assemblies from the same sequencing run compare with the saved 87-genome Vibrio panel and the existing *B. paralicheniformis* ATCC 9945a comparator?", "",
  "## Inputs and method", "",
  "- The original 87 genome IDs, paths, and labels were copied in order from `configs/multispecies_mash_panel.tsv`; the original Mash panel and its PCoA outputs were not modified.",
  "- The four BI0607_2 FASTAs and the Bacillus FASTA came from `ani/abrcms_poster/ani/exact_depth_validation_20261112/fixed_reference_coverage_manifest.tsv`; exact-depth measurements came from `metrics/exact_depth_comparison_v2.tsv`.",
  "- Reused the saved 87-genome Mash sketch collection and generated five new sketches with Mash 2.3 (`k=21`, `s=10000`). A combined sketch yielded all 8,464 directional pairs. The base 87-by-87 distances were checked against the saved matrix.",
  "- PCoA uses classical multidimensional scaling (`cmdscale`) on the symmetric Mash distance matrix without a Euclidean correction, matching `scripts/plot_multispecies_mash_pcoa.R`. Axis percentages divide by the sum of positive eigenvalues.",
  "- `mash dist` reports Mash distance, p-value, and shared sketch hashes. The shared-hash denominator is recorded per pair; zero shared hashes and distance saturation are explicitly counted.", "",
  "## Ordination QC", "",
  sprintf("- PCoA axis 1 eigenvalue: %.9g (%.2f%% of positive eigenvalue sum).", eig[1], variance[1]),
  sprintf("- PCoA axis 2 eigenvalue: %.9g (%.2f%% of positive eigenvalue sum).", eig[2], variance[2]),
  sprintf("- Negative eigenvalues: %d; their absolute sum is %.2f%% of the absolute eigenvalue sum.", length(negative), negative_share),
  sprintf("- Zero-shared-hash nonself pairs: %s; distance-one nonself pairs: %s.",
          qc_value("zero_shared_nonself_pairs"), qc_value("distance_one_nonself_pairs")),
  sprintf("- Maximum old-panel distance difference: %s Mash units.", qc_value("max_old_panel_distance_delta")), "",
  "## BI0607_2 observations", "",
  "| Condition | Assembly Mb | Contigs | N50 kb | BUSCO duplicated % | Mash distance to Bacillus (shared hashes) | Mash distance to Mullis 18023 (shared hashes) |",
  "|---|---:|---:|---:|---:|---|---|")
for (j in seq_len(nrow(selected))) {
  x <- selected[j, ]
  lines <- c(lines, sprintf("| %s | %.2f | %d | %.1f | %.2f | %s | %s |",
              x$condition, as.numeric(x$assembly_bp) / 1e6,
              as.integer(x$contigs), as.numeric(x$n50_bp) / 1000,
              as.numeric(x$busco_duplicated_pct),
              named(x$genome_id, "b_paralicheniformis_atcc_9945a"),
              named(x$genome_id, "mullis2019_18023")))
}
lines <- c(lines, "", "## Interpretation and limitations", "",
  "The four BI0607_2 assemblies are technical comparisons of one sequencing run, not independent biological isolates. Mash sketch distance is sensitive to assembly size, fragmentation, contamination, missing sequence, repeated sequence, and sketch collisions; it is neither ANI nor aligned fraction. The original assembly is much larger and more fragmented than the subsampled assemblies, so coordinate shifts may reflect assembly composition and technical processing. A best Mash neighbor or colored point does not establish species identity or contamination origin. The historical Mullis 18023 genome is highlighted for context; shared biological provenance with BI0607_2 is unconfirmed. Negative eigenvalues show that the full Mash matrix is not perfectly Euclidean, so the first two PCoA axes approximate rather than exactly reproduce all pairwise distances. Inspect `focus_pairwise_distances.tsv`, its shared-hash fractions, reciprocal ANI/AF, and assembly QC together.", "",
  "## Output contract", "",
  "`metrics/mash_distance_matrix.tsv` is the validated 92-by-92 matrix; `metrics/pairwise_distances.tsv` has one row per directional pair including shared hashes; `metrics/focus_pairwise_distances.tsv` has the 15 unique focus pairs; `metrics/pcoa_coordinates.tsv` lists all 92 plotted assemblies; `metrics/ordination_eigenvalues.tsv` lists all eigenvalues. `figures/` contains PDF, SVG, and 300-DPI PNG for the labeled global PCoA, focused PCoA, and focus distance heatmap.", "",
  "## Reproduction", "",
  "From the project root: `python3 scripts/prepare_bi0607_2_mash_ordination.py` once to create the manifest, then `sbatch scripts/bi0607_2_mash_ordination.slurm` for the compute stage. The job refuses existing outputs. Use a new stage name if rerunning.")
writeLines(lines, outputs[3])
cat("Created BI0607_2 ordination figures and report\n")
