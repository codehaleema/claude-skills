# Output Templates — File Saving, Export, and Individual Plots

## Table of Contents
1. [ggsave Specifications](#1-ggsave-specifications)
2. [Individual Plot Saving](#2-individual-plot-saving)
3. [Store Export — TSV](#3-store-export--tsv)
4. [CSV and Excel Export](#4-csv-and-excel-export)
5. [Console Summary Output](#5-console-summary-output)
6. [Store Verification Guard](#6-store-verification-guard)
7. [Exploratory Mode — All-Comparisons Matrix](#7-exploratory-mode--all-comparisons-matrix)

---

## 1. ggsave Specifications

### Raster device — ragg when available

ragg gives consistent font rendering (Helvetica) across machines. Guarded, so a figure never
stops on an install. NON-ASCII CHARACTERS: write them as Unicode escapes in the script ("\u00b1"
for ±, "\u00b0" for °, "\u03bc" for µ). A literal "±" is read as two bytes in a non-UTF-8 R
session and prints as ".." whatever the device (tested 2026-12-07); the escape renders in any
locale.

```r
dev_png  <- if (requireNamespace("ragg", quietly = TRUE)) ragg::agg_png  else "png"
dev_tiff <- if (requireNamespace("ragg", quietly = TRUE)) ragg::agg_tiff else "tiff"
```

### PNG (always generated)

```r
ggsave("FIGURE_NAME.png",
       plot   = final_figure, device = dev_png,
       width  = 180, height = HEIGHT_MM, units = "mm",
       dpi    = 600, bg = "white")
```

### PDF (optional, vector format)

```r
ggsave("FIGURE_NAME.pdf",
       plot   = final_figure,
       width  = 180, height = HEIGHT_MM, units = "mm",
       device = "pdf", bg = "white")
```

### TIFF (optional, raster with LZW compression)

```r
ggsave("FIGURE_NAME.tiff",
       plot        = final_figure, device = dev_tiff,
       width       = 180, height = HEIGHT_MM, units = "mm",
       dpi         = 600, compression = "lzw", bg = "white")
```

### Naming convention

Use descriptive filenames, with NO chat version suffix — a rerun must overwrite, not create a
second file beside a renamed one:
```
Figure_[SECTION]_[DESCRIPTION].[ext]
```
Examples:
- `Figure_3_1_BiochemicalCharacterization.png`
- `Figure_3_2_CellViability.pdf`
- `Figure_Combined_3_2_3_3.tiff`

### Confirmation output

Always print confirmation after saving:
```r
cat("\nSaved:\n")
cat("  - FIGURE_NAME.png  (", WIDTH, "\u00d7", HEIGHT, "mm, 600 DPI)\n")
# Add PDF/TIFF lines if generated
```

---

## 2. Individual Plot Saving

Optional feature — generates each panel as a standalone file with its own
y-axis label and adjusted margins.

```r
save_individual_plots <- function(plots, labels, y_labels, save_plots = FALSE) {
  ## plots:    named list of ggplot objects (e.g., list(MTT = plot_MTT, ...))
  ## labels:   named list matching plot names to display labels
  ## y_labels: named list matching plot names to y-axis labels

  if (!save_plots) {
    cat("Individual plots not saved. Set save_plots = TRUE to save.\n")
    return(invisible(NULL))
  }

  for (plot_name in names(plots)) {

    styled_plot <- plots[[plot_name]] +
      labs(y = y_labels[[plot_name]]) +
      theme(
        axis.title.y = element_text(
          size   = 9,
          face   = "bold",
          color  = "black",
          margin = margin(r = 10)
        ),
        plot.margin = margin(15, 15, 20, 20, "pt")
      )

    ggsave(
      filename = paste0(plot_name, "_individual.png"),
      plot     = styled_plot,
      width    = 80,
      height   = 90,
      units    = "mm",
      dpi      = 300,
      bg       = "white"
    )
  }

  cat("All individual plots saved successfully!\n")
}
```

### Calling the function

```r
save_individual_plots(
  plots = list(
    MARKER1 = plot_MARKER1,
    MARKER2 = plot_MARKER2,
    MARKER3 = plot_MARKER3
  ),
  labels = list(
    MARKER1 = "Marker 1",
    MARKER2 = "Marker 2",
    MARKER3 = "Marker 3"
  ),
  y_labels = list(
    MARKER1 = "Y-axis label 1",
    MARKER2 = "Y-axis label 2",
    MARKER3 = "Y-axis label 3"
  ),
  save_plots = TRUE   ## or FALSE to skip
)
```

---

## 3. Store Export — TSV

THE NAMED STORE FORMAT: tab-separated, the header as the FIRST line (no title row above it), a
leading unnamed row-index column, no quoting, CRLF line endings, values already at `signif(..., 4)`. If an existing store departs from this format, say so.

```r
write_store <- function(x, path) {
  write.table(as.data.frame(x), file = path,
              sep = "\t", quote = FALSE,
              row.names = TRUE, col.names = NA,   ## col.names = NA writes the empty first
              eol = "\r\n", na = "")               ## header field over the index column
  cat("  written:", path, "\n")
}
save_results <- FALSE  ## Set to TRUE to save output
if (save_results) {
  write_store(all_descriptive_stats, "EXPERIMENT_desc_stats.txt")
  write_store(all_anova,             "EXPERIMENT_ANOVA.txt")
  write_store(all_bonferroni,        "EXPERIMENT_Bonferroni.txt")
}
```

Column order, so stores from different sessions line up:
- desc_stats: Marker, Condition, Number of values, Minimum, 25% Percentile, Median,
  75% Percentile, Maximum, Mean, Std. Deviation, Std. Error of Mean, Lower 95% CI, Upper 95% CI
- ANOVA: Marker, Test, DF_Between, DF_Within, F_value, P_value, Significance
- Bonferroni: group1, group2, Mean_Difference, 95% CI, P_Value, Significance, Marker

Record `stats_levels` (statistical-pipeline.md §4): keep it in the script header and print it beside
the export confirmation — `cat("stats_levels:", if (is.null(stats_levels)) "R default" else
paste(stats_levels, collapse = ", "), "\n")`. No extra file: the order that produced the contrasts
travels with the script that wrote the store.

---

## 4. CSV and Excel Export

Alternatives to the store format, for sharing.

```r
save_results <- FALSE  ## Set to TRUE to save output

if (save_results) {
  write.csv(all_anova, "EXPERIMENT_ANOVA.csv", row.names = FALSE)
  write.csv(all_bonferroni, "EXPERIMENT_Bonferroni.csv", row.names = FALSE)
  write.csv(all_descriptive_stats, "EXPERIMENT_desc_stats.csv", row.names = FALSE)
}
```

---

Excel requires `library(openxlsx)`.

```r
save_results <- FALSE  ## Set to TRUE to save output

if (save_results) {
  library(openxlsx)
  write.xlsx(all_anova, "EXPERIMENT_ANOVA.xlsx", rowNames = FALSE)
  write.xlsx(all_bonferroni, "EXPERIMENT_Bonferroni.xlsx", rowNames = FALSE)
  write.xlsx(all_descriptive_stats, "EXPERIMENT_desc_stats.xlsx", rowNames = FALSE)
}
```

---

## 5. Console Summary Output

Print at the end of every script for verification.
This shows which significance annotations will appear on the figure.

### For single-reference asterisk systems

```r
cat("\n=== SIGNIFICANCE VERIFICATION ===\n")
cat("Reference group: ", ref_group, "\n\n")

cat("--- Asterisks (vs ", ref_group, ") ---\n")

# Build header
header_vals <- sprintf("%-10s", cond_levels)
cat(sprintf("%-14s | %s\n", "Panel", paste(header_vals, collapse = " | ")))
cat(paste(rep("-", 14 + length(cond_levels) * 13), collapse = ""), "\n")

# Build rows
for (marker in marker_labels) {
  sigs <- all_bonf %>%
    filter(Marker == marker, Significance != "ns") %>%
    filter(group1 == ref_group | group2 == ref_group) %>%
    mutate(other = ifelse(group1 == ref_group, group2, group1))

  sig_map <- setNames(sigs$Significance, sigs$other)

  vals <- sapply(cond_levels, function(cond) {
    if (cond == ref_group) return("(ref)")
    if (cond %in% names(sig_map)) return(sig_map[cond])
    return("ns")
  })

  cat(sprintf("%-14s | %s\n", marker,
              paste(sprintf("%-10s", vals), collapse = " | ")))
}
```

### For systems with inter-group brackets

Add a second verification table:

```r
cat("\n--- Brackets (", top_group, " vs other experimental groups) ---\n")

bracket_targets <- bracket_groups[bracket_groups != top_group]
header_vals <- sprintf("%-20s", paste(top_group, "vs", bracket_targets))
cat(sprintf("%-14s | %s\n", "Panel", paste(header_vals, collapse = " | ")))
cat(paste(rep("-", 14 + length(bracket_targets) * 23), collapse = ""), "\n")

for (marker in marker_labels) {
  comps <- all_bonf %>%
    filter(Marker == marker) %>%
    filter(
      (group1 == top_group & group2 %in% bracket_targets) |
        (group2 == top_group & group1 %in% bracket_targets)
    )

  get_sig <- function(target) {
    row <- comps %>% filter(
      (group1 == top_group & group2 == target) |
        (group1 == target & group2 == top_group)
    )
    if (nrow(row) == 0) return("ns")
    return(row$Significance[1])
  }

  vals <- sapply(bracket_targets, get_sig)
  cat(sprintf("%-14s | %s\n", marker,
              paste(sprintf("%-20s", vals), collapse = " | ")))
}
```

### For multi-reference coloured asterisk systems

Generate one verification table per reference group:

```r
for (r in seq_along(ref_groups)) {
  ref <- ref_groups[[r]]
  cat("\n--- Layer ", r, ": vs ", ref, " (", ref_colors[[r]], ") ---\n")

  # ... same per-marker loop as above, with ref replaced per iteration
}
```

---

## 6. Store Verification Guard

Standard for any SELF-CONTAINED figure script, which duplicates the stats script's data entry and
can drift from it. Reads the exported Bonferroni stores and STOPS the figure if any significance
call or p-value disagrees. Compares p numerically (stars alone are narrower than they look).

```r
verify_against_stores <- function(bonf_paths, all_bonf) {
  if (!all(file.exists(bonf_paths))) {
    warning("Store files not found - verification SKIPPED."); return(invisible(NULL))
  }
  stored <- bind_rows(lapply(bonf_paths, function(f)
    read.delim(f, sep = "\t", check.names = FALSE, colClasses = "character"))) %>%
    mutate(P_Value = as.numeric(P_Value))   ## all text first: a marker named "T", "F" or "NA"
                                            ## would otherwise be type-guessed and break the join
  cmp <- all_bonf %>%
    mutate(P_calc = signif(p.value, 4)) %>%
    dplyr::select(Marker, group1, group2, Significance, P_calc) %>%
    inner_join(stored %>% dplyr::select(Marker, group1, group2,
                                        Stored = Significance, P_stored = P_Value),
               by = c("Marker", "group1", "group2"))
  if (nrow(cmp) != nrow(all_bonf))
    stop("VERIFICATION FAILED: ", nrow(all_bonf) - nrow(cmp),
         " comparison(s) have no match in the stores (check stats_levels).")
  bad <- cmp %>% filter(Significance != Stored |
                          abs(P_calc - P_stored) > 1e-9 * pmax(1, abs(P_stored)))
  if (nrow(bad) > 0) { print(as.data.frame(bad))
    stop("VERIFICATION FAILED: the figure disagrees with the stores.") }
  cat("VERIFICATION PASSED:", nrow(cmp), "comparisons match the exported stores.\n")
}
```

---

### Optional — data fingerprint, for a clearer message when stores are stale
When the data block is duplicated in a stats script and a figure script, a p-value mismatch is the
symptom of stale stores, not the explanation. Optionally, the stats script writes a fingerprint
beside the stores and the figure script checks it first:

```r
fingerprint <- function(raw_list) sprintf("%d values, sum %.10g",
  sum(sapply(raw_list, function(d) sum(!is.na(as.matrix(d[setdiff(names(d), "Condition")]))))),
  sum(sapply(raw_list, function(d) sum(as.matrix(d[setdiff(names(d), "Condition")]), na.rm = TRUE))))
## stats script:   writeLines(fingerprint(raw_list), "EXPERIMENT_data_fingerprint.txt")
## figure script:  if (readLines("EXPERIMENT_data_fingerprint.txt") != fingerprint(raw_list))
##                   stop("Stores were made from different data - re-run the stats script.")
```

---

## 7. Exploratory Mode — All-Comparisons Matrix

Printed to the console, not saved: every pairwise comparison, significant or not, so Results can be
written from text rather than from reading asterisks.

```r
cat("\n=== ALL PAIRWISE COMPARISONS (Bonferroni-adjusted) ===\n")
for (m in unique(all_bonferroni$Marker)) {
  cat("\n--", m, "--\n")
  print(as.data.frame(all_bonferroni %>% filter(Marker == m) %>%
          dplyr::select(group1, group2, Mean_Difference, `95% CI`, P_Value, Significance)),
        row.names = FALSE)
}
```
