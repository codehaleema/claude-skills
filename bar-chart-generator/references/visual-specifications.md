# Visual Specifications — Publication-Quality Figure Standards

## Table of Contents
1. [Theme Specification](#1-theme-specification)
2. [Colour Palette Rules](#2-colour-palette-rules)
3. [Bar, Error Bar, and Beeswarm Parameters](#3-bar-error-bar-and-beeswarm-parameters)
4. [Legend Panel Generation](#4-legend-panel-generation)
5. [Row Label Generation](#5-row-label-generation)
6. [Patchwork Assembly Patterns](#6-patchwork-assembly-patterns)
7. [Tag System](#7-tag-system)
8. [Canvas Dimensions](#8-canvas-dimensions)
9. [Panel Title Formatting](#9-panel-title-formatting)
10. [Reference Line for Normalised Data](#10-reference-line-for-normalised-data)
11. [Same-Unit Rows — Ceiling Check](#11-same-unit-rows--ceiling-check)
12. [Integrity versus Design](#12-integrity-versus-design)

**Every value in this file is a DISPLAY default** (SKILL.md, Two tiers). Change any of them per
figure and list the departure at the foot of the script.

---

## 1. Theme Specification

The house publication theme, identical across all panels of one figure. House defaults.

```r
theme_classic(base_size = 7, base_family = "Helvetica") +
theme(
  panel.background  = element_rect(fill = "white", color = NA),
  panel.grid        = element_blank(),
  axis.line         = element_line(color = "black", linewidth = 0.4),
  axis.ticks        = element_line(color = "black", linewidth = 0.4),
  axis.ticks.length = unit(1.8, "pt"),
  axis.title.x      = element_blank(),
  axis.title.y      = element_text(size = 7, color = "black",
                                   family = "Helvetica",
                                   margin = margin(r = 6)),
  axis.text.x       = element_text(size = 6, color = "black",
                                   family = "Helvetica",
                                   angle = 45, hjust = 1, vjust = 1),
  axis.text.y       = element_text(size = 6, color = "black",
                                   family = "Helvetica"),
  plot.title        = element_text(size = 7, face = "bold", hjust = 0.5,
                                   family = "Helvetica",
                                   margin = margin(b = 15, t = 6)),
  legend.position   = "none",
  plot.margin       = margin(12, 7, 7, 4),
  plot.background   = element_rect(fill = "white", color = NA)
)
```

Critical axis settings:
```r
scale_y_continuous(expand = c(0, 0), breaks = y_breaks, labels = y_breaks)
coord_cartesian(ylim = c(0, y_max), clip = "off")
```

- `expand = c(0, 0)` ensures bars start exactly at zero (no gap)
- `clip = "off"` allows asterisks/brackets to overflow above y_max
- `breaks` and `labels` are set to the same vector for clean tick labels

---

## 2. Colour Palette Rules

### Principle: Colourblind-friendly, Okabe-Ito based

All palettes use colours from or inspired by the Okabe-Ito palette,
which is accessible to people with colour vision deficiencies.

### Template A — Single-concentration design (typically 3–6 groups)

Assign from this priority order. Controls are always neutral colours.

```r
## Okabe-Ito base colours — assign by experimental role:
pub_colors <- c(
  "PRIMARY_EXPERIMENTAL"  = "#009E73",   # teal/green
  "GOLD_STANDARD"         = "#D55E00",   # vermillion
  "COMPARATOR"            = "#56B4E9",   # sky blue
  "NEGATIVE_CONTROL"      = "#BDBDBD"    # neutral grey
)
```

Extended palette for more groups:
```r
## Additional Okabe-Ito colours:
"#E69F00"   # amber/orange
"#0072B2"   # dark blue
"#CC79A7"   # pink
"#F0E442"   # yellow (use sparingly — low contrast on white)
```

### Template B — Dose-response design (concentration gradient + controls)

Use a teal gradient for the experimental concentration series.

```r
pub_colors <- c(
  "HIGHEST_DOSE"    = "#009E73",   # Okabe teal (darkest)
  "MID_DOSE"        = "#4FB493",   # mid teal
  "LOWEST_DOSE"     = "#A6D8C3",   # pale teal
  "GOLD_STANDARD"   = "#D55E00",   # Okabe vermillion
  "NEGATIVE_CTRL"   = "#BDBDBD"    # neutral grey
)
```

For 4+ dose levels, interpolate between "#009E73" and "#D6EFE5" using:
```r
library(scales)
teal_gradient <- scales::seq_gradient_pal("#009E73", "#D6EFE5")(seq(0, 1, length.out = N_DOSES))
```

### Rule: replace placeholder labels with actual condition labels

The `pub_colors` vector names MUST exactly match the factor levels in `cond_levels`.

---

## 3. Bar, Error Bar, and Beeswarm Parameters

House defaults, identical across all panels of one figure.

Package fallback: any package beyond those the user's validated scripts load is guarded, so a figure
never stops on an install:
```r
if (requireNamespace("ggbeeswarm", quietly = TRUE)) {
  pts <- ggbeeswarm::geom_beeswarm(size = 1.2, alpha = 0.75, cex = 1.8,
                                   color = "#4A4A4A", stroke = 0.2)
} else {
  message("ggbeeswarm not installed - using jittered points instead")
  pts <- geom_jitter(width = 0.12, height = 0, size = 1.2, alpha = 0.75, color = "#4A4A4A")
}
```

```r
## Bar geometry
stat_summary(fun = mean, geom = "bar", aes(fill = Condition),
             width = 0.62, color = "black", linewidth = 0.30)

## Error bar geometry (SEM)
stat_summary(fun.data = mean_se, geom = "errorbar",
             width = 0.18, linewidth = 0.35, color = "black")

## Beeswarm overlay (individual data points)
geom_beeswarm(size = 1.2, alpha = 0.75, cex = 1.8,
              color = "#4A4A4A", stroke = 0.2)
```

- `mean_se` computes mean ± SEM (standard error of mean). NEVER use `mean_sdl`.
- Beeswarm `cex = 1.8` controls point spacing to avoid overlap.
- `color = "#4A4A4A"` is dark grey — visible on all bar colours.

---

## 4. Legend Panel Generation

The legend is a standalone ggplot panel built with `annotate()` calls.
It must be dynamically generated from the user's condition labels and
significance system.

### Structure

```
+----------------------------+
|     [HEADER 1]             |
|  [swatch] Label 1          |
|  [swatch] Label 2          |
|  [swatch] Label 3          |
|     [HEADER 2]             |
|  [swatch] Label 4          |
|  [swatch] Label 5          |
|     [HEADER 3] (optional)  |
|  * vs. Reference 1         |
|  * vs. Reference 2         |
+----------------------------+
```

### Layout constants (shared across all legend variants)

```r
y_start       <- 0.88    ## Top of first swatch
swatch_h      <- 0.05    ## Swatch height
row_gap       <- 0.10    ## Vertical gap between rows
swatch_offset <- 0.025   ## Fine vertical adjustment
```

For legends with fewer items, adjust `y_start` downward (e.g., 0.82 for 5 items).

### Template — Dynamic legend generation

```r
build_legend_panel <- function(groups, colors, headers,
                               sig_entries = NULL, border = FALSE) {
  ## groups: list of lists, each containing condition labels for one section
  ##         e.g., list(c("Dose high","Dose mid","Dose low"), c("Control","Vehicle"))
  ## colors: named vector of fill colours (must match condition labels)
  ## headers: character vector of section headers (e.g., c("Treatment","Controls"))
  ## sig_entries: optional list of significance legend rows
  ##   e.g., list(list(symbol="*", color="#D55E00", label="vs. REF_GROUP"))
  ##   Use a SINGLE "*" (or a short coloured bar) as the colour sample: "**** vs. X"
  ##   reads as "four stars means versus X". The ladder itself goes in the caption.
  ## border: draw a visible keyline round the legend (default FALSE, as the house legend)

  p <- ggplot() + xlim(0, 1) + ylim(0, 1)
  y_pos <- y_start

  for (s in seq_along(groups)) {
    ## Section header — its own row (v1 placed it half a row above the first swatch,
    ## where it overlapped that swatch's label)
    p <- p + annotate("text", x = 0.50, y = y_pos,
                       label = headers[s], size = 2.5, fontface = "bold",
                       family = "Helvetica", hjust = 0.5)
    y_pos <- y_pos - row_gap

    ## Swatches
    for (label in groups[[s]]) {
      p <- p +
        annotate("rect",
                 xmin = 0.25, xmax = 0.39,
                 ymin = y_pos - swatch_offset,
                 ymax = y_pos + swatch_h - swatch_offset,
                 fill = colors[label], color = "black", linewidth = 0.3) +
        annotate("text", x = 0.42,
                 y = y_pos + swatch_h / 2 - swatch_offset,
                 label = label, size = 2.2, family = "Helvetica", hjust = 0)
      y_pos <- y_pos - row_gap
    }
  }

  ## Significance section (if provided)
  if (!is.null(sig_entries) && length(sig_entries) > 0) {
    y_pos <- y_pos - row_gap * 0.2
    p <- p + annotate("text", x = 0.50, y = y_pos,
                       label = "Significance", size = 2.5, fontface = "bold",
                       family = "Helvetica", hjust = 0.5)
    y_pos <- y_pos - row_gap

    for (entry in sig_entries) {
      p <- p +
        annotate("text", x = 0.32, y = y_pos,
                 label = entry$symbol, size = 2.5, fontface = "bold",
                 color = entry$color, hjust = 0.5) +
        annotate("text", x = 0.42, y = y_pos,
                 label = entry$label, size = 2.2,
                 family = "Helvetica", hjust = 0)
      y_pos <- y_pos - row_gap
    }
  }

  if (border) {
    ## A visible border exposes geometry an invisible one hides: assert the first header
    ## and the last row both sit inside the box.
    rect_ymax <- y_start + row_gap * 0.6  ## above the first header (drawn at y_start)
    rect_ymin <- y_pos + row_gap * 0.4    ## below the last row (drawn at y_pos + row_gap)
    stopifnot(y_start < rect_ymax, y_pos + row_gap > rect_ymin)
    p <- p + annotate("rect", xmin = 0.05, xmax = 0.95, ymin = rect_ymin, ymax = rect_ymax,
                      fill = NA, color = "black", linewidth = 0.3)
  }

  p + theme_void() +
    theme(plot.background = element_rect(fill = "white", color = NA),
          plot.margin     = margin(10, 7, 4, 4))
}
```

---

## 5. Row Label Generation

Each row in a multi-row figure gets a rotated text label on the left.

```r
make_row_label <- function(label_text) {
  ggplot() +
    annotate("text", x = 0.5, y = 0.5,
             label      = label_text,
             size       = 2.5,
             fontface   = "bold",
             family     = "Helvetica",
             angle      = 90,
             lineheight = 0.9) +
    xlim(0, 1) + ylim(0, 1) + theme_void() +
    theme(plot.margin = margin(0, 0, 0, 0))
}
```

For multi-line labels, use `\n` in the label text:
```r
make_row_label("Cell Viability\n& Proliferation")
make_row_label("Endogenous\nGrowth Factor\nProduction")
```

---

## 6. Patchwork Assembly Patterns

### Width ratios

Row label columns always get width 0.7. Data panels and legend get width 1.
If a row has FEWER panels than adjacent rows, scale panel widths UP to align edges.

```r
## Standard 4-panel row:
## row_label | panel1 | panel2 | panel3 | panel4
## widths = c(0.7, 1, 1, 1, 1)  →  total = 4.7

## Standard 3-panel row (same figure):
## row_label | panel1 | panel2 | panel3
## widths = c(0.7, 1.33, 1.33, 1.33)  →  total = 4.69 ≈ 4.7 ✓
```

**Width calculation formula:**
If the widest row has W panels (including legend) and a narrower row has N panels:
```r
narrow_panel_width <- (W * 1.0) / N
```

### Assembly template

```r
row1 <- (row_label_1 | panel_A | panel_B | panel_C) +
  plot_layout(widths = c(0.7, 1.33, 1.33, 1.33))

row2 <- (row_label_2 | panel_D | panel_E | panel_F | panel_G) +
  plot_layout(widths = c(0.7, 1, 1, 1, 1))

row3 <- (row_label_3 | panel_H | panel_I | panel_J | legend_panel) +
  plot_layout(widths = c(0.7, 1, 1, 1, 1))

final_figure <- (row1 / row2 / row3) +
  plot_annotation(
    tag_levels = list(c(
      "",  "a", "b", "c",           ## row 1: label + panels
      "",  "d", "e", "f", "g",      ## row 2: label + panels
      "",  "h", "i", "j", ""        ## row 3: label + panels + legend
    )),
    theme = theme(
      plot.margin     = margin(8, 8, 8, 8),
      plot.background = element_rect(fill = "white", color = NA)
    )
  ) &
  theme(
    plot.tag          = element_text(size = 8, face = "bold",
                                     family = "Helvetica",
                                     hjust = 0, vjust = -0.5),
    plot.tag.position = c(0, 1)
  )
```

### Single-row figures

```r
final_figure <- (row_label | panel_A | panel_B | panel_C | legend_panel) +
  plot_layout(widths = c(0.7, 1, 1, 1, 1)) +
  plot_annotation(
    tag_levels = list(c("", "a", "b", "c", "")),
    ## ... same theme block as above
  )
```

---

## 7. Tag System

- Always lowercase: "a", "b", "c", "d", ...
- Row labels get empty string tag: `""`
- Legend panel gets empty string tag: `""`
- `plot_spacer()` gets NO entry in `tag_levels` — not an empty string, no entry. An entry for a
  spacer shifts every later tag by one: a data panel loses its letter and the legend gains one.
- Check: the number of entries equals the number of taggable plots.
- Tags placed at top-left of each panel: `plot.tag.position = c(0, 1)`

Build the tag vector by interleaving `""` for non-data panels:
```r
## Example: 2 rows, 4+3 panels + legend
tags <- c("",  "a", "b", "c", "d",    ## row 1: label + 4 panels
          "",  "e", "f", "g", "")      ## row 2: label + 3 panels + legend
```

---

## 8. Canvas Dimensions

### Width
Always **180mm** — Nature Communications double-column standard.
This is also compatible with most high-impact journals
(Cell, Science, Stem Cell Reports, Biomaterials).

### Height calculation
```r
height_mm <- (number_of_rows * 65) + 10
```

Adjustments:
- Dense annotation (many brackets): add 5–10mm per affected row
- Fewer than 5 conditions: reduce to 55mm per row
- More than 6 conditions: increase to 75mm per row

### DPI
- PNG: 600 DPI (default)
- TIFF: 600 DPI, LZW compression
- PDF: vector (DPI parameter ignored)

---

## 9. Panel Title Formatting

### Standard text titles
```r
panel_title = "VEGF"
panel_title = "MTT"
panel_title = "Crystal Violet"
```

### Italicised gene names
Use `expression(italic(...))` syntax:
```r
panel_title = expression(italic("Bcl2"))
panel_title = expression(italic("Pcna"))
panel_title = expression(italic("Casp3"))
```

### Rule
ONLY italicise when the user explicitly identifies a marker as a gene name.
Never auto-italicise based on guessing.

---

## 10. Reference Line for Normalised Data

Optional; default ON only when a normalisation reference is set (statistical-pipeline.md §2b).
A thin dashed line at the reference value shows what every bar is compared against — it does real
work where bars sit close to the reference.

```r
geom_hline(yintercept = 1, linetype = "22", linewidth = 0.3, color = "grey40")
## yintercept = 100 when normalised with scale = 100
```

Add it BEFORE the bar layer so the bars sit on top of it.

---

## 11. Same-Unit Rows — Ceiling Check

Panels in one row sharing a unit can invert visually: with different ceilings, the higher of two
values can be drawn at a smaller fraction of its panel's height and look lower. Before delivery,
for panels sharing a row and a unit, compare value / y_max across panels.
- **If any ordering inverts:** matching the ceilings is REQUIRED. Matching tick SPACING does not
  prevent an inversion — match the ceilings.
- **If none inverts:** a shared ceiling is the HOUSE DEFAULT where readers will compare the panels.
  Independent ceilings are allowed, listed as a departure, with a caption sentence that the y-axis
  scales differ.
Name this as a house rule, never as journal practice. Use `calculate_row_y_max()` for the shared value.

---

## 12. Integrity versus Design

Keep these separate when asked whether a figure is fit for a high-impact journal.
- **Integrity:** zero baseline, individual points shown, the dispersion statistic named with n, the
  test named. A failure here is a fault.
- **Design:** headroom, spacing, palette. Excess headroom compresses the data — a design weakness,
  not an integrity fault.
