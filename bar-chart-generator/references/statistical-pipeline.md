# Statistical Pipeline — Exact R Code Templates

## Table of Contents
1. [Library Loading](#1-library-loading)
2. [Data Entry Templates](#2-data-entry-templates)
2b. [Optional Normalisation and Pre-flight Table](#2b-optional-normalisation-and-pre-flight-table)
3. [Pivot to Long Format](#3-pivot-to-long-format)
4. [Factor Levels — Two Orders](#4-factor-levels--two-orders)
5. [Descriptive Statistics Function](#5-descriptive-statistics-function)
6. [ANOVA + Bonferroni — Full Output Variant](#6-anova--bonferroni--full-output-variant)
7. [ANOVA + Bonferroni — Streamlined Variant](#7-anova--bonferroni--streamlined-variant)
8. [Running Statistics for All Markers](#8-running-statistics-for-all-markers)
9. [Aggregation into Master Table](#9-aggregation-into-master-table)
10. [Auto y_max Calculation](#10-auto-y_max-calculation)
11. [Verification Console Output](#11-verification-console-output)
12. [Invariance Check](#12-invariance-check)

---

## CRITICAL: Immutable Elements

The following MUST be reproduced exactly in every generated script. They are
validated against known outputs and any modification will produce incorrect results.

- `adjust = "bonferroni"` — NOT "tukey", "holm", or any other method
- `infer = c(TRUE, TRUE)` — returns confidence intervals
- `level = 0.95` — 95% confidence level
- `signif(..., 4)` — 4 significant figures, everywhere
- `sep = " - "` — the separator in `separate()`, dictated by emmeans contrast format
- `type = 6` in the two `quantile()` calls — Prism's percentile definition
- `mean_se` — SEM for error bars, NEVER `mean_sdl` (SD)
- Significance thresholds: `<0.0001 "****"`, `<0.001 "***"`, `<0.01 "**"`, `<0.05 "*"`, `else "ns"`
- Step order: statistics BEFORE any plotting relevel (§4)

Two documented behaviours — not defects, do not "fix" them:
- **The 95% CIs are Bonferroni-ADJUSTED.** With `adjust = "bonferroni"` and
  `infer = c(TRUE, TRUE)`, emmeans widens the CIs as well as the p-values: the critical value is t at
  α/(2m), m = number of comparisons, on the pooled residual df. Report them as
  "Bonferroni-adjusted 95% CI".
- **`get_descriptive_stats()` computes the CI from already-rounded inputs** — `signif(Mean, 4)` and
  `signif(SEM, 4)`. This is the validated behaviour and reproduces published outputs exactly.

**Prism equivalence — the standard answer to "does this match GraphPad Prism?"**
- One-way ANOVA (`aov`) and Bonferroni post-hoc on the pooled residual variance and df, with
  Bonferroni-adjusted p (capped at 1) and Bonferroni-adjusted 95% CIs — Prism's method.
- Quartiles by Hyndman & Fan definition 6 (`type = 6`) — Prism's percentile method.
- Mean, SD, SEM, median, min, max and the t-based 95% CI of the mean — standard; identical.
- Normalisation (when used) divides by the reference group's MEAN (§2b).
- Statistics run before any plotting relevel (§4), so contrast directions match the stores.
- Known difference: the descriptive CI is computed from the rounded mean and SEM — the 4th
  significant figure can differ by one from Prism's unrounded calculation.

---

## 1. Library Loading

### For "Publication figure only" (streamlined):
```r
library(ggplot2)
library(dplyr)
library(tidyr)
library(purrr)
library(emmeans)
library(patchwork)
library(ggbeeswarm)
library(scales)
library(tibble)
```

### For "Full analysis + figure" — add these:
```r
library(DT)
library(htmltools)
# If Excel export needed:
library(openxlsx)
```

---

## 2. Data Entry Templates

### Template A — Inline data (user pastes raw values)

Each marker gets its own data.frame in wide format.
Replace `MARKER_NAME`, condition labels, sample columns, and values.

```r
MARKER_NAME <- data.frame(
  Condition = c("COND_1", "COND_2", "COND_3", "COND_4"),
  Sample1 = c(...),
  Sample2 = c(...),
  Sample3 = c(...),
  Sample4 = c(...)
  # Add more Sample columns as needed (n = number of replicates)
)
```

### Template B — CSV file input

```r
MARKER_NAME <- read.csv("path/to/file.csv")
# File must have columns: Condition, Sample1, Sample2, ..., SampleN
# OR: Condition, Rep1, Rep2, ..., RepN
```

### Template C — Excel file input

```r
library(readxl)
MARKER_NAME <- read_excel("path/to/file.xlsx", sheet = "SHEET_NAME")
```

---

## 2b. Optional Normalisation and Pre-flight Table

Normalisation is decided PER MARKER at intake (SKILL.md Step 1b) from the Methods. Three facts:

(a) **Divide by the reference condition's MEAN, never by a matched replicate.** The mean keeps the
    reference condition's own scatter, so the F-test stays valid. Pairwise division sets every
    reference replicate to exactly 1, zero variance, and malforms the test.
(b) **Scale invariance.** Dividing a marker by any constant changes no F, no p-value and no star;
    only the printed/plotted means, SDs, SEMs and CIs change.
(c) **An unknown prior divisor cancels.** Values already divided by some unknown D, divided again by
    their own reference mean, give exactly r / mean(r_ref): D drops out. Running the step on data
    already normalised to the same reference changes nothing (dividing by 1.000).

```r
normalise_to_ref <- function(df, ref_condition, scale = 1) {
  ## scale = 100 expresses the result as a percentage of the reference
  sample_cols <- setdiff(names(df), "Condition")
  ref_mean <- mean(as.numeric(unlist(df[df$Condition == ref_condition, sample_cols])),
                   na.rm = TRUE)
  df[sample_cols] <- df[sample_cols] / ref_mean * scale
  attr(df, "ref_mean") <- ref_mean
  attr(df, "scale")    <- scale
  df
}

## PRE-FLIGHT — printed BEFORE any statistics, whatever the normalisation setting.
## plan: one row per marker, as settled at intake.
##   data.frame(Marker, Normalise = TRUE/FALSE, Ref, Scale, Source)
preflight_normalisation <- function(raw_list, plan, near_zero_ratio = 0.1) {
  cat("\n=== PRE-FLIGHT: NORMALISATION (values as supplied) ===\n")
  for (i in seq_len(nrow(plan))) {
    m   <- plan$Marker[i]; df <- raw_list[[m]]; ref <- plan$Ref[i]
    sc  <- setdiff(names(df), "Condition")
    cm  <- sapply(split(df[sc], df$Condition), function(x) mean(as.numeric(unlist(x)), na.rm = TRUE))
    rm_ <- cm[[ref]]
    others <- median(cm[names(cm) != ref])
    flag <- c()
    if (abs(rm_ - 1) < 1e-3) flag <- c(flag, "reference already lands on 1.000")
    if (others != 0 && abs(rm_ / others) < near_zero_ratio)
      flag <- c(flag, "NEAR-ZERO REFERENCE: fold values will be large and unstable")
    cat(sprintf("  %-10s %-3s ref = %-12s scale = %-4s divisor (ref mean) = %.6g  [%s]  %s\n",
                m, ifelse(plan$Normalise[i], "ON", "OFF"), ref, plan$Scale[i], rm_,
                plan$Source[i], paste(flag, collapse = "; ")))
  }
}
```

The near-zero flag (default: reference mean below 10% of the median of the other conditions' means)
is a warning to the user, never an automatic change. Whether to normalise, and to which condition,
stays a Methods fact.

---

## 3. Pivot to Long Format

For each marker dataset, pivot from wide to long.
The `values_to` column name should describe the measurement type.

```r
MARKER_long <- pivot_longer(MARKER_NAME, -Condition,
                            names_to = "Sample", values_to = "VALUE_COL")
```

Replace `VALUE_COL` with a descriptive name (e.g., "Protein_Level", "Expression",
"MTT_Level", "GF_Level", "Antiox_Level"). The name is cosmetic but must be
consistent when passed to downstream functions.

---

## 4. Factor Levels — Two Orders

There are TWO orders, set at different times. Do not merge them.

**`stats_levels` — the order the statistics run on.** emmeans names and signs each pairwise
contrast by factor-level order. Reorder the levels and group1/group2 swap, Mean_Difference and the CI
change sign, and a 4th significant figure can move by one (floating-point rounding at a boundary).
p-values and stars do not change. Validated outputs exist under BOTH conventions (R default, and a
custom order); each is reproduced exactly only with its own order.
- Default: `NULL` — R's default (alphabetical) order.
- Reproducing or extending an existing store: use that store's order, read off the group1/group2
  sequence of its first marker.
- Declare it in the script header; it is part of the record of how a store was made.

```r
stats_levels <- NULL   # NULL = R default; or c("COND_A", "COND_B", ...) to match a store
if (!is.null(stats_levels)) {
  for (nm in c("MARKER1_long", "MARKER2_long")) {
    x <- get(nm); x$Condition <- factor(x$Condition, levels = stats_levels); assign(nm, x)
  }
}
```

**`cond_levels` — the left-to-right bar order. PLOTTING ONLY, applied after section 9.**
`cond_levels` MUST match the user's specified left-to-right order exactly.

```r
cond_levels <- c("COND_1", "COND_2", "COND_3", "COND_4")

# Apply to all long-format datasets:
for (nm in c("MARKER1_long", "MARKER2_long", "MARKER3_long")) {
  x <- get(nm)
  x$Condition <- factor(x$Condition, levels = cond_levels)
  assign(nm, x)
}
```

Alternative (explicit per-dataset):
```r
MARKER1_long$Condition <- factor(MARKER1_long$Condition, levels = cond_levels)
MARKER2_long$Condition <- factor(MARKER2_long$Condition, levels = cond_levels)
```

---

## 5. Descriptive Statistics Function

**USE ONLY WITH "Full analysis + figure" output scope.**

This function is FIXED. Do NOT modify.

**Quartiles use `type = 6` (changed at v2, author decision 2026-12-05).** GraphPad Prism computes
percentiles by Hyndman & Fan definition 6 (R = P(n + 1)/100); R's `quantile()` defaults to type 7.
`type = 6` makes the 25th and 75th percentiles match Prism. No other column changes: the median,
min, max, mean, SD, SEM and 95% CI are identical under both types. Stores written before v2 (and the
sibling-paper validated scripts) hold type-7 quartiles; a numeric comparison against them will
differ in those two columns only.

```r
get_descriptive_stats <- function(data_long, y_col) {
  data_long %>%
    group_by(Condition) %>%
    summarise(
      Marker                = y_col,
      `Number of values`    = n(),
      `Minimum`             = signif(min(.data[[y_col]], na.rm = TRUE), 4),
      `25% Percentile`      = signif(quantile(.data[[y_col]], 0.25, type = 6, na.rm = TRUE), 4),
      `Median`              = signif(median(.data[[y_col]], na.rm = TRUE), 4),
      `75% Percentile`      = signif(quantile(.data[[y_col]], 0.75, type = 6, na.rm = TRUE), 4),
      `Maximum`             = signif(max(.data[[y_col]], na.rm = TRUE), 4),
      `Mean`                = signif(mean(.data[[y_col]], na.rm = TRUE), 4),
      `Std. Deviation`      = signif(sd(.data[[y_col]], na.rm = TRUE), 4),
      `Std. Error of Mean`  = signif(sd(.data[[y_col]], na.rm = TRUE) / sqrt(n()), 4),
      `Lower 95% CI`        = signif(
        `Mean` - qt(0.975, df = n() - 1) * (`Std. Error of Mean`),
        4
      ),
      `Upper 95% CI`        = signif(
        `Mean` + qt(0.975, df = n() - 1) * (`Std. Error of Mean`),
        4
      )
    ) %>%
    ungroup()
}
```

### Calling the descriptive stats function:

```r
marker_list <- list(
  `MARKER1_LABEL` = MARKER1_long,
  `MARKER2_LABEL` = MARKER2_long,
  `MARKER3_LABEL` = MARKER3_long
)

all_descriptive_stats <- bind_rows(
  lapply(names(marker_list), function(marker) {
    df <- marker_list[[marker]]
    value_col <- names(df)[3]  # Third column is always the value column after pivot
    get_descriptive_stats(df, value_col) %>% mutate(Marker = marker)
  })
) %>%
  dplyr::select(Marker, Condition, everything())
```

---

## 6. ANOVA + Bonferroni — Full Output Variant

**USE WITH "Full analysis + figure" output scope.**

Returns: ANOVA summary table + Bonferroni pairwise comparisons + DT datatables.

```r
generate_anova_table <- function(data, group_col, value_col, title, save_path = NULL) {
  if (!(group_col %in% names(data)) || !(value_col %in% names(data))) {
    stop("Specified columns not found in the data.")
  }
  data <- data %>% rename(Group = !!sym(group_col))

  # ANOVA
  formula <- as.formula(paste(value_col, "~ Group"))
  model <- aov(formula, data = data)
  anova_summary <- summary(model)[[1]]

  # Extract ANOVA stats
  anova_results <- data.frame(
    Test       = "One-way ANOVA",
    DF_Between = anova_summary$Df[1],
    DF_Within  = anova_summary$Df[2],
    F_value    = signif(anova_summary$`F value`[1], 4),
    P_value    = signif(anova_summary$`Pr(>F)`[1], 4),
    Significance = dplyr::case_when(
      anova_summary$`Pr(>F)`[1] < 0.0001 ~ "****",
      anova_summary$`Pr(>F)`[1] < 0.001  ~ "***",
      anova_summary$`Pr(>F)`[1] < 0.01   ~ "**",
      anova_summary$`Pr(>F)`[1] < 0.05   ~ "*",
      TRUE                                ~ "ns"
    )
  )

  # Bonferroni post-hoc via emmeans
  em_mod <- emmeans(model, ~ Group)
  tuk <- pairs(em_mod,
               adjust = "bonferroni",
               infer  = c(TRUE, TRUE),
               level  = 0.95)

  results_df <- as.data.frame(tuk) %>%
    rename(
      Comparison      = contrast,
      Mean_Difference = estimate,
      SE              = SE,
      DF              = df,
      t_ratio         = t.ratio,
      P_Value         = p.value,
      CI_low          = lower.CL,
      CI_high         = upper.CL
    ) %>%
    mutate(
      Mean_Difference = signif(Mean_Difference, 4),
      P_Value         = signif(P_Value, 4),
      Significance    = case_when(
        P_Value < 0.0001 ~ "****",
        P_Value < 0.001  ~ "***",
        P_Value < 0.01   ~ "**",
        P_Value < 0.05   ~ "*",
        TRUE             ~ "ns"
      ),
      `95% CI` = paste0(
        "(",
        signif(CI_low, 4),
        " to ",
        signif(CI_high, 4),
        ")"
      )
    ) %>%
    dplyr::select(Comparison, Mean_Difference, `95% CI`, P_Value, Significance)

  # Create interactive datatables
  anova_dt      <- DT::datatable(anova_results,
                    caption = htmltools::tags$strong(paste(title, "- ANOVA")))
  bonferroni_dt <- DT::datatable(results_df,
                    caption = htmltools::tags$strong(paste(title, "- Bonferroni Comparisons")))

  return(list(
    ANOVA        = anova_dt,
    Bonferroni   = bonferroni_dt,
    ANOVA_raw    = anova_results,
    Bonferroni_raw = results_df
  ))
}
```

---

## 7. ANOVA + Bonferroni — Streamlined Variant

**USE WITH "Publication figure only" output scope.**

Returns: only the Bonferroni pairwise table (Comparison, p.value, Significance).
Lighter weight — produces just what the plotting functions need.

```r
generate_anova <- function(data, group_col, value_col) {
  data <- data %>% rename(Group = !!sym(group_col))
  model <- aov(as.formula(paste(value_col, "~ Group")), data = data)
  em  <- emmeans(model, ~ Group)
  tuk <- as.data.frame(pairs(em, adjust = "bonferroni",
                             infer = c(TRUE, TRUE), level = 0.95))
  tuk %>%
    mutate(Significance = case_when(
      p.value < 0.0001 ~ "****",
      p.value < 0.001  ~ "***",
      p.value < 0.01   ~ "**",
      p.value < 0.05   ~ "*",
      TRUE             ~ "ns")) %>%
    dplyr::select(contrast, p.value, Significance) %>%
    rename(Comparison = contrast)
}
```

---

## 8. Running Statistics for All Markers

### Full output variant:
```r
MARKER1_results <- generate_anova_table(MARKER1_long, "Condition", "VALUE_COL", "MARKER1_LABEL")
MARKER2_results <- generate_anova_table(MARKER2_long, "Condition", "VALUE_COL", "MARKER2_LABEL")
MARKER3_results <- generate_anova_table(MARKER3_long, "Condition", "VALUE_COL", "MARKER3_LABEL")
```

### Streamlined variant:
```r
MARKER1_b <- generate_anova(MARKER1_long, "Condition", "VALUE_COL")
MARKER2_b <- generate_anova(MARKER2_long, "Condition", "VALUE_COL")
MARKER3_b <- generate_anova(MARKER3_long, "Condition", "VALUE_COL")
```

---

## 9. Aggregation into Master Table

This creates the single source of truth for all significance annotations.
Run it BEFORE `cond_levels` is applied (section 4).

### Full output variant:
```r
all_bonferroni <- bind_rows(
  MARKER1_results$Bonferroni_raw %>% mutate(Marker = "MARKER1_LABEL"),
  MARKER2_results$Bonferroni_raw %>% mutate(Marker = "MARKER2_LABEL"),
  MARKER3_results$Bonferroni_raw %>% mutate(Marker = "MARKER3_LABEL")
) %>%
  separate(Comparison, into = c("group1", "group2"), sep = " - ")

all_anova <- bind_rows(
  MARKER1_results$ANOVA_raw %>% mutate(Marker = "MARKER1_LABEL"),
  MARKER2_results$ANOVA_raw %>% mutate(Marker = "MARKER2_LABEL"),
  MARKER3_results$ANOVA_raw %>% mutate(Marker = "MARKER3_LABEL")
) %>%
  dplyr::select(Marker, everything())
```

### Streamlined variant:
```r
all_bonf <- bind_rows(
  MARKER1_b %>% mutate(Marker = "MARKER1_LABEL"),
  MARKER2_b %>% mutate(Marker = "MARKER2_LABEL"),
  MARKER3_b %>% mutate(Marker = "MARKER3_LABEL")
) %>%
  separate(Comparison, into = c("group1", "group2"), sep = " - ")
```

**CRITICAL:** The `sep = " - "` is dictated by how `emmeans::pairs()` formats
contrast labels (e.g., `"GroupA - GroupB"`). This separator MUST NOT be changed.

### Printing interactive tables (Full analysis mode only):
```r
print(DT::datatable(all_descriptive_stats, caption = "Descriptive Statistics"))
print(DT::datatable(all_anova, caption = "ANOVA Results"))
print(DT::datatable(all_bonferroni, caption = "Bonferroni Post-Hoc"))
```

---

## 10. Auto y_max Calculation

Display tier — a default the user may override per panel. Use when y_max is not set by hand
(`y_max = NULL` in the panel builder).

Per bar: top = the higher of mean + SEM and the highest individual point (where marks are actually
placed); then add the marks actually DRAWN on that bar — after draw-once, across every reference layer
or bracket stack — and ~15% clear space above the highest mark. Round up to the smallest clean ceiling
with 4–8 ticks on a round interval. The binding constraint is usually the tallest bar, not the tallest
stack.

```r
calculate_y_max <- function(data_long, y_col, marks_per_bar = NULL,
                            asterisk_gap_frac = 0.045, text_frac = 0.06,
                            clear_space = 0.15, min_ticks = 4, max_ticks = 8) {
  ## marks_per_bar: named integer vector (names = conditions) of marks DRAWN on each bar
  tops <- data_long %>%
    group_by(Condition) %>%
    summarise(top = max(mean(.data[[y_col]]) + sd(.data[[y_col]]) / sqrt(n()),
                        max(.data[[y_col]])), .groups = "drop")
  n_marks <- rep(0, nrow(tops))
  if (!is.null(marks_per_bar)) {
    v <- marks_per_bar[as.character(tops$Condition)]; v[is.na(v)] <- 0; n_marks <- v
  }
  ## marks scale with y_max: h_i = top_i + y_max * k_i  =>  y_max >= top_i / (1 - k_i)
  k    <- pmax(n_marks - 1, 0) * asterisk_gap_frac + (n_marks > 0) * text_frac
  need <- max(tops$top / (1 - k)) * (1 + clear_space)
  mag   <- 10^floor(log10(need))
  steps <- c(0.1, 0.2, 0.25, 0.5, 1, 2, 2.5, 5, 10) * mag
  cands <- sapply(steps, function(s) {
    y <- ceiling(need / s) * s; nt <- y / s
    if (nt >= min_ticks && nt <= max_ticks) y else NA })
  y_max <- if (all(is.na(cands))) ceiling(need) else min(cands, na.rm = TRUE)
  attr(y_max, "binding_bar") <- as.character(tops$Condition[which.max(tops$top / (1 - k))])
  y_max
}
```

`text_frac` is an estimate — text height is only known after rendering. Report which bar binds
(`attr(y_max, "binding_bar")`) and which panel is tightest. The rendered check is
`scripts/check_headroom.R` (SKILL.md Phase C step 11).

### Row-level ceiling
For panels in one row that should share a ceiling: the row needs the largest per-panel requirement,
then one clean ceiling.

```r
calculate_row_y_max <- function(panels, ...) {
  ## panels: named list of list(data_long = , y_col = , marks_per_bar = )
  per <- sapply(panels, function(p)
    calculate_y_max(p$data_long, p$y_col, p$marks_per_bar, ...))
  y_max <- max(per)
  attr(y_max, "binding_panel") <- names(panels)[which.max(per)]
  y_max
}
```

A hand-set y_max must clear every data point — `check_headroom()` stops the run if it does not.

---

## 11. Verification Console Output

Generate at the end of every script (both output modes) to verify
which significance annotations appear on which bars.

```r
cat("\n=== SIGNIFICANCE VERIFICATION ===\n\n")

# Replace MARKER_LABELS and REF_GROUP with actual values
marker_labels <- c("MARKER1_LABEL", "MARKER2_LABEL", "MARKER3_LABEL")
ref_group     <- "REF_GROUP"

cat("--- Asterisks (vs ", ref_group, ") ---\n")
cat(sprintf("%-14s | %-10s | %-10s | ...\n", "Panel", "COND_1", "COND_2"))
cat(paste(rep("-", 50), collapse = ""), "\n")

for (marker in marker_labels) {
  sigs <- all_bonf %>%    # or all_bonferroni for full variant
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

Adapt the format for bracket verification when using inter-group brackets.

---

## 12. Invariance Check

Run once per build and whenever normalisation or level order changes. Every p-value must be identical
across the three runs; only the direction of contrasts may differ under reordering.

```r
p_key <- function(df_wide, ref = NULL, levels = NULL, value_col = "v") {
  if (!is.null(ref)) df_wide <- normalise_to_ref(df_wide, ref)
  L <- tidyr::pivot_longer(df_wide, -Condition, names_to = "S", values_to = value_col)
  if (!is.null(levels)) L$Condition <- factor(L$Condition, levels = levels)
  p <- generate_anova(L, "Condition", value_col)
  key <- sapply(strsplit(as.character(p$Comparison), " - "), function(x) paste(sort(x), collapse = "|"))
  setNames(signif(p$p.value, 4), key)[order(key)]
}
## raw vs normalised vs reordered — all TRUE required
## identical(p_key(d), p_key(d, ref = "REF")); identical(p_key(d, ref = "REF"), p_key(d, ref = "REF", levels = rev(unique(d$Condition))))
```

When comparing against a store passed through a spreadsheet, compare p-values NUMERICALLY, never as
strings: R writes `signif(x, 4)` as `1.461e-06`; a spreadsheet-exported store may show `1.46E-06`.
