# ================================================================
# EXAMPLE — CARTOON OVERVIEW
# Receptor (lightblue, Chain A) × Ligand (lightorange, Chain B)
# File: example_complex.pdb
# ----------------------------------------------------------------
# Full cartoon, both chains complete.
# Interface residues as tiny sticks (radius 0.1).
# Salt bridges (red dashes, radius 0.08).
# H-bonds (yellow dashes, radius 0.04).
# Residue labels format ASP101, size 6.
# Loop regions at 20% transparency.
# ----------------------------------------------------------------
# ⚠️ ALL STRUCTURAL DATA FROM RAW PDB — PHASES 1-5.
# NOTHING INVENTED OR ASSUMED.
# If PDB cannot be loaded: STOP — do not proceed.
# ----------------------------------------------------------------
# Phase 1 — Chains confirmed from PDB:
#   Chain A: receptor, residues as read from the PDB
#   Chain B: ligand, residues as read from the PDB
#
# Phase 3 — Selected bonds (all distances PDB-calculated):
#   sb1  Asp101(OD2)[A]  ↔ Arg201(NH1)[B]   x.xx Å  salt bridge ✅
#   sb2  Asp101(OD1)[A]  ↔ His202(NE2)[B]   x.xx Å  salt bridge (borderline)
#   hb1  Arg104(NH1)[A] ↔ Gly203(O)[B]     x.xx Å  H-bond ✅
#   hb2  Arg103(NH1)[A] ↔ Ala208(O)[B]    x.xx Å  H-bond ✅
#   hb3  Arg104(NH1)[A] ↔ Gln204(OE1)[B]   x.xx Å  H-bond ✅
#   hb4  Arg103(NH2)[A] ↔ Val206(O)[B]    x.xx Å  H-bond ✅
#   hb5  His102(ND1)[A]  ↔ Trp207(NE1)[B]  x.xx Å  H-bond ✅
#   hb6  Arg104(NH2)[A] ↔ Asp205(N)[B]     x.xx Å  H-bond ✅
#
# Phase 4 — All 16 atoms verified present in PDB ✅
# Phase 5 — Bonus contacts:
#   Chain A: Asp101, His102, Arg104
#   Chain B: Arg201, His202, Gly203, Gln204, Trp207
# ================================================================

# ════════════════════════════════════════════════════════════════
# BASE BLOCK — identical in cartoon and surface scripts
# ════════════════════════════════════════════════════════════════

# --- CANVAS ---
viewport 415, 500

# --- CLEANUP ---
remove solvent
remove elem H
set valence, 0

# --- CORE SETTINGS ---
bg_color white
space cmyk
set orthoscopic, on
set opaque_background, on
set antialias, 1
set ray_shadows, 0

# --- SHARED LIGHTING ---
set ambient, 0.2
set direct, 0.8
set specular, 1

# --- HIDE EVERYTHING ---
hide everything

# --- CHAIN SELECTIONS (from Phase 1 PDB analysis) ---
select chainA, chain A
select chainB, chain B

# --- INTERFACE SELECTIONS (from Phase 3 bond endpoints — Phase 4 verified) ---
# ⚠️ For new jobs: re-derive from raw PDB Phases 1-5. Never copy from another job.
select stick_A, chain A and resi 101+102+103+104
select stick_B, chain B and resi 201+202+203+204+205+206+207+208
select all_sticks, stick_A or stick_B

# --- ORIENTATION (example-specific) ---
# For new jobs: orient all_sticks / zoom all_sticks, 8 / get_view → paste matrix
set_view (\
     0.964202881,    0.052825686,   -0.259821355,\
     0.109455064,   -0.971845031,    0.208600968,\
    -0.241493702,   -0.229576588,   -0.942847848,\
     0.000112489,   -0.000060343, -177.325851440,\
    -3.819139004,    2.091835976,  -17.358385086,\
  -6880.019042969, 7234.633300781,   30.000000000 )

# ════════════════════════════════════════════════════════════════
# CARTOON BRANCH — specific to cartoon representation
# ════════════════════════════════════════════════════════════════

# --- CARTOON LIGHTING ---
set spec_count, 5
set shininess, 50
set reflect, 0.5
set ray_trace_mode, 0
set ray_trace_gain, 1
set ray_transparency_contrast, 2.0
set display_gamma, 1

# --- CARTOON SHAPE SETTINGS ---
set cartoon_oval_length, 1
set cartoon_rect_length, 1
set cartoon_discrete_colors, on
dss
set cartoon_sampling, 10
set ribbon_sampling, 10
set cartoon_fancy_helices, 0
set cartoon_side_chain_helper, 1
set cartoon_highlight_color, default
set cartoon_rect_width, 0.25
set cartoon_oval_width, 0.25
set cartoon_loop_radius, 0.12
set cartoon_transparency, 0.2, ss l

# --- LABEL SETTINGS ---
set label_font_id, 7
set label_size, 6
set label_color, black
set label_position, [0.0, 0.0, 2.0]

# --- CARTOON REPRESENTATION ---
show cartoon
color lightblue, chainA and elem C
color lightorange, chainB and elem C
util.cnc("all", _self=cmd)

# --- INTERFACE STICKS (radius 0.1 — tiny against full cartoon) ---
show sticks, all_sticks
set stick_radius, 0.1
set stick_transparency, 0.4, all_sticks

# --- SALT BRIDGES (Red dashes — radius 0.08) ---
# Atom pairs from Phase 3, verified Phase 4 — from raw PDB only
distance sb1, chain A and resi 101 and name OD2, chain B and resi 201 and name NH1
distance sb2, chain A and resi 101 and name OD1, chain B and resi 202 and name NE2
color red, sb1
color red, sb2

# --- HYDROGEN BONDS (Yellow dashes — radius 0.04) ---
distance hb1, chain A and resi 104 and name NH1, chain B and resi 203  and name O
distance hb2, chain A and resi 103 and name NH1, chain B and resi 208 and name O
distance hb3, chain A and resi 104 and name NH1, chain B and resi 204  and name OE1
distance hb4, chain A and resi 103 and name NH2, chain B and resi 206 and name O
distance hb5, chain A and resi 102  and name ND1, chain B and resi 207 and name NE1
distance hb6, chain A and resi 104 and name NH2, chain B and resi 205  and name N

# --- DASH FORMATTING ---
set dash_gap, 0.3
set dash_radius, 0.08, sb*
set dash_color, red, sb*
set dash_radius, 0.04, hb*
set dash_color, yellow, hb*

show dashes, sb1
show dashes, sb2
show dashes, hb1
show dashes, hb2
show dashes, hb3
show dashes, hb4
show dashes, hb5
show dashes, hb6

# --- HIDE DISTANCE LABELS (overview — no Å values shown) ---
hide labels, sb1
hide labels, sb2
hide labels, hb1
hide labels, hb2
hide labels, hb3
hide labels, hb4
hide labels, hb5
hide labels, hb6

# --- RESIDUE LABELS ---
# Dynamic labels from PDB — format: ASP101, HIS102 etc.
# resn and resi are PyMOL built-in variables read directly from structure
# ⚠️ Never hardcode residue label strings — always use this dynamic format
label (name CA and stick_A), "%s%s" % (resn, resi)
label (name CA and stick_B), "%s%s" % (resn, resi)

# --- CLEAN UP ---
disable stick_A
disable stick_B
disable all_sticks

zoom

# ════════════════════════════════════════════════════════════════
# FINAL POLISH — run before publication export
# (replace working settings above with these for high-quality render)
# ════════════════════════════════════════════════════════════════
set light_count, 8
set cartoon_sampling, 20
set ribbon_sampling, 20
set antialias, 2
set ray_trace_gain, 2
set ray_shadows, 1
set ray_shadow_decay_factor, 0.1
set spec_reflect, 0.3

# ================================================================
# EXPORT
# Working preview:
#   png TEST_cartoon.png, width=1544, height=1857, dpi=600, ray=0
# Publication (after polish block):
png TESTINGcartoon_example.png, width=1544, height=1857, dpi=600, ray=1
# ================================================================
