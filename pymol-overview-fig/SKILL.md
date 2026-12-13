---
name: "pymol-overview-fig"
description: "Generates PyMOL overview figure .pml scripts (cartoon and surface panels) for HADDOCK docking complexes from a raw .pdb file and a CONFIRMED bond list. Verifies bonds, never selects them (no list = hand off to docking-analysis). Overview only; Panel B close-ups follow the sibling figure code, not a separate skill. No .pdb file = stop."
---

# PyMOL Overview Figure Skill

BUILD: pymol-overview-fig v1.1 (2026-11-29). Built from skill-staging-pymol-figs.md v3,
plus the figure-text symmetry pointer added at scientific-writing v9.8.

Writes **cartoon** and **surface** overview `.pml` scripts for HADDOCK docking complexes.
Each job produces three scripts: `jobN_base.pml` (shared settings, selections,
orientation), `jobN_cartoon_overview.pml` (base + cartoon branch) and
`jobN_surface_overview.pml` (base + surface branch). Each panel ends as ONE canonical
`*_overview.pml` + `.pse`. Explain in plain words: the author is new to PyMOL.

---

## 0. Order of work

1. **Names** (section 1) -> 2. **Inputs**: PDB, bond list, figure dimensions (sections 2-3)
-> 3. **Verify** the bond list (section 4) -> 4. **Look**: the author picks options
(section 6) -> 5. **Script** (sections 5, 7) -> 6. **Orientation** (section 8) ->
7. **Pre-render check** (section 10) -> 8. Render.

---

## HARD STOP RULES

**Rule 1 - No PDB file = complete stop.** Say: "I cannot generate any overview script
without the raw PDB file. Please upload it." Never recall, guess or transfer residue data
from another job.

**Rule 2 - PDB cannot be read = stop and report.** If the file fails to load, returns no
ATOM records, or any phase fails: "The PDB file could not be read. [State error.] Please
re-upload the file."

**Rule 3 - Atom not found in verification = stop and report:** "Atom [ATOM] not found at
Chain [X] resi [N]. Cannot write this distance command."

**Rule 4 - Never fabricate data.** No guessed residue numbers, atom names, distances or
views; no residue data from another job; no hard-coded label text (always
`"%s%s" % (resn, resi)`); never proceed without completing all five verification phases.

**Rule 4a - Figure-text symmetry (pointer).** The bonds and residues this script draws,
labels or highlights are the same set the Results text names, both directions. The rule and
its two-way audit live in `scientific-writing` references/section-docking.md D9; this skill
applies it and never restates it. Where the drawn list and the text's list differ, the
figure is not rendered until the author resolves which is right.

**Rule 5 - No confirmed bond list = stop and hand off (MODE 2).** This skill does NOT
choose bonds and applies NO distance cut-off of its own. Hand off to the
`docking-analysis` skill, which owns interface criteria and the display rule, and return
with its confirmed list (MODE 1).

---

## 1. Names first

Before any script, recommend file and folder names with no spaces, no brackets and no
doubled spaces (e.g. `run2.pdb`, `run1_pymol/`). Brackets in a PDB name ("... (1).pdb")
make PyMOL strip or replace the object name and raise a Selector-Error on open; spaces
break typed paths. Do not rename files of figures already finished.

File hygiene: one canonical `*_overview.pml` and one `.pse` per panel. Merge helper
scripts into it, then delete them; name dated backups as backups.

## 2. Inputs

- **The raw PDB** of the reported model (Rule 1). State which file each script is for and
  confirm it is the model named in the bond list's source (job, cluster, rank).
- **The bond list.** MODE 1 (list provided, e.g. `content-results-docking.md` section c):
  the list is CLOSED. MODE 2 (no list): Rule 5.
- **Figure dimensions** from the author: whole-figure size and panel layout. No default.
  Derive the PyMOL slot, viewport and export pixels:
  `px = slot_mm / 25.4 * dpi`; viewport = the same aspect ratio, small enough for the
  screen. Worked example: canvas 174 x 160 mm, slot 84 x 50 mm, 600 dpi ->
  1984 x 1181 px, `viewport 840, 500`.

## 3. Script format (author's setup: open-source PyMOL)

- Every note line starts with `#`, including EACH line of a commented `set_view` block.
  An un-commented note line is parsed as a command and errors.
- No comment inside a code line. No semicolons in comments. ASCII only.
- No `load` line: the author opens the PDB by hand. So the header names the source PDB
  file and the date.
- `antialias` maximum 2.

## 4. Verification of the bond list (MODE 1) - never selection

Parse the PDB by FIXED COLUMNS, never by whitespace (`awk '{print $5}'` breaks when
chain and residue number run together, e.g. `B1142`):

```python
def parse_atoms(path):
    atoms = []
    for line in open(path):
        if line.startswith("ATOM"):
            atoms.append({'serial': int(line[6:11]), 'atom': line[12:16].strip(),
                'res': line[17:20].strip(), 'chain': line[21],
                'resi': int(line[22:26]), 'x': float(line[30:38]),
                'y': float(line[38:46]), 'z': float(line[46:54])})
    return atoms
```

- **Phase 1 - chains:** chain labels, residue count, first/last residue, gaps, HETATM
  count, from the PDB. Never assume chain A = receptor.
- **Phase 2 - each listed bond:** both atoms exist at the stated chain/resi/name (else
  Rule 3); the distance from coordinates reproduces the listed value (0.01 A); serials
  match where the list gives them.
- **Phase 3 - residue names** for every label, from the PDB.
- **Phase 4 - extra contacts (report only):** scan cross-chain polar pairs within
  3.5 A. Any contact found that is NOT on the list is REPORTED to the author and NEVER
  drawn, labelled or highlighted. The scan never adds a bond.

```python
import math
def dist(a, b):
    return math.sqrt((a['x']-b['x'])**2+(a['y']-b['y'])**2+(a['z']-b['z'])**2)
SB_DONORS    = {'ASP':['OD1','OD2'],'GLU':['OE1','OE2']}
SB_ACCEPTORS = {'ARG':['NH1','NH2'],'LYS':['NZ'],'HIS':['ND1','NE2']}
HB_POLAR = {'ARG':['NH1','NH2','NE'],'LYS':['NZ'],'HIS':['ND1','NE2'],
    'ASP':['OD1','OD2'],'GLU':['OE1','OE2'],'SER':['OG'],'THR':['OG1'],
    'TYR':['OH'],'TRP':['NE1'],'GLN':['OE1','NE2'],'ASN':['OD1','ND2'],'CYS':['SG']}
BACKBONE = ['N','O']
atoms = [a for a in parse_atoms('jobX.pdb') if not a['atom'].startswith('H')]
A = [a for a in atoms if a['chain']=='A']; B = [a for a in atoms if a['chain']=='B']
def polar(a): return a['atom'] in HB_POLAR.get(a['res'],[]) + BACKBONE
def charged(a, d): return a['atom'] in d.get(a['res'],[])
found = []
for a in A:
    for b in B:
        sb = (charged(a,SB_DONORS) and charged(b,SB_ACCEPTORS)) or \
             (charged(a,SB_ACCEPTORS) and charged(b,SB_DONORS))
        if (sb or (polar(a) and polar(b))) and dist(a,b) <= 3.5:
            found.append((dist(a,b), 'SB' if sb else 'HB', a, b))
for d,k,a,b in sorted(found):   # compare against the list; report what is not on it
    print(f"{k} {d:.2f} A  {a['res']}{a['resi']}({a['atom']})[A] - "
          f"{b['res']}{b['resi']}({b['atom']})[B]")
```
- **Phase 5 - bonus contacts** (interface residues absent from that job's HADDOCK
  restraints): only from that job's own restraint record. No record -> "NOT PERFORMED"
  with the reason; never borrow another job's or site's record. Document the result in
  the script header.

Order the listed bonds shortest to longest (`sb1...`, `hb1...`). `stick_A`, `stick_B`, `interface_A`, `interface_B` = the endpoints of the listed bonds
only, identical in every selection and in both panels.

## 5. Base block (both panels)

```
# --- CANVAS (from section 2) ---
viewport <W>, <H>

# --- CLEANUP ---
remove solvent
remove elem H
set valence, 0

# --- CORE SETTINGS ---
bg_color white
space cmyk
set orthoscopic, on
set field_of_view, 20
set depth_cue, <0 or 1, section 6>

# --- HIDE EVERYTHING ---
hide everything

# --- CHAIN AND INTERFACE SELECTIONS (section 4 only) ---
select chainA, chain A
select chainB, chain B
select stick_A,     chain A and resi <A+list>
select stick_B,     chain B and resi <B+list>
select all_sticks,  stick_A or stick_B
select interface_A, chain A and resi <A+list>
select interface_B, chain B and resi <B+list>
```

Camera order: `viewport`, `orthoscopic`, `field_of_view` first; `set_view` LAST; nothing
that re-zooms (`zoom`, `orient`, `reset`, loading an object) after it. A view check
compares all 18 numbers: a matching rotation with a different camera distance (third
number of the fourth row) gives a "close but not identical" view.

## 6. Looks are OPTIONS - the author picks before code is written

For each group (lighting, outline, loops, colours, dashes, depth cue) offer a short menu;
each option says what it is for and what it gives. Surface and cartoon lighting stay
SEPARATE by default (shadows give a cartoon depth but blotch a surface).

**Render before the author judges:** render a before/after image and half-size previews
of each option in the workspace and show them before the author spends time on a full
render. Announce slow renders first (a full surface render took about 5 minutes).

### Option S1 - matte surface look (matte, side-lit, clean outline)
```
set light_count, 2
set ambient, 0.12
set direct, 0.25
set reflect, 0.75
set spec_count, 1
set specular, 0.15
set shininess, 30
set surface_quality, 2
set solvent_radius, 1.7
set ray_trace_mode, 1
set ray_trace_color, black
set ray_trace_gain, 0.08
set ray_trace_depth_factor, 0.4
set ray_trace_slope_factor, 2.0
set ray_trace_disco_factor, 0.2
set ray_transparency_oblique, 1
set ray_transparency_specular, 1
set antialias, 2
set hash_max, 300
set ray_shadows, 0
set ambient_occlusion_mode, 0
```
Why: no glitter, no black specks or hairlines (`surface_quality 3` inked small creases).

### Option C1 - Wong-palette cartoon look
```
set ambient, 0.22
set direct, 0.78
set reflect, 0.5
set cartoon_rect_width, 0.25
set cartoon_oval_width, 0.25
set cartoon_fancy_helices, 1
set cartoon_fancy_sheets, 1
set cartoon_discrete_colors, 1
set cartoon_side_chain_helper, 1
set cartoon_loop_radius, 0.08
set cartoon_smooth_loops, 1
set stick_radius, 0.1
set stick_transparency, 0.2, all_sticks
set label_font_id, 5
set label_position, [0.0, 0.0, 2.0]
set opaque_background, 1
```
FINAL POLISH (cartoon):
```
set cartoon_sampling, 40
set ribbon_sampling, 40
set stick_quality, 30
set hash_max, 300
set antialias, 2
set ray_trace_mode, 0
set ray_trace_gain, 1
set ray_opaque_background, 1
set light_count, 8
set ray_shadows, 1
set ray_shadow_decay_factor, 0.1
set ray_shadow_decay_range, 3.5
```
Loops are opaque, with a two-tone loop colour (a lighter shade of the chain colour).
`cartoon_smooth_loops` draws a tidier curve than the exact CA path: nothing is measured
off a loop; sticks, dashes and distances use real coordinates.

### Option S0 / C0 - earlier-project looks
The settings as shipped in `references/example_base.pml`, `example_cartoon_overview.pml` and
`example_surface_overview.pml`: light blue / light orange chains; cartoon loop transparency
0.2, loop radius 0.12, sampling 10 (polish 20), label font 7; surface matte
(`reflect 0`, `ray_trace_mode 1`, gain 0.2, 4 lights, polish 8).

| Setting | C0 cartoon | S0 surface |
|---|---|---|
| `ray_trace_mode` | 0 | 1 |
| `ray_trace_gain` (working / polish) | 1 / 2 | 0.2 |
| `reflect` | 0.5 | 0.0 |
| `spec_count` / `shininess` | 5 / 50 | 4 / 80 |
| `light_count` (working / polish) | default / 8 | 4 / 8 |
| `surface_quality` (working / polish) | n/a | 1 / 2 |
| loops | radius 0.12, transparency 0.2 | n/a |
| dashes | salt bridge red 0.08, H-bond yellow 0.04 | n/a |

Those files are LOOK
templates only. Their bond lists, residues and views are from an earlier project: never a source for
another job, and their "borderline" bond is not a model for what to draw (Rule 5).
Correct their known errors when used: `display_gamma` -> `gamma`, `antialias, 3` -> 2,
`unset depth_cue` -> `set depth_cue, 0`, viewport and export from section 2.

### Colours and dashes
- Option C1/S1: Wong blue `[0.000, 0.447, 0.698]` for chain A; one partner colour per complex,
  the same in both panels (Wong orange, bluish green or reddish purple); yellow interface
  on the surface; salt-bridge dashes red, H-bond dashes black, radius 0.08, gap 0.3.
- Colour-blindness: Wong blue vs bluish green is the weakest Wong pair. Check in a CVD
  simulator; swap the partner to vermillion `#D55E00` if they merge.
- Depth cue: 0 (flat) or 1 (depth fade) - the author's option.
- Colour space: keep `space cmyk` (keeps on-screen colours inside the printable range);
  PNG export is RGB; deliver RGB unless the journal asks for CMYK.
- Surface interface colour alternatives to yellow: red, cyan, white, magenta.

### Never offer
- `ray_trace_mode 2` on a colour figure (outlines only; the colours are lost). Ambient
  occlusion needs `ray_trace_mode 0`.
- Loop width varying with distance from the interface (a loop changes width partway).
- Thick saturated loops.

### Symptom -> setting (for plain-words feedback)
| The author says | Change |
|---|---|
| too much light, flat, like a flash photo | lower `direct`, raise `reflect` (side lamp) |
| glitter, white dots on every bump | `spec_count 1`, low `specular`, low `shininess` |
| black specks, tiny hairlines | lower `ray_trace_gain`; raise depth/slope/disco factors; `surface_quality 2` |
| messy, scribbly loops | `cartoon_smooth_loops 1` (not thinner loops) |
| looks different from the other panel | run the section 10 check |

## 7. Cartoon and surface branches

Cartoon: `dss`; `show cartoon`; colour chain carbons (`color <c>, chainA and elem C`),
then `util.cnc("all", _self=cmd)` so stick heteroatoms keep element colours;
`show sticks, all_sticks`; one `distance` object per listed bond (`sb1...`, `hb1...`),
coloured and formatted per section 6 (`set dash_color` / `dash_radius` per `sb*` / `hb*`,
`set dash_gap`), `show dashes` and `hide labels` on every distance object; residue labels
`label (name CA and stick_A), "%s%s" % (resn, resi)` (and stick_B) with
`set label_color, black`; disable helper selections.

Surface: `show surface` on both chains; colour chains; `color yellow, interface_A` and
`interface_B`; transparency 0.0 (0.4 on one chain only to reveal a groove); disable
helper selections.

Both: draft export line `png <name>_draft.png, width=<px>, height=<px>, dpi=600, ray=0`
(commented), then the publication export at the exact slot pixels with `ray=1`. When
width and height are given in pixels, `dpi` only writes a number into the file's
metadata. Every PyMOL panel renders at the same pixel size, at or above final size
(R `annotation_raster` stretches mismatched aspects).

## 8. Orientation

Script shape (the author's process). Live lines:
```
orient
turn x, 90
turn x, 30
turn x, 10
turn z, 90
zoom all, buffer=3, complete=1
```
then, commented, the tools for the manual search:
```
#   view v1, store
#   view v1, recall
#   origin all
#   clip slab, 150
#   get_view
```
The live turns run in sequence, so they set a starting rotation, not a search.
Guidance: show a beta-propeller face-on, not edge-on; the interface seam oblique to the
viewer; dashes not end-on; nothing crossing in front of the sticks.
Then REMIND the author to run `get_view` and paste the result as `set_view`, the last
camera command, and to delete any `orient`/`zoom` after it.

Panels a and b: the same view by eye; small turns and zoom changes for presentation and
labelling are allowed.

## 9. Labels and printed size

Use a NEGATIVE `label_size` (Angstrom, scales with the molecule) and a frozen `set_view`.
A positive size is in points and rescales with the window; a live `orient`/`zoom`
re-frames. Both cause label size and position drift.

Compute `label_size` per job for >= 7 pt printed text (about 2.5 mm):
`label_size = -(2.5 * W / slot_width_mm)`, W = visible span in Angstrom at the frozen
view. A job with a camera twice as far away needs about twice the value (a far camera vs a near one:
-2.7 printed about 3.1 pt vs 6.3 pt). The same zoom effect thins sticks, dashes and
cartoon widths, so check all of them on a draft, not labels only.

## 10. Working on a saved session, and the pre-render check

Once an orientation is saved in a `.pse`, later scripts are SETTINGS-ONLY: no `set_view`,
`viewport`, `zoom`, `orient`, `reset` or `load`. They start with `unset_deep` (clears
object-level overrides stored in the session) and end with a PASS/FAIL self-check:

- orientation unchanged (all 18 view numbers, recorded before the first change);
- every intended setting read back, INCLUDING every FINAL POLISH value ("polish applied");
- chain lengths, interface residue counts and atom counts - taken from THAT job's own PDB
  and bond list, never copied from another job's script.

Before any render, compare each `.pse` with its `.pml`: settings, view, labels, enabled
distance objects (a hidden bond is a defect unless the author chose it), colour space,
and the saved viewport (a session keeps its own window size). Check that no older global
setting (e.g. ambient occlusion) survives. Sessions saved before FINAL POLISH render
with draft lighting.

Labels moved by hand live only in the `.pse` (setting 718, `label_placement_offset`, on
the label's CA atom). Save the session after placing them; a save made before the moves
loses them.

## 11. Common errors

| Wrong | Right |
|---|---|
| `set display_gamma, 1` | `set gamma, 1` (or delete: 1 is the default) |
| `view v1, sorted` | `view v1, store` |
| `view x, 10` | `turn x, 10` |
| `turn 5, 10` | `turn y, 10` (or delete: it did nothing) |
| `unset depth_cue` | `set depth_cue, 0` (`unset` turns it ON) |
| bare `====` divider or note line | prefix with `#` |
| `antialias, 3` | `antialias, 2` |

## 12. Tooling

- A `.pse` is a Python pickle and can be read without PyMOL (`settings` as
  `[index, type, value]`, `view`, `names`, `colors`).
- Open-source PyMOL installs in the workspace with pip (`pymol-open-source`), so renders
  and session comparisons can run there.

## Worked example (illustrative; residue numbers are placeholders, not real run data)

PDB `example_complex.pdb`; chain A the receptor, chain B the ligand, residue
ranges as read from the file. The residue numbers below are placeholders standing in for
a real bond list; substitute the confirmed list for your own job.

| Bond | Contact | Distance | Note |
|---|---|---|---|
| sb1 | Asp101(OD2)[A] - Arg201(NH1)[B] | x.xx A | |
| sb2 | Asp101(OD1)[A] - His202(NE2)[B] | x.xx A | drawn in the earlier project; under the docking-analysis display rule a borderline bond is never drawn |
| hb1 | Arg104(NH1)[A] - Gly203(O)[B] | x.xx A | |
| hb2 | Arg103(NH1)[A] - Ala208(O)[B] | x.xx A | |
| hb3 | Arg104(NH1)[A] - Gln204(OE1)[B] | x.xx A | |
| hb4 | Arg103(NH2)[A] - Val206(O)[B] | x.xx A | |
| hb5 | His102(ND1)[A] - Trp207(NE1)[B] | x.xx A | |
| hb6 | Arg104(NH2)[A] - Asp205(N)[B] | x.xx A | |

Interface: A `101+102+103+104`; B `201+202+203+204+205+206+207+208`. Bonus contacts: A Asp101,
His102, Arg104; B Arg201, His202, Gly203, Gln204, Trp207. Labels produced: ASP101, HIS102,
ARG103, ARG104 / ARG201, HIS202, GLY203, GLN204, ASP205, VAL206, TRP207, ALA104.

## Reference scripts

`references/example_base.pml`, `references/example_cartoon_overview.pml`,
`references/example_surface_overview.pml` - the earlier-project look (Option S0 / C0) only; see the
limits in section 6.
