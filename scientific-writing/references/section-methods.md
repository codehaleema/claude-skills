# METHODS — the subtractive attribution craft

Load this for any Methods drafting, refinement, or review. It holds the section's
rules and its craft together; everything universal it *calls*, never restates.

---

## CALLS  (relied on, never restated here)

- **Engine (`SKILL.md`):** the six-step workflow, the three doors, the file-read gate,
  the output format, the severity scale, and the general rows of the 95+ rubric
  (statistical precision, data verification, economy, transparency, reference accuracy).
  Methods review produces its verdict, severity, REMOVE/ADD edits and score through the
  engine's one output format — this file adds no second copy.
- **Umbrella (`writing-style-guide.md`):** register and mechanics — uniformly past-tense
  passive, UK spelling, no emotive filler, the em-dash ban and semicolon rule,
  unit and numeral conventions, statistical *notation* (F-format, exact p to 3 sig figs,
  Mean ± SEM), gene/protein italicisation. Methods emphasis only: voice is never mixed
  within a paragraph — once passive, passive for the whole section.
- **Citation (`reference-verification.md`):** the existence check and the
  Citation-Claim Match Test. This file's attribution rules *call* that test; they do not
  re-implement it.
- **Project layer: the Methods read-set (engine step 1(d)), lookup key = [assay]:**
  `content-methods-[assay].md` — WHAT: the performed protocol as a completeness
  step-list, each step tagged with origin (lab protocol / sibling paper), plus the cited
  references' own protocol text, held ONLY for comparison and tagged [Author Year —
  reference text, for comparison]. The file has two parts: PART 1 — OUR PROTOCOL and
  PART 2 — REFERENCE TEXT, FOR COMPARISON ONLY; a PART 2 line is never read as our step. The S4, P4 and final audits measure the draft against
  OUR steps. A step of ours present in this list and absent from the paragraph is a
  DROPPED STEP unless a citation covers it (the reference's quoted text shows the step
  is identical). A reference-text line is never counted as a step of ours.
  `style-methods-[assay].md` — HOW: project-agnostic phrasing exemplars only. Paper
  decisions live in the content files, never here.
  `content-paper-constants.md` — paper-wide terminology, construct names and settled
  citations; read for every subsection.
  `content-lit-[topic].md` — for the rationale sentence only.
  Load the craft file plus these RAG files, then draft. The workbench is not in the
  Methods read-set, and literature files are read for nothing but the rationale sentence. If a RAG file is missing or thin, build it
  first: our steps from the lab protocol, and the cited references' text for comparison.
  Never read facts or decisions from a style file, or phrasing from a content file.
- **Scope of a Methods read:** protocol material and, at most, descriptive statistics to
  confirm n. Inference outputs (ANOVA, post-hoc) belong to Results and are not opened for
  a Methods task — proximity of a file is not a reason to read it.

---

## DELIBERATE DEPARTURES  (overrides of generic field advice)

Generic Methods advice (reporting checklists, PubMed style comparators, and the retired
`scientific-writing-core` Methods file) says otherwise on four points. These departures
are settled. Do not reintroduce the generic version from any of those sources.

1. **Override 1 — Test assumptions: report only if actually performed.** Generic advice:
   the statistics subsection must state whether data met test assumptions (normality,
   variance homogeneity). Here: never manufacture a Shapiro-Wilk or other assumption test
   that was not run.
2. **Override 2 — Sample size: replicate-type disclosure, not power justification.**
   Generic advice: justify sample size by power analysis, prior studies, or practical
   limits. Here: state whether replicates are technical or biological, and the
   biological source count.
3. **Override 3 — Subsection structure: hoisting, not a per-subsection template.**
   Generic advice: every subsection follows objective → materials → procedure →
   analysis. Here: that template reintroduces the repetition hoisting removes. Hoisting
   governs (see S3).
4. **Override 4 — Well-known protocols: describe, don't force-cite.** Generic advice:
   never call a method "standard" without a reference; even well-known protocols warrant a
   citation. Here: a performed method with no concordant source is described in full and
   left uncited (see P3, "Describe, don't force-cite").

---

## SECTION-SPECIFIC RULES  (what must be present)

**Voice and tense.** Past tense, uniformly; passive voice; no first person beyond an
institution-wide approval statement where the journal requires it. Mixing voice within a
paragraph is a peer-review red flag. (Rule owned by the umbrella; enforced here.)

**Required content — each in a clearly labelled subsection:**
- **Ethics and compliance** — approval statement (institution + approval *number*, not
  only the committee name), informed-consent statement (human samples), animal-welfare
  statement (animal work), biosafety and data-availability statements where applicable.
- **Sample / cohort definition** — inclusion/exclusion criteria, relevant demographics,
  and the replicate disclosure of Override 2 (not a power calculation).
- **Reagents** — manufacturer, city and country (first mention only), catalogue number,
  and lot/batch where it matters (antibodies, recombinant proteins).
- **Equipment** — manufacturer, model, location; subject to the asymmetry in L3.
- **Software** — name and version (e.g. "GraphPad Prism v10"); statistical packages named
  under the statistics subsection.
- **Statistical analysis** — a separate, explicitly named subsection, never embedded in
  another. States the test(s), post-hoc correction, software and version, significance
  threshold, the replicate disclosure (Override 2), assumptions *only if tested*
  (Override 1), and outlier handling if any.

**Subsection order** — flexible, within the constraints in S1.

**What to avoid** — first person; hand-waving ("standard methods were used"); brand names
without manufacturers; recipe-style step lists in place of continuous prose; statistics
buried inside experimental subsections; inconsistent reagent detail across subsections.

**Consistency of detail across subsections** — if one subsection states the sample size,
all do (stated there, or hoisted per S3); if one describes how data were normalised, all
do (stated in full once and referred back per S9a). An inconsistent level of detail is a
peer-review red flag.

**Reproducibility test** — before Methods is considered complete, ask: *could an
independent lab replicate this using only the Methods section?* The unique high-yield
items and the gap list are in REPRODUCIBILITY AUDIT below.

---

## SECTION CRAFT  (how to write it at high impact)

### High-impact register — the author's demonstrated sentence-craft

Extracted from finished-paper practice, confirmed against draft-to-final diffs and
re-validated against a submitted Methods section. Three patterns:

1. **The action is the grammatical subject.** The experiment, cells, or measurement
   leads; provenance and housekeeping are subordinated or placed second. Open on what was
   done or found, not on where the material came from — even where a house note says
   provenance-first, the author's practice leads with the experiment.
2. **Rationale rides inline, never as its own sentence.** Justification is an appositive or
   subordinate clause ("10% supplement, the conventional working concentration (refs)"), not a
   standalone "This was selected because…".
3. **Related items merge, they do not split — but not into a long sentence.** Multiple
   readouts or conditions travel in one flowing sentence rather than broken into parallel
   short ones, up to the point where the sentence grows long; past that, split it. Economy
   of sentences, not just of words, and never at the cost of length. Length is checked by
   the umbrella's 35-word scan (§9, Sentence architecture).

This register is the target for Door 1 rewrites and the yardstick for Door 2 prose
scoring. It is craft, not a hard rule — but a draft that inverts subject and provenance,
or splits what should merge, is not yet at the author's standard.

### The craft

Methods is subtractive and governed by hierarchical information distribution.
- Content leaves because **a citation covers it**. The governing question is not "is this
  needed?" but "is this already said elsewhere, by someone I have cited?"
- Each fact sits at exactly **one level**. SECTION: objective, all treatment groups,
  shared rationale. SUBSECTION: assay category, shared platform, sample size. ASSAY: only
  the specific protocol, unique parameters, data handling. Repetition is eliminated by
  **hoisting, not by cutting**.
- It is written against a reviewer's objections, severity-rated — and not every flagged
  gap is closed. Known exposure is accepted knowingly.
- No interpretive clause anywhere (Results permits a short naming clause; Methods does not).

### Process

**P1. Declare the full inventory and section plan before drafting.** Every experiment,
analyte, condition, n and data file, enumerated; the plan fixed in writing order;
confirmation before work begins. The inventory becomes both the subsection list and the
design table. Where a subsection rests on tool or instrument output, the RAW OUTPUT FOLDER
is part of that inventory and is listed file by file at the gate, not summarised
(computational and instrument-output subsections only). A content file's record of what was
run is derivative — P2, VERIFY AGAINST THE PRIMARY. Where a raw file can settle or
contradict a content file, both readings are shown to the author and the choice is the
author's; this file calls the project's flag-never-settle rule and does not restate it.
If the folder is not available, the gate records "RAW OUTPUT FOLDER — NOT PERFORMED" with
the reason; claims about what was run then rest on the content file alone, and say so.

**P1a. SITUATE the subsection before drafting.** Before the first sentence, state three
things from the draft and the content file: which Methods block the subsection belongs to;
what the assay was performed ON (the material, not the cell line by default); and which
block opener already hoists the parameters shared across that block, so they are not
restated. A subsection drafted without these has been drafted against an assumed design.
- HOISTED BLOCK. The shared-parameter opener is a standard part of
  content-methods-[assay].md, carried with the draft line it came from, quoted.

**P2. Establish the source protocol by concordance — never by lineage.** For each assay:
which published protocol it derives from, which parameters MATCH, which DEVIATE. Compare
each candidate against the actual parameters (concentrations, times, temperatures,
solubilisers, wavelengths, plate format) and select on closeness of match, not
convenience. A shared reagent family or ancestry is **not** concordance — "TRIzol
descends from the acid-guanidinium method, so cite Chomczynski & Sacchi" is a lineage
association and is refused; a premixed-reagent procedure and a separate-reagent procedure
do not concord. Rank HIGH / MODERATE / LOW and record the drivers. Reject
parameter-incompatible candidates even from a convenient source, and record why. A
canonical protocol may need no secondary citation; a modified one needs the primary plus
"with modifications". **Attachment is decided by `reference-verification.md`** (Scope —
method attribution, and the Citation-Claim Match Test); this file does not restate it.

**P3. Read the source before condensing — never infer it.** Obtain and read the cited
protocol before any condensation. Inference is not permitted; condensation against a
citation is never itself a defect.
- WHERE TO LOOK, IN ORDER: the content RAG file for that assay; then a full-text-verified
  excerpt; then the primary source itself; **and, for whether to cite at all, the
  finished sibling paper — if it describes this step with no citation, mirror that (see
  the describe-don't-force-cite rule below).** Ask the author only when none of these
  holds it. This is the order to LOOK, not which source wins: where sources disagree,
  show both and ask (S9c).
- PHYSICAL PLAUSIBILITY. Any concentration, volume, temperature or time taken from a
  source is checked for physical sense before it is written (a reagent above its
  solubility, an impossible hold time). An implausible value is a reading error or a
  source error until confirmed, never a parameter.
- THE VERIFICATION TARGET IS THE CITED SOURCE ITSELF — never a downstream paper's
  already-condensed version of it. Verifying against a condensation re-drops whatever
  that condensation silently removed.
- SCOPE OF A CITATION CHECK: verifying a citation licenses verifying only what that
  citation is cited for — not rewriting adjacent material from another source or the
  author's own protocol.
- SCOPE OF A CITATION STRIP — NAME IT BEFORE CUTTING. Before removing any step as "covered
  by a citation", state what each citation actually covers, then strip only within that
  stated scope. A citation covering an exclusion principle licenses removing the mechanism
  prose; one covering an in-well adherent adaptation licenses removing the generic in-well
  sequence; neither licenses removing volumes, fixative parameters or the instrument,
  which are study-specific and RETAINED. Without naming the scope first, the strip is
  guesswork and removes study-specific parameters along with generic ones.
- VERIFY AGAINST THE PRIMARY, NOT THE TAG. A parameter carried in a content RAG file with
  a citation tag is not thereby verified — RAG content can carry mistags and fabrications.
  The tag says where to look; the primary source says what is true. An unchecked parameter
  is [ASSERTED], not [VERIFIED], and a subsection is not final while it rests on one.

**Describe, don't force-cite.** A method that was genuinely performed but has no citation
whose actual procedure concords with yours is **described in full and left uncited**. Do
not attach the nearest ancestor to satisfy a "well-known protocols still warrant a
citation" expectation — the finished paper is the arbiter, and it describes the TRIzol RNA
extraction fully with no reference. If a citation-existence search returns a candidate, it
is existence-evidence only; it may never add or alter a step, and its paper title is not a
description of the author's method (no imported method-descriptor in the prose).

**P4. Product-integrity audit.** For every preparation or derivation, trace stated inputs
through stated operations to the stated output. If the output does not follow, a step is
missing. A missing subsection is caught by the structural audit; a missing step is not.
This precedes the reproducibility audit.

**P5. Never manufacture — placeholders, not invented values, steps, citations, or
descriptors.** (Applies the engine's never-manufacture floor to Methods.) The protocol is
an input. Two different gaps, never merged: a missing PARAMETER of a step known to have
been performed becomes a visible placeholder in the sentence ("using a commercial [kit]
(e.g., [Brand], [Supplier])" → "[specify kit name and supplier]"; RAG tag
`[PARAM? — …]`); a step whose OCCURRENCE is unconfirmed is not written at all — it
becomes a question to the author, outside the prose (RAG tag `[OCCURRENCE? — …]`). A
legacy "OPEN" tag is read as `[OCCURRENCE?]` unless the protocol itself confirms the step
was performed. A missing citation or method-label becomes a placeholder or a question,
never a manufactured one. A THIRD gap takes neither disposition: where a STEP IN THE
CLAIM CHAIN cannot be obtained from any source, the claim is NARROWED until it is true of
what IS known — the engine's escalation ladder, step 5, BROADEN before accept — rather
than placeholdered. Worked instance: a calculation chain whose source terminates in
absolute units the paper never reports closes by dropping the claim to the quantity we do
report, so the citations carry absorbance-to-activity and our own sentence carries
activity-to-relative. A placeholder is for a missing VALUE of a step that happened; a
narrowed claim is for a step that cannot be established at all.
An "e.g." inside a protocol signals the actual item is unknown;
converting it to a visible placeholder is an upgrade, not a regression. Placeholders may
legitimately survive to submission.

**P6. Structural audit precedes prose refinement.** Is a required subsection missing? Does
the section opener state the section's full scope? Is numbering coherent? Are subsection
openers mutually consistent? A missing subsection is invisible to a prose-level review.

**P7. Standardise across siblings in one pass.** A decision taken for one subsection is
applied to all siblings in the same pass.

**P8. Final passes, separate and ordered:** (i) product-trace; (ii) attribution — every
procedure anchored, every "with modifications" specified, every citation checked against
the actual source and through the match test; (iii) deletion — re-run S4; (iv)
completeness — the reproducibility audit; (v) consistency — terminology, units, tense,
voice, construction, and assay order against Results and the tables; (vi) restraint.
Formatting is its own pass; where a formatting fix repeats across the manuscript, build a
script.

**P9. Rationale and provenance are added late.** Justification of the approach, replaced
protocol citations, storage-step citations, donor screening and consent are late-stage
additions driven by journal and reviewer expectation, not drafted with the protocol.

**P10. Scope narrows by deletion.** A thesis draft is a superset; the manuscript is a cut
of it. Removed material is removed entirely, never mentioned as out of scope.

### Structure

**S1. Order.** Subsection order is flexible; three constraints hold. (i) A subsection
describing the biological system precedes everything performed on it. (ii) The assay
subsections appear in the same order as in Results. (iii) Statistics comes last. The
author's demonstrated default: materials → biological system → computational → material
characterisation → shared treatment protocol → assays → statistics. Where computational
work (e.g. in silico docking) was performed before the wet-lab experiments, Results and
Discussion follow that chronology; where the computational subsection sits in Methods is
a free choice. A departure from the demonstrated default above is filed per the engine's
RECORDED DEPARTURE clause; a recorded departure outranks this default.

**S2. The section opener carries seven components:** objective statement ("To [verb]…");
complete scope of what the section covers; experimental groups / conditions; rationale for
group selection; rationale for concentration or dose selection where applicable; sample /
supplement preparation statement; a brief roadmap of the subsections. The roadmap sentence
is the anti-repetition device: it names each subsection's method once, so no subsection
opener reintroduces the section's purpose.

**S3. Hoisting — the primary structural device.** Parameters common to several assays
(treatment conditions, concentrations, controls, incubation period, media composition,
culture atmosphere, n per assay) are stated once, in a shared treatment subsection, before
the assays. Subsections that lose the repeated text gain nothing in its place — they begin
at their own procedure.

**S4. The deletion rule.** Any step fully covered by a cited reference is REMOVED; any
content carried by a table or legend is REMOVED. Run as an explicit two-column audit —
RETAINED / REMOVED, each with its reason — never as an impression. **The strip fires only
after the P2 concordance check and match test pass**, so a mis-attached citation cannot
drag real steps out with it.
- OURS-VERSUS-SOURCE PARAMETER TABLE, for any reaction mixture or multi-parameter step:
  one row per parameter, our value beside the source's, with the verdict identical,
  modified or absent. The table is the evidence for what is cited and what is written as
  our modification; without it the two are decided by impression.
- RETAIN: rationale for the approach (with citation); the workflow; any parameter whose
  value was a choice; definitional statements explaining how a parameter translates into
  the method; protocol stages needed for reproducibility (with citation); selection logic
  among alternatives; the identity of analysis tools; every study-specific value; every
  deviation.
- REMOVE: retrieval and preparation steps covered by a table legend; assignments covered
  by a supplementary table; provenance covered by table footnotes; generic procedural
  steps fully specified in the cited protocol.
Condensation of 30–40% is normal where parameters match the source closely. Re-run the
audit after the first pass — the second finds more, including items defended as
reproducibility-critical that are in fact covered by the citation.

**S5. Subsection openers are measurement-first,** not method-first: "[Outcome] was
assessed using [method]", not "[Method] was used to assess…". Sample size is stated once at
subsection level. The opener names what the assay actually measures; the descriptive tail
covered by the method name is deleted.

**S6. Cross-reference a repeated protocol by name:** "…was assessed using the [protocol]
described in [subsection], with [only the differences]." "Described previously" with no
citation and no pointer is not attribution. If internal, name the subsection; if external,
cite it.

**S7. State shared-preparation provenance once, up front.** Where one batch of material was
used across all experiments, say so — this pre-empts the reviewer question about whether
replicates are biological or technical.

**S8. Tabulate sequence-level and specification data** (primers, accession numbers,
amplicon sizes, structure identifiers, resolutions). The prose states only that the table
exists; validation statements go in the table footnote.

**S8a. Methods tables.** Caption, footnote and legend rules are owned by the umbrella (§8,
"Captions, legends and footnotes"). Methods-specific points only: a specification table
(primers, reagents, design) carries no statistics; its validation statements go in its
footnote (S8); provenance placed in a footnote is removed from the prose (S4); formatting is
applied in the P8 formatting pass.

**S9. One home per fact — with a named exception.** Shared design → treatment subsection or
design table. Assay-specific procedure → that assay's prose. Definitions, units,
abbreviations, caveats → legends. Permitted duplication: a shared rationale may appear
twice where it serves two genuinely different purposes. Duplication is a defect only when
it serves the same purpose twice.

**S9a. The normalisation statement is written once (body text).** State it in full in the
first subsection that needs it; siblings refer back. Legends obey the opposite rule,
self-containment (umbrella §8). Values stay identical across body and legends.

**S9b. When the task is to rewrite supplied text, every source STEP or FACT is explicitly
assigned RETAINED or REMOVED** (RETAINED = the step survives, rewritten; never the
source's wording). "Unassigned" is an illegal state. A step or fact that simply
disappears between source and output is a defect regardless of merit —
contestable-rationale sentences (L6) are the ones most often lost this way.

**S9c. Protocol sources supply FACTS, never SENTENCES — mandatory, a sub-step of the S4
audit.** Applies whenever a subsection is written from a protocol source: a sibling paper,
a reference paper, or a lab protocol. Three steps:
  1. NOTE the protocol as a plain numbered step list — steps and parameters only, no
     sentences. Every step names its FACT SOURCE, quoted (the protocol, the lab notebook,
     the content RAG file, or the author). A style file, template or exemplar is never a
     fact source: a step supported only by one is NOT written — it becomes a question to
     the author. A step's fact source must be a PART 1 line of the content file or the
     author; a step supported only by a PART 2 (reference-text) line is not written, it
     becomes a question. A tool default is written only when PART 1 or the author
     confirms it was used unchanged. Where the content RAG file and the protocol disagree, show both and ask.
     Where the fact source studied a different species, strain, cell system or SAMPLE
     MATRIX from this paper (tissue type, species of origin, and extract, lysate or neat
     fluid), every fact that depends on it (gene symbols, primer sequences, antibody
     reactivity, kit or reagent species, reference values, and the activity UNIT and
     normalisation basis the source reports in) is re-confirmed for THIS
     study's system before it is written; it is never inherited.
     An inherited NEGATIVE or UNIVERSAL claim — "no X exists", "in the absence of X",
     "for all pairs", "none of", "the only" — is re-confirmed against THIS paper's own
     entities before it is written, whatever the source's system: the source's claim may
     have been true of ITS entities. See also the engine's QUANTIFIER CHECK, which tests
     quantifiers in our own new prose.
     This step list IS the RETAINED column of the SKILL.md audit (columns: step · fact
     source · disposition) — one table, not two.
  2. WRITE the subsection fresh from that list, in our own words, to the standard of this
     file. Do not re-read the source prose while writing.
  3. COMPARE, visibly: a table with each source sentence beside the new sentence that
     carries the same facts, marking whether the sentence boundary and clause order
     changed. A row where only words changed on the same skeleton FAILS — a synonym swap
     is disguise, not rewriting. Fix a failed row by restructuring (merge steps, hoist
     shared parameters, change sentence boundaries), never by swapping synonyms. No block
     ships without this table shown.
Rewording never changes facts. S9c changes WORDING only; P5 governs FACTS only. A fact
confirmed in any source keeps its value when the sentence is rewritten — a phrasing
concern is never a reason to reset a confirmed fact to a placeholder.
Shared specification tokens are allowed (a concentration, a plate format, a buffer, an
instrument or reagent name); the rule targets clause skeletons, because a similarity
checker reads structure, not words. Risk order is counter-intuitive: the most boilerplate
protocols (culture, statistics, any coat/wash/block/incubate or wash/pellet sequence)
carry the highest overlap risk — formulaic steps invite the source's own sentences, so
treat them as high-risk by default, never as low-risk because they are dull. Order with
S4: run the deletion audit first, then this pass on what survives, since stripping to the
attribution floor can increase overlap when the source was condensed to the same floor.
Overlap is weighed alongside attribution coverage, never instead of it.

**S10. Audit headings for construct,** not just style — a heading must name what its
subsection actually measures. Re-audit numbering as a discrete pass whenever material is
merged from another document.

### Sentence-level

**L1. The cite-and-condense construction — the core Methods sentence shape.** CITE the
source → SIGNAL the relationship → describe only study-specific parameters and deviations.
Calibrate the signal to how much changed:
- "following the protocol described by [ref], with modifications"
- "following the [specific step] protocol described by [ref] with modifications"
- "following the protocol of [ref], with the following modifications: [enumerated]"
- "following the method of [ref] adapted to [format]"
- "adapted from [ref]"
- "[ref], adapted for [format]"
- bare citation — where the protocol was followed without deviation
Enumerate few discrete modifications after a colon. Where the adaptation is a format change
only, state the format. "Briefly," signals a deliberately condensed protocol description.

**L2. Detail is reproducible, not exhaustive.** IN: concentrations, volumes, durations,
temperatures, plate format, wavelengths, suppliers with location, software with version,
replicate number. OUT: routine sequences fully covered by the citation, padding,
restatements of shared design. A single timepoint is preferred to a range.

**L3. Equipment detail is asymmetric.** Processing equipment brand and model are deleted
where the operation is standard ("lyophilised ([Brand] dryer)" → "lyophilised").
Measurement instrument make and model are retained (plate readers, microscopes, cyclers).
Rule: name the instrument whose specification affects the reading. Check every named
instrument can actually perform the assay credited to it.

**L4. Check any setting expressed in machine units rather than physical units.** "Room
temperature" where a controlled temperature was used is corrected to the value. (Unit
conventions: umbrella.)

**L5. Disambiguate stock versus final concentration.** A single concentration in a reaction
description is ambiguous; state which it is, or placeholder it. SCALING IS NOT
CONCENTRATION: scaling a reaction volume up or down leaves every concentration unchanged —
only the amount of stock pipetted changes — so a question about "the values after scaling"
is answered before it is placeholdered, and often collapses to nothing to state.

**L6. Rationale only where the choice is contestable** — where a reviewer could reasonably
have expected a different choice (why this preparation method rather than the standard
alternative; why this dose is the benchmark; why a comparator was included). Do not justify
centrifugation speeds, wash steps, or standard incubations.

**L7. Forward reference is permitted for a results-driven design choice:** "…selected as the
optimal concentration on the basis of the [assays] presented below."

**L8. Merge adjacent parallel sentences.** Compression and precision travel together —
merging is the moment to sharpen the verb, delete the implied qualifier, and add a clause
naming what the tool returns. Where the second sentence adds only an instrument, fold it
in. Read consecutive sentences for informational overlap, not just paragraphs.

**L9. Normalisers are per assay.** Material characterisation and cellular assays do not
share a normaliser.

**L10. No blanket hedge.** "mean ± SEM, unless otherwise stated" → "mean ± SEM". Either the
convention is uniform, or the exception is named.

**L11. The significance ladder is stated in full** — the complete symbol ladder in
descending order plus the non-significance definition. Every analysis package named with a
version; a missing version becomes a placeholder.

**L12. Terminology.** Construct names are consistent across sections (umbrella §8); Methods
applies this at the subsection opener and the heading (S5, S10). An established compound
convention (e.g. "p53 [Tp53]") is confirmed with the author, not "corrected".

**L13. Micro-conventions.** "Briefly," for a condensed protocol. A specific wash count
where it matters ("washed twice"); "thorough washing" where complete removal is the point.
Manual procedures: specify the instrument and that it was manual. "Room temperature"
written in full. The normalisation statement sits at the END of its subsection. Product
citations at first mention only. Supplier detail in parentheses with an internal
semicolon: "([reagent]; [supplier], [location])". Reagent trade names carry registered capitalisation; the generic descriptor is deleted once
the trade name is given. Standard units (mL, μg/mL, μM, °C) are abbreviated; time is written
in full (umbrella). (En dash in numeric ranges: umbrella.)

**L14. Mechanical conversions, applied last** — call the umbrella for UK spelling, unit
spacing and punctuation; noun forms; software versions precise; heading numbering per the
target journal.

### Computational / docking Methods

For a computational or docking subsection, load `section-docking.md` D5: the provenance
test for every number, the content order, the word target, the deletion audit as an
instance of S4, the structures table and the tool citations live there, not here.

### Reproducibility audit — unique items

- [ ] Is the biological system characterised to the field's expected standard — at minimum
  a sentence naming which criteria were verified, or a citation? (CRITICAL)
- [ ] Is the key preparation VERIFIED, not merely described? A preparation protocol without
  a verification statement is the single most common methodological criticism of this class
  of paper. (CRITICAL)
- [ ] Is the biological SOURCE sample size stated — one source, or pooled/multiple? This
  determines whether the reported n is technical or biological. (HIGH)
- [ ] Ethics approval NUMBER present, not only the committee name. (HIGH)

Then run the standard reproducibility gap list (passage number, seeding density,
incubation conditions including temperature and CO₂, g-force rather than rpm, buffer
composition, antibody dilution and incubation time, software version and parameters). A
checklist item is not mandatory — flag with severity; the author decides.

FLAG RETIREMENT IS A WRITE, AND IT FIRES DURING WRITING TURNS. When a fact established this
turn — a lab-notebook confirmation, an author correction, a primary source read now —
disproves a caveat or parameter already in a content RAG file, retiring it is a required
output of the turn: produce the content-addressed edit that strikes the stale caveat,
carrying the quoted disproving evidence and the date. Correcting it only in chat leaves the
file wrong for every future turn and every other chat that retrieves it. Worked instance: a
"resolve before citing" caveat on a fixation step, disproved by lab notes confirming the
step was performed, had to be struck from the content file, not merely noted as resolved.

WHAT GOES MISSING IN COMPRESSION: compression can silently drop a reproducibility parameter
(a detection wavelength, a plate-reader model, an instrument suffix). When condensing, list
the parameters present before, and confirm each is retained, relocated to a table, or
genuinely covered by a citation.

---

## RUBRIC SUPPLY  (what this file gives the engine's gate, item iv)

- Criterion 1, tense: past, uniformly; passive (umbrella table, enforced here).
- Criterion 2, terminology: the project term dictionary, plus L12 construct-consistency.
- Criterion 4, interpretive language: none anywhere in Methods (Results permits a short
  naming clause; Methods does not).
- Criterion 5, parallel structure: consistency of detail across subsections, and S3 hoisting.
- Section Critical items: the two CRITICAL reproducibility-audit items; a citation attached
  by lineage or carrying an imported descriptor (defect catalogue, ATTRIBUTION).

---

## WORD-BUDGET DEFAULT

**N/A for experimental Methods** — length is set by reproducibility completeness, not a
target median. The computational / docking subsection is the exception: its target is in
`section-docking.md` (WORD-BUDGET DEFAULT).

---

## SECTION-SCOPED STYLE  (decomposed here from the umbrella)

Statistical-Methods-subsection phrasings, each subject to the DELIBERATE DEPARTURES above:
- **One-way ANOVA + Bonferroni:** "Data were analysed by one-way ANOVA followed by
  Bonferroni post-hoc pairwise comparisons. Significance was set at α = 0.05. Exact
  p-values are reported to three significant figures throughout, except where p < 0.0001."
- **Assumptions — only if tested (Override 1):** report Shapiro-Wilk / Levene results only
  where the tests were actually run. Do not add an assumptions sentence to satisfy a
  template. Where they were run and not met: "the non-parametric Kruskal-Wallis test was
  used in place of one-way ANOVA, with Dunn's post-hoc correction."
- **Sample size — replicate disclosure (Override 2):** "the reported sample size (n)
  represents technical replicates" (or biological, with the source count). Not a power
  calculation.
- **Software:** "All statistical analyses were performed in [package] v[X.X.X] ([City,
  Country])."

---

## DEFECT CATALOGUE  (for Door-2 review)

- **PRODUCT INTEGRITY:** a protocol that cannot produce the product it claims (a missing
  operation, not a missing subsection).
- **STRUCTURAL:** a required subsection missing; a section opener naming only part of the
  section's contents; shared parameters restated in individual subsections; a procedure
  described twice instead of cross-referenced; prose carrying content a table or legend
  already holds; assay order not matching Results; incoherent or double numbering.
- **ATTRIBUTION:** a procedure with no source protocol cited; "with modifications" claimed
  but never specified; a cited protocol whose parameters do not match the procedure; steps
  retained that the citation fully covers; a protocol rewritten from inference rather than
  the source text; "described previously" with no citation and no pointer; **a citation
  attached by reagent-family lineage rather than step concordance; a method-descriptor
  imported from a citation's title into the prose; a citation obtained by search and
  attached to a step it did not cover.**
- **COMPLETENESS:** missing seeding density, incubation time, supplier or software version;
  an incubation given as a range where a single value is required; machine units where
  physical units are required; stock concentration where final is meant; a hedged example
  standing in for the item actually used; an instrument that cannot perform its assay; an
  unresolved placeholder at submission; a parameter silently lost in compression.
- **CONSISTENCY:** terminology drifting from Results or the tables; an assay's purpose named
  with opposite constructs in Methods and Results; construction inverted between sections; a
  heading naming a different construct from its subsection; replicate count or plate format
  stated differently in two places; unit, spacing, punctuation, or spelling drift.
- **LANGUAGE:** voice mixed within a paragraph; present tense for completed actions;
  rationale supplied for routine steps; a blanket hedge in place of a named exception; any
  interpretive clause.

---

## VERBATIM INSTRUCTIONS  (the author's own craft definitions — quoted, never paraphrased)

Application notes sit beside the quote; the quote itself is never edited. These quotes are
PROVENANCE for the craft above, not live instructions: the process block governs, and an
instruction inside a quote (e.g. to search PubMed) is read through the process rules and
its application note, never acted on directly.

**SUPERVISOR FRAMING:** "In this chat, you will help me refine my methodology and results
sections for my article. I need you to act as my supervisor/adviser who is an expert in not
only stem cell and molecular and cellular biology, but also an expert in writing scientific
manuscripts. Can you perform a deep research on Pubmed and other sources available on the
web regarding how to effectively write the methodology and results sections of scientific
articles published in high impact journals?"

**STYLE-STUDY:** "In this section, all you have to study and understand is how I have
written the opening paragraphs for each subsection. Study and understand how all common
information is written under each subsection, especially in the opening paragraphs, so as to
avoid repitition and redundancy in my script, as I have a tight word limit and I want to be
concise yet coherent. Secondly, I want you to carefully assess my scientific writing style,
writing convention, tone, terminologies used, and rigour with which I've written my script,
because any future text you generate will need to maintain uniformity."

**DELETION:** "if anything within my [X] methodology text can be attributed to the
references provided, i would like to remove those steps, because it would be redundant to
mention them since we have provided references. if there is any such text that can be safely
removed from within our current text please let me know. do this after searching the
relevant text of the reference articles, which may be available in memory or reference
inventory. if not search pubmed."
> *Application note:* this operates on references **already provided**. A search here
> retrieves the *text of a provided or known reference* to check what it covers — it may
> never discover a *new* citation to attach, or to delete steps under. The strip fires only
> after P2 concordance and the match test pass; a method with no concordant source is
> described, not force-cited.

**STANDARDISATION:** "Here are some of the remaining methodology sections I have written.
Can you please standardise and refine them to fit in uniformly with the rest of my
methodology section. Please note, avoid repetition of any data and make sure the opening
paragraphs are written uniformly and contain data which is common to the relevant sections
wherever possible"

**FINAL REVIEW:** "i am performing a final review of the methodology of my final draft
before submission. i need to assess whether anything needs further polishing or refinement
in order to mirror the writing style and standards of relevant high impact articles.
however if you believe the content and formatting is good to go, let me know"

**SCOPE OF REVIEW:** "thats just one aspect. you must also perform a general review of the
text as well." / "please note, i have verified all the references. only flag the content if
absolutely necessary."

**TWO STANDING CORRECTIONS:** (i) "abbreviating steps covered by a citation is standard good
scientific writing practice, not an error." (ii) Never rewrite a protocol from inferred
concerns — ask for the source.
