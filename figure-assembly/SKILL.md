---
name: "figure-assembly"
description: "Assemble publication-quality multi-panel figures from PyMOL, PDBsum, PROCHECK, HADDOCK Bokeh or R panels: verify sources, prep panels, derive layout options with mock-ups, render and check."
---

# Figure assembly

BUILD: figure-assembly v1.3 (2026-11-23). Built from skill-staging-figure-assembly.md v5 (762 lines),
after Figure A (approved 2026-11-21) and Figure B (chosen 2026-11-22); v1.1 added the Figure C lessons
(FIGURE DESIGN receipt, 2026-11-23); v1.2 closes the gaps found by reviewing v1.1 against the scripts
(canonical copy, template options, resample aspect, stale prompt state); v1.3 (review of v1.2) corrects the v3
default-difference count, marks the original Figure A/Figure B lettering in the catalogue and adds the mirror refresh.
Paper-specific choices are logged as OPTIONS, not rules. Every rule below was
confirmed on a render, a file, a measurement or the author's words; unconfirmed items say [U].

## 0. Scope, hand-offs, gate

This skill ASSEMBLES figures. It does not analyse data, choose bonds, render molecules or write captions.

| Task | Owner |
|---|---|
| Which bonds/residues may be drawn; the display rule | docking-analysis |
| PyMOL scripts, renders, matching the views of two renders | pymol-overview-fig |
| Bar charts from raw data | bar-chart-generator |
| Legend (caption) text | scientific-writing |

GATE before any figure job: quote "BUILD: figure-assembly v1.3", and the build lines of the skills you
hand to ("BUILD: docking-analysis v1.3", "BUILD: pymol-overview-fig v1.1"). If a line is absent, stop
and say so. Paper facts (scores, residues, clusters, bond lists) come only from the project's content
files, never from this skill.

## 1. Scripts (fetch first)

The scripts ship with this skill in `scripts/`. Run them from there; if you keep a working copy
elsewhere, compare the two before use, say which you ran, and move any replaced file to
`_superseded YYYY-MM-DD/` rather than overwriting it.

| Script | Use |
|---|---|
| `verify_sources.py` | `python3 -I verify_sources.py --irmsd HTML [--fcc HTML] [--box HTML] [--rama PDF] [--expect JSON]` - decodes HADDOCK Bokeh exports and the PROCHECK PDF; prints the rank table and every identity check; exit 1 on any MISMATCH |
| `pse_info.py` | `python3 -I pse_info.py S.pse [--pml S.pml]` - camera view and distance, objects and enabled state, .pml set_view vs session; no PyMOL needed (PyMOL classes are stubbed when the pickle loads) |
| `prep_panels.py` | `content-crop`, `pad-aspect`, `pdbsum-diagram`, `rama-clean`, `bokeh-crop`, `edge-check` (molecule renders only), `sharpen`, `rotate`, `axis` (header lists arguments) |
| `bokeh_render.js` | headless render of a Bokeh HTML export (Node + Playwright). If Playwright cannot download its browser, symlink an installed Chrome for Testing into the two paths Playwright expects (`chromium-<v>/chrome-linux64/chrome`, `chromium_headless_shell-<v>/chrome-headless-shell-linux64/chrome-headless-shell`). Regression test after ANY render-environment change: re-render an approved panel and require 0 differing pixels (Figure B i-RMSD reproduced, 2026-11-23) |
| `fig_template.R` | the single geometry engine: CONFIG -> draft PNG (mock-ups too) -> FINAL; prints the check table. v3 CONFIG options: `KEY_DOT` (cluster-key circle, mm - one place, drives measurement, circle and outline), `bond_key` "block" or "pyramid", `highlight` (one key label bold black), `src_px` (pre-resample pixel width per letter -> SOURCE dpi in the check table). Defaults reproduce v2 except the key outline (below) |

Tested 2026-11-22: `fig_template.R` v2 reproduces the approved Figure A and Figure B drafts pixel for pixel;
`verify_sources.py` 18/18 on both jobs; `prep_panels.py` reproduces every Figure B panel.
Tested 2026-11-23 (Figure C): `verify_sources.py` 17 MATCH + the "Other" box reproduced once the cluster-field-0
rule was applied; `bokeh_render.js` on Chrome for Testing reproduced the approved Figure B i-RMSD panel with 0
differing pixels; `fig_template.R` v3 at Figure C settings reproduces the author's own job script output
pixel for pixel. v3 AT DEFAULTS differs from v2 in ONE respect: the cluster-key outline is `KEY_DOT * 0.4157`
(0.83 at a 2.0 mm dot) where v2 hardcoded `lwd 0.8`. The pixel count depends on the job (measured
2026-11-23 against the approved drafts at 300 dpi: Figure A 1326 px, Figure B 2147 px; Figure C's own figure 2994 px),
all inside the cluster-key band. Re-baseline Figure A and Figure B when they are rebuilt; nothing else changes.
(The template's header once said "DEFAULTS REPRODUCE v2 EXACTLY"; corrected 2026-11-23, code unchanged.)

## 2. Workflow (gates; stop at each for the author)

These gates replace any step sequence an opening prompt sets. At a gate, independent decisions go to
the author as ONE batched list.

SOURCE INTEGRITY (author, 2026-11-23; all papers): a source file is never overwritten or altered; work
on copies. Crop and pad need no permission. Any content-changing step (label removal, key redraw,
sharpen, rotate, mask) needs the author's permission per panel BEFORE it runs, and is named in the
legend notes. PDBsum diagrams are never altered.
"ALTERED" MEANS THE CONTENT: masking, redrawing, moving, recolouring or removing a contact, a residue or a
label. Resampling and sharpening change no content and ARE allowed on a PDBsum diagram with the author's
permission (5.3) - so "never altered" and "sharpened for print" are not in conflict.

0. READ THE AUTHOR'S PRIOR FIGURES FIRST (their shipped sibling figures and scripts): match their look
   and method; offer variation as options, never as a silent change.
0a. VERIFY THE OPENING PROMPT AGAINST THE LIVE FILES before acting on anything it asserts (panel sets,
   viewports, which files exist, what a script contains). A prompt carries the state of the day it was
   written. Report each difference in one line and work from the files (2026-11-23: a Figure C brief named a
   six-panel template, `viewport 415,500` and "no PyMOL session exists"; all three were out of date and
   correcting them cost two turns).
1. ONE JOB (one figure) PER MESSAGE. Announce slow work on the author's computer before it runs.
2. INVENTORY + IDENTITY (gate 1). Per panel: letter | source file (exact name, folder) | how prepared |
   pixel size | status. Then:
   - md5 of each source on the author's computer = md5 of the copy used;
   - `verify_sources.py --expect` with the content file's values: every line MATCH, else stop;
   - two copies of one export: diff them (they have differed only in `sizing_mode`); use the one the
     author's records name;
   - PNG size from header bytes; PDF page from MediaBox; quote folder names exactly (spaces, trailing
     spaces exist).
3. RENDER CHECKS (before layout):
   - `prep_panels.py edge-check` on every MOLECULE render (not plot panels: their frames touch the edge
     by design): ink on an edge = the molecule is CLIPPED; no crop fixes it; tell the author (re-render,
     or accept).
   - `pse_info.py --pml`: camera distance of each render; .pml vs .pse; enabled distance objects.
     Same mm/px gives the same molecular SIZE only at the same camera distance. PRINT any camera-distance
     difference between two views of one complex in gate 1 (e.g. b about 13 %
     larger); if the author keeps the renders, it goes into the legend notes.
   - Display rule: the render's labels, stick/interface selections and distance objects = the
     confirmed list ONLY (read the .pml selections; view the render). Anything else: stop.
4. LAYOUT OPTIONS (gate 2; section 4): mock-ups from the REAL panels, a numbers table, a recommendation
   with reasons; the author chooses. Decide layout, canvas, panel set and production method BEFORE the
   author makes any further panel file.
5. PREP each panel by its handler (section 5). Name prepared panels `<job>_panel_<letter>_<content>.png`.
   GATE 1b (author, 2026-11-23): show every prepared panel, with the list of steps applied to each, for
   the author to verify BEFORE any panel goes into the R script.
6. ASSEMBLE with `fig_template.R` (copy to `fig_<job>.R`, fill CONFIG). Draft = 300-dpi PNG. Once the
   layout is approved, build through to the draft without asking whether to proceed: the deliverable is
   the script and the draft, and the author reverses what they do not want.
7. CHECK TABLE (section 7) must pass; LOOK at the draft; show it to the author.
8. FINAL after approval: the code line `FINAL <- FALSE` -> TRUE (never a comment quoting it). Ask where
   it runs (the author's R/RStudio or the workspace).
9. DELIVER: fresh file names (`_v2`...) for any rewrite; READ BACK every file on the author's computer
   (PNG: hash of decompressed IDAT, not file md5 - transfer adds a chunk; text: md5); move superseded
   intermediates to `_superseded YYYY-MM-DD/` (move, never delete). A handoff is a write too: check every
   file it names exists.
10. HAND-OFFS: legend notes for the caption writer (section 6.4); store changes and display-rule
    exceptions as receipts/paste blocks per project rules; lessons appended to the staging file.

## 3. Publication specs

| Spec | Value | Status |
|---|---|---|
| Springer widths | 84 or 174 mm; height <= 234 mm; lettering 8-12 pt; combination art >= 600 dpi, halftone >= 300, line art 1200; no titles inside figures; lowercase panel letters; RGB | [V] read from guidelines |
| Nature family | 89 / 183 mm; height <= ~247 mm; 5-7 pt text; 8 pt bold panel letters | [U] |
| Elsevier | <= 190 x 240 mm | [U] |
| choices (author; an option for other papers) | letters 8 pt bold lowercase in reading order; keys 6 pt (below a 7 pt floor - flag per journal); Helvetica (Liberation Sans fallback); white background; equal gutters; one grid | [V] |

Check the target journal's live page before any final; with no journal, width rests on the author's
precedent (174 mm) - say so. Effective dpi = image px / (placed mm / 25.4); flag < 300 / < 600.
Printed pt of text inside a raster = glyph cap height px x (placed mm / image px) / 0.72 x 2.835;
no script measures it yet [U] - measure by hand when text may be below the journal minimum.
Output (an author's choice; options below): 600-dpi JPEG via magick from a deleted lossless PNG
(`final_format = "jpeg"`); `"tiff+jpeg"` if a journal asks for TIFF. Never `ragg::agg_jpeg` (no dpi tag;
non-standard colour transform).

## 4. Layout: options, not rules

The author: "there is no right or wrong here ... the skill must not log any arrangement as the
penultimate, but it should log many different options." So: know the hard specs, derive several
arrangements from the real panels, show mock-ups with numbers, recommend one with reasons, let the
author choose. Within one paper, "uniform" = same grid family, keys, fonts, gutters, letters and
production method - NOT identical heights or panel sizes.

### 4.1 Options catalogue (all valid; "chosen" = chosen for that figure)

| Option | Arrangement | Example numbers | Notes |
|---|---|---|---|
| V1 right spine (shipped in an earlier figure) | row 1 a surface, b cartoon; row 2 i-RMSD, FCC (+ cluster key), Ramachandran; right column PDBsum diagram + bond key | 174 x 109 mm, 6 panels | big structures, compact; Figure A panels in V1 solve to 174 x 115 |
| V2 model/run rows + full-height interface column | row 1 a surface, b cartoon (same mm/px), c Ramachandran; row 2 e i-RMSD, f FCC, g box plot; d PDBsum full height right + bond key under it; cluster key under e+f. LETTERING in this and the next four rows is the ORIGINAL Figure A/Figure B one (c = Ramachandran, g = box plot); now uses the "Panel ORDER" row below (c box plot, g Ramachandran) - same slots, re-letter when rebuilt | Figure A chosen: gap 2.5, Rama fixed 34 mm -> 174 x 101.8 | reads "the model" / "the run's models" |
| V2, Rama fills row 1 | as V2; c height = row-1 height | Figure B new renders: 116.7 mm; c 59 x 53 (largest panel in row 1) | no white under c; c can outweigh the structures |
| V2, Rama fills row, capped | as V2; fill but max width | Figure B CHOSEN: gap 1.0, cap 45 -> 174 x 124.5; a 48.6 x 61.7, b 39.9 x 58.6, c 45 x 40.6 | structures lead; taller |
| V2 + in-plane rotation of b | b turned to match a's orientation | Figure B old renders, b +15 deg, Rama fill: 110.0 mm, c 51 x 46 | labels tilt; author liked it |
| V2 + common rotation of a and b | both turned so the partner's long axis sits at a chosen angle | -43 deg 110.0 mm / Rama 51; -35 106.5 / 47; -30 104.3 / 44; -25 102.1 / 41.5; -20 99.6 / 38.5; -15 96.8 / 35 | flatter = shorter figure, smaller c, more label tilt; full horizontal made a,b h/w 0.41 (too small) |
| Ramachandran in row 2 (4 panels) | | structures ~2x larger, plots -56 % area, text ~2 pt | author: "not slight" |
| Ramachandran under the PDBsum column | | Ramachandran ~25 mm wide | unreadable at that width |
| Three rows + separate legend cell | | 174 x 160 mm | author disliked the legend cell ("takes up too much space"); built on a wrong PDBsum premise |
| Bar-chart figures | bar-chart-generator output assembled with patchwork | 180-183 mm wide | points over bars; one significance system |
| V1-type, third slot fixed | row 1 a, b, c box plot (34 mm); row 2 e, f, g Ramachandran; d PDBsum full height right | Figure C: 174 x 101.8 | 8.3 mm white under the box plot |
| V1-type, third slot fills the row | as above, slot 3 `fill` | Figure C CHOSEN: 174 x 99.6 | no white; 2.2 mm shorter |
| V2 fill-capped (45 mm) | as above, `fill_cap` | Figure C: ~174 x 97.1 (estimate) | extra machinery for < 1 mm |
| V4 wide a and b, four panels across row 2 | | Figure C: 174 x 95.5 | structures +35 %; e, f 42.5 -> 31.7 mm wide, axis text ~3 -> 2.1 pt; 11-entry key in 66 mm |
| a over b stacked, Ramachandran beside | | Figure C: 174 x 158.8 | dead end for landscape renders: 61.3 mm empty column (or a 78.5 mm Ramachandran) |
| Panel ORDER by analysis sequence | a surface, b cartoon, c restraints box plot, d PDBsum, e i-RMSD, f FCC, g Ramachandran | CHOSEN (author, 2026-11-23), all three figures | follows the Methods (restraints -> ranking -> interface -> stereochemistry); a validation panel sits last; a full-height column's letter falls between rows |

Add every option shown for a new figure to the staging catalogue with its numbers, the author's
choice and stated reason - without ranking.

### 4.2 Settings (fig_template.R CONFIG)

- `G_AB` gap between a and b (2.5 or 1.0 mm used): small reads a+b as one pair, returns width.
- `rama_mode`: "fixed" (`RAMA_W`) | "fill" | "fill_cap" (`RAMA_CAP`). It sizes the row-1 THIRD SLOT,
  whatever that slot holds (the Ramachandran in Figure A/Figure B; the box plot in Figure C). Fill solves
  RAMA_W = hpx(Lw - G_AB - G) / P / (ar_c + hpx/P), P = a+b pixel widths.
- In-plane rotation of a render (`prep_panels.py rotate`) = PyMOL "turn z": no new view, no re-render;
  costs: labels tilt, lighting turns, a clipped edge becomes a slanted cut. Measure angles with
  `prep_panels.py axis` (eye estimates were 10 deg vs 13-15 measured); surface bulk biases PCA, so
  compare by eye too.
- Cluster key: one line when it fits under e+f, else two balanced, centred lines (+2.6 mm band; from
  ~6 entries at 6 pt); entry gap 2.6 mm, dot-to-label 0.8 mm.
- `KEY_DOT` is the cluster-key circle diameter and the ONLY place to set it: it drives the pre-layout width
  measurement, the drawn circle and the outline weight (`KEY_DOT * 0.4157`, about 11 % of the diameter).
  Hardcoding the size instead puts it in three places; changing one throws the key's centring and its
  line-wrap off, because the widths are measured before the layout is solved.
- Cluster-key dot size, options rendered for Figure C: 2.0 (Figure A/Figure B first builds), 1.6, 1.4, 1.2 mm -
  all fit two lines. 1.4 CHOSEN for all three figures (author, 2026-11-23): nearer the printed
  data markers (circles 0.66 mm, cluster-mean triangles 1.33 mm). 0.66 rejected: the inscribed triangle
  disappears. Measure the printed data markers before choosing.
- Bond key, two options: (i) block centred, rows left-aligned (swatches form a column; Figure A/Figure B first
  builds); (ii) PYRAMID, each row centred on d's midline (CHOSEN, 2026-11-23). Either way: nudged
  inside the right margin when d is narrow (< ~25 mm), never over g.
- Locating emphasis for a non-ranked item (e.g. a rank-2 cluster): only where the panel can carry it.
  Server screenshots cannot be re-styled, so it reaches only the key (e.g. "Cluster N" bold black).
  Say this BEFORE the author agrees to it.
- Gutters 2.5 mm, outer margin 3 mm, letter band 3 mm; no per-panel plot.margin (the sibling's 6 mm
  margins caused gaps).

### 4.3 Geometry

- Equal-height row in width Lw with gutters G: h = (Lw - (n-1)G) / sum(1/ar_i); w_i = h / ar_i.
- Shared scale for two views of one object: s = free width / sum(px widths); slot widths differ.
- Full-height tall column (PDBsum diagram, h/w ~3.2-3.8): its height follows the figure height and its
  width = height / ar; solved together with the left block (fixed point). Enlarging it needs a taller
  figure.
- Placement: largest fit inside the slot at the image's own aspect; never stretched.
- Canvas height is never fixed first: it follows from the panels.

### 4.4 How to recommend (show these per option)

1. The scientific panels lead: structures not outweighed by a validation panel (area share).
2. White space per slot (check table).
3. Height and page fit vs the paper's other figures (consistency is a value, not a rule).
4. Smallest printed text per panel vs the journal minimum.
5. Effective dpi per panel.
6. Cost to the author (re-render, re-screenshot): ask first; offer pixel-only options.
7. Fidelity: no stretch; rotation disclosed; display rule unchanged.
8. Letter order: one option is the analysis / Methods order (validation panels last) - offer it beside
   the reading-position order.
9. Deliverability: every agreed treatment (emphasis, recolour, relabel) must be possible on that panel
   type; check before agreeing.

## 5. Source handlers

### 5.1 PyMOL render
- Best: render at the slot's pixel size (px = mm / 25.4 x dpi) - pymol-overview-fig owns renders.
- Otherwise `content-crop` (non-white box + 12 px), then shared scale (preferred) or `pad-aspect`.
  Never content-crop a render made to its slot.
- Record the cartoon's bond colours (`set dash_color`); if they differ from the PDBsum key, say so to
  the caption writer.
- PyMOL labels print small (~2.7 pt measured); the label-size fix belongs to pymol-overview-fig.
- If unsure an object was enabled at render time, ask.

### 5.2 PDB file
Never rendered here; used only for identity (chains, ranges).

### 5.3 PDBsum interface screenshot
- `pdbsum-diagram`: keep the Chain A / Chain B diagram only (anchors on header colours violet
  (204,102,255) and red (255,0,0)); check visually from the header to the last residue row. Drop the
  statistics table, icons, key and footnote; redraw the key in R.
- DISPLAY RULE: the diagram shows every contact the tool found, including excluded ones. STANDING RULE
  (author, 2026-11-23): the diagram is kept UNALTERED - no per-job question. List the excluded contacts
  that appear (e.g. one salt bridge and one H-bond) in the legend notes, so the
  Results writer does not describe them. (Masking or redrawing would need the author's permission under
  SOURCE INTEGRITY.)
- Resolution: ~970 px screenshots give ~150-200 dpi in a 25-28 mm column; the server is retired, so
  state it. Capture high-zoom or the PDF diagram at run time for future work.
- Sharpening a low-resolution raster (any source, with permission): `prep_panels.py sharpen --mm W`
  (Lanczos to the placed width at 600 dpi + unsharp mask r3 120 % t3). Methods compared at print scale
  (Figure C): A bilinear (= `grid.raster(interpolate = TRUE)`) baseline; B Lanczos, slightly crisper;
  C Lanczos + unsharp, CHOSEN; D per-colour vector trace (potrace), REJECTED - distorts letters, white
  halos. `annotation_raster` defaults to `interpolate = FALSE` (hard pixels; used in earlier figures). The
  sharpened file's nominal 600 dpi is arithmetic: report the SOURCE dpi (e.g. 205 px in 26 mm = 200 dpi)
  in checks, legend notes and methods (`CONFIG$src_px`).
- RESAMPLING NEVER SETS BOTH DIMENSIONS. Take the target width from the placed mm and derive the height
  from the SOURCE aspect; setting both to the slot silently squashes the panel (2026-11-23: a PDBsum panel
  went from h/w 3.171 to 3.162, 0.3 %). The check table CANNOT catch this - it compares the file with
  itself, so it reports "not stretched" either way. `prep_panels.py sharpen` derives the height correctly.

### 5.4 PROCHECK Ramachandran (vector PDF)
- `rama-clean`: 600 dpi; crop box x 340-4436, y 648-4344 px (fixed page layout; h/w 0.902); removes
  every residue label by blanking its text operator; must print CLEAN (labels blanked = labels present,
  0 other text lost, 0 pixels changed outside the label boxes). Never redaction boxes (they erased a tick).
- Count labels from the content stream AND the text layer (`verify_sources.py`); `pdftotext` undercounts.
- Remove labels for every figure of a paper; keep the red outlier squares. Label removal is
  content-changing: ask once per paper (record the answer).

### 5.5 HADDOCK Bokeh HTML exports (i-RMSD scatter, FCC scatter, box plots)
- Use the server's own plot, not a re-plot (a re-plot changes titles, markers, error bars, whiskers).
- ONE render method per paper (fonts differ): headless = `bokeh_render.js`, viewport 516, scale 4 ->
  2000 x 1800, BokehJS from `npm pack @bokeh/bokehjs@<version in the HTML>`, 0 failed requests. A
  browser save-icon export has no toolbar but keeps legend and title, and is RGBA: flatten onto white.
- `bokeh-crop --html`: cut lines are FOUND (below the last toolbar-blue row; between title and frame;
  blank band before the legend); legend presence read from the HTML. Box plots have no legend or title.
- Tool facts (HADDOCK 2.4): 200 model rows then one summary row per cluster in rank order; whiskers on
  scatters = SAMPLE SD of the top four (table = population SD; factor sqrt(4/3)); box plots: type-7
  quartiles, whiskers clipped at the 1.5 x IQR fence; cluster colours by rank #1f77b4, #aec7e8,
  #ff7f0e, #ffbb78, #2ca02c, #98df8a, #d62728, #ff9896, #9467bd, #c5b0d5, Other white.
- Box plot choice: restraints energy (Eair) - commonly reported, carries no affinity reading; its
  legend stays descriptive.
- The box plot's "Other" box holds only models with cluster field 0; "Other" models whose cluster field
  lies beyond the reported ten are left out, so "Other" counts differ
  between the box plot and the scatters. `verify_sources.py` matches on cluster field 0; say
  the difference in the legend notes.
- `"sizing_mode":"fixed"` matters only for manual browser screenshots; the headless render uses a fixed
  viewport (all exports came out 500 x 450 CSS).

### 5.6 R / ggplot panels
Draw as vector grobs at exact mm; set every text size explicitly (theme_classic(7) prints ticks at
5.6 pt); run R in a UTF-8 locale ("Å").

### 5.7 Unseen software
1. Identify the format (vector -> rasterise >= 600 dpi; raster -> px and dpi; HTML/JS -> headless with
   the pinned library; screenshot -> display scale). 2. List every non-data element; crop, keep or
   redraw each. 3. Use a text layer to remove text. 4. Measure text pt and dpi. 5. Identity and
   display-rule checks. 6. Write a crop/clean function with checks; test it on 2-3 files; log it.

## 6. Keys and legend hand-off

1. Keys sit with their panel (choice; a separate legend cell is the other option, disliked by
   the author for its space): bond key under the PDBsum diagram; cluster key under the two scatters only
   (the box plot's axis names clusters). Key options: section 4.2.
2. A cropped-out key is REDRAWN to match the original, verified by measurement and side by side;
   never copy a sibling script's key unmeasured. Draw symbols as shapes, not glyphs.
   - PDBsum: salt bridge bar #FF0000 25 x 3 px; disulphide #FFF100 (only if any); H-bond #049AFC
     24 x 3 px; non-bonded 7 ticks #FC9A04 ~1.8 x 6 px, period 4 px, 25 px span; labels black;
     order salt, disulphide, H-bond, non-bonded. (A second capture measured bars 4 px tall: one drawn
     key per paper is an option; "each original wins" is the alternative.)
   - HADDOCK cluster key: filled circle in the cluster colour with an inscribed filled triangle, black
     outlines ~11 % of the diameter; Other = white circle; labels "Cluster N" #444444; labels and
     colours READ FROM THE HTML legend; the script stops if rank 1 differs from the content file.
3. Key text centred by measured widths; inside the canvas.
4. Legend notes for the caption writer, per figure: chain identities (PDBsum prints only Chain A/B);
   cartoon bond colours if they differ from the PDBsum key; error bars = server's sample SD, not the
   table's; whiskers fence-clipped; tool labels removed ("residue labels generated by PROCHECK removed
   for legibility"); the diagram shows every tool contact (standing rule, 5.3); "Other" not interpreted;
   any display filter stated qualitatively; excluded contacts visible in the PDBsum diagram (by name);
   "Other" counts that differ between panels; a camera-distance size difference between a and b;
   residue-level bonds whose drawn dash ends on one side-chain atom (Asn, Gln, His); any resampled panel
   with its SOURCE dpi.

## 7. Check table (printed after every render; all must pass)

Canvas mm and px; per panel slot mm | placed mm | aspect equal ("not stretched") | effective dpi |
source px and SOURCE dpi (differs from effective dpi only for a resampled panel);
shared-scale pair mm/px identical; keys centred, inside the canvas, bond key not over g; layout
settings used; text pt set in R; required files exist; HTML rank 1 = content file rank 1. Compute
every diagnostic from the actual layout values, never from another job's ratios.

## 8. Working with the author

- Decide layout, canvas, panel set and production method at the START, from mock-ups.
- Presentation choices (padding, key order, crop lines, wrap) may be decided by the chat, stated in a
  line as reversible; facts, framing, display-rule exceptions and which contacts appear stay with the
  author.
- One question at a time, EXCEPT independent decisions: batch them in one list (Project preference);
  plain words; checkable evidence (pixel coordinates, md5, a command).
- Targeted single-parameter changes; never stack a change on an untested one.
- Ask before anything that costs the AUTHOR work; look for a pixel-only workaround first. The chat's
  own work (building the script, the draft) is not a reason to ask.
- Own mistakes in one line and fix them.

## 9. Lessons that produced rules (keep in mind)

| Failure | Rule |
|---|---|
| Layout designed before reading the sibling figures (whole screenshot judged square) | 2.0 |
| Bokeh re-plot recommended, then reversed | 5.5 |
| Box-plot whiskers called standard Tukey | verify a tool's plot by reproducing its values |
| Redaction erased a tick; pdftotext undercounted labels (twice) | 5.4 |
| Silent stale writes to the author's computer (twice) | 2.9 read-back, fresh names |
| `FINAL` edit hit a comment line (three times) | anchor on the code line only |
| Keys copied from the sibling did not match the originals | 6.2 |
| Fixed-pixel crops failed on another machine | cut lines are found |
| Cluster key overflowed with 8 entries; bond key overflowed when d was narrow | 4.2 |
| A clipped render reached the draft | 2.3 edge-check |
| .pml and .pse views disagreed | 2.3 pse_info |
| Layout tuned on renders that were then replaced | re-run every check on new renders |
| "Other" box failed to reproduce on a run with > 10 clusters | 5.5 cluster field 0 |
| edge-check flagged plot frames as clipped (every job) | 2.3 molecule renders only |
| `pse_info.py` failed without PyMOL despite "no PyMOL needed" | stubbed classes |
| An agreed emphasis could not be delivered on server screenshots | 4.4 deliverability |
| A design brief with five stops ended before the figure existed | 2 gates replace prompt steps; 2.6 build through to the draft |
| Sharpened panel reported as 600 dpi | 7 source dpi |
| Same scale reported as same size across different camera distances | 2.3 |
| A stale opening prompt (panel set, viewport, missing files) was believed | 2.0a verify against the files |
| A resample set both dimensions and squashed the aspect; the check table could not see it | 5.3 |
| The script folder and the Project mirror drifted; a workaround was built for an existing fix | 1 canonical = the author's folder; compare before running |
| Key size hardcoded in three places | 4.2 KEY_DOT |