---
name: "bar-chart-generator"
description: "Generate publication-quality scientific bar chart figures with integrated statistical analysis in R. Use whenever the user asks to create bar charts, bar plots, scientific figures, publication figures, or grouped comparison charts from experimental data. Also trigger for one-way ANOVA with Bonferroni post-hoc comparisons, or making figures for a journal article, manuscript, or paper. Trigger on: 'bar chart', 'bar plot', 'figure', 'publication figure', 'ANOVA', 'Bonferroni', 'significance', 'asterisks', 'brackets', 'multi-panel figure', 'patchwork', 'ggplot', 'beeswarm', 'error bars', 'SEM', 'mean ± SEM', 'viability', 'gene expression', 'protein profiling', 'antioxidant', 'growth factor', 'ELISA', 'MTT', 'qPCR', or any request to visualise grouped experimental data with statistical comparisons. Even casual requests like 'make me a chart for this data' or 'plot these results' should trigger this skill if the data involves grouped conditions with replicates.\n"
---

# Bar Chart Generator — Publication-Quality Scientific Figures with Statistical Analysis

BUILD: bar-chart-generator v2.2

## Two tiers — read first

- **FIXED (statistics and workflow).** `get_descriptive_stats()`, `generate_anova_table()`,
  `generate_anova()`, the `emmeans` call, `signif(..., 4)`, the significance thresholds,
  `sep = " - "`, SEM for dispersion, and the Phase A step order. Never edited, simplified or
  "improved". Validated against GraphPad Prism and against published outputs.
- **OPTIONAL (display).** Everything about how results are shown: significance system,
  draw-once marks, colours, theme values, geometry, y-axis limits, reference line, legend,
  layout, tags, export format. Every value written below is a HOUSE DEFAULT. Change any of
  them per figure; record each departure at the foot of the generated script.

A display setting is never treated as fixed, and the statistics are never treated as
adjustable.

## Overview

This skill generates complete, self-contained R scripts that:
1. Perform rigorous statistical analysis (one-way ANOVA + Bonferroni post-hoc)
2. Produce publication-quality multi-panel bar chart figures
3. Include significance annotations (asterisks and/or brackets)
4. Output journal-ready figures (PNG/PDF/TIFF)

The statistical pipeline is **immutable** — identical analysis regardless of dataset.
The visual layer is **configurable** — adapts to the user's experimental design.

---

## Step 1: Read Reference Files

**MANDATORY before generating any code.** Read ALL of the following:

```
view /path/to/this/skill/references/statistical-pipeline.md
view /path/to/this/skill/references/significance-systems.md
view /path/to/this/skill/references/visual-specifications.md
view /path/to/this/skill/references/output-templates.md
```

These contain the exact R code templates. Every function, parameter, and constant
must be reproduced verbatim. Do NOT paraphrase, simplify, or "improve" any
statistical code — the pipeline has been validated against known outputs.

---

## Step 1b: Intake — before any code

Look facts up before asking them. Check the user's latest working draft and project stores first;
ask only what they do not settle.

1. **Cells or reagent?** Is the assay run on cells, or on a reagent/supplement being characterised?
   Reagent assays can legitimately share conditions and data across sibling studies; cell assays
   cannot. Ask before judging any condition label.
2. **Raw readings or calculated values?** The pipeline starts from FINAL per-replicate values.
   Converting raw readings into an activity value (e.g. control − sample, a timed absorbance
   difference) is an upstream METHODS step, not part of this skill. Ask which the values are, and
   by what formula. Whether values run in the direction the assay chemistry predicts may be offered
   as a HINT, labelled as a hint — never as the answer.
3. **Provenance from labels only.** Classify data as raw, normalised or processed only from labels
   present in the file. Magnitude is a hint, and is stated as one.
4. **Normalisation — per marker, from the Methods.** Source order: the user's latest working
   draft Methods FIRST; a methods store only where the draft is silent; ask where they conflict or
   anything is unclear. Then, per marker:
   - Methods says normalised → normalisation ON, to the reference (and scale, e.g. ×100 for %) the
     Methods states.
   - Methods says raw values → OFF.
   - Methods silent, or the point is open → OFF, and the marker is flagged as a gap and asked.
   - Methods says normalised AND the supplied values already arrive on that scale (the label says
     %, or the reference mean sits near 1 / 100 rather than exactly on it, because the upstream
     divisor was not that group's mean) → OFF in the code; record "normalised upstream". Offer ON
     as an option, stating that it changes the means, SD, SEM and CI but no F, p or star.
   ALWAYS print the pre-flight normalisation table (statistical-pipeline.md §2b) BEFORE any
   statistics, whatever the setting. The y-axis label follows the setting: a normalised marker
   is labelled relative to its reference (e.g. "Fold change vs [ref]", or "% of [ref]" with
   scale = 100); a raw marker carries its measured unit. The user's own label wording wins. A ratio
   to a reference is a FOLD value (2 = twice the reference), so prefer "Relative to [ref]" or "Fold
   change vs [ref]". If the label calls it a "fraction" (e.g. "Relative fraction"), the caption must
   state that values are normalised to the mean of [ref] (= 1), so 2 cannot be read as 2% or 20%. If the user overrules the Methods, STOP: the Methods would no
   longer describe what was done, so the user confirms which one changes first.
5. **n and replicate type** — looked up in the methods text before being asked.
6. **Which copy.** List every copy of the data script and data file with its modification date;
   compare their data blocks. Use the copy the user names; if another copy differs, say so in one
   line. Never pick one silently.
7. **Duplicate-data check.** Compute per-condition statistics from the incoming data and compare
   them with existing outputs; a match to four significant figures means the "new" data reproduces
   an old analysis — stop and ask.
8. **File format.** R reads CSV/XLSX. For Apple Numbers files ask for a CSV/XLSX export, or read
   them in Python with `numbers-parser`: `pip install --break-system-packages numbers-parser`, then
   `pip install --break-system-packages -U protobuf` if it fails on a gencode/runtime mismatch.
9. **Hardcoded values diffed against the source.** After typing values into `data.frame()` blocks,
   compare every entered value with the source cell for cell, by script, before delivery.
10. **Statistics factor order (`stats_levels`).** Default: R's default order. When reproducing or
    extending an existing store, use that store's order (statistical-pipeline.md §4). When more
    than one legacy script could have produced a store, identify the producer by re-running each
    one's statistics and matching the store's group1/group2 order and values.
11. **Re-running a script written before v2.** Add `type = 6` to the two `quantile()` lines;
    declare `stats_levels` (the order the existing stores were made in; NULL if R default); add the
    §2b pre-flight table — printed as written, even where the script has its own pre-flight summary
    (one table, one wording, no "equivalent" versions). Deliver the changes as anchored FIND/REPLACE
    blocks; diff the new stores against the old: only the two percentile columns may change.

---

## Step 2: Questionnaire — Phase 1 (Interactive)

Use the harness's multiple-choice question tool (e.g. AskUserQuestion) to present these three
questions together:

### Q1. Experimental design type
- **Single concentration** — all groups tested at one level (e.g. Treatment A, Treatment B, Control). Typically 3–6 groups, all at a fixed dose/concentration.
- **Dose-response** — multiple concentrations of a treatment plus controls (e.g. 5%, 10%, 20% Treatment, Vehicle, Untreated). Includes a concentration gradient of the experimental group.

### Q2. Significance annotation system
- **Multi-reference coloured asterisks** — each bar is annotated with asterisks in different colours, one colour per reference group. Best for single-concentration designs where every group is compared against multiple references. NO brackets.
- **Single-reference asterisks + inter-group brackets** — black or coloured asterisks above bars showing significance vs one reference group, PLUS brackets comparing experimental groups to each other (e.g. highest dose vs lower doses).
- **Brackets only** — all significant pairwise comparisons shown as brackets above bars.

### Q3. Output scope
- **Publication figure only** — generates the polished multi-panel figure code (build_panel function, patchwork assembly, ggsave). Uses the streamlined `generate_anova()` function that returns only the Bonferroni pairwise table needed for plotting.
- **Full analysis + figure** — generates everything: `get_descriptive_stats()` with full descriptive statistics tables, complete `generate_anova_table()` with ANOVA summary + Bonferroni tables, interactive DT datatables for RStudio viewing, optional CSV/Excel export, AND the publication figure. Choose this when you need the statistical tables for your results section.
- **Exploratory** — a figure to READ the data from while writing Results, publication figure
  deferred. Uses the FULL statistics variant (it needs the CIs). One script, one figure. Every pairwise comparison visible (System C over all
  comparisons, or System A with draw-once on), individual points shown, and a printed matrix of
  ALL pairwise comparisons, significant or not, with mean difference, adjusted CI and adjusted p
  (output-templates.md §7). Per-panel files OFF and nothing written to disk beyond the one figure
  unless the user asks.

### Alternative entry — match an existing figure script
When the user supplies a final figure script as the specification, skip Steps 2–3. Read the
script live; reproduce its workflow and significance system exactly; list every element kept;
layer only the departures the user asks for, each listed with its reason at the foot of the
generated file. Take behaviour from the CODE, never from its comments (comments drift).
Reproduce the DISPLAY exactly, but always apply the v2 step order (statistics before any relevel);
if the source script relevelled first, list that as a departure — stars and p are unchanged, and the
contrasts then match the stores.

---

## Step 3: Questionnaire — Phase 2 (Text Follow-up)

After the user responds to Phase 1, ask the following as text questions.
Group them into a single message to minimise back-and-forth:

> To generate your figure, I need a few more details:
>
> **1. Condition labels & order**: List all conditions in the exact left-to-right
>    bar order you want (e.g., "Dose high, Dose mid, Dose low, Control, Vehicle")
>
> **2. Marker/assay names**: List all markers (e.g., "VEGF, EGF, Annexin V, p53")
>
> **3. Reference group(s) for significance**:
>    - If multi-reference asterisks: which groups are references, and what colour
>      for each? (e.g., "vs Vehicle = vermillion, vs Comparator = black, vs Control = blue")
>    - If single-reference + brackets: which group is the reference for asterisks
>      (e.g., "Control"), and which is the "top" experimental group for inter-group
>      brackets (e.g., "Dose high")?
>    - If brackets only: which group is the primary reference?
>
> **4. Panel layout**: How many rows, which markers in each row, and what should
>    each row label say? (e.g., "Row 1: MTT, CV, TB → 'Cell Viability';
>    Row 2: Bcl2, Pcna, p53, Casp3 → 'Gene Expression'")
>
> **5. Italicised panel titles**: Which marker names are gene names or need
>    italicisation? (e.g., "Bcl2, Pcna, p53, Casp3")
>
> **6. y-axis labels**: What label for each panel or row?
>    (e.g., "Row 1 all share 'Fold change'; Row 2: PDGF = 'Relative to [ref]',
>    others = no label")
>
> **7. Data input**: Will you paste raw data for me to hardcode, or provide
>    CSV/Excel file paths?
>
> **8. Output formats**: PNG only, or also PDF and/or TIFF?
>
> **9. Save individual panels** as separate files? (yes/no)

### What to do if the user says "just use defaults" or provides partial answers

Apply the smart defaults below and state your assumptions before generating code.
Do NOT ask additional clarifying questions — proceed and note assumptions at the end.

---

## Step 4: Smart Defaults & Inference Rules

Apply these when the user omits details:

### Palette assignment
- **Single-concentration (4 groups):** Okabe-Ito anchors:
  - Primary experimental = "#009E73" (teal)
  - Gold standard = "#D55E00" (vermillion)
  - Comparator = "#56B4E9" (sky blue)
  - Negative control = "#BDBDBD" (grey)
- **Dose-response (5 groups):** Teal gradient:
  - Highest dose = "#009E73", mid = "#4FB493", lowest = "#A6D8C3"
  - Gold standard = "#D55E00" (vermillion)
  - Negative control = "#BDBDBD" (grey)
- **Other group counts:** Assign from full Okabe-Ito palette; controls always grey.

### Canvas dimensions
- Width: always 180mm (Nature double-column standard)
- Height: `(number_of_rows × 65) + 10` mm, adjust upward for dense annotation

### y_max calculation (when not manually specified)
Use `calculate_y_max()` from statistical-pipeline.md §10: per bar, the higher of mean + SEM and
the highest individual point, plus the marks actually DRAWN on that bar (after draw-once), plus
~15% clear space; rounded UP to the smallest clean ceiling with 4–8 ticks. Text height cannot be
known without rendering: say so, and name the tightest panel.

### y_breaks
Auto-generate: `seq(0, y_max, by = clean_interval)` where clean_interval
is the largest round number giving 4–8 ticks.

### Tag style
Always lowercase: "a", "b", "c", ... Row labels and legend panels get empty tags "".
`plot_spacer()` gets NO entry in `tag_levels` — not an empty string, no entry.

### Gene name detection
If user lists markers but doesn't specify italicisation, do NOT guess.
Use plain text for all titles unless explicitly told otherwise.

### Output format
Default: PNG at 600 DPI. PDF and TIFF only if requested.

### Individual plot saving
Default: No. Only if requested.

---

## Step 5: Code Generation Workflow

Generate a single, self-contained R script with clearly labelled sections.
The code MUST follow this exact sequence:

### PHASE A — Statistical Core (from statistical-pipeline.md)
Generate in this order:
1. Library loading block
2. Data entry (inline `data.frame()` or `read.csv()`/`read_excel()`)
3. **Pre-flight normalisation table, then optional normalisation** (§2b) — per marker, as the
   intake settled it
4. Pivot to long format (`pivot_longer`)
5. **Statistics factor order** — `stats_levels` (§4); NULL leaves R's default
6. **If Full Analysis mode:** `get_descriptive_stats()` function + calls
7. ANOVA + Bonferroni function (full or streamlined variant per output scope)
8. Run statistics for all markers
9. `bind_rows()` + `separate()` aggregation into `all_bonf` / `all_bonferroni`
10. **If Full Analysis mode:** Print interactive DT datatables
11. **Plotting order** — apply `cond_levels` to the long tables, AFTER every statistic (§4)

WHY THIS ORDER: emmeans names and signs each contrast by factor-level order. Relevelling before
the statistics swaps group1/group2, flips the sign of Mean_Difference and the CI, and can move a
4th significant figure — while every star stays the same. The exported table would silently
differ from a validated output.

### PHASE B — Visual Layer (from significance-systems.md + visual-specifications.md)
Generate in this order:
1. Colour palette definition
2. Significance colour definitions (if multi-reference system)
3. Helper functions (e.g., `get_inter_group_comparisons()` for bracket system)
4. `build_panel()` / `create_publication_plot()` function matching chosen
   significance system — copy the EXACT template from significance-systems.md
5. y_max per panel: the user's value, or `calculate_y_max()` (statistical-pipeline.md §10) with
   `marks_per_bar` counted from the marks the chosen system will actually draw (after draw-once).
   For a row that should share a ceiling, `calculate_row_y_max()`. When the user prefers to choose,
   offer a TESTED LADDER: render candidate ceilings, tabulate `check_headroom()`'s verdict for each,
   and let the user pick — asterisk and bracket offsets are fractions of y_max, so lowering y_max
   lowers the marks too, and ceilings are tested, not computed by hand. A y_max that is not a tick
   value is allowed (e.g. 85 with ticks to 80). A hand-set y_max must clear every data point.
6. Optional reference line at the normalisation value (visual-specifications.md §10) — default ON
   only for normalised markers
7. Build all individual panel plots

### PHASE C — Assembly & Output (from visual-specifications.md + output-templates.md)
Generate in this order:
1. Legend panel (dynamically generated from conditions + significance system)
2. Row labels (if multi-row layout)
3. Patchwork assembly with width ratios
4. Tag annotation
5. ggsave calls (PNG always; PDF/TIFF if requested)
6. **If Full Analysis mode:** Verification console output
7. **If Full Analysis mode:** Store export — TSV is the named store format (output-templates.md §3)
8. **If individual plots requested:** `save_individual_plots()` function
9. **Self-contained figure script:** `verify_against_stores()` guard (output-templates.md §6)
10. **Exploratory mode:** all-comparisons matrix (output-templates.md §7)
11. **After ggsave:** `source("scripts/check_headroom.R")`, then
    `check_headroom(final_figure, list(NAME = plot_x, ...), width_mm, height_mm)` at the SAVED size.
    It measures the top of the highest mark as a % of y_max against the title gap, and STOPS if any
    data point or error bar sits above y_max.

---

## Step 6: Output Verification Checklist

Before presenting the generated code, verify:

- [ ] `emmeans` call uses exactly: `adjust = "bonferroni", infer = c(TRUE, TRUE), level = 0.95`
- [ ] All `signif()` calls use exactly 4 significant figures
- [ ] Both `quantile()` calls use `type = 6` (Prism's percentile definition)
- [ ] Significance thresholds are: <0.0001 "****", <0.001 "***", <0.01 "**", <0.05 "*", else "ns"
- [ ] `separate()` uses `sep = " - "` (space-hyphen-space, dictated by emmeans output)
- [ ] Error bars use `mean_se` (SEM), NOT `mean_sdl` (SD)
- [ ] Display values (bar 0.62, error bar 0.18, beeswarm, theme) are the house defaults, or each
      departure is listed at the foot of the script
- [ ] Statistics ran BEFORE any `cond_levels` relevel; `stats_levels` is declared in the header
- [ ] Every OPTIONAL setting that differs from its default (draw-once, hand-set y_max, reference
      line, legend border, System B spacing, canvas size) is listed at the foot of the script
- [ ] After any width change, the longest legend label sits inside the canvas (visual, or
      `strwidth()` against the legend column)
- [ ] Pre-flight normalisation table printed before the statistics
- [ ] `coord_cartesian(ylim = c(0, y_max), clip = "off")` is present
- [ ] `scale_y_continuous(expand = c(0, 0))` is present (bars start at zero)
- [ ] Legend panel is dynamically generated from the user's condition labels
- [ ] No project-specific or dataset-specific strings are hardcoded in functions
- [ ] All function parameters use generic names (group_col, value_col, ref_group)
- [ ] Plotting factor levels (`cond_levels`) match the user-specified order exactly
- [ ] Panel titles with italics use `expression(italic("GeneName"))` syntax
- [ ] Row label and legend panel get empty tags (""); `plot_spacer()` gets no entry; tag count
      equals the number of taggable plots
- [ ] Exported stores: TSV, leading index column, stated column order (output-templates.md §3)
- [ ] Output filenames carry no chat version suffix (no "_v2")
- [ ] Canvas width is 180mm; height calculated from row count

---

## Step 7: Running R and Verifying

1. **Run it.** Try to install R first (Debian/Ubuntu cloud sandbox):
   `apt-get install -y r-base-core r-cran-dplyr r-cran-tidyr r-cran-purrr r-cran-tibble r-cran-emmeans`
   (add `r-cran-dt r-cran-htmltools` for Full Analysis, and `r-cran-ggplot2 r-cran-patchwork
   r-cran-ggbeeswarm r-cran-scales r-cran-ragg` for figure scripts; run `apt-get update` first if a
   package is not found). Run the script and show the actual console output.
2. **If R cannot be installed**, use the fallback, in order:
   (a) an independent reimplementation of the exact pipeline — one-way ANOVA; pairwise t on the
   pooled MSE and residual df; Bonferroni p = min(1, m·p); adjusted CIs (t at α/(2m)); type-6
   (Prism) quartiles; the signif-then-CI order of `get_descriptive_stats()`;
   (b) VALIDATE IT FIRST against a known-good published output from the same pipeline — every
   descriptive row, every ANOVA F, every Bonferroni row including the CI strings — and apply it to
   new data only after a full match. An unvalidated reimplementation is an assertion; a validated
   one is evidence;
   (c) hand the user the script plus a table of EXPECTED values to compare against their own run.
3. **Invariance check** (statistical-pipeline.md §12): p-values identical across raw, normalised
   and reordered runs.
4. **Before reporting results or reviewing a figure:**
   - Stale-file check — compare modification times of the data script, the stores and the rendered
     figure; say which is stale.
   - Row-inversion check — for panels sharing a row and a unit, compare value/y_max across panels;
     if any ordering inverts, matching the ceilings is REQUIRED (visual-specifications.md §11).
   - Headroom — run `check_headroom()` on the saved figure; and for each hand-set y_max, compare it
     with `calculate_y_max()`: a hand-set value a full tick interval or more above it is reported as
     excess headroom.
   - Integrity — no data point or error bar above its panel's y_max (`check_headroom()` stops).
   - Tag count — entries in `tag_levels` equal taggable plots.

---

## Critical Rules

1. **NEVER modify the statistical pipeline.** The `generate_anova_table()`,
   `generate_anova()`, and `get_descriptive_stats()` functions must be
   reproduced exactly as specified in statistical-pipeline.md. These have
   been validated to produce outputs matching GraphPad Prism.

2. **NEVER hardcode dataset-specific condition names inside reusable functions.**
   Condition names, reference groups, and marker names must always be passed
   as parameters. The `build_panel()` function must work for ANY dataset.

3. **ALWAYS generate the `all_bonf` / `all_bonferroni` aggregated table.**
   This is the single source of truth for all significance annotations.
   Individual panel functions filter this table by marker name.

4. **ALWAYS use patchwork for multi-panel assembly** (not cowplot::plot_grid
   or gridExtra). Patchwork handles width ratios, tags, and margins correctly.

5. **ALWAYS include `coord_cartesian(clip = "off")`** so asterisks and brackets
   can overflow above the y-axis limit. Without this, annotations get clipped.

6. **The user's condition order is sacred.** The `cond_levels` vector determines
   bar order. Never reorder, alphabetise, or "improve" the user's specified order.
   It is applied for PLOTTING only, after the statistics. The statistics run on `stats_levels`.

7. **Report exactly what a check shows.** A reference mean that is not 1.000 shows only that the
   values are "not normalised to the named reference" — never "not normalised".

8. **Read the sibling before raising a cross-study problem.** Before claiming two studies conflict,
   read the published or submitted sibling text and quote what it reports.

9. **Code over comments.** When reproducing an existing script, take behaviour from the code; a
   comment that disagrees with the code is wrong, and the generated comments must match the code.

10. **House rule or journal practice — say which.** When explaining a display rule, name it as a
    house rule unless a source shows it is journal practice. Only the zero baseline, points shown,
    the dispersion statistic named with n and the test named are integrity requirements.
