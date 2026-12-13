# Significance Annotation Systems — R Code Templates

## Table of Contents
1. [System A: Multi-Reference Coloured Asterisks](#system-a-multi-reference-coloured-asterisks)
2. [System B: Single-Reference Asterisks + Inter-Group Brackets](#system-b-single-reference-asterisks--inter-group-brackets)
3. [System C: Brackets Only](#system-c-brackets-only)
4. [Summary Stats for Annotation Positioning (Shared)](#summary-stats-for-annotation-positioning)

---

## Summary Stats for Annotation Positioning

All three systems begin with the same summary calculation.
This determines where asterisks and brackets are placed vertically.

```r
## Inside the build_panel function:
ms <- data_long %>%
  group_by(Condition) %>%
  summarise(
    bar_top   = mean(.data[[y_col]]) + sd(.data[[y_col]]) / sqrt(n()),
    max_point = max(.data[[y_col]]),
    .groups   = "drop"
  ) %>%
  mutate(asterisk_y = pmax(bar_top, max_point))
```

`asterisk_y` is the higher of (bar top + SEM) and (tallest individual data point).
This ensures annotations never overlap with beeswarm points.

---

## System A: Multi-Reference Coloured Asterisks

**When to use:** Single-concentration designs where each bar is compared against
multiple reference groups. Each reference gets a distinct colour. No brackets.

**Visual result:** Up to 3 layers of asterisks stacked above each bar, each layer
in a different colour corresponding to a different reference group.

### Significance colour definitions

Assign colours to each reference group. Use Okabe-Ito palette for accessibility.
The user specifies which reference gets which colour.

```r
## Example with 3 references — replace labels and colours per user specification
col_ref1 <- "#D55E00"   # vermillion — Layer 1, closest to bar
col_ref2 <- "black"     # black      — Layer 2, middle
col_ref3 <- "#0072B2"   # blue       — Layer 3, farthest from bar
```

### Lookup function

Creates a named vector mapping each non-reference group to its significance
label vs one specific reference group.

```r
make_lookup <- function(bonf_table, marker_name, ref_group) {
  bonf_table %>%
    filter(Marker == marker_name, Significance != "ns") %>%
    filter(group1 == ref_group | group2 == ref_group) %>%
    mutate(other = ifelse(group1 == ref_group, group2, group1)) %>%
    { setNames(.$Significance, .$other) }
}
```

### build_panel function — System A

```r
build_panel_multi_ref <- function(data_long, y_col, panel_title,
                                  marker_name, y_max, y_breaks,
                                  bonf_table,
                                  y_label           = NULL,
                                  ref_groups        = list(),
                                  ref_colors        = list(),
                                  panel_cond_levels = cond_levels,
                                  draw_once         = FALSE,
                                  asterisk_gap_frac = 0.045) {

  ## Summary stats
  ms <- data_long %>%
    group_by(Condition) %>%
    summarise(
      bar_top   = mean(.data[[y_col]]) + sd(.data[[y_col]]) / sqrt(n()),
      max_point = max(.data[[y_col]]),
      .groups   = "drop"
    ) %>%
    mutate(asterisk_y = pmax(bar_top, max_point))

  ## Build lookups for each reference group
  lookups <- lapply(ref_groups, function(rg) {
    make_lookup(bonf_table, marker_name, rg)
  })

  ## OPTION draw_once (default FALSE = house default, as in the original validated figure):
  ## with several reference groups, a comparison BETWEEN two reference groups is otherwise
  ## drawn on BOTH bars, in two colours, and marks land on the control bar. draw_once = TRUE
  ## draws each comparison only on whichever of its two bars comes FIRST in panel_cond_levels,
  ## so every significant comparison appears exactly once.
  keep_first <- function(cond, ref) {
    match(as.character(cond), panel_cond_levels) < match(ref, panel_cond_levels)
  }

  ## Add significance columns for each reference
  for (i in seq_along(ref_groups)) {
    col_name <- paste0("sig_ref", i)
    lup <- lookups[[i]]
    keep <- if (draw_once) keep_first(ms$Condition, ref_groups[[i]]) else TRUE
    ms <- ms %>%
      mutate(!!col_name := ifelse(Condition %in% names(lup) & keep,
                                  lup[as.character(Condition)], NA_character_))
  }

  ## Layer gap (display default 0.045 x y_max; was 0.06) — layers stay legible, ceilings come down
  asterisk_gap <- y_max * asterisk_gap_frac

  ## Base plot
  p <- ggplot(data_long,
              aes(x = factor(Condition, panel_cond_levels),
                  y = .data[[y_col]])) +
    stat_summary(fun = mean, geom = "bar", aes(fill = Condition),
                 width = 0.62, color = "black", linewidth = 0.30) +
    stat_summary(fun.data = mean_se, geom = "errorbar",
                 width = 0.18, linewidth = 0.35, color = "black") +
    geom_beeswarm(size = 1.2, alpha = 0.75, cex = 1.8,
                  color = "#4A4A4A", stroke = 0.2) +
    scale_fill_manual(values = pub_colors) +
    scale_y_continuous(expand = c(0, 0),
                       breaks = y_breaks, labels = y_breaks) +
    labs(title = panel_title, x = NULL, y = y_label) +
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
    ) +
    coord_cartesian(ylim = c(0, y_max), clip = "off")

  ## Add asterisk layers — one per reference group, stacking upward
  for (i in seq_along(ref_groups)) {
    col_name <- paste0("sig_ref", i)
    layer_data <- ms %>% filter(!is.na(.data[[col_name]]))

    if (nrow(layer_data) > 0) {
      ## y position: base asterisk_y + one gap per mark already drawn below on the same bar.
      ## (Counted outside mutate(): the v1 version looped over .data inside mutate() and failed
      ##  with "object 'prev_col' not found" whenever there were 2+ reference groups.)
      layers_below <- rep(0, nrow(layer_data))
      for (j in seq_len(i - 1)) {
        layers_below <- layers_below +
          as.numeric(!is.na(layer_data[[paste0("sig_ref", j)]]))
      }
      layer_data$y_pos <- layer_data$asterisk_y + layers_below * asterisk_gap

      p <- p + geom_text(
        data        = layer_data,
        aes(x = Condition, y = y_pos, label = .data[[col_name]]),
        vjust = -0.15, size = 2.5, fontface = "bold",
        color = ref_colors[[i]], family = "Helvetica", inherit.aes = FALSE)
    }
  }

  p
}
```

**NOTE on layer stacking:** The simpler approach from the validated code
calculates each layer's y-position explicitly by checking how many layers
are already below it:

```r
## LAYER 1 — ref1 (closest to bar)
layer1 <- ms %>% filter(!is.na(sig_ref1))
if (nrow(layer1) > 0) {
  p <- p + geom_text(
    data = layer1,
    aes(x = Condition, y = asterisk_y, label = sig_ref1),
    vjust = -0.15, size = 2.5, fontface = "bold",
    color = col_ref1, family = "Helvetica", inherit.aes = FALSE)
}

## LAYER 2 — ref2 (middle)
layer2 <- ms %>% filter(!is.na(sig_ref2)) %>%
  mutate(y_pos = ifelse(!is.na(sig_ref1),
                        asterisk_y + asterisk_gap,
                        asterisk_y))
if (nrow(layer2) > 0) {
  p <- p + geom_text(
    data = layer2,
    aes(x = Condition, y = y_pos, label = sig_ref2),
    vjust = -0.15, size = 2.5, fontface = "bold",
    color = col_ref2, family = "Helvetica", inherit.aes = FALSE)
}

## LAYER 3 — ref3 (farthest)
layer3 <- ms %>% filter(!is.na(sig_ref3)) %>%
  mutate(
    layers_below = as.numeric(!is.na(sig_ref1)) + as.numeric(!is.na(sig_ref2)),
    y_pos        = asterisk_y + layers_below * asterisk_gap
  )
if (nrow(layer3) > 0) {
  p <- p + geom_text(
    data = layer3,
    aes(x = Condition, y = y_pos, label = sig_ref3),
    vjust = -0.15, size = 2.5, fontface = "bold",
    color = col_ref3, family = "Helvetica", inherit.aes = FALSE)
}
```

When there are exactly 2 or 3 reference groups, prefer this explicit approach
over the loop for clarity and validated correctness. With `draw_once = TRUE`, build each
`sig_refN` column with `& keep_first(Condition, refN)` in its `ifelse()` condition, exactly as
in the loop above.

### Caption duty — System A
The figure caption must carry: the full significance ladder (* p < 0.05 … **** p < 0.0001), the
test (one-way ANOVA with Bonferroni post-hoc), mean ± SEM with n, the normalisation reference if
any, the colour key, and — when `draw_once = TRUE` — that each comparison is shown once, so a bar
without marks is not read as "no differences".

### Verification — draw-once
Per panel: marks drawn = significant comparisons; none duplicated; none missing.

---

## System B: Single-Reference Asterisks + Inter-Group Brackets

**When to use:** Dose-response designs where significance is shown vs one
reference group (e.g., vehicle/standard control), AND pairwise brackets compare
experimental groups to each other (e.g., highest dose vs lower doses).

**Note:** brackets filtered to one anchor group hide every comparison that does not involve it.
Fine for a publication figure that has chosen its story; wrong for an Exploratory figure used to
write Results.

### Inter-group comparison helper function

Filters the Bonferroni table for significant pairwise comparisons among
the experimental groups, using the "top group" as the bracket anchor.

```r
get_inter_group_comparisons <- function(bonf_table, marker_name,
                                        bracket_groups, top_group) {
  bonf_table %>%
    filter(Marker == marker_name) %>%
    filter(group1 %in% bracket_groups & group2 %in% bracket_groups) %>%
    filter(Significance != "ns") %>%
    filter((group1 == top_group &
              group2 %in% bracket_groups[bracket_groups != top_group]) |
             (group2 == top_group &
                group1 %in% bracket_groups[bracket_groups != top_group]))
}
```

### build_panel function — System B

```r
build_panel <- function(data_long, y_col, panel_title, marker_name,
                        y_max, y_breaks,
                        bonf_table,
                        y_label           = NULL,
                        show_brackets     = TRUE,
                        ref_group         = "REF_GROUP",
                        panel_cond_levels = cond_levels,
                        bracket_groups    = c("TOP_GROUP", "MID_GROUP", "LOW_GROUP"),
                        top_group         = "TOP_GROUP",
                        sig_color         = "black",
                        clear_marked      = 0.13,   ## display defaults, as fractions of y_max:
                        clear_unmarked    = 0.05,   ## bar-to-bracket clearance (marked/unmarked bar),
                        bracket_step      = 0.04,   ## rise of each bracket above what it spans,
                        stack_gap         = 0.03) { ## gap before the next bracket in a stack

  ## Summary stats for annotation positioning
  ms <- data_long %>%
    group_by(Condition) %>%
    summarise(
      bar_top   = mean(.data[[y_col]]) + sd(.data[[y_col]]) / sqrt(n()),
      max_point = max(.data[[y_col]]),
      .groups   = "drop"
    ) %>%
    mutate(asterisk_y = pmax(bar_top, max_point))

  ## Significance vs reference group
  sigs_ref <- bonf_table %>%
    filter(Marker == marker_name, Significance != "ns") %>%
    filter(group1 == ref_group | group2 == ref_group) %>%
    mutate(other = ifelse(group1 == ref_group, group2, group1))
  sig_map <- setNames(sigs_ref$Significance, sigs_ref$other)

  ms <- ms %>%
    mutate(
      sig_label = ifelse(Condition %in% names(sig_map),
                         sig_map[as.character(Condition)],
                         NA_character_),
      clearance = ifelse(!is.na(sig_label),
                         asterisk_y + y_max * clear_marked,
                         asterisk_y + y_max * clear_unmarked)
    )

  inter_comps <- get_inter_group_comparisons(bonf_table, marker_name,
                                              bracket_groups, top_group)

  ## Base plot
  p <- ggplot(data_long,
              aes(x = factor(Condition, panel_cond_levels),
                  y = .data[[y_col]])) +
    stat_summary(fun = mean, geom = "bar", aes(fill = Condition),
                 width = 0.62, color = "black", linewidth = 0.3) +
    stat_summary(fun.data = mean_se, geom = "errorbar",
                 width = 0.18, linewidth = 0.35, color = "black") +
    geom_beeswarm(size = 1.2, alpha = 0.75, cex = 1.8,
                  color = "#4A4A4A", stroke = 0.2) +
    geom_text(
      data        = ms %>% filter(!is.na(sig_label)),
      aes(x = Condition, y = asterisk_y, label = sig_label),
      vjust       = -0.15, size = 2.5, fontface = "bold",
      color       = sig_color, family = "Helvetica",
      inherit.aes = FALSE
    ) +
    scale_fill_manual(values = pub_colors) +
    scale_y_continuous(expand = c(0, 0),
                       breaks = y_breaks, labels = y_breaks) +
    labs(title = panel_title, x = NULL, y = y_label) +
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
    ) +
    coord_cartesian(ylim = c(0, y_max), clip = "off")

  ## Inter-group brackets (span-aware positioning)
  if (show_brackets && nrow(inter_comps) > 0) {
    prev_top <- 0
    for (i in seq_len(nrow(inter_comps))) {
      comp <- inter_comps[i, ]
      if (comp$group1 == top_group) {
        xmin_g <- comp$group1; xmax_g <- comp$group2
      } else {
        xmin_g <- comp$group2; xmax_g <- comp$group1
      }
      L       <- match(xmin_g, panel_cond_levels)
      R       <- match(xmax_g, panel_cond_levels)
      spanned <- panel_cond_levels[L:R]
      spanned_clr <- ms %>%
        filter(Condition %in% spanned) %>% pull(clearance) %>% max()
      base_h  <- max(spanned_clr, prev_top)
      br_y    <- base_h + y_max * bracket_step
      left_clr  <- ms %>% filter(Condition == xmin_g) %>% pull(clearance)
      right_clr <- ms %>% filter(Condition == xmax_g) %>% pull(clearance)
      br_data <- tibble(
        x = c(L, L, R, R),
        y = c(left_clr, br_y, br_y, right_clr),
        group = i
      )
      p <- p +
        geom_line(data = br_data,
                  aes(x = x, y = y, group = group),
                  color = sig_color, linewidth = 0.25,
                  inherit.aes = FALSE) +
        annotate("text",
                 x        = mean(c(L, R)),
                 y        = br_y + y_max * 0.012,
                 label    = comp$Significance,
                 size     = 2.5, color = sig_color,
                 fontface = "bold", family = "Helvetica")
      prev_top <- br_y + y_max * stack_gap
    }
  }
  p
}
```

---

## System C: Brackets Only

**When to use:** When all significant comparisons should be shown as brackets,
without standalone asterisks above bars. Useful when there is no single
natural reference group.

### build_panel function — System C

Uses the same base plot as System B but replaces the asterisk layer
with additional bracket layers. All comparisons vs the reference group
are shown as brackets rather than floating asterisks.

```r
build_panel_brackets_only <- function(data_long, y_col, panel_title,
                                      marker_name, y_max, y_breaks,
                                      bonf_table,
                                      y_label           = NULL,
                                      ref_group         = "REF_GROUP",
                                      panel_cond_levels = cond_levels,
                                      sig_color         = "black",
                                      clear_gap         = 0.05,   ## display defaults, fractions of y_max:
                                      bracket_base      = 0.01,   ## bar clearance; first bracket above it;
                                      bracket_step      = 0.08) { ## rise between stacked brackets

  ## Summary stats
  ms <- data_long %>%
    group_by(Condition) %>%
    summarise(
      bar_top   = mean(.data[[y_col]]) + sd(.data[[y_col]]) / sqrt(n()),
      max_point = max(.data[[y_col]]),
      .groups   = "drop"
    ) %>%
    mutate(asterisk_y = pmax(bar_top, max_point),
           clearance  = asterisk_y + y_max * clear_gap)

  ## All significant comparisons vs reference group
  sigs_ref <- bonf_table %>%
    filter(Marker == marker_name, Significance != "ns") %>%
    filter(group1 == ref_group | group2 == ref_group)

  ## Base plot (same theme, no asterisk geom_text)
  p <- ggplot(data_long,
              aes(x = factor(Condition, panel_cond_levels),
                  y = .data[[y_col]])) +
    stat_summary(fun = mean, geom = "bar", aes(fill = Condition),
                 width = 0.62, color = "black", linewidth = 0.3) +
    stat_summary(fun.data = mean_se, geom = "errorbar",
                 width = 0.18, linewidth = 0.35, color = "black") +
    geom_beeswarm(size = 1.2, alpha = 0.75, cex = 1.8,
                  color = "#4A4A4A", stroke = 0.2) +
    scale_fill_manual(values = pub_colors) +
    scale_y_continuous(expand = c(0, 0),
                       breaks = y_breaks, labels = y_breaks) +
    labs(title = panel_title, x = NULL, y = y_label) +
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
    ) +
    coord_cartesian(ylim = c(0, y_max), clip = "off")

  ## Draw brackets for all significant comparisons
  if (nrow(sigs_ref) > 0) {
    overall_max <- max(ms$clearance)
    for (i in seq_len(nrow(sigs_ref))) {
      comp <- sigs_ref[i, ]
      comp_groups <- c(comp$group1, comp$group2)
      x_positions <- match(comp_groups, panel_cond_levels)

      bracket_y <- overall_max + y_max * bracket_base + (i - 1) * y_max * bracket_step

      # Get bar heights for vertical bracket ends
      bar_tops <- ms %>%
        filter(Condition %in% comp_groups) %>%
        pull(clearance)

      br_data <- tibble(
        x = c(x_positions[1], x_positions[1], x_positions[2], x_positions[2]),
        y = c(bar_tops[1], bracket_y, bracket_y, bar_tops[2]),
        group = i
      )

      p <- p +
        geom_line(data = br_data,
                  aes(x = x, y = y, group = group),
                  color = sig_color, linewidth = 0.3,
                  inherit.aes = FALSE) +
        annotate("text",
                 x = mean(x_positions),
                 y = bracket_y + y_max * 0.012,
                 label = comp$Significance,
                 size = 2.5, color = sig_color,
                 fontface = "bold", family = "Helvetica")
    }
  }
  p
}
```
