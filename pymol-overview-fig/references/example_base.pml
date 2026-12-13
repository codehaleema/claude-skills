# ================================================================
# EXAMPLE — BASE BLOCK
# Shared between: example_cartoon_overview.pml and example_surface_overview.pml
# Run this block first (or include it at the top of each branch script)
# ----------------------------------------------------------------
# ⚠️ ALL STRUCTURAL DATA FROM RAW PDB — PHASES 1-5.
# NOTHING INVENTED OR ASSUMED.
# If PDB file cannot be loaded or read: STOP — do not proceed.
# ----------------------------------------------------------------
# Phase 1 — Chains confirmed from PDB:
#   Chain A: receptor, residues as read from the PDB
#   Chain B: ligand, residues as read from the PDB
#
# Phase 2 — All cross-chain contacts scanned (2.5–3.5 Å)
# Phase 3 — Selected bonds (all distances PDB-calculated):
#   sb1  Asp101(OD2)[A]  ↔ Arg201(NH1)[B]   x.xx Å  salt bridge ✅ (≤3.2 Å)
#   sb2  Asp101(OD1)[A]  ↔ His202(NE2)[B]   x.xx Å  salt bridge (borderline — valid Asp↔His)
#   hb1  Arg104(NH1)[A] ↔ Gly203(O)[B]     x.xx Å  H-bond ✅
#   hb2  Arg103(NH1)[A] ↔ Ala208(O)[B]    x.xx Å  H-bond ✅
#   hb3  Arg104(NH1)[A] ↔ Gln204(OE1)[B]   x.xx Å  H-bond ✅
#   hb4  Arg103(NH2)[A] ↔ Val206(O)[B]    x.xx Å  H-bond ✅
#   hb5  His102(ND1)[A]  ↔ Trp207(NE1)[B]  x.xx Å  H-bond ✅
#   hb6  Arg104(NH2)[A] ↔ Asp205(N)[B]     x.xx Å  H-bond ✅
#
# Phase 4 — All 16 atoms verified present in PDB ✅
# Phase 5 — Bonus contacts (not in HADDOCK restraints):
#   Chain A: Asp101, His102, Arg104
#   Chain B: Arg201, His202, Gly203, Gln204, Trp207
#
# Interface residues (bond endpoints only — identical in all selections):
#   Chain A: 101+102+103+104
#   Chain B: 201+202+203+204+205+206+207+208
# ================================================================

# --- CANVAS ---
viewport 415, 500

# --- CLEANUP ---
remove solvent
remove elem H
set valence, 0

# --- CORE SETTINGS (shared) ---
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

# --- CHAIN COLOUR DEFINITIONS ---
# Chain identity from Phase 1 PDB analysis
# For new jobs: re-derive chain labels from raw PDB — never assume
select chainA, chain A
select chainB, chain B

# --- INTERFACE SELECTIONS ---
# Residue numbers from Phase 3 bond endpoints — verified Phase 4
# For new jobs: MUST re-derive from raw PDB via Phases 1-5
# ⚠️ Never copy residue numbers from another job
select stick_A, chain A and resi 101+102+103+104
select stick_B, chain B and resi 201+202+203+204+205+206+207+208
select all_sticks, stick_A or stick_B
select interface_A, chain A and resi 101+102+103+104
select interface_B, chain B and resi 201+202+203+204+205+206+207+208

# --- ORIENTATION ---
# example-specific set_view — MUST be re-determined per job via orient all_sticks
# For new jobs: replace with:
#   orient all_sticks
#   zoom all_sticks, 8
# then run get_view and paste the matrix here
# The cartoon and surface panels must use the SAME set_view matrix
