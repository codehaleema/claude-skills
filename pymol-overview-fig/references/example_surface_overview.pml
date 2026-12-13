# ================================================================
# EXAMPLE — SURFACE OVERVIEW
# Receptor (lightblue, Chain A) × Ligand (lightorange, Chain B)
# File: example_complex.pdb
# ----------------------------------------------------------------
# Molecular surface, both chains complete, both fully opaque.
# Colours match cartoon panel (lightblue / lightorange).
# Interface residues coloured YELLOW (test colour) on both chains.
# ----------------------------------------------------------------
# ⚠️ ALL STRUCTURAL DATA FROM RAW PDB — PHASES 1-5.
# NOTHING INVENTED OR ASSUMED.
# If PDB cannot be loaded: STOP — do not proceed.
# ----------------------------------------------------------------
# Phase 1 — Chains confirmed from PDB:
#   Chain A: receptor, residues as read from the PDB
#   Chain B: ligand, residues as read from the PDB
#
# Phase 3 — Interface residues (PDB-verified, Phase 4):
#   Chain A: Asp101, His102, Arg103, Arg104
#   Chain B: Arg201, His202, Gly203, Gln204, Asp205, Val206, Trp207, Ala208
#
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
select interface_A, chain A and resi 101+102+103+104
select interface_B, chain B and resi 201+202+203+204+205+206+207+208

# --- ORIENTATION (example-specific) ---
# For new jobs: orient interface_A or interface_B / zoom, 3 / get_view → paste matrix
# Surface and cartoon panels must use the SAME set_view matrix
set_view (\
     0.969261885,    0.130294397,    0.208673179,\
     0.142732501,   -0.988700271,   -0.045637198,\
     0.200368181,    0.074017420,   -0.976916015,\
     0.000022591,   -0.000030488, -163.778121948,\
    -1.774554491,   -1.993292212,    0.126697332,\
   118.610244751,  208.945449829,    30.000000000 )

# ════════════════════════════════════════════════════════════════
# SURFACE BRANCH — specific to surface representation
# ════════════════════════════════════════════════════════════════

# --- SURFACE LIGHTING ---
set spec_count, 4
set shininess, 80
set reflect, 0.0
set light_count, 4

# --- SURFACE RENDER SETTINGS ---
set surface_quality, 1
set solvent_radius, 1.7
set ray_trace_mode, 1
set ray_trace_gain, 0.2
set ray_trace_color, black
set ray_transparency_oblique, 1
set ray_transparency_specular, 1
unset depth_cue

# --- SURFACE REPRESENTATION ---
show surface, chain A
show surface, chain B
color lightblue, chain A
color lightorange, chain B

# --- TRANSPARENCY ---
# Both chains fully opaque
set transparency, 0.0, chain A
set transparency, 0.0, chain B
# Alternatives:
#   Chain B semi-transparent (reveals the receptor groove): set transparency, 0.4, chain B
#   Chain A semi-transparent (reveals the ligand groove): set transparency, 0.4, chain A

# --- INTERFACE SURFACE COLOUR (yellow — test colour) ---
# Interface residue lists from Phase 3, verified Phase 4
# ⚠️ For new jobs: residue numbers must come from raw PDB analysis
color yellow, interface_A
color yellow, interface_B
# Alternatives:
#   color red, interface_A / color red, interface_B
#   color cyan, interface_A / color cyan, interface_B
#   color white, interface_A / color white, interface_B
#   color magenta, interface_A / color magenta, interface_B

# --- CLEAN UP ---
disable interface_A
disable interface_B

# ════════════════════════════════════════════════════════════════
# FINAL POLISH — run before publication export
# ════════════════════════════════════════════════════════════════
set surface_quality, 2
set light_count, 8
set ray_shadows, 0
set antialias, 3

# ================================================================
# EXPORT
# Working preview:
#   png example_surface_current.png, width=1544, height=1857, dpi=600, ray=0
# Publication (after polish block):
png surface_final.png, width=1544, height=1857, dpi=600, ray=1
# ================================================================
