#!/usr/bin/env Rscript
# Principal coordinate analysis of the saved, complete Mash distance matrix.
# Usage: Rscript scripts/plot_multispecies_mash_pcoa.R OUTPUT_DIR
# Requires R, ggplot2, and ggrepel. Creates a new output directory only.

args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L) stop("Usage: Rscript scripts/plot_multispecies_mash_pcoa.R OUTPUT_DIR")
out_dir <- args[[1L]]
if (file.exists(out_dir)) stop("Output path already exists: ", out_dir)
if (!requireNamespace("ggplot2", quietly = TRUE) ||
    !requireNamespace("ggrepel", quietly = TRUE)) stop("ggplot2 and ggrepel are required")

matrix_path <- "phylogeny/multispecies_mash/metadata/mash_distance_matrix.tsv"
panel_path <- "configs/multispecies_mash_panel.tsv"
buck_path <- "configs/assembly_manifest.tsv"
sra_path <- "configs/assembly_manifest_sra.tsv"
for (path in c(matrix_path, panel_path, buck_path, sra_path)) {
  if (!file.exists(path)) stop("Missing input: ", path)
}

panel <- read.delim(panel_path, check.names = FALSE, stringsAsFactors = FALSE)
if (!identical(names(panel), c("genome_id", "genome_fasta", "source_group", "display_label")))
  stop("Unexpected Mash panel columns")
if (anyDuplicated(panel$genome_id) || anyDuplicated(panel$display_label))
  stop("Mash panel IDs or labels are duplicated")
dm <- read.delim(matrix_path, row.names = 1L, check.names = FALSE)
ids <- panel$genome_id
if (!identical(rownames(dm), ids) || !identical(colnames(dm), ids))
  stop("Matrix rows/columns do not match panel order and IDs")
d <- as.matrix(dm)
storage.mode(d) <- "double"
if (anyNA(d) || any(!is.finite(d)) || any(d < 0) ||
    max(abs(d - t(d))) > 1e-10 || max(abs(diag(d))) > 1e-10)
  stop("Mash matrix must be finite, nonnegative, symmetric, and zero diagonal")

species_from_path <- function(path) {
  hit <- regmatches(path, regexpr("v_[a-z]+", path))
  if (!length(hit) || !nzchar(hit)) stop("Cannot determine reference species from ", path)
  paste0("V. ", sub("^v_", "", hit))
}
panel$reference_species <- ""
ref <- panel$source_group == "NCBI reference"
panel$reference_species[ref] <- vapply(panel$genome_fasta[ref], species_from_path, "")
panel$plot_group <- ifelse(panel$source_group %in% c("Buck isolate", "SRR isolate"),
                           "Our isolates (Buck / SRA)",
                           ifelse(panel$source_group == "Mullis reference", "Mullis et al. (2019)",
                                  panel$reference_species))
if (any(!panel$source_group %in% c("Buck isolate", "SRR isolate", "Mullis reference", "NCBI reference")))
  stop("Unknown source group")
counts <- table(panel$reference_species[ref])
if (!identical(sort(names(counts)), sort(c("V. alginolyticus", "V. cidicii", "V. diabolicus",
                                           "V. navarrensis", "V. ostreicida", "V. parahaemolyticus",
                                           "V. vulnificus")))) stop("Unexpected reference species")
if (any(counts[names(counts) != "V. ostreicida"] != 5L) || counts[["V. ostreicida"]] != 4L)
  stop("Reference counts differ from the recorded 5-per-species panel except 4 V. ostreicida")

ordination <- cmdscale(as.dist(d), k = 2L, eig = TRUE)
eig <- ordination$eig
positive <- eig[eig > 1e-12]
variance <- 100 * eig[1:2] / sum(positive)
coords <- data.frame(genome_id = ids, pcoa1 = ordination$points[, 1],
                     pcoa2 = ordination$points[, 2], row.names = NULL)
plot_data <- cbind(panel, coords[, c("pcoa1", "pcoa2")])

buck <- read.delim(buck_path, stringsAsFactors = FALSE)
sra <- read.delim(sra_path, stringsAsFactors = FALSE)
if (!"sample_id" %in% names(buck) || !"sample_id" %in% names(sra))
  stop("Assembly manifests need sample_id columns")
owned <- data.frame(sample_id = c(buck$sample_id, sra$sample_id),
                    source_group = c(rep("Buck isolate", nrow(buck)), rep("SRR isolate", nrow(sra))),
                    stringsAsFactors = FALSE)
owned$genome_id <- ifelse(owned$source_group == "Buck isolate",
                          sub("_WKDL.*$", "", owned$sample_id), owned$sample_id)
if (anyDuplicated(owned$genome_id)) stop("Owned isolate IDs are duplicated")
ix <- match(owned$genome_id, plot_data$genome_id)
owned$matrix_status <- ifelse(is.na(ix), "excluded_from_existing_Mash_matrix", "included")
owned$assembly_fasta <- ifelse(is.na(ix), "", plot_data$genome_fasta[ix])
owned$pcoa1 <- plot_data$pcoa1[ix]
owned$pcoa2 <- plot_data$pcoa2[ix]
owned$note <- ifelse(is.na(ix) & owned$genome_id == "Buck_BI0607_2",
                    "Vibrio panel excludes this Bacillus-dominated or mixed assembly; see Mash README", "")
if (sum(owned$matrix_status == "included") != 11L || nrow(owned) != 12L)
  stop("Expected 11 plotted and 12 total owned isolates")

palette <- c("Our isolates (Buck / SRA)" = "#C62828",
             "Mullis et al. (2019)" = "#6A3D9A",
             "V. alginolyticus" = "#D18A00", "V. cidicii" = "#007F86",
             "V. diabolicus" = "#208B57", "V. navarrensis" = "#B75A82",
             "V. ostreicida" = "#7B8236", "V. parahaemolyticus" = "#2C69BC",
             "V. vulnificus" = "#8B5A2B")
shape <- c("Buck isolate" = 16, "SRR isolate" = 17,
           "Mullis reference" = 15, "NCBI reference" = 21)
plot_data$plot_group <- factor(plot_data$plot_group, levels = names(palette))
plot_data$source_group <- factor(plot_data$source_group, levels = names(shape))

dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
if (!dir.exists(out_dir)) stop("Could not create output directory")
write.table(plot_data[, c("genome_id", "display_label", "source_group", "plot_group",
                          "reference_species", "genome_fasta", "pcoa1", "pcoa2")],
            file.path(out_dir, "all_genomes_pcoa_coordinates.tsv"), sep = "\t",
            quote = FALSE, row.names = FALSE, na = "")
write.table(owned, file.path(out_dir, "owned_isolates.tsv"), sep = "\t",
            quote = FALSE, row.names = FALSE, na = "")
write.table(data.frame(reference_species = names(counts), n = as.integer(counts)),
            file.path(out_dir, "reference_species_counts.tsv"), sep = "\t",
            quote = FALSE, row.names = FALSE)
write.table(data.frame(axis = c("PCoA 1", "PCoA 2"), eigenvalue = eig[1:2],
                       positive_eigenvalue_fraction_pct = variance),
            file.path(out_dir, "ordination_qc.tsv"), sep = "\t", quote = FALSE, row.names = FALSE)

set.seed(20261222)
cluster <- plot_data$pcoa1 > 0.04 & plot_data$pcoa2 > -0.01
cluster_data <- plot_data[cluster, ]
cluster_data <- cluster_data[order(cluster_data$pcoa2, cluster_data$genome_id), ]
cluster_data$side <- rep(c("left", "right"), length.out = nrow(cluster_data))
cluster_data$label_y <- ave(seq_len(nrow(cluster_data)), cluster_data$side,
                            FUN = function(i) seq(0.056, -0.006, length.out = length(i)))
cluster_data$label_x <- ifelse(cluster_data$side == "left", 0.017, 0.091)
cluster_data$label_hjust <- ifelse(cluster_data$side == "left", 1, 0)
p <- ggplot2::ggplot(plot_data, ggplot2::aes(pcoa1, pcoa2)) +
  ggplot2::geom_hline(yintercept = 0, linewidth = 0.25, colour = "#D6D6D6") +
  ggplot2::geom_vline(xintercept = 0, linewidth = 0.25, colour = "#D6D6D6") +
  ggplot2::geom_segment(data = cluster_data,
                        mapping = ggplot2::aes(x = pcoa1, y = pcoa2,
                                                xend = label_x, yend = label_y),
                        inherit.aes = FALSE,
                        linewidth = 0.22, colour = "#AAAAAA") +
  ggplot2::geom_point(ggplot2::aes(colour = plot_group, shape = source_group),
                      size = 3.2, stroke = 0.6) +
  ggplot2::geom_text(data = cluster_data,
                     ggplot2::aes(x = label_x, y = label_y, label = display_label,
                                  hjust = label_hjust), inherit.aes = FALSE,
                     size = 2.8, colour = "#222222", family = "sans") +
  ggrepel::geom_text_repel(data = plot_data[!cluster, ],
                          ggplot2::aes(label = display_label),
                          size = 2.8, colour = "#222222", family = "sans",
                          box.padding = 0.45, point.padding = 0.25,
                          min.segment.length = 0, segment.size = 0.22,
                          segment.color = "#8A8A8A", max.overlaps = Inf,
                          force = 1.6, force_pull = 0.1, max.iter = 200000,
                          max.time = 45, seed = 20261222) +
  ggplot2::scale_colour_manual(values = palette, drop = FALSE, name = "Genome set / reference species") +
  ggplot2::scale_shape_manual(values = shape, name = "Source") +
  ggplot2::coord_equal(clip = "off") +
  ggplot2::labs(title = "Genomic similarity across Vibrio assemblies",
                subtitle = "Principal coordinate analysis of the saved 87-genome Mash distance matrix",
                x = sprintf("PCoA 1 (%.1f%% of positive eigenvalue sum)", variance[1]),
                y = sprintf("PCoA 2 (%.1f%% of positive eigenvalue sum)", variance[2]),
                caption = "Mash k=21, sketch size=10,000. Points represent assemblies, not independent biological replicates.\nFour V. ostreicida references are present in the saved matrix; Buck_BI0607_2 is excluded from this Vibrio panel.") +
  ggplot2::theme_classic(base_size = 12) +
  ggplot2::theme(plot.title = ggplot2::element_text(face = "bold", size = 19),
                 plot.subtitle = ggplot2::element_text(size = 12),
                 axis.title = ggplot2::element_text(size = 13),
                 legend.position = "bottom", legend.box = "vertical",
                 legend.title = ggplot2::element_text(face = "bold"),
                 plot.caption = ggplot2::element_text(size = 9, hjust = 0),
                 plot.margin = ggplot2::margin(15, 25, 15, 15)) +
  ggplot2::guides(colour = ggplot2::guide_legend(nrow = 2, byrow = TRUE),
                  shape = ggplot2::guide_legend(nrow = 1))

ggplot2::ggsave(file.path(out_dir, "mash_pcoa_all_labeled.pdf"), p,
                width = 24, height = 18, units = "in", device = grDevices::cairo_pdf)
ggplot2::ggsave(file.path(out_dir, "mash_pcoa_all_labeled.svg"), p,
                width = 24, height = 18, units = "in", device = grDevices::svg)
ggplot2::ggsave(file.path(out_dir, "mash_pcoa_all_labeled.png"), p,
                width = 24, height = 18, units = "in", dpi = 300)
writeLines(c("Mash PCoA: exploratory assembly similarity, not phylogeny or species assignment.",
             sprintf("Input matrix: %s (%d genomes); panel: %s", matrix_path, nrow(d), panel_path),
             sprintf("Axis fractions of positive eigenvalues: %.2f%%, %.2f%%", variance[1], variance[2]),
             sprintf("Negative eigenvalues: %d; negative absolute eigenvalue share: %.2f%%",
                     sum(eig < -1e-12), 100 * sum(abs(eig[eig < 0])) / sum(abs(eig))),
             "The saved panel contains 4 V. ostreicida and 5 of each other NCBI reference species.",
             "The 12-row owned_isolates.tsv includes excluded Buck_BI0607_2 with blank coordinates.",
             "Colors encode data source for Buck/SRA and Mullis, and recorded species for NCBI references.",
             "The dense V. vulnificus cluster uses spaced leader-line callouts; other labels use ggrepel."),
           file.path(out_dir, "README.txt"))
writeLines(c("# Figure caption", "",
             "Principal coordinate analysis (PCoA) of the saved Mash genomic distance matrix for 87 assemblies (Mash k = 21, sketch size = 10,000). Axes 1 and 2 account for 49.6% and 21.7% of the sum of positive eigenvalues, respectively. Colors distinguish project Buck/SRA assemblies, Mullis et al. (2019) assemblies, and seven recorded NCBI reference species; shapes indicate assembly source. Every plotted genome is labeled, with leader-line callouts for the dense V. vulnificus cluster. The saved panel contains four V. ostreicida references and five for each other NCBI reference species. Buck_BI0607_2 is documented in owned_isolates.tsv but is absent from this Vibrio-focused distance matrix. Mash distances and PCoA placement describe assembly-level similarity and do not independently establish species identity, phylogeny, contamination origin, or biological independence. The distance matrix has negative eigenvalues, so the two-dimensional display is an approximation of the original distances."),
           file.path(out_dir, "figure_caption.md"))
cat("Created PCoA outputs in ", out_dir, "\n", sep = "")
