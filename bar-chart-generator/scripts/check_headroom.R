## =============================================================
## check_headroom() — are any significance marks too close to the top?
## -------------------------------------------------------------
## With coord_cartesian(clip = "off") nothing is cut off at the axis top:
## marks above y_max are drawn in the gap under the panel title. The real
## risks are a mark running into the title, or off the canvas. This check
## lays out the FINISHED figure at its saved size, measures each data
## panel's real height in mm, converts the asterisk/bracket text height
## into data units, and reports the top of the highest mark as a % of
## that panel's y_max:
##   <= 100%        inside the plotting area
##   100% - limit   in the gap under the title (clear of it)
##   > limit        too high -> raise y_max
## limit = 100% + title gap (plot.title bottom margin, 15 pt) / panel height.
## INTEGRITY (stops the run): any replicate point or error-bar top above y_max is drawn
## above the end of the axis line - a fault, not a design choice. Reported with panel and value.
## Shipped with bar-chart-generator v2.1 (display tier); validated against rendered 600-dpi
## figures (1x3 + legend; 2x2 nested with plot_spacer). The 0.8 glyph factor is an estimate,
## conservative on the figures tested.
## Usage:
##   check_headroom(final_figure, list(MTT = plot_MTT, ...), width_mm, height_mm)
## The list is matched to the figure's panels by object, so order and
## row labels/legends do not matter.
## =============================================================
check_headroom <- function(final_figure, plots, fig_width_mm, fig_height_mm,
                           title_gap_pt = 15) {
  suppressMessages({ library(grid); library(patchwork) })
  pdf(NULL, width = fig_width_mm / 25.4, height = fig_height_mm / 25.4)
  on.exit(dev.off())
  ## Recursively collect every panel height (mm) from the laid-out figure,
  ## in patchwork plot order.
  panel_heights <- function(g, avail_mm) {
    hs <- g$heights
    abs_mm <- sapply(seq_along(hs), function(i)
      if (grepl("null", as.character(hs[i]))) NA else convertHeight(hs[i], "mm", TRUE))
    nulls <- sapply(seq_along(hs), function(i)
      if (grepl("null", as.character(hs[i]))) as.numeric(sub("null", "", as.character(hs[i]))) else 0)
    row_mm <- ifelse(is.na(abs_mm), (avail_mm - sum(abs_mm, na.rm = TRUE)) * nulls / sum(nulls), abs_mm)
    out <- c()
    for (r in seq_len(nrow(g$layout))) {
      nm <- g$layout$name[r]; t <- g$layout$t[r]; b <- g$layout$b[r]
      h <- sum(row_mm[t:b]); gr <- g$grobs[[r]]
      if (grepl("^panel-[0-9]+$", nm)) {
        out <- c(out, h)
      } else if (inherits(gr, "gtable") && grepl("^panel", nm) == FALSE &&
                 any(grepl("^panel-", gr$layout$name))) {
        out <- c(out, panel_heights(gr, h))      # nested patchwork
      }
    }
    out
  }
  g <- patchworkGrob(final_figure)
  hts <- panel_heights(g, fig_height_mm)
  ## all plots in the figure, in patchwork order (flatten nesting)
  flat <- function(pw) {                       # leaf plots, patchwork order
    if (!inherits(pw, "patchwork")) {
      if (inherits(pw, "spacer") || inherits(pw, "plot_filler")) return(list())  # no panel
      return(list(pw))
    }
    base <- pw; base$patches <- NULL
    class(base) <- setdiff(class(base), "patchwork")
    c(unlist(lapply(pw$patches$plots, flat), recursive = FALSE),
      flat(base))
  }
  all_plots <- flat(final_figure)
  if (length(all_plots) != length(hts)) stop("panel count mismatch: ", length(all_plots), " plots, ", length(hts), " panels")
  gap_mm <- title_gap_pt * 25.4 / 72
  res <- list(); faults <- c()
  for (k in seq_along(plots)) {
    p <- plots[[k]]
    idx <- which(sapply(all_plots, function(q) identical(q$layers, p$layers) &&
                                                identical(q$data, p$data)))[1]
    if (is.na(idx)) stop("plot '", names(plots)[k], "' not found in the figure")
    pmm <- hts[idx]
    b <- ggplot_build(p)
    y_max <- b$layout$panel_params[[1]]$y.range[2]
    tops <- c()
    for (i in seq_along(b$data)) {
      d <- b$data[[i]]; geom <- class(p$layers[[i]]$geom)[1]
      if (geom == "GeomText" && nrow(d)) {
        h_dat <- (d$size * 0.8) / pmm * y_max            # glyph height in data units
        tops <- c(tops, d$y + h_dat * (1 - d$vjust))
      }
      if (geom == "GeomLine" && nrow(d)) tops <- c(tops, d$y)
      ## integrity: data points and error-bar tops must sit at or below y_max
      if (geom == "GeomPoint" && nrow(d) && max(d$y) > y_max)
        faults <- c(faults, sprintf("%s: a data point at %s is above y_max = %s",
                                    names(plots)[k], signif(max(d$y), 4), y_max))
      if (geom == "GeomErrorbar" && nrow(d) && max(d$ymax) > y_max)
        faults <- c(faults, sprintf("%s: an error bar reaches %s, above y_max = %s",
                                    names(plots)[k], signif(max(d$ymax), 4), y_max))
    }
    top <- if (length(tops)) max(tops) else NA
    pct <- round(100 * top / y_max, 1)
    lim <- round(100 * (1 + gap_mm / pmm), 1)
    res[[k]] <- data.frame(Panel = names(plots)[k], y_max = y_max,
      panel_mm = round(pmm, 1), highest_mark_pct = pct, limit_pct = lim,
      verdict = ifelse(is.na(pct), "no marks", ifelse(pct <= 100, "OK - inside panel",
                ifelse(pct <= lim, "OK - in title gap", "RAISE y_max"))))
  }
  out <- do.call(rbind, res)
  cat("\n=== HEADROOM CHECK ===\n"); print(out, row.names = FALSE)
  if (length(faults)) stop("INTEGRITY - raise y_max:\n  ", paste(faults, collapse = "\n  "),
                           call. = FALSE)
  invisible(out)
}
