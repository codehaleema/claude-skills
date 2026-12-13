# DOCKING — the provenance-disciplined predictive craft

Load this for any protein–protein docking write-up (HADDOCK and equivalent tools) in any
section: Methods, Results, tables and figure legends, Discussion, Introduction, Abstract,
Conclusion. It holds the docking craft and the tool knowledge behind it; everything
universal it *calls*, never restates.

Assumption of this file: docking is performed BEFORE the wet-lab experiments, as a
hypothesis-generating step. Every placement and framing rule below is written for that
chronology.

---

## CALLS  (relied on, never restated here)

- **Engine (`SKILL.md`):** the six-step workflow, the three doors, the file-read gate,
  the output format (REMOVE/ADD, pre-ship lint, RETAINED/REMOVED audit, "an unshown check
  is an unrun check"), the severity scale, the general rubric rows, the directionality
  check, DATA AUTHORITY and the reversal warning.
- **Umbrella (`writing-style-guide.md`):** register and mechanics, units (Å, Å², energy
  units), numerals (except the docking exception in D7), UK spelling, legend
  self-containment.
- **Methods (`section-methods.md`):** the Methods craft for the docking subsection's
  Methods paragraph — S1 order, S4 deletion rule and its concordance gate, S8 tables,
  S9c (protocol sources supply FACTS, never SENTENCES) and the PART 1 / PART 2 discipline
  of content-methods files. D5 below adds only what is docking-specific.
- **Citation (`reference-verification.md`):** the existence check and Citation-Claim
  Match Test for every tool citation.
- **Project layer: the docking read-set (engine step 1(d)), lookup key = "docking":**
  DATA (structure and run outputs: model PDB files, run result pages and parameter
  files, interface-analysis and validation output, figure code) +
  `content-methods-docking.md` (WHAT: our performed protocol, PART 1; cited tools' own
  text for comparison only, PART 2) + `content-results-docking.md` (our findings and
  Results decisions: pairs, convention, table and figure decisions) +
  `style-[section]-docking.md` (HOW: phrasing exemplars only) +
  `content-lit-[topic].md` for the rationale sentence only +
  `content-paper-constants.md`. The Discussion and Introduction docking sentences use
  their own section's read-set; this file supplies only their docking craft (D10).
- **Analysis (the separate `docking-analysis` skill):** source precedence (A0), files and uploads, the
  pair screen, the rank route, run-quality checks (D2), input structures and the
  observed-range check (D3), interface-analysis criteria (D3b) and the metric knowledge base
  (D4). Load it for any analysis step; this file writes what that analysis decided.
- **Evidence (`docking-sources.md`):** the full citation, tier and verbatim quote behind
  every sourced writing rule here, keyed by D-block (the analysis skill keeps its own evidence file). Read it only when a rule is questioned, a
  citation is written, or a rule changes at a build; never as a phrasing source.
- **Scope:** protein–protein docking write-up. Small-molecule docking, MD-only studies and
  homology-model building are out of scope except where a rule names them.

---

## SECTION OVERRIDE  (against the umbrella)

**Docking Results carry an interpretive clause on EVERY metric that has a sourced reading,
calibrated to its value** (BSA has none: D7).
The umbrella's experimental-Results rules ("indicated" and "suggested" are interpretive,
"revealed" is too dramatic, interpretation in Results is Critical) do not apply to
docking Results. Required instead: predictive-register verbs and per-metric calibrated
clauses ("Energy decomposition revealed …"; "… indicated adequate satisfaction of the
[tool]-derived restraints"; "Stereochemical assessment revealed …"). Demonstrative verbs
(demonstrated, confirmed, established, proved) remain forbidden on predictions. The
umbrella is unchanged for experimental Results.

---

## D0. WHAT DOCKING CRAFT IS

Governing question for every number: WHERE DID IT COME FROM, AND WHAT DOES IT LICENSE?
Three defining properties:
(a) **Provenance decides location.** A parameter you set → Methods. A tool's internal
    default → not yours to claim. A computed output → table or prose. A display choice →
    figure legend. Misplacing a number is not a style error; it is a false methodological
    statement.
(b) **The register is predictive and the ceiling is low.** No metric converts into an
    affinity, strength or stability claim.
(c) **Prose is bound to the FIGURE, not the analysis.** Counts report the complete
    analysis; descriptions cover only what is drawn. This inverts experimental Results.
Contrasts with the other sections: experimental Results hedge by statistical tier, docking
by register; experimental Results derive paragraph count from the data, docking uses a
fixed template; only docking uses a DECLARED REPORTING CONVENTION to license omitting
numbers; the Discussion's docking segment carries biological meaning with no numbers.

---

## D1. MODES AND THE CLAIM BOUNDARY

Identify the mode before writing; interpretation differs.
- **Predictive:** no experimental interface data; active residues from a predictor (e.g. a
  pocket finder). The developers name bioinformatics predictions as a restraint source
  (Honorato et al. 2024) and warn that without experimental data "the docking results will
  be highly speculative" (de Vries et al. 2010). Ab initio accuracy "remains generally low"
  (van Zundert et al. 2016).
- **Data-driven:** experimental restraints (NMR, mutagenesis, cross-links).
- **Reference-available:** a known complex exists; accuracy metrics become meaningful.

CLAIM BOUNDARY without a reference structure. CAN be stated: within-run ranking, cluster
convergence, restraint satisfaction, energetic favourability within the run,
interface-size plausibility. CANNOT be stated: accuracy against a true structure ("within
X Å"), a CAPRI quality class, fnat or DockQ, that the interface location is biologically
correct, binding affinity, any comparison across complexes (different receptor–ligand
pairs): scores are compared "only within the same system/complex" (HADDOCK Best Practice
Guide). Runs of the SAME pair with different restraint sets are compared only as an
analysis step, never reported (the `docking-analysis` skill B5); comparability is graded — the
more of the system stays constant, the more reliable the comparison (HADDOCK team, BioExcel
forum).
- CAPRI classes and DockQ require a reference (HADDOCK Best Practice Guide; Vangone et al.
  2017). Without one, results-page i-RMSD and FCC are computed against the run's own best
  model (Honorato et al. 2024), so they measure agreement with the top model, not accuracy.

---

## D2–D4. ANALYSIS  (moved to the `docking-analysis` skill at v9.2)

Run-quality checks and the house process (D2), input structures and the observed-range
check (D3), interface-analysis criteria (D3b) and the metric knowledge base (D4) live in
the `docking-analysis` skill under the same block numbers. Run that analysis before writing;
this file writes only what it decided. Limitations describe each partner AS DOCKED (D3).

---

## D5. THE METHODS SUBSECTION  (docking-specific additions to `section-methods.md`)

**Order and budget [EXT].** Rationale for docking (hedged) → software with version and
citations → protein pairs, pointing to a structures table → pocket-prediction tool with
citation and probe radius → how predicted pockets become restraints → protocol and
parameter set with citation → cluster-selection criteria → interface-analysis tool →
validation tool → visualisation tool. A tool's URL is OPTIONAL: version and citations are
required, the URL is a per-paper choice recorded as a document-architecture constant, and
its absence is never a failure item. Length: WORD-BUDGET DEFAULT below (the one home of
every docking word target; `section-methods.md` points there).

**Writing moves — the gate's move list.** The engine's gate asks for a quoted exemplar or
THIN per move. For this subsection the moves are: (1) opening rationale for docking;
(2) software, version and citations; (3) pairs, pointing to the structures table;
(4) pocket prediction, with citation and probe radius; (5) restraint derivation;
(6) protocol, parameter set and cluster selection; (7) downstream tools — interface,
validation, visualisation.
PROVENANCE: derived from the gate-passing exemplars in the project's docking-Methods style
file, not from the [EXT] order above. That order remains house practice; where the two
disagree, the disagreement is shown to the author and never resolved by the chat.

**The provenance test governs every number [EXT].** A parameter the author set →
Methods. The tool's default → never stated as the author's choice; check the tool's actual
default before asserting any value. A display choice → figure legend, framed as a display
filter. A wrong methodological statement is worse than an absent one. Server defaults that
are NOT the author's choices (Honorato et al. 2024; HADDOCK 2.4 settings page): automatic
passive residues (6.5 Å, >15% relative accessibility), 50% random restraint removal, OPLS
and the 8.5 Å cut-off, the FCC default cut-off and minimum cluster size.

**Deletion audit [EXT], an instance of section-methods S4 and its concordance gate.**
Remove what a cited reference or a table legend covers: structure retrieval and
preparation → structures-table legend; surrogate justification and sequence identity →
table footnote; protocol-stage enumeration → covered by the protocol citation, UNLESS the
run departed from the cited default, in which case the departure is stated (section-methods
S4). Retain: the
rationale and its citation; the pocket workflow, citation and probe rationale; how active
residues become restraints; the cluster-selection logic as APPLIED (never copied from a
template or sibling); the analysis and visualisation tools. Merge parallel tool sentences:
"[Interactions], including [specifics], were identified using [tool A] (ref), and [quality]
was assessed using [tool B] (ref)". The passive-residue statement belongs in the Results
preamble, not Methods.

**Structures table [EXT].** Protein, domain, PDB ID, species, resolution, reference. A
surrogate or non-native structure is disclosed in a table footnote with its sequence
identity to the intended orthologue; anything the footnote carries leaves the prose.

**Pocket choice.** State the pocket-selection rule the author applied. A "largest pocket"
rule names whether it means volume or area. On the CASTp entry checked, pockets were
numbered by solvent-accessible volume, not area; confirm the ordering on each entry, never
assume it. Whether the default or the bioinformatics-prediction server settings
were used is a question for the author from the parameter file, never assumed (the
developers recommend different settings for predicted restraints; de Vries et al. 2010;
HADDOCK 2.4 settings page). Where the parameter file is gone, the run outputs can still
show it: the default keeps 200 models after the final stage, the server's recommended
setting for predicted restraints 400 (HADDOCK 2.4 settings page). "Default parameters" may
not fully describe a run: the server can optimise some settings away from the defaults
for the molecule types submitted, with an on-screen alert (Honorato et al. 2024); the
parameter file is the only full record. For over-predicted (bioinformatics) restraints the
developers' route is random restraint removal (HADDOCK team, BioExcel forum); their example
is an interface predictor, not a pocket finder. PDBsum clefts come from SURFNET, not CASTp (Laskowski et al.,
PDBsum); never mix the two outputs.

**Display filter.** The visualisation sentence may carry a qualitative filter clause
("rendering representative interface contacts for clarity"); never a number.

**Citations and records.**
- Cite the paper for the version actually used: Honorato et al. 2024 for HADDOCK 2.4; van
  Zundert et al. 2016 for 2.2; de Vries et al. 2010 is the 2.0-era paper. Dominguez et al.
  2003 is the origin. Record the version from the run records: the "HADDOCK 2.4" server
  address now runs a later version.
- CASTp: Tian et al. 2018 for CASTp 3.0; name the server actually used (CASTp 3.0 and
  CASTpFold are distinct). FCC clustering: Rodrigues et al. 2012. PDBsum: Laskowski et
  al.; PROCHECK: Laskowski et al. 1993.
- The parameter file is the record of every default applied; it can be deposited as
  supporting information (Honorato et al. 2024; van Zundert et al. 2016). Runs are deleted
  after two weeks and PDBsum results after about three months: values not saved cannot be
  re-derived.
- Never write "MD docking" for HADDOCK.

**Run disclosure [AUTH].** Where several restraint sets (e.g. pocket combinations) were
docked for one pair, Methods states how many were docked per pair and how the reported run
was chosen from them, in one sentence. Name no supplementary table unless the paper has
one; where supplementary material is permitted, the parameter file is the record that can
be deposited (Honorato et al. 2024).

---

## D6. RESULTS STRUCTURE

**Shared preamble [EXT].** One paragraph for what applies to all complexes: purpose and the
pairs; how active residues were derived and passive residues assigned; the
cluster-selection basis; and the DECLARED REPORTING CONVENTION stating which values are
numeric and which are described qualitatively (house default: salt-bridge distances
numeric; hydrogen bonds and non-bonded contacts by participating residues). The declared
convention licenses omitting per-bond numbers later; without it a reader treats a missing
distance as an oversight. Predictive context itself stays in Methods.

**Per complex: two paragraphs plus a statistics table [EXT].**
- Paragraph one, in order: pair with structure identifiers → structures generated →
  clusters → % clustered → selected cluster with number, size, score ± SD and Z-score,
  pointing to the table → energy decomposition (all terms, flat list, one shared
  adjective) → Eair with clause → the RMSD row, under the name the table uses, with clause →
  BSA, value only (D7).
- Paragraph two, in order: interaction counts each with its percentage → total interface
  residues with the per-protein split → the electrostatic interaction(s) with distance and
  the figure callout → the hydrogen-bonding network by participating residues →
  additional contacts → validation distribution with the quality verdict.

**Statistics table [EXT].** One per complex: score, cluster size, RMSD, Evdw, Eelec,
Edesol, Eair, BSA, Z-score; units in the row labels. UNITS, as the developers state them
(HADDOCK team, BioExcel forum; evidence in `docking-sources.md`): the HADDOCK score in
arbitrary units; Evdw, Eelec, Edesol and Eair in kcal/mol; BSA in Å²; the RMSD row in Å;
the Z-score unitless. A score is never given a kcal/mol unit, and an energy term is never
called unitless. A paper that reports a different unit basis does so as a RECORDED
DEPARTURE in its own constants file, with the reason, and that departure governs its
tables; the units above are what the tool's developers state, not a house
style. This is the server's own panel row set
(Honorato et al. 2024, Fig. 3a); the developers also ask that Results report the sampling
done and the number of clusters generated (HADDOCK team, BioExcel forum). The RMSD row is EITHER the server
column under its own name ("RMSD from the overall lowest-energy structure", a global Cα
RMSD) OR a cluster i-RMSD computed from the per-model plot data (e.g. top-four mean),
disclosed as derived; never the server column labelled "i-RMSD" or "interface RMSD"
(the `docking-analysis` skill D4). The author decides which, once, for every table. A
derived row names its reference model and the cluster that model lies in (the
`docking-analysis` skill D4). Where the author defers this or any other presentation
choice assigned here, the `docking-analysis` skill A0 AUTHOR-DEFERRED CHOICES applies. Compact title naming the pair and
the selected cluster (every table, consistently); one-sentence footnote stating software
version and that ± is SD across models within the top-ranked cluster; no abbreviations
line. The table carries numbers, the prose carries interpretation: a metric appears in
both only where the prose adds an interpretive clause. FCC appears only as a figure panel.

**Close or overlapping top clusters.** A second cluster whose score is only slightly
inferior is named as an alternative that only further information can rule out (de Vries
et al. 2010, p. 895, which describes a slightly inferior score, not overlap within SD);
where the top clusters overlap within 1 SD, all are valid solutions and the choice is
justified or the clusters presented together (the `docking-analysis` skill D2). Never select one
silently.

**Reporting convention, how it is sourced.** No single published paper models a HADDOCK
Results or Methods section. The rules in D5–D7 take what each item MEANS from T1 sources
(developer papers, official documentation) and use T3 applied papers only as examples of
practice, never as rules: e.g. Panwar et al. 2015 for the wording of pocket-predicted
residues used as restraints (its score units, formula, RMSD label and cluster selection are
faulty and are never mirrored); applied papers that report a HADDOCK score as an affinity
are failure examples (D12).

**Word budget.** Target in WORD-BUDGET DEFAULT. Limits are met from INTERPRETATION, never from specificity: cut a
landscape sentence or a corroborating metric before compressing the interface
description. If the limit still binds, the section is carrying content that belongs
elsewhere.

---

## D7. RESULTS SENTENCE CRAFT

**Calibrated clauses [EXT].** Each metric's clause matches its actual value:
- i-RMSD: low → "indicated structural convergence of the binding mode"; higher →
  "moderate structural convergence". Never claim more convergence than the value supports;
  "high structural reproducibility" never sits beside a high i-RMSD.
- Eair: lower → "indicated good satisfaction"; higher → "indicated adequate satisfaction of
  the [tool]-derived active-residue restraints". No numeric threshold.
- BSA: the value only; no clause claiming biological relevance (BSA is "Not proof of
  interaction", the `docking-analysis` skill D4); never "extensive".
- Validation: "Stereochemical assessment revealed …", full distribution, "with none in
  [category]" for a zero.

**Delete evaluation, add specification [EXT].** DELETE role assignments ("served as the
principal [X] anchor" → "formed"), evaluative framing nouns ("The KEY interaction" → "The
single [salt bridge] at the interface formed between"), rankings of energy terms,
interpretive flourishes (landscape sentences), corroborating metrics whose only function is
agreement, technical weighting parameters. ADD a provenance sentence, percentages beside
every raw count, named partners for bonds only counted, any silently omitted validation
category. KEEP connective scaffolding ("consecutive [X] residues"; "In contrast"). A
clause that RANKS or CHARACTERISES is cut; a clause that CONNECTS or LOCATES is kept. The
principal-anchor device is never used.

**Actors and pairings [EXT].** The entity acts; the phenomenon does not. Enumerate pairings
or group by interaction type. "Respectively" is allowed for two pairs only; never map
longer lists by "respectively".

**Atom level, the same in every complex [EXT].** Specify side chain or backbone for both
partners; "contributed dual hydrogen bonds to [residue] through both its amide nitrogen
and carbonyl oxygen"; group consecutive residues in one clause; note a residue in two
networks ("indicating that this residue participated in both [A] and [B] networks"); an
aromatic cluster is described by MEMBERSHIP contributing van der Waals contacts, never by
geometry. Every complex matches on paragraph structure, metrics reported, distance
convention, atom-level specificity, validation categories and interpretive vocabulary;
variation is carried by each complex's distinctive feature, never by a different sentence
architecture. Audit the complexes as a set.

**Options on the interface sentence [EXT].** Offer 2–3 (up to 4) labelled alternatives,
from fully enumerated to grouped by interaction type to most concise; the concise form keeps
the side-chain or backbone distinction (chemistry survives compression).

**The figure subset [EXT].** Report COMPLETE counts, then describe only the interactions
DEPICTED. The DISPLAY RULE (the `docking-analysis` skill E) decides what may be depicted: an
unconfirmed, borderline, disputed or built bond or residue, or one in a region the
structure paper calls uncertain, is never described or drawn, while the counts keep the
tool's totals. Removing a named participant not drawn while the count stays unchanged is
correct. The figure callout sits at the first described interaction.

**Mechanics [EXT].**
- NUMERALS (docking exception to the umbrella): counts set beside a percentage are
  numerals ("[n] hydrogen bonds ([x]%)"); counts in descriptive clauses are words ("formed
  three hydrogen bonds with consecutive residues", "dual hydrogen bonds").
- VALUES: "of [value]" when the metric is the subject ("Buried surface area of
  [value] Å²"); parentheses when the value follows a named entity ("([value] Å)").
- "showed" → "revealed" for an analysis reporting a distribution; expand entity names on
  first use in a Results paragraph; short name plus identifier on first mention, full
  descriptors in Methods; delete a repeated cross-reference.

**D7a. Chemistry check before writing a bond [EXT-process; lists HBPLUS manual, Table II].**
For every residue credited with a side-chain hydrogen bond, confirm the side chain can make
it. Side-chain donors: Cys SG, His NE2 and ND1, Lys NZ, Asn ND2, Gln NE2, Arg NE, NH1, NH2,
Ser OG, Thr OG1, Tyr OH, Trp NE1. Side-chain acceptors: Cys SG, cystine SG, Asp OD1, OD2,
Glu OE1, OE2, His ND1, Met SD, Asn OD1, Gln OE1, Ser OG, Thr OG1, Tyr OH. A side chain absent
from these lists is not an H-bond partner in HBPLUS output; Ile, Ala, Pro, Phe and other
non-donor/acceptor side chains H-bond only through backbone amide or carbonyl — name those
as backbone-mediated, separately. Ser, Thr and Tyr side-chain oxygens often fail to accept
(McDonald & Thornton 1994). The coordinates can be read correctly and the sentence still be
chemically false.

**D7b. Writing passes [EXT-process]. Each pass is shown as output.** Run after the
analysis (the `docking-analysis` skill D2 house process, steps 1–5) and before prose ships.
1. PRE-DRAFT CHECKLIST, answered before drafting: where each methodological detail belongs;
   whether a table accompanies the text; target word count; whether an interpretive
   observation is wanted; entity naming. Batch every clarifying question into one list
   before drafting. Include an optional element only where published precedent exists and
   it is relevant to the data. Use only the agreed writing-convention sources.
2. DELETE UNVERIFIABLE INTERPRETATION rather than hedging it: an aromatic cluster
   contributing van der Waals contacts is defensible from composition and contact counts;
   stacking geometry, ring orientation or π-interaction type is not, without measurement.
3. FINAL WRITING PASSES, run separately and shown: (i) placement, by provenance;
   (ii) register.

---

## D8. REGISTER AND PROHIBITED CLAIMS

- PREDICTIVE register: predicted, indicated, suggested, consistent with, provided
  structural rationale for. Demonstrated, confirmed, established are reserved for
  experimental work.
- NEVER convert a metric into affinity, strength or stability: "There is no correlation
  between score and binding affinity" (HADDOCK team, BioExcel forum); the score "cannot be
  used to predict binding affinities or compare different complexes" (de Vries et al. 2010).
- Compare scores only within one system (Best Practice Guide). No cross-pair or cross-run
  superlatives, and no table that orders different pairs.
- A salt bridge identified by geometry is not thereby stabilizing (Kumar & Nussinov 1999):
  never "stabilizing salt bridge" or energetic weight on geometry alone.
- "STABILISED BY" IS NOT WRITTEN OF AN INTERFACE, in any complex and in any section
  [AUTH]. An interaction is "identified … at the interface"; stabilisation is an
  energetic claim and no geometry supports it.
- A score is a property of a model, not of residues (HADDOCK team, BioExcel forum).
- Hedge strength is recalibrated PER CLAIM, in both directions, even within one
  paragraph; never a uniform hedging level.
- No sentence whose function is to EXCUSE a number ("[value] was consistent with
  predictive docking using bioinformatics-derived restraints" → "[value] indicated adequate
  satisfaction of the [tool]-derived restraints").
- VALIDATION HONESTY: report the full distribution, never omit a disallowed percentage.
  Whenever the PROCHECK benchmark (>90% in the most favoured regions; Laskowski et al. 1993)
  is missed, the verdict carries the qualifier "indicating acceptable structural quality
  for a computationally generated complex".
- No confidence intervals, no closing superlatives.
- A positive desolvation term is reported as it is; it is not an error to remove
  (HADDOCK team, BioExcel forum).

---

## D9. FIGURES AND LEGENDS  (docking-specific; general legend architecture is not here)

- The legend CONTAINS: panel identification; colour per chain and for interface residues;
  the bond-type rendering key; any display filter, stated qualitatively ("For clarity,
  selected interface [interactions] are shown, prioritising the shortest [measure]"). Never
  convert a display choice into a number.
- REMOVE anything Methods states: visualisation-software citation and vendor,
  validation-tool attribution, parenthetical restatements of bond types.
- RETAIN a cross-reference to any panel not otherwise described in the legend; it is that
  panel's only description.
- Apply every legend decision across all docking figures at once.
- Draw, label and highlight only the bonds and residues the DISPLAY RULE allows (the
  `docking-analysis` skill E); the figure applies no distance cut-off of its own.
- FIGURE-TEXT SYMMETRY, BOTH DIRECTIONS [AUTH]. The set of bonds and residues NAMED in the
  Results text and the set DRAWN, labelled or highlighted in the interface figure are
  identical. A bond the display rule excludes appears in neither. Counts keep the
  interface tool's full totals. Run as a named two-way audit before any docking block or
  figure ships: text-not-in-figure, figure-not-in-text, both empty.
- THE SYMMETRY AUDIT RUNS ON THE LITERAL DELIVERED TEXT, character by character, against
  the content file's bond list and the figure code. A residue-list typo passes the
  register scan and the count check: only matching the final sentence as written catches
  an entity that is not at the interface at all.
- LEGEND COLOURS ARE READ PER FIGURE FROM THAT FIGURE'S OWN CODE — one read of each
  figure's script per legend. A colour is never generalised from a sibling panel or from
  another complex's legend.
- LEGEND BREVITY. The legend carries the predicted framing, the colour key, any outlier
  marking and the qualitative display filter. It does not carry camera distance, error-bar
  SD type, whisker definition or export resolution. Self-containment (the umbrella, §8)
  is satisfied by what the reader needs to READ the panel, not by the settings that made
  it.
- A PANEL CARRYING A TOOL'S UNALTERED OUTPUT may show contacts the display rule excludes.
  State at the gate which panel it is and which excluded contacts it shows; neither the
  text nor the legend names them.
- Colours, panel set and title pattern are paper decisions, recorded in
  content-results-[assay] when the paper's figures are decided, and must match the figure
  code.

---

## D10. DOCKING BEYOND RESULTS

**Placement [EXT].** Methods: the computational subsection follows the biological system
and precedes material characterisation (section-methods S1). Results: the predictive work
comes FIRST, under a neutral topic-only heading, because it motivates the rest.

**Discussion [EXT].** One dedicated docking paragraph (length: WORD-BUDGET DEFAULT):
- PROSPECTIVE, METHOD-FORWARD opener: "[Method] was performed prior to experimental work
  to assess whether …".
- One-sentence summary of what the predictions suggested → per-pair biological anchoring
  with literature, framed by the pair's literature status (the `docking-analysis` skill
  B3; every pair is PREDICTED): KNOWN → "structural model of a known interaction";
  REPORTED-FUNCTIONAL → "consistent with reported involvement"; UNREPORTED, only after a
  documented search → "predicted, not previously reported", with any counter-evidence
  stated → close "providing the structural basis for subsequent experimental
  validation".
- Biological MEANING only; no numbers.
- Past tense for the study's own predictions; present tense for established literature.
- Strongest hedging tier for computational predictions ("suggested", "predicted",
  "aligns with", "consistent with", "could facilitate"); "represents" for a computational
  prediction; "confirms" only for two independent datasets.
- Later segments link back ("including the [pair] engagement predicted by [modelling]").
- CAVEAT PLACEMENT: the computational caveat may move to the single future-directions
  sentence (e.g. experimental confirmation by co-immunoprecipitation, surface plasmon
  resonance, site-directed mutagenesis or blocking assays; Dash et al. 2025) provided the originating claim is softened to match ("rationale" → "basis").
  Never a strong claim upstream with its caveat far downstream.

**Introduction, Abstract, Conclusion [EXT].** Introduction: ONE sentence in the closing
study-design paragraph, naming docking first among the study's components ("computational
docking was employed to establish structural rationale for …"). Abstract: a standalone
sentence reframed as a finding ("[Method] provided structural rationale for …"), directly
after the aim. Conclusion: carries the predictive work with the novelty hedge. The novelty
qualifier matches across Abstract, Introduction gap and Conclusion.

The Discussion, Introduction and Abstract/Conclusion section files point here for docking
sentences; they never restate this block.

---

## D11. CROSS-PAPER REUSE  [AUTH]

- Default: rebuild fresh; keep content ORDER; write new sentences (Methods S9c); run the
  sibling_overlap scanner on docking prose rebuilt from a sibling.
- Standard metric phrasing may repeat where necessary; interface and interpretation
  sentences are always rebuilt.
- Once the sibling is accepted, Methods cites it ("as described previously") and states
  only differences.
- This file holds order and knowledge; bracketed patterns are structure, never text to
  reuse.

---

## D12. FAILURE CATALOGUE  (for Door-2 review)

- **VERIFICATION:** a bond described without atom-level provenance from coordinates; a
  count or partner read from a diagram; geometric interpretation without measurement; a
  borderline record unqualified; numbers from an earlier session; a transposed structure
  identifier; a heterodimeric receptor named for a model that holds one subunit (e.g.
  "α5β1" for an α5-only model: name the docked subunit, `docking-analysis` B2 d); a
  side-chain interaction credited to a residue that cannot make it; prose
  counts copied from the figure subset; a described or drawn bond or residue the DISPLAY
  RULE excludes; "favourable" on a positive energy term; prose
  contradicting its own table; percentages that cannot sum.
- **CONSISTENCY:** complexes at different levels of detail; validation categories differing
  across complexes; prose describing interactions absent from the figure or vice versa; a
  metric reported for one complex only without a declared convention; values from a
  superseded run; legend colours not matching code; a statistics-table title omitting the
  cluster where the others name it.
- **ATTRIBUTION AND PLACEMENT:** a tool default or display choice written into Methods as
  a threshold; steps a citation or table legend already covers; legend content duplicating
  Methods; template parameters written into Methods without confirmation they were used;
  a tool cited by URL only; a version–citation mismatch (a 2.4 server cited to the 2010
  paper); a scoring formula copied from an applied paper rather than the developers'
  source (swapped weights are documented in applied papers); a tool chain conflated (a
  pocket server described as run "via" the docking server); no version reported.
- **REGISTER:** affinity, strength or stability from a score; positive scores called
  favourable; the Z-score as statistical significance; a high restraint energy dismissed;
  RMSD from the lowest-energy structure read as stability or labelled i-RMSD; cluster size read as quality or
  convergence; selection said to rest on "validation metrics"; a validation threshold
  written into Methods as a criterion instead of reported as a result; proximity in a model read as
  evidence of interaction; cross-system comparison; demonstrative verbs on predictions;
  "respectively" over long lists; a sentence excusing a number; the principal-anchor
  device; ranked energy terms; a CAPRI class without a reference; "validated" for
  agreement between in-silico tools; docking said to "validate" or to give "mechanism";
  conclusions beyond the model (e.g. drug-design targets).
- **ANALYSIS NARRATED AS PROSE:** scatter-plot positions, funnel shapes or quadrant
  readings written into Results.
- **CELL-TYPE CARRY-OVER:** a receptor framed by its role in another paper's cell type.
- **DEFENSIBILITY:** an unusual interaction left unexplained.

---

## D13. KNOWLEDGE — NEVER IN PROSE UNTIL SOURCED

Everything in this block is unverified. It never enters a paper, a Methods value or a
reviewer comment until a sweep opens and quotes a source for it. The same rule covers the
unverified TOOL and METRIC knowledge (threshold bands, further metrics, analysis
readings): it lives in the `docking-analysis` skill, block U, and is never in prose
either. Energy-term units left that block at v9.8: they are sourced, and D6 states them.
- PROHIBITED even if a threshold band is ever verified: "larger BSA correlates with
  affinity", "likely represents the correct complex", "high-quality binding pose".
- Alternative Results formats: four paragraphs per complex; an extended format adding
  further analyses; multi-cluster and transposed tables. Use only with published precedent
  and a re-derived word budget.
- Reporting-practice survey items not yet verified per paper (pocket reporting elements,
  Discussion structures and opener types, limitation types, voice and tone tables).

---

## RUBRIC SUPPLY  (what this file gives the engine's gate, item iv)

- Criterion 1, tense: Methods past passive; Results past; Discussion past for the study's
  predictions, present for literature.
- Criterion 2, terminology: the project term dictionary; one name per entity and per
  metric across text, tables and legends.
- Criterion 4, interpretive language: REQUIRED in docking Results, one calibrated clause
  per metric (SECTION OVERRIDE); predictive register only; none in Methods beyond the
  hedged rationale.
- Criterion 5, parallel structure: the cross-complex match (D7).
- Section Critical items: an affinity, strength or stability claim from a docking metric;
  a bond assignment not traceable to coordinates; a tool default stated as the author's
  parameter.

---

## WORD-BUDGET DEFAULT

Methods subsection about 200 words; Results 200–250 words per complex; Introduction one
sentence; Discussion one paragraph of about 150 words. The engine's WORD BUDGET rule
(author's limit, else journal, else the measured target literature) still governs.
