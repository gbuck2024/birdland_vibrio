#!/usr/bin/env bash
#SBATCH -J bi0607_2_mash_pcoa
#SBATCH -p normal
#SBATCH -t 04:00:00
#SBATCH -N 1
#SBATCH -n 1
#SBATCH -c 8
#SBATCH --mem=32G
#SBATCH -o phylogeny/bi0607_2_mash_ordination_20261222/logs/slurm/bi0607_2_mash_%j.out
#SBATCH -e phylogeny/bi0607_2_mash_ordination_20261222/logs/slurm/bi0607_2_mash_%j.err
set -euo pipefail

# Submit from the project root after the manifest preparation command in README.
ROOT="${SLURM_SUBMIT_DIR:?Submit from the project root}"
cd "$ROOT"
[[ -s PROJECT_BRIEF.md ]] || { echo 'Submit from the project root' >&2; exit 1; }
STAGE=phylogeny/bi0607_2_mash_ordination_20261222
BASE=phylogeny/multispecies_mash
PANEL="$STAGE/metadata/panel.tsv"
[[ -s "$PANEL" && -s "$STAGE/metadata/selected_inputs.tsv" ]] || { echo 'Prepare the panel first' >&2; exit 1; }
[[ -d "$STAGE/logs/slurm" ]] || { echo 'Missing SLURM log directory' >&2; exit 1; }
[[ -s "$BASE/panel.msh" && -s "$BASE/metadata/mash_distance_matrix.tsv" ]] || { echo 'Missing original Mash stage' >&2; exit 1; }
[[ "$(wc -l < "$PANEL")" -eq 93 ]] || { echo 'Expected 92 panel rows plus header' >&2; exit 1; }
[[ ! -e "$STAGE/run.lock" && ! -e "$STAGE/combined_panel.msh" && ! -e "$STAGE/distances.tsv" &&
   ! -e "$STAGE/sketches" && ! -e "$STAGE/metrics" && ! -e "$STAGE/figures" && ! -e "$STAGE/COMPLETE" ]] || {
  echo 'A prior run output exists; refusing to replace it' >&2; exit 1;
}
mkdir "$STAGE/run.lock"
mkdir "$STAGE/sketches" "$STAGE/metrics" "$STAGE/figures"
module load mash/2.3 R/gcc11/4.4.0
command -v mash >/dev/null
command -v Rscript >/dev/null
command -v python3 >/dev/null
mash --version > "$STAGE/metadata/mash_version.txt"
Rscript --version > "$STAGE/metadata/r_version.txt" 2>&1
python3 --version > "$STAGE/metadata/python_version.txt" 2>&1
sha256sum "$BASE/panel.msh" "$BASE/metadata/mash_distance_matrix.tsv" > "$STAGE/metadata/reused_mash_inputs.sha256"
printf 'parameter\tvalue\nmash_k\t21\nmash_sketch_size\t10000\nmash_dist_threads\t%s\nslurm_job_id\t%s\n' \
  "${SLURM_CPUS_PER_TASK:-8}" "${SLURM_JOB_ID:-unknown}" > "$STAGE/metadata/parameters.tsv"
printf 'genome_id\tgenome_fasta\tsha256\n' > "$STAGE/metadata/new_input_checksums.tsv"

count=0
while IFS=$'\t' read -r id fasta source label; do
  [[ "$id" =~ ^[A-Za-z0-9_]+$ ]] || { echo "Invalid genome ID: $id" >&2; exit 1; }
  [[ "$source" == 'BI0607_2 condition' || "$source" == 'Bacillus reference' ]] || {
    echo "Unexpected added source: $source" >&2; exit 1;
  }
  [[ -s "$fasta" ]] || { echo "Missing or empty FASTA: $fasta" >&2; exit 1; }
  [[ ! -e "$STAGE/sketches/$id.msh" ]] || { echo "Sketch exists: $id" >&2; exit 1; }
  hash="$(sha256sum "$fasta" | cut -d' ' -f1)"
  printf '%s\t%s\t%s\n' "$id" "$fasta" "$hash" >> "$STAGE/metadata/new_input_checksums.tsv"
  mash sketch -p 1 -k 21 -s 10000 -o "$STAGE/sketches/$id" "$fasta"
  [[ -s "$STAGE/sketches/$id.msh" ]] || { echo "Empty sketch: $id" >&2; exit 1; }
  count=$((count + 1))
done < <(tail -n 5 "$PANEL")
[[ "$count" -eq 5 ]] || { echo "Expected 5 added sketches; got $count" >&2; exit 1; }

mash paste "$STAGE/combined_panel" "$BASE/panel.msh" "$STAGE"/sketches/*.msh
[[ -s "$STAGE/combined_panel.msh" ]] || { echo 'Combined sketch missing' >&2; exit 1; }
mash dist -p "${SLURM_CPUS_PER_TASK:-8}" "$STAGE/combined_panel.msh" "$STAGE/combined_panel.msh" > "$STAGE/distances.tsv"
[[ "$(wc -l < "$STAGE/distances.tsv")" -eq 8464 ]] || { echo 'Mash distance output is incomplete' >&2; exit 1; }
python3 scripts/summarize_bi0607_2_mash_ordination.py --stage "$STAGE"
Rscript scripts/plot_bi0607_2_mash_ordination.R "$STAGE"
for path in "$STAGE/metrics/mash_distance_matrix.tsv" "$STAGE/metrics/pairwise_distances.tsv" \
            "$STAGE/metrics/pcoa_coordinates.tsv" "$STAGE/metrics/ordination_eigenvalues.tsv" \
            "$STAGE/methodology_report.md" "$STAGE/figures/all_genomes_pcoa.pdf" \
            "$STAGE/figures/all_genomes_pcoa.svg" "$STAGE/figures/all_genomes_pcoa.png" \
            "$STAGE/figures/bi0607_2_focus_pcoa.pdf" "$STAGE/figures/bi0607_2_focus_distances.pdf"; do
  [[ -s "$path" ]] || { echo "Required output missing or empty: $path" >&2; exit 1; }
done
touch "$STAGE/COMPLETE"
