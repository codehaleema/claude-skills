# ==========================================================================
# fig_template.R v4 - exact-mm assembly of a 7-panel docking figure (figure-assembly staging)
# LAYOUT "model/run rows + full-height interface column" (first used for three docking figures). Slots are
# POSITIONAL; which panel sits in each is a per-paper choice. Example order
# (analysis order, validation last):
#   row 1 : a surface | b cartoon (same mm-per-pixel as a) | c restraints-energy box plot
#   row 2 : e score vs i-RMSD | f score vs FCC | g Ramachandran
#   (earlier figures used c = Ramachandran, g = box plot; same slots.)
#           cluster key centred under e and f only
#   right : d PDBsum Chain A / Chain B diagram, bond key centred under it
# Canvas width is fixed (CONFIG$W); height follows from the panels.
# Every image is placed at its own aspect ratio (never stretched).
# Copy this file to fig_<job>.R, fill the CONFIG block, run. Nothing below CONFIG is job-specific.
# Layout OPTIONS live in CONFIG (a-b gap, Ramachandran mode); none is "the" layout: choose per figure
# from mock-ups (skill: figure-assembly). v2, 2026-11-22: ported from a job-specific script; regression-tested
# pixel for pixel against two approved drafts.
# v4, 2026-11-23: CONFIG$letters maps each POSITIONAL slot to its PRINTED letter (default identity =
# v3 output). Example: row 1 a b c, row 2 d e f, full-height right column g =
# letters = c(a="a", b="b", c="c", d="g", e="d", f="e", g="f"). Slot keys (a..g) stay positional:
# d = right column, e/f/g = row 2.
# v3, 2026-11-23: KEY_DOT (cluster-key circle size, one place), bond_key = "block" | "pyramid",
# and SOURCE dpi in the check table for resampled panels. At defaults (KEY_DOT 2.0, bond_key
# "block", src_px empty) v3 matches v2 EXCEPT the cluster-key outline (KEY_DOT * 0.4157 = 0.83 vs v2's
# hardcoded 0.8): measured 2026-11-23 on two figures, all differing pixels lie inside
# the cluster-key band. Re-baseline older figures when they are rebuilt.
# Set the line 'FINAL <- FALSE' (below CONFIG): FALSE = 300-dpi PNG draft; TRUE = 600 dpi final in
# CONFIG$final_format ("jpeg": JPEG via magick from a deleted lossless PNG; "tiff+jpeg": LZW TIFF + JPEG).
# ==========================================================================

CONFIG <- list(
  job        = "jobNN",                                     # used in output file names
  base       = "~/<run folder>",              # folder holding the HTML export
  fig_dir    = "<figure subfolder>",                        # folder (inside base) holding the panel PNGs
  html       = "<scatter HTML file name>",                  # i-RMSD scatter export: source of the cluster key
  rank1      = "Cluster N",                                 # expected rank-1 cluster label (stop if not)
  panels     = c(a = "jobNN_panel_a_surface.png",
                 b = "jobNN_panel_b_cartoon.png",
                 c = "jobNN_panel_c_restraints.png",           # example order
                 d = "jobNN_panel_d_pdbsum.png",
                 e = "jobNN_panel_e_irmsd.png",
                 f = "jobNN_panel_f_fcc.png",
                 g = "jobNN_panel_g_ramachandran.png"),
  W = 174, M = 3, G = 2.5, TAG = 3.0, KEY = 4.0, BKEY = 8.0, RAMA_W = 34,   # mm
  G_AB       = 2.5,          # gap between a and b (mm). e.g. 2.5; 1.0 reads a+b as one pair
  rama_mode  = "fixed",      # sizes the row-1 THIRD slot (c), whatever it holds. "fixed" = RAMA_W wide | "fill" = c height = row-1 height | "fill_cap" = fill, max RAMA_CAP
  RAMA_CAP   = 45,           # mm, used by "fill_cap" (e.g. 45)
  KEY_LINE   = 2.6, KEY_GAP = 2.6,   # cluster key: extra band per extra line; gap between entries (mm)
  final_format = "jpeg",     # "jpeg" or "tiff+jpeg"
  tag_pt = 8, key_pt = 6,
  KEY_DOT    = 2.0,          # cluster-key circle diameter (mm). ONE place: drives the width
                             # measurement, the drawn circle and the outline weight. Compare with the
                             # printed data markers before choosing (e.g. markers 0.7-1.3 mm
                             # -> about 1.4). v2 behaviour = 2.0.
  bond_key   = "block",      # "block" = whole key centred, rows left-aligned (swatches in a column;
                             # v2 behaviour) | "pyramid" = each row centred on d
  highlight  = NA,           # optional: one cluster label drawn bold black in the key ("locating
                             # emphasis" for a rank-2 cluster). Reaches the KEY ONLY - server
                             # screenshots cannot be re-styled. NA = v2 behaviour.
  src_px     = c(),          # optional, per panel letter: pixel width BEFORE any resampling, e.g.
                             # c(d = 205). The check table then prints the SOURCE dpi beside the
                             # effective dpi - a sharpened panel's effective dpi is arithmetic.
  letters    = c(a = "a", b = "b", c = "c", d = "d", e = "e", f = "f", g = "g"),  # slot -> printed letter (v4)
  bond_types = c("salt", "hbond", "nonbonded"))   # add "disulphide" only if PDBsum counts any

FINAL <- FALSE

invisible(tryCatch(Sys.setlocale("LC_ALL", "en_US.UTF-8"),
                   warning = function(w) Sys.setlocale("LC_ALL", "C.UTF-8")))
suppressPackageStartupMessages({ library(png); library(grid); library(ragg); library(jsonlite) })

# ---------------- files (folder names contain spaces) ----------------
BASE <- Sys.getenv("FIG_DIR_BASE", path.expand(CONFIG$base))
FIG  <- file.path(BASE, CONFIG$fig_dir)
OUT  <- Sys.getenv("FIG_OUT", FIG)
f    <- setNames(file.path(FIG, CONFIG$panels), names(CONFIG$panels))
html <- file.path(BASE, CONFIG$html)
miss <- c(f, html)[!file.exists(c(f, html))]
if (length(miss)) stop("Missing input file(s):\n  ", paste(miss, collapse = "\n  "))
FONT <- if ("Helvetica" %in% systemfonts::system_fonts()$family) "Helvetica" else "Liberation Sans"

img <- lapply(f, readPNG)
ar  <- sapply(img, function(m) nrow(m) / ncol(m))      # height / width
pxw <- sapply(img, ncol)

# ---------------- cluster key, read from the server's HTML legend ----------------
cluster_key <- function(path) {
  s  <- paste(readLines(path, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
  js <- regmatches(s, regexpr('(?s)<script type="application/json"[^>]*>.*?</script>', s, perl = TRUE))
  js <- sub('(?s)^<script[^>]*>', '', sub('</script>$', '', js, perl = TRUE), perl = TRUE)
  refs <- fromJSON(js, simplifyVector = FALSE)[[1]]$roots$references
  byid <- setNames(refs, sapply(refs, `[[`, "id"))
  legend <- Filter(function(r) r$type == "Legend", refs)[[1]]
  items  <- lapply(legend$attributes$items, function(it) byid[[it$id]])
  out <- do.call(rbind, lapply(items, function(it) {
    lab <- it$attributes$label; lab <- if (is.list(lab)) lab$value else lab
    rr  <- byid[[it$attributes$renderers[[1]]$id]]
    gl  <- byid[[rr$attributes$glyph$id]]$attributes
    fc  <- gl$fill_color; fc <- if (is.list(fc)) fc$value else fc
    data.frame(label = lab, fill = fc, stringsAsFactors = FALSE)
  }))
  out
}
ck <- cluster_key(html)
cat("Cluster key from the HTML legend (server order = rank order):\n")
print(ck[, c("label", "fill")], row.names = FALSE)
if (ck$label[1] != CONFIG$rank1) stop("HTML legend rank 1 is ", ck$label[1], ", expected ", CONFIG$rank1, ": wrong file?")

# ---------------- geometry (mm) ----------------
W <- CONFIG$W; M <- CONFIG$M; G <- CONFIG$G; TAG <- CONFIG$TAG; KEY <- CONFIG$KEY; BKEY <- max(CONFIG$BKEY, 0.8 + 2.4 * length(CONFIG$bond_types)); RAMA_W <- CONFIG$RAMA_W
G_AB <- CONFIG$G_AB; KEY_LINE <- CONFIG$KEY_LINE; KEY_GAP <- CONFIG$KEY_GAP
stopifnot(CONFIG$rama_mode %in% c("fixed", "fill", "fill_cap"))
# cluster-key entry widths (mm), measured before the layout so the key band can hold 1 or 2 lines
key_w <- local({ pdf(NULL); on.exit(dev.off())
  CONFIG$KEY_DOT + 0.8 + sapply(ck$label, function(l) convertWidth(grobWidth(textGrob(l,
    gp = gpar(fontsize = CONFIG$key_pt, fontfamily = FONT,
              fontface = if (identical(l, CONFIG$highlight)) "bold" else "plain"))), "mm", valueOnly = TRUE)) })
solve <- function(KEY) {
S <- 25
for (i in 1:500) {                       # solve: PDBsum column width follows the figure height
  Lw <- W - 2 * M - S - G
  P  <- pxw["a"] + pxw["b"]; hpx <- max(nrow(img$a), nrow(img$b))
  if (CONFIG$rama_mode != "fixed")       # c height = row-1 height (solved), optionally capped
    RAMA_W <- unname(hpx * (Lw - G_AB - G) / P / (ar["c"] + hpx / P))
  if (CONFIG$rama_mode == "fill_cap") RAMA_W <- min(RAMA_W, CONFIG$RAMA_CAP)
  s  <- (Lw - G_AB - G - RAMA_W) / P                     # mm per pixel, shared by a and b
  h1 <- hpx * s
  h2 <- (Lw - 2 * G) / (1 / ar["e"] + 1 / ar["f"] + 1 / ar["g"])
  Hin <- TAG + h1 + G + TAG + h2 + KEY
  dh  <- Hin - TAG - BKEY
  S2  <- dh / ar["d"] + 0.3
  if (abs(S2 - S) < 1e-6) break
  S <- S2
}
list(S = S, Lw = Lw, s = s, h1 = h1, h2 = h2, Hin = Hin, dh = dh, RAMA_W = RAMA_W)
}
sol <- solve(KEY)
ef_span <- with(sol, 2 * h2 / ar["e"] + G)                       # width under e and f
KEY_ROWS <- if (sum(key_w) + KEY_GAP * (length(key_w) - 1) <= ef_span) 1 else 2
if (KEY_ROWS == 2) { KEY <- KEY + KEY_LINE; sol <- solve(KEY) }
list2env(sol, environment())
H <- unname(Hin + 2 * M)
y1 <- M + TAG; y2 <- y1 + h1 + G + TAG
slot <- list(                                            # x, y (top), w, h
  a = c(M,                                y1, pxw["a"] * s, h1),
  b = c(M + pxw["a"] * s + G_AB,          y1, pxw["b"] * s, h1),
  c = c(M + (pxw["a"] + pxw["b"]) * s + G_AB + G, y1, RAMA_W, h1),
  e = c(M,                                y2, h2 / ar["e"], h2),
  f = c(M + h2 / ar["e"] + G,             y2, h2 / ar["f"], h2),
  g = c(M + h2 / ar["e"] + h2 / ar["f"] + 2 * G, y2, h2 / ar["g"], h2),
  d = c(M + Lw + G,                       y1, S, dh))
slot <- lapply(slot, unname)

LET <- if (is.null(CONFIG$letters)) setNames(letters[1:7], letters[1:7]) else CONFIG$letters
stopifnot(setequal(names(LET), letters[1:7]), setequal(unname(LET), letters[1:7]))
mmvp <- function(x, y, w, h) viewport(x = unit(x, "mm"), y = unit(H - y, "mm"),
                                      width = unit(w, "mm"), height = unit(h, "mm"),
                                      just = c("left", "top"))
placed <- list()
draw_panel <- function(k, valign = "centre") {
  s_ <- slot[[k]]; a <- ar[[k]]
  pw <- min(s_[3], s_[4] / a); ph <- pw * a                # largest fit, aspect preserved
  px <- s_[1] + (s_[3] - pw) / 2
  py <- if (valign == "top") s_[2] else s_[2] + (s_[4] - ph) / 2
  pushViewport(mmvp(px, py, pw, ph)); grid.raster(img[[k]], interpolate = TRUE); popViewport()
  grid.text(LET[[k]], x = unit(s_[1], "mm"), y = unit(H - s_[2] + TAG - 0.2, "mm"), just = c("left", "top"),
            gp = gpar(fontsize = CONFIG$tag_pt, fontface = "bold", fontfamily = FONT))
  placed[[k]] <<- c(slot_w = s_[3], slot_h = s_[4], w = pw, h = ph, x = px, y = py)
}

# ---------------- keys (6 pt), reproduced from the cropped-out originals ----------------
# PDBsum key (measured from a PDBsum interface screenshot's key row, 2026-11-21):
#   salt bridge  solid line  #FF0000, 25 x 3 px      hydrogen bond solid line #049AFC, 24 x 3 px
#   non-bonded   7 vertical ticks #FC9A04, each ~1.8 x 6 px, period 4 px, 25 px long
#   disulphide   solid line  #FFF100, 25 x 3 px (listed only when the job has any: a key lists
#                only categories present in its panel)
#   labels black.
# Cluster key (measured from the Bokeh legend of a HADDOCK 2.4 irmsd_hs_scatter export):
#   filled circle in the cluster colour with a filled equilateral triangle of the same colour
#   INSCRIBED in it (apex on the circle's top, base corners on the circle, base at 3/4 height);
#   black outlines ~11% of the diameter on both; "Other" = white circle only; labels #444444.
gp6  <- gpar(fontsize = CONFIG$key_pt, fontfamily = FONT)
txtw <- function(l) convertWidth(grobWidth(textGrob(l, gp = gpar(fontsize = CONFIG$key_pt, fontfamily = FONT,
          fontface = if (identical(l, CONFIG$highlight)) "bold" else "plain"))), "mm", valueOnly = TRUE)
draw_bond_key <- function() {                     # centred under d
  d <- placed$d; L <- 3.6; u <- L / 25            # u = one PDBsum key pixel, in mm
  spec <- list(salt       = list("Salt bridges",        "#FF0000", "line"),
               disulphide = list("Disulphide bonds",    "#FFF100", "line"),
               hbond      = list("Hydrogen bonds",      "#049AFC", "line"),
               nonbonded  = list("Non-bonded contacts", "#FC9A04", "ticks"))
  rows <- spec[intersect(names(spec), CONFIG$bond_types)]       # PDBsum's own key order
  labs <- sapply(rows, `[[`, 1)
  stopifnot(CONFIG$bond_key %in% c("block", "pyramid"))
  roww <- L + 1.0 + sapply(labs, txtw)           # each row's own width
  cx   <- unname(d["x"] + d["w"] / 2)
  xs   <- if (CONFIG$bond_key == "pyramid") pmin(cx - roww / 2, W - M - roww)   # each row centred on d
          else rep(min(cx - max(roww) / 2, W - M - max(roww)), length(roww))    # one left edge (v2)
  y0 <- unname(d["y"] + d["h"] + 1.8); dy <- 2.4
  line_sym <- function(col, yy, x0)
    grid.rect(unit(x0, "mm"), unit(H - yy, "mm"), unit(L, "mm"), unit(3 * u, "mm"),
              just = c("left", "centre"), gp = gpar(fill = col, col = NA))
  tick_sym <- function(col, yy, x0)
    for (i in 0:6) grid.rect(unit(x0 + (1.1 + 4 * i) * u, "mm"), unit(H - yy, "mm"),
                             unit(1.8 * u, "mm"), unit(6 * u, "mm"),
                             just = c("left", "centre"), gp = gpar(fill = col, col = NA))
  for (i in seq_along(rows)) {
    yy <- y0 + (i - 1) * dy; xr <- unname(xs[i])
    if (rows[[i]][[3]] == "line") line_sym(rows[[i]][[2]], yy, xr) else tick_sym(rows[[i]][[2]], yy, xr)
    grid.text(labs[i], unit(xr + L + 1.0, "mm"), unit(H - yy, "mm"),
              just = c("left", "centre"), gp = gpar(fontsize = CONFIG$key_pt, fontfamily = FONT, col = "black"))
  }
  bond_key_span <<- c(left = min(xs), right = max(xs + roww), bottom = y0 + (length(rows) - 1) * dy + 1.2)
}
draw_cluster_key <- function() {                  # 1 or 2 centred lines under e and f only
  e <- slot$e; ff <- slot$f
  dot <- CONFIG$KEY_DOT; gap <- KEY_GAP; pad <- 0.8
  widths <- dot + pad + sapply(ck$label, txtw)
  rows <- split(seq_len(nrow(ck)), ceiling(seq_len(nrow(ck)) / ceiling(nrow(ck) / KEY_ROWS)))
  cluster_key_span <<- c(left = Inf, right = -Inf)
  for (ri in seq_along(rows)) {
  idx <- rows[[ri]]
  total <- sum(widths[idx]) + gap * (length(idx) - 1)
  x <- (e[1] + ff[1] + ff[3]) / 2 - total / 2; xl <- x
  yy <- y2 + h2 + KEY / 2 + (ri - (length(rows) + 1) / 2) * KEY_LINE
  for (i in idx) {
    cx <- x + dot / 2
    r <- dot / 2; cyu <- H - yy; lw <- CONFIG$KEY_DOT * 0.4157   # outline ~11% of the diameter
    grid.circle(unit(cx, "mm"), unit(cyu, "mm"), unit(r, "mm"),
                gp = gpar(fill = ck$fill[i], col = "black", lwd = lw))
    if (ck$label[i] != "Other")
      grid.polygon(unit(cx + 0.95 * r * c(0, -sin(pi / 3), sin(pi / 3)), "mm"),
                   unit(cyu + 0.95 * r * c(1, -0.5, -0.5), "mm"),
                   gp = gpar(fill = ck$fill[i], col = "black", lwd = lw, linejoin = "round"))
    hl <- identical(ck$label[i], CONFIG$highlight)
    grid.text(ck$label[i], unit(x + dot + pad, "mm"), unit(H - yy, "mm"), just = c("left", "centre"),
              gp = gpar(fontsize = CONFIG$key_pt, fontfamily = FONT,
                        fontface = if (hl) "bold" else "plain", col = if (hl) "black" else "#444444"))
    x <- x + widths[i] + gap
  }
  cluster_key_span <<- c(left = min(cluster_key_span[1], xl), right = max(cluster_key_span[2], x - gap))
  }
}

# ---------------- render ----------------
stopifnot(CONFIG$final_format %in% c("jpeg", "tiff+jpeg"))
fn <- if (!FINAL) file.path(OUT, paste0("fig_", CONFIG$job, "_draft.png")) else
      if (CONFIG$final_format == "jpeg") tempfile(fileext = ".png") else file.path(OUT, paste0("fig_", CONFIG$job, ".tiff"))
if (FINAL && CONFIG$final_format == "jpeg") {
  agg_png(fn, width = W, height = H, units = "mm", res = 600, background = "white")   # lossless, deleted below
} else if (FINAL) {
  agg_tiff(fn, width = W, height = H, units = "mm", res = 600, compression = "lzw", background = "white")
} else {
  agg_png(fn, width = W, height = H, units = "mm", res = 300, background = "white")
}
grid.newpage()
for (k in c("a", "b", "c", "e", "f", "g")) draw_panel(k)
draw_panel("d", valign = "top")
draw_bond_key(); draw_cluster_key()
invisible(dev.off())
if (FINAL) {                                  # JPEG at 600 dpi via magick (never ragg::agg_jpeg: no dpi tag)
  if (!requireNamespace("magick", quietly = TRUE)) stop('Run install.packages("magick") once, then re-run.')
  jpg <- file.path(OUT, paste0("fig_", CONFIG$job, ".jpg"))
  magick::image_write(magick::image_read(fn), jpg, format = "jpeg",
                      quality = 100, density = "600x600")
  if (CONFIG$final_format == "jpeg") unlink(fn)   # the lossless 600-dpi PNG is temporary
}

# ---------------- check table ----------------
dpi <- if (FINAL) 600 else 300
cat(sprintf("\nCHECK TABLE -> %s\n  canvas %d x %.1f mm = %d x %d px at %d dpi\n", fn, W, H,
            round(W / 25.4 * dpi), round(H / 25.4 * dpi), dpi))
for (k in c("a", "b", "c", "d", "e", "f", "g")) {
  p <- placed[[k]]
  eff <- pxw[[k]] / (p["w"] / 25.4)
  sp  <- if (!is.null(CONFIG$src_px) && k %in% names(CONFIG$src_px)) unname(CONFIG$src_px[[k]]) else NA
  cat(sprintf("  %s (slot %s)  slot %5.1f x %5.1f | placed %5.1f x %5.1f mm | aspect %.3f = %.3f (not stretched) | %4.0f dpi effective%s\n",
              LET[[k]], k, p["slot_w"], p["slot_h"], p["w"], p["h"], ar[[k]], p["h"] / p["w"], eff,
              if (is.na(sp)) "" else sprintf("  | SOURCE %d px = %.0f dpi (resampled; quote THIS)", sp, sp / (p["w"] / 25.4))))
}
cat(sprintf("  a, b scale: %.4f mm/px both (same magnification)\n", s))
cat(sprintf("  bond key: %.1f to %.1f mm (PDBsum column, slot d, spans %.1f to %.1f), centred offset %.2f mm, bottom %.1f of %.1f mm  %s\n",
            bond_key_span["left"], bond_key_span["right"], placed$d["x"], placed$d["x"] + placed$d["w"],
            (bond_key_span["left"] + bond_key_span["right"]) / 2 - (placed$d["x"] + placed$d["w"] / 2),
            bond_key_span["bottom"], H,
            if (bond_key_span["left"] >= slot$g[1] + slot$g[3] + 0.5 && bond_key_span["right"] <= W - M + 1e-6 &&
                bond_key_span["bottom"] <= H - 0.5) "fits" else "!! OVERFLOW"))
cat(sprintf("  cluster key: %.1f to %.1f mm, under the two scatters, slots e+f (%.1f to %.1f)  %s\n", cluster_key_span[1], cluster_key_span[2],
            slot$e[1], slot$f[1] + slot$f[3],
            if (cluster_key_span[1] >= slot$e[1] && cluster_key_span[2] <= slot$f[1] + slot$f[3]) "fits" else "!! OVERFLOW"))
cat(sprintf("  layout: a-b gap %.1f mm; row-1 third slot (c) %s, %.1f mm wide; cluster key lines: %d\n",
            G_AB, CONFIG$rama_mode, RAMA_W, KEY_ROWS))
cat(sprintf("  text set here: %g pt bold panel letters; %g pt keys (text INSIDE raster panels is not measured here)\n",
            CONFIG$tag_pt, CONFIG$key_pt))
