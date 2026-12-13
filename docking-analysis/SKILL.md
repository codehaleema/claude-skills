---
name: docking-analysis
license: Proprietary
description: 'Protein–protein docking ANALYSIS (HADDOCK and equivalent tools) — from raw run output to chosen receptor–ligand pairs, confirmed cluster rank, correctly read scores, RMSDs and energy terms, input-structure and observed-range checks, interface-analysis criteria (PDBsum, HBPLUS, salt bridges) and figure inputs. Use when screening docking runs, choosing pairs, confirming which cluster is top-ranked, reading a HADDOCK results page, HTML plot export or workbook, checking input PDB structures, or preparing interface and figure data. Triggers: HADDOCK, docking runs, cluster rank, HADDOCK score, Z-score, i-RMSD, RMSD from the overall lowest-energy structure, Eair, BSA, FCC, PDBsum, CASTp, PROCHECK, PRODIGY, pair screen, observed range, REMARK 465. Produces decisions and tables, never manuscript prose (that is the scientific-writing skill).'
---

# DOCKING ANALYSIS — from raw docking output to chosen pairs and read scores

BUILD: docking-analysis v1.3 (2026-11-29); v1 split from scientific-writing v9.2.
REQUIRES the `scientific-writing` skill (v9.4 or later) for the blocks named in CALLS.

Load this before any docking ANALYSIS: screening runs, choosing receptor–ligand pairs,
confirming cluster rank, reading scores and plots, checking input structures, preparing
interface and figure inputs. It produces DECISIONS and TABLES, never manuscript prose
(prose: the `scientific-writing` skill, `references/section-docking.md`; its writing passes
are D7b). Project-agnostic: paper facts (pairs, jobs, values, file
names) live in the project's content files.

Blocks D2, D3, D3b and D4 moved here from scientific-writing's `section-docking.md` at v9.2
and keep their numbers, so every "D2"/"D3"/"D3b"/"D4" pointer in either skill resolves to
this file. Every `section-docking.md` named below is the scientific-writing skill's file.

---

## CALLS  (relied on, never restated here)

- **`section-docking.md` (scientific-writing skill, `references/`):** D1 modes and claim boundary; D5 provenance test; D6–D7 what
  Results reports; D7a chemistry check (side-chain donor and acceptor lists); D8 prohibited
  claims; D9 figures; D13 the writing-side rule for unverified knowledge (this skill's
  own unverified tool and metric knowledge is block U).
- **`references/analysis-sources.md`:** the quote and tier behind every sourced rule here, keyed by
  block; the developer list (A0); the conflict register.
- **Project layer, lookup key = "docking":** DATA (the author's run outputs: model PDBs,
  HTML plot exports, results-page tables, interface and validation output) +
  `content-methods-docking.md` PART 1 + `content-results-docking.md` + `content-lit-[topic].md`
  + the workbench (docking entries).

---

## A0. SOURCE PRECEDENCE  (every claim about what a TOOL does)

- **[T1]** official documentation (manual, Best Practice Guide, tutorials, server pages)
  and developer papers GOVERN.
- **[T2]** developer answers on the developers' forum fill a gap T1 leaves; never override
  T1. A poster counts as a developer only if the AUTHOR has confirmed it; confirmed posters
  are listed in `references/analysis-sources.md` A0. For any other poster, ASK the author; the chat never
  decides or infers a poster's role, from a page or otherwise.
- **[T3]** applied papers by other authors show reporting PRACTICE only; never a rule about
  what the tool means.
- Every rule cited in an analysis names its tier; every D4 row carries source + tier (forum:
  thread + user). A lower-tier statement that disagrees with a higher one is filed with
  both quotes and flagged [CONFLICT] for the author; an unsourced or contradicted line is
  removed.
- Non-HADDOCK tools (pocket finders, PDBsum, PROCHECK) follow their own official
  documentation the same way. A definition a tool's own documentation names as its
  definition (e.g. PDBsum → Kumar & Nussinov 1999 for salt bridges) is T1 by adoption.
- SCOPE: the precedence governs claims about the TOOL. What WE performed comes only from
  the protocol sources and the run files.
- AUTHOR-DEFERRED CHOICES [AUTH]: where this skill or `section-docking.md` assigns a
  PRESENTATION or PROCESS choice to the author (e.g. which RMSD row a table carries, how an
  overlapping cluster is named) and the author defers it, the chat decides, gives the reason
  in one or two lines, and records it as a reversible chat decision in the Q1 file. Never
  for a fact, a value, a protocol step, a framing under B3 or a conflict between sources:
  those stay questions for the author.
- HISTORY: chat history never ranks a rule. Earlier analysis chats contain errors later
  corrected (section H); past-chat dates are often unreliable (bulk "updated" stamps), so
  where order is uncertain T1 and the current skill decide, never the chat.

## A1. FILES — naming (N1–N5)

- **N1** Run labels verbatim as the author's records give them, prefix and capitalisation
  kept; never shortened. Deduplicate runs by label before the inventory; flag a duplicate
  job number and ask.
- **N2** Ask for files by the author's own file names; never by server-internal names.
- **N3** No run archives: the server deletes runs two weeks after completion (Honorato et
  al. 2024). Never request archive files (e.g. `clusters_haddock-sorted.stat` with a
  `_best#` extension); cite them only as a source of a definition.
- **N4** HTML plot exports ARE DATA (embedded per-model values: score, energy terms,
  i-RMSD, FCC, cluster label). Decode them before calling a value unavailable. They carry
  NO Z-score: it exists only on the results page or the workbook [EXT-process]. A PNG is read
  by eye only; an eye-read value is never reported as a number.
- **N5** Workbook and results-page values keep their column labels verbatim; record the
  provenance of every workbook value filed (e.g. copied from the results page). A workbook
  "RMSD from the overall lowest-energy structure" value is not contained in any HTML export:
  record it as "not checkable from files", never as a mismatch [EXT-process].
  GATE ITEM WHEN THAT ROW IS CHOSEN [EXT-process]: because no export can check it, the
  value rests on the workbook alone. Before it is reported, state that, and state whether
  the store flags it as a carry-over suspect (a value identical to another paper's value
  for the same row). A workbook cannot clear a suspicion about the workbook.
- A RESULTS-TABLE ROW SHOWS ONE CLUSTER, NOT NECESSARILY THE TOP-RANKED ONE. Never treat a
  tabulated cluster as the run's top cluster until section C confirms rank.
- Plot markers whose meaning no source defines (an "Other" legend entry, triangle markers
  with error bars) are not interpreted (Honorato 2024 Fig. 3c defines neither).
- % CLUSTERED from an HTML export [EXT-process]: the legend labels only the server's reported
  clusters (at most 10). A model labelled "Other" can carry, in the HTML cluster field, a real
  cluster number outside them. Report the share labelled in the legend and, where they
  differ, the share with a non-zero cluster field, bracketed; interpret neither label.

## A2. UPLOAD LADDER (C1–C5) AND THE UPLOAD RULE

UPLOAD RULE: request a file only if it can change WHICH PAIR is chosen or WHICH RUN carries
a pair. The docked model PDB settles what was docked (chains, residue range, HETATM).
- **C1** every candidate run: the per-model HTML export (enough for rank, C route 2); the
  results-page cluster table if saved; the workbook row.
- **C2** the submitted active/passive residues and, if known, whether default or
  predicted-restraint settings were used (the parameter file is the record).
- **C3** chosen pairs: the model PDB of the rank-confirmed cluster (+ the second-ranked if
  available).
- **C4** chosen pairs: interface-analysis output as text (all interaction types with
  distances) and diagram; validation output with summary percentages; pocket output.
- **C5** figure inputs: remaining plots and HTML; figure scripts.
Show the later rungs at the first request; say in plain words what each missing file
costs. Stop and list exactly what is missing rather than proceed on a gap.
- NARROW FIRST: screen the cheapest source first (e.g. a workbook row per run) so fewer run
  files must be opened [AUTH].
- DATA LIMITS [AUTH]: work with the outputs the author has. Never re-request a file the
  author has said does not exist; state once what its absence costs, and proceed.
- MINIMUM-OUTPUT ROUTE [EXT-process], when only per-model HTML exports, one model PDB per
  run, an interface-analysis image and a validation PDF exist: rank from the HTML (C route
  2); bonds re-derived from the model's coordinates and reconciled to the tool's totals
  (D2 step 2); a per-cluster i-RMSD derived from the HTML and labelled as derived, naming its
  reference model (D4); version and dates from the author's record. Every check that cannot
  run is listed as not performed, with the file that would allow it.
- SAVE AT RUN TIME (ask for these first in a new study): the run parameter file; the
  results-page cluster table; the pocket-finder table with the pocket used; the
  interface-analysis interaction list as text for every reported cluster; the models of all
  top clusters; the submitted input PDBs; the server version and run dates.

## A3. PAST CHATS

Not searched by default. Search only for a point this file and the run files do not cover;
log that point as a gap for the next build (receipt). NEVER take a value from a past chat.
A past value equal to a sibling paper's value is a carry-over suspect. Re-check every
past-chat attribution (a quote, a source, a poster) on the live page before using it.

---

## B. PAIR SCREEN — biology first; run quality within the run

- **B1 INVENTORY:** label | receptor (PDB, species, DOMAIN, chains docked) | ligand (PDB,
  species, chains docked) | files | complete? | sibling-paper pair? Never infer a pair from
  a file name alone; ask.
- **B2 ELIGIBILITY** (fail = FAIL, not "weak"): (a) the ligand is present in the studied
  supplement or tissue; (b) the receptor is expressed by the studied cell type; (c) the
  DOCKED RECEPTOR DOMAIN is reachable by the ligand (an intracellular domain is not);
  (d) a heterodimeric receptor is docked with BOTH chains, or the limitation names the
  subunit docked; (e) usable structures (D3).
- **B3 FRAMING** by literature status, never by eligibility; every pair is written as
  PREDICTED. KNOWN → "structural model of a known interaction"; REPORTED-FUNCTIONAL (e.g.
  blocking) → "consistent with reported involvement"; UNREPORTED only after a DOCUMENTED
  search (query, database, date, hit count, why each hit was excluded) → "predicted, not
  previously reported", counter-evidence stated. Ask whether an EXPERIMENTAL complex
  structure exists: if yes, the pair is reference-available (D1). Literature is opened and
  quoted; an abstract is a lead.
- **B3a REFERENCE MATCH** [EXT-process]: where an experimental complex of the pair exists, set
  the docked interface against the contact residues the structure paper names, on BOTH
  partners, after checking that the numbering schemes match. Report the overlap as a
  reading (which named residues the docked interface reaches, and the closest distance of
  those it does not); never as accuracy, which needs the formal reference metrics (D4). A
  pose that reaches none of the named contacts supports the framing "a predicted pose that
  differs from the observed binding mode"; the AUTHOR decides the framing and whether the
  formal comparison is run.
- **B4 RUN QUALITY** within each run: D2 checks.
- **B5 SAME-PAIR RUNS** with different restraint sets: an ANALYSIS step only, never reported
  as a comparison. Two devices: score minus 10% of Eair (forum 148, T2), or, the developers'
  direct route, the top model of each run submitted to the refinement interface, which
  refines it without restraints so the scores can be compared directly (forum 1820, T2; it
  needs the author's OK, since it submits files to the server). Provisional while the
  restraint sets are unknown. Comparability is GRADED: the more of the system stays
  constant, the more reliable the comparison; runs that differ in BOTH partners' restraints
  are the least comparable. First check whether the runs dock to the same face: runs that
  place the partner on different faces are different binding hypotheses, and no score
  chooses between them [EXT-process].
- **B5a D2 AND B5 DISAGREE** [AUTH]: when the D2 separation check and B5 point to different
  runs of one pair, neither overrides the other. Show both readings; apply no weighting; the
  AUTHOR chooses the carrier run (B7). Then: (a) if the carrier's top clusters overlap within
  1 SD, Results names all overlapping clusters as valid solutions or states the independent
  information used; (b) the other runs are in the B7 inventory, and Methods states that
  several restraint sets were docked and the reported run was chosen from them; (c) no
  cross-run score comparison is reported.
- **B6 NEVER** compare or rank DIFFERENT PAIRS on any metric (score, Z-score, i-RMSD, energy
  term), including summary tables that order pairs: scores are compared "only within the
  same system/complex" (Best Practice Guide). Rows of different pairs are not comparable
  with one another.
- **B7 RECOMMEND:** screen at least three candidate pairs; recommend up to three with the
  B2 result and B3 framing; the AUTHOR decides. Record the full inventory and why each run
  was kept or dropped.

## C. RANK ROUTE  (before any cluster is called top-ranked)

Clusters are NAMED by size (cluster 1 = largest) and RANKED by the average score of their
four best-scoring models, so a higher-numbered cluster can outrank a lower-numbered one.
Route:
1. the results-page cluster table, top to bottom = rank order;
2. else compute from the HTML export: decode by position (per-model rows first, then the
   server's per-cluster summary rows, which cover at most the top 10 clusters — the server
   selects the top 10); group models by cluster label, average the four best scores, order.
   Whether a server Z-score is computed over those 10 clusters only is unverified (U);
3. else "rank unconfirmed" — listed, never explained away.
Report per run: top and second cluster score ± SD with sizes; Z-score; % clustered; top
cluster Eair; separation, or overlap within 1 SD (overlap → all overlapping clusters are
valid solutions; choose only with independent information, D2); and which cluster holds
the run's lowest-score model [EXT-process]. OVERLAP, AS APPLIED [EXT-process]: the T1 wording
("within 1 s.d. of each other") does not say whose SD; apply it as "the score ± 1 SD intervals
of the two clusters overlap", say so in the record, and note where the verdict depends on
one cluster's wide SD.
Archive files that hold top-four averages are cited as the source of the convention only,
never requested (N3).

---

## D2. RUN-QUALITY CHECKS BEFORE WRITING  (not prose)

Evaluating the run is a separate step from writing it. Nothing in this block is narrated;
it informs selection and hedging.

**Developer checks.**
- Never take the first-ranked model or cluster blindly; examine several clusters,
  especially where scores overlap within SD; judge a run from its first three to five
  clusters and their distribution; within the chosen cluster, visualise and compare several
  models (e.g. the top four) to judge precision and confirm the clustering worked (Best
  Practice Guide, T1).
- Ask the four questions: is the cluster unique; if not, is it significantly better than
  the next; does it satisfy the input data; does it explain the biological knowledge
  (HADDOCK team, BioExcel forum, T2). Also:
  have the models converged; can classical interactions (hydrogen bonds, salt bridges,
  stacking) be identified; does the conformation resemble something known from the
  literature.
- Where clusters overlap within 1 SD, all are valid solutions and only independent
  information separates them (Honorato et al. 2024, T1); the paper says so or justifies
  the choice. Selecting one
  cluster requires that it be significantly better than the others OR additional data.
- Where the top cluster is clearly separated, report it against the second-ranked cluster
  with ± and units ("[score] ± [SD] versus [score] ± [SD] a.u."; Honorato et al. 2024,
  T1). The developers'
  "significantly better" here is a plain comparison of score and SD, never a statistical
  test.
- The score leads selection; any validating information must be independent of the
  restraints that drove the docking (e.g. mutagenesis, residue conservation). The best
  cluster is an ASSUMPTION the user then confirms (HADDOCK team, BioExcel forum, T2).
  Cluster size is not quality (Best Practice Guide, T1).
- Check that the active residues sit at the interface, in ALL top clusters, not only the
  chosen one. Interface residues are expected to differ from the active list: an active
  residue absent from the interface costs score, a passive one does not (HADDOCK 2.2
  tutorial, T1; a 2.2-version source, no 2.4 quote on file). Low overlap is not a defect; verify proximity from
  coordinates.
- A positive score: read its components to find the term responsible; most often high
  restraint energy, i.e. the models do not satisfy the restraints defined (HADDOCK team,
  BioExcel forum, T2).
- A high restraint energy means the models do not satisfy the information given; its weight
  depends on how good that information was. Never remove violated restraints: it biases the
  result toward one answer (HADDOCK team, BioExcel forum, T2).
- A low % of models clustered depends on how much information guided the docking and is not
  by itself a bad result (remedies: check the restraints are satisfied, re-cluster with
  different settings, inspect the models); a single cluster can come from very focused restraints, and
  groups smaller than the minimum cluster size (default four) are not clusters (2.4
  tutorial, T1; HADDOCK team, BioExcel forum, T2).
- A funnel shape is an analysis signal only (D, PLOTS).
- Values come from the run files, never from re-running: scores and clustering differ
  between runs on different hardware (Honorato et al. 2024, T1).

**"No threshold" is not "no reading".** No numeric pass mark exists for any metric (U),
but every energy term, the Z-score and each RMSD column is still READ per run: its value,
its direction, its spread, and what it means for this run.

**House process [EXT-process]. Each pass is shown as output.**
1. ASSEMBLE THE COMPLETE OUTPUT SET first: run statistics (structures, clusters, %
   clustered, per-cluster score ± SD, size, Z-score, both RMSDs under their own names (D4),
   BSA, all energy terms, Eair); interface analysis (each interaction type's count WITH its
   percentage, total interface residues split per protein, the residue-pair list); donor
   and acceptor ATOM NAMES and distances from the coordinate file for every bond to be
   described; the full validation distribution; the active-residue list and probe radius.
   Re-derive every value; never carry one from an earlier draft or session.
2. AUTHORITY ORDER: raw coordinate file > interface-analysis output > diagram images >
   prose. A bond is describable only if its atom-level identity and distance came from
   coordinates. Never derive a bond assignment from an interaction diagram: a diagram shows
   which residues touch, not which bond type. If a claimed
   count does not reconcile with the tool's own total, the list is being read off the wrong
   artefact. If a count or partner cannot be verified: a supplementary interaction table,
   or residue-level language; never the unverified assertion. A coordinate re-derivation
   can fall SHORT of the tool's total because the tool re-places hydrogens (PDBsum computes
   with HBPLUS): report the tool's total, describe only the re-derived bonds, and list the
   rest as "not identifiable from the coordinates" [EXT-process]. Every distance names its
   atom set (heavy-atom or all-atom; D–A or H–A): the two can differ by more than 0.5 Å for
   the same pair [EXT-process].
3. CLAIM-BY-CLAIM TABLE: text claim → source record → match (residue, partner, type,
   donor/acceptor role, distance). Totals: nothing missing, nothing fabricated. Flag
   borderline records for the author. Per-protein residue counts sum to the total;
   validation categories sum to ~100%; each distance lies within its bond type's criterion.
   Sign check per energy term: "favourable" only for a negative value. Character-level
   check of every structure identifier against the source file names.
4. CHEMISTRY AUDIT, separate from the coordinate check: `section-docking.md` D7a.
5. ANALYSIS PASSES, run separately and shown: (i) coordinate; (ii) chemistry; (iii) figure
   alignment, against the figure code; (iv) cross-complex, all complexes side by side for
   CONSISTENCY of reporting (never ranking, B6).
The writing steps of this process (pre-draft checklist, deleting unverifiable
interpretation, the placement and register passes) are `section-docking.md` D7b; they run
in the WRITING chat, after this analysis.

**Analysis rules (corrected practice).** A results-table row is not necessarily the top
cluster (C). Never prefer a lower-ranked cluster for its lower Eair. Never explain a rank by
one energy term or rank the terms: the score is the weighted sum. Never report a value read
by eye from a PNG. Never interpret undefined plot markers. Neither RMSD (D4) is a reason to
drop a run.

---

## D3. INPUT STRUCTURES

Check each input before docking and before describing it. Record every choice as a fact
for content-methods-docking.md PART 1; where the occurrence is unconfirmed, it is a
question, never a sentence.
- **The PDB code, not the paper, identifies what was docked.** One structure paper can
  deposit several entries in different states (Xia & Springer 2014). Read the entry's own
  chain and ligand list before naming its state.
- **The docked model, not the input record, shows what was docked.** Read chains, residue
  ranges and HETATM records from the model PDB; describe the receptor and ligand AS DOCKED.
  A limitation that concerns a part not docked (e.g. a conformational change of a subunit
  that is absent from the model) does not apply; the absence itself is the limitation.
- **OBSERVED-RANGE CHECK — for every docked chain.** Compare the chain's residue range with
  the deposition's EXPERIMENTALLY OBSERVED range: PDBe polymer_coverage ("Returns the
  experimentally observed residue ranges … including only structurally modeled residues")
  or PDB REMARK 465 (residues "present in the SEQRES records but … completely absent from
  the coordinates section"). A sequence match proves IDENTITY, not observation. Every docked
  residue outside the observed range has no experimental coordinates and was BUILT: list
  it as built, measure its distance to the partner before the interface is reported, and
  disclose a built residue at the interface as a limitation. NUMBERING: polymer_coverage
  gives both author numbering and PDBe internal numbering; compare in the SAME scheme the
  model uses, check which scheme the model file carries, and state the scheme of every
  range reported. REMARK 465 lists only residues "completely absent" from the coordinates;
  a residue present with some atoms missing is therefore not listed there (a reading of
  that wording, not a statement of the page). Either route is acceptable: where the PDBe API
  is unavailable or rate-limited, read REMARK 465 from the RCSB header file, and read REMARK
  470 (residues with missing atoms) in the same file [EXT-process; the REMARK 470 wording is
  not quoted on file].
- **Name the level a conformational label refers to.** A structure can be closed at the
  headpiece and intermediate at the binding site (Xia & Springer 2014).
- **A ligand-bound entry docked after ligand removal has an EMPTIED site, not an apo
  site.** Say the ligand was removed and expect the pocket finder to report the vacated
  site; check whether the docked pocket is that site. Take the site's residues from those the
  structure paper names in its TEXT; figure labels are leads [EXT-process].
- **Unliganded receptor against a ligand that binds another conformation = an encounter
  model.** Where a receptor's ligand-bound state differs (e.g. a large domain swing,
  Takagi et al. 2003), say so in Methods and the limitations and describe the prediction as
  an initial-contact model. Semi-flexible refinement does not reproduce a domain swing of
  that size.
- **A crystal state held by an additive is partly artificial** (Fab, bound peptide, lattice
  contact; Nagae et al. 2012). Name what held it and remove the additive's chains or say
  they were kept.
- **A loop held by a lattice contact is one conformer** (Leahy et al. 1996). When a key
  motif is a flexible loop, say so in the limitations; never call the docked loop geometry
  the native binding conformation.
- **Read the input's own quality notes** (weak density, uncertain loops; Leahy et al.
  1996). Flag a predicted interface built on residues the structure paper calls uncertain.
  Where the paper gives no residue-level density statement for the interface region, record
  the check as "not possible", never as passed [EXT-process].
- **Check the docked construct contains the whole binding site;** a site can span two
  domains (Leahy et al. 1996). State which domains of each partner were docked.
- **Oligomeric state.** A deposited oligomer may not be the binding-competent form
  (Gubbiotti et al. 2016). Record whether one chain or the oligomer was submitted and
  justify it. The coordinate file (asymmetric unit) and the biological assembly can differ
  (Scott et al. 2004); CASTp 3.0 pre-computes biological assemblies (Tian et al. 2018), so a
  pre-computed pocket can come from a different assembly than the docked chain. State which
  was submitted to each tool.
- **A pocket can span chains.** CASTp can report one pocket built from atoms of two chains
  (observed on a CASTp result page). A pocket at a chain–chain contact in the deposited
  unit may not exist in the single chain docked; check the pocket's chain list before using
  it as restraints.
- **An asymmetric unit can hold more than one copy** (Nagae et al. 2012). Dock one copy and
  record which chains.
- **An entry named for one chain may hold a hetero-oligomer** (Than et al. 2002). The
  protein named in Methods and the structures table must match the chains submitted.
- **Server input limits.** The server needs 3D structures of every component (no
  sequences); at most 20 molecules and 9,999 residues per molecule; it is not built for
  high-throughput screening (Honorato et al. 2024).
- **Single chain, unique numbering.** Each HADDOCK molecule must be a single chain with
  non-overlapping residue numbers; a multi-chain partner is merged and renumbered
  (Honorato et al. 2024; de Vries et al. 2010). Output residue numbers then follow the
  renumbered file; covalent inter-chain links are not carried. Consistent numbering also
  matters for FCC clustering (Rodrigues et al. 2012).
- **Metal ions** can be kept but must be named with their charge state (Honorato et al.
  2024). Retain functionally critical ions where a metal-dependent receptor is docked. Where
  ions were removed, measure each reported interface's closest approach to every removed
  site (from the site's coordinating residues, since the ions are not in the model) and state
  the distances; an interface on an emptied ion site is a limitation [EXT-process].
- **Glycans.** A de-glycosylated input exposes surface the native protein shields (Nagae et
  al. 2012). Record glycan removal; flag a predicted interface on or beside a glycosylated
  Asn as possibly inaccessible in vivo. Take the glycosylation sites from the input entry's
  LINK records, and check BOTH partners [EXT-process].
- **GAG-mediated interactions cannot be modelled by docking a protein core** (Gubbiotti et
  al. 2016). Never use a GAG-mediated interaction as the rationale for docking the core.
- **Remove irrelevant waters and small molecules; keep relevant cofactors** (Honorato et
  al. 2024). The model shows only what is ABSENT, not who removed it: a removal step is
  written as performed only when the author's protocol record states it; the model
  corroborates it [EXT-process]. Every atom left in the file takes part in interface analysis (McDonald &
  Thornton 1994).
- **Restraint information on both partners reduces ambiguity** (Dominguez et al. 2003).
  Restraints defined on one partner only are a stated limitation.
- **Never designate all residues of a protein as active;** limit active residues to those
  that can physically make contact (de Vries et al. 2010).
- **Check each input for missing residues and for large backbone movement between the
  unbound and bound forms;** both push rigid-body docking to its limit (Fernández-Recio et
  al. 2004) and are stated limitations.
- **Modelled inputs limit every downstream claim** (Vangone et al. 2017); with predictions,
  "very good starting structures" are needed (de Vries et al. 2010).

---

## D3b. INTERFACE-ANALYSIS CRITERIA

- **PDBsum states its OWN criteria; it does not use the HBPLUS program defaults** (PDBsum1
  documentation, T1). Hydrogen bonds: H–A < 2.7 Å, D–A < 3.3 Å, D–H–A > 90°, H–A–AA > 90°;
  non-bonded contacts: any contact involving a carbon or sulphur atom at ≤ 3.9 Å; both
  computed by HBPLUS. SCOPE: these numbers are stated in the LIGAND-page (LIGPLOT) section;
  the protein–protein interface section names the interaction types (hydrogen bonds,
  non-bonded contacts, salt bridges, disulphide bonds) and says only that HBPLUS computes
  them, without restating numbers. Never transfer the ligand-page numbers to a
  protein–protein interface table without confirming them from the run output. They may be
  used as an ANALYSIS device to reconcile a re-derived count with PDBsum's total, never
  written in Methods as our criteria [EXT-process].
- **PDBsum salt bridges follow Kumar & Nussinov 1999** (T1 by adoption): a pair of
  oppositely charged residues (Asp or Glu with Arg, Lys or His) whose side-chain
  charged-group centroids lie within 4.0 Å AND with at least one carboxyl oxygen–nitrogen
  pair within 4.0 Å; centroids from heavy atoms only. SCOPE: built for intramolecular salt
  bridges in monomeric crystal structures; strict by design (another dataset's centroid
  distances ran 3.1–5.8 Å); write it as "the definition PDBsum uses", never as a cut-off
  the run set. Histidine is an admitted partner; the criteria are geometric only and state
  no protonation condition. CHECK the histidine's protonation in the model: a neutral His
  (one ring hydrogen) makes the salt bridge geometric only, written "as defined by PDBsum's
  criteria", never ionic or charged [EXT-process]. Which atoms form each charged-group
  centroid is not stated in the quotes on file (U). The paper's "hydrogen-bonded salt bridge" (an atom pair within
  3.5 Å) is its own sub-class, not an H-bond criterion.
- **A geometric salt bridge is not thereby stabilizing:** salt bridges "can be stabilizing
  or destabilizing" (Kumar & Nussinov 1999); never call a reported salt bridge
  "stabilizing" or give it energetic weight on geometry alone.
- **The PDBsum web server is retired** (EBI notice, T1); results cannot be regenerated
  there, and the documentation available is the standalone PDBsum1's. State criteria as
  "PDBsum's documented criteria", never as "the settings our run used", unless the saved
  output shows them. Interface areas in PDBsum come from NACCESS, not HBPLUS.
- **HBPLUS program defaults are not PDBsum's:** maximum D–A 3.9 Å, H–A 2.5 Å, minimum angles
  90° (HBPLUS manual); the 1994 paper states H–A 2.5 Å and the angles (McDonald & Thornton
  1994). Neither 3.5 Å nor 3.01 Å is an HBPLUS default. Criteria are meant to be set per
  study (HBPLUS manual).
- **A reported H-bond distance says which it is,** D–A or H–A; the output lists both
  (HBPLUS manual).
- **HADDOCK, PDBsum and a figure display filter each carry a different distance
  criterion.** HADDOCK's own intermolecular H-bond list is a crude proton–acceptor test
  (default 2.5 Å, no angle; HADDOCK 2.4 analysis manual): never report it as bonds. A
  cut-off in Methods names whose it is.
- **HADDOCK models carry hydrogens; crystal inputs do not.** H-bonds in a model use its own
  hydrogens; in a crystal structure they rest on inferred positions (McDonald & Thornton
  1994).
- **Counts depend on criteria.** There is no sharp line between bonding and not bonding,
  and relaxed criteria change counts substantially (McDonald & Thornton 1994). Report each count as identified by the named tool; never compare counts
  across tools or criteria.
- **Tool-identified bonds are potential bonds** (HBPLUS manual): write them as predicted
  contacts.
- **Side-chain donor and acceptor lists** live in `section-docking.md` D7a (the writing
  check that uses them).
- **Weak or uncertain cases:** sulphur forms only weak H-bonds at best; Asn, Gln and His
  side-chain atoms are indistinguishable in X-ray density, so avoid atom-level claims for
  them unless the structure resolves them; a bifurcated pair is weaker than two single
  bonds (McDonald & Thornton 1994). Donor–acceptor pairs one or two covalent bonds apart are
  not counted; amino-aromatic H-bonds are off by default (HBPLUS manual). The share of buried
  unsatisfied donors and acceptors is one measure of structure quality (McDonald & Thornton
  1994); PROCHECK remains the validation tool. Check and correct each PDB file before
  interface analysis: the program is sensitive to trivial file errors (HBPLUS manual).

---

## D4. METRIC KNOWLEDGE BASE  (verified rows only, each with source and tier; unverified knowledge is in block U)

| Metric | What it is | What it does NOT mean | Basis (tier) |
|---|---|---|---|
| HADDOCK score | Weighted sum ranking models within one run; 2.4 water stage 1.0 Evdw + 0.2 Eelec + 1.0 Edesol + 0.1 Eair (BSA absent at this stage); smallest ranks first | Not affinity, not a free energy of binding; not comparable across systems; no ideal range and no threshold | 2.4 scoring page; 2.4 tutorial (T1); Best Practice Guide (T1); forum 1388 amjjbonvin, 4294 amjjbonvin, 6042 VGPReys, 5027 amjjbonvin (T2) |
| Score weights by version | Other versions printed different stage weights (e.g. 2.2-era CAPRI scoring) | Never apply another version's weights to a 2.4 run | Honorato 2024; Vangone 2017 (T1) — register I.3 |
| Restraint-free score | Remove the restraint term: score minus 10% of Eair, or run the model through the refinement interface | An analysis device for same-pair runs only (B5); never reported as a comparison | forum 148 amjjbonvin, 1820 amjjbonvin, 3185 amjjbonvin, 5279 amjjbonvin, 5027 amjjbonvin (T2) |
| Score units | Arbitrary units (a.u.) | Not kcal/mol | de Vries 2010; Honorato 2024 (T1) |
| Positive score | Usually high restraint energy (restraints not satisfied); BAD | Not "no interaction" | forum 1388 amjjbonvin (T2) |
| Z-score | SDs a cluster's average score lies from the mean of all clusters; computed from cluster AVERAGES; top-ranked cluster most negative BY DEFINITION | Not quality, accuracy or statistical significance; not a criterion independent of the score; run-specific | van Zundert 2016 (T1); forum 983 amjjbonvin, 3185 amjjbonvin (T2) |
| Cluster number vs rank | Number = population (cluster 1 largest); rank = average score of the top four members, which makes ranking independent of cluster size | "Cluster 1" is not automatically top-ranked; name both | Honorato 2024; 2.4 tutorial; Vangone 2017 (T1) |
| Reported cluster statistics | Averages and SDs over the four best-scoring models of each cluster; the server's ± reproduces as the POPULATION SD of those four (checked on eight runs) [EXT-process] | Not the whole cluster | 2.4 tutorial; 2.4 settings page (T1) |
| Cluster size | Models in the cluster; default minimum four | Not quality | Best Practice Guide; Vangone 2017 (T1); forum 5976 VGPReys (T2) |
| % clustered | Share of final models in clusters; high = convergence | A low share is not by itself a bad result (insufficient sampling or diverse restraints can cause it) | 2.4 tutorial (T1); forum 2779 amjjbonvin (T2) |
| FCC | Fraction of common contacts (5 Å, asymmetric); default clustering method; the results-page FCC is per model against the best-scoring model; gives smaller, more compact clusters than RMSD clustering | Consistency with the top model, not correctness. A low % of models clustered partly reflects the method and cut-off, so it is not by itself poor convergence | Rodrigues 2012; Honorato 2024 (T1) |
| UNITS of the reported rows | HADDOCK score: arbitrary units. Evdw, Eelec, Edesol, Eair: kcal/mol. BSA: Å². RMSD rows: Å. Z-score: unitless | A score is never reported in kcal/mol and an energy term is never reported as unitless; writing side states them in `section-docking.md` D6 | forum 6105 amjjbonvin (T2, developer), 215 Adrimel + amjjbonvin (T2) |
| RMSD from the overall lowest-energy structure | RESULTS-PAGE / WORKBOOK column, per cluster: global Cα RMSD on all residues against the lowest-energy model (= rmsd_all) | NOT i-RMSD, l-RMSD or interface RMSD; not the clustering RMSD; no predictive value; never a reason to drop a run; the cluster value is copied from the results page, not re-derived from the per-model plot export [EXT-process] | Honorato 2024 Fig. 3a (T1, label); forum 4917 VGPReys, 3185 amjjbonvin, 5912 amjjbonvin (T2) |
| i-RMSD | PLOT axis, per model: interface RMSD from the best generated (best-scoring) model | Convergence to the run's own best model, not accuracy; a per-cluster i-RMSD exists only if computed (e.g. top-four mean from the HTML) and disclosed as derived, naming its reference model and the cluster that model lies in (it can lie in another cluster) [EXT-process] | Honorato 2024 p.3230 and Fig. 3c (T1); forum 4294 amjjbonvin (T2) |
| Clustering RMSD (2.4, local) | Ligand interface RMSD on flexible-interface backbone atoms after superposition on molecule A | Not the reported results-page RMSD | 2.4 manual, Analysis (T1) |
| Fnat, i-RMSD to a reference, DockQ, CAPRI class | Accuracy against a KNOWN experimental complex | Cannot be computed or claimed without a reference structure | Best Practice Guide; Honorato 2024 (T1); forum 4294 amjjbonvin (T2) |
| Energy terms | Evdw and Eelec intermolecular (OPLS, 8.5 Å cut-off); Edesol empirical desolvation (Fernández-Recio 2004) estimating "the energetic gain or penalty"; Eair restraint violation energy; each a sum over intermolecular interactions | Negative favourable, positive unfavourable (sign convention); Edesol can legitimately be either sign (penalty for burying polar groups, gain for hydrophobic); "favourable" describes model energy terms, never affinity | Honorato 2024; Vangone 2017; Fernández-Recio 2004 (T1); forum 5245 VGPReys, 4830 amjjbonvin (T2) |
| Energy-term units | — | kcal/mol unverified for the terms (U) | — |
| BSA | Difference between the summed SASA of the partners and that of the complex (1.4 Å probe) | Not proof of interaction | 2.4 manual, Analysis (T1) |
| Violation listings | Distance violations reported above file-specific thresholds (e.g. > 0.3 Å; one file reports 0.5, 0.3 and 0.1 Å) | Reporting thresholds, not quality cut-offs; name the file | 2.4 manual, Analysis (T1) |
| CASTp pocket | Geometric concavity by the alpha-shape method; default probe 1.4 Å; area and volume on the solvent-accessible (Richards) model | Not a predicted protein–protein interface | Tian 2018; Dundas 2006 (T1) |
| PROCHECK | Stereochemical quality; a good model has >90% of residues in the most favoured regions | — | Laskowski 1993 (T1) |
| PRODIGY | Affinity predicted from interface contacts; RMSE about 1.9 kcal/mol on its benchmark | Not trained to tell a true interface from a wrong one, so it cannot validate a docked pose; not tested on docking models; a ΔG from a docked model is a prediction on a prediction, and small differences lie within its error | Xue 2016 (T1); forum 5853 VGPReys (T2) |
| MD follow-up | Stability judged at interface level relative to the starting model (i-RMSD, BSA, Fnat change); even crystal structures lose contacts | Stability is not proof of a native model; a check, not a definitive test | Jandova 2021 (T1) |

Directionality: a more negative score and Z-score is more favourable.

## D. READING THE NUMBERS AND PLOTS  (how to apply D4)

- Score leads selection. The Z-score repeats the rank; never "statistically significant".
  Cluster size is not quality.
- NO numeric pass mark (U); within-cluster SD is described as spread, never judged by
  cut-off. Every column is still read per run (D2, "No threshold" is not "no reading").
- High Eair = the models do not satisfy the given (predicted) restraints; its weight depends
  on how good the restraints were. It never on its own promotes a lower-ranked cluster.
- Energy terms: report each sign as it is; a positive Edesol is reported as is. Score in
  a.u.; never kcal/mol.
- Never explain a cluster's rank by one energy term or rank the terms.
- PLOTS are analysis signals only, never prose and never quality claims: funnel shape,
  bottom-left regions, score–FCC trends, box-plot medians. A funnel is seen only for
  successfully scored targets, but its absence is not failure (Vangone 2017, T1); that
  finding was read on HADDOCK score versus global Cα RMSD from the top-ranked model, with
  success judged against a known complex — without a reference a funnel is never evidence
  of correctness, and a funnel read on an i-RMSD axis is not the plot the finding is about.
- PROCHECK: full distribution; below >90% most favoured → qualifier, never "fails".

## E. INTERFACE AND FIGURE INPUTS  (stage C3–C5)

- Bond identity and distance from the model PDB; counts from the interface-analysis text
  (D2 authority order); never a bond type from the diagram. Every count reconciles with the
  tool's own totals.
- Text and figure describe the SAME depicted interactions; counts report the full analysis
  (`section-docking.md` D7).
- DISPLAY RULE [AUTH]: a bond or residue that is unconfirmed, borderline (at a criterion
  limit), disputed (the tool and the coordinates disagree), built (not experimentally
  observed) or in a region the structure paper calls weak or uncertain is NEVER described in
  the text and NEVER drawn, labelled or highlighted in a figure; counts still report the
  tool's own totals. Record the excluded list in the Q1 file before any figure script is
  built; the figure draws only the confirmed list and applies no cut-off of its own.
- Distance limits from earlier chats (e.g. 3.01 Å, 4.0 Å) are not HADDOCK or PDBsum
  criteria: use the tool's own output (D3b).
- Figure assembly stays here and in the project's figure-craft staging until the figures
  stage decides on a standalone figure skill.
- FCC stays a figure panel, not a reported metric (`section-docking.md` D6) [EXT]: FCC
  appeared in 0 of 8 papers in the author's reporting-practice analysis.

## F. OUTPUT AND DELIVERY

- Per run, EVERY run: one block = a table of the values read + one verdict line; then an
  optional one-line summary across runs (never a ranking, B6). Job labels in every response.
- Tables only: inventory; eligibility + framing; rank evidence; within-run values quoted from
  files; open questions.
- Settled run facts → the Q1 content files, delivered by the end of the session as a complete
  replacement file with a line-conservation check; if a file cannot be rebuilt safely, a
  plan paste block names the file, the line, the evidence and the chat that delivers it. A
  ledger or log alone is not delivery.
- Rule gaps → receipt for the next build. Literature → SWEEP hand-off (citation | DOI | fact
  | pair | access).
- Facts about a PDB ENTRY (header records, HET, LINK, REMARK 350/465/470, FORMUL) are
  literature facts: they go to the SWEEP hand-off for the input-structures content-lit file;
  the Q1 files keep only what was docked, what was measured on the models, and decisions
  [EXT-process].

---

## U. UNVERIFIED KNOWLEDGE — never a criterion, never in prose until sourced

UNITS LEFT THIS BLOCK AT v1.3: every reported row's unit is sourced to the HADDOCK team
(forum 6105, amjjbonvin; `references/analysis-sources.md`) and stated in D4.

Moved from `section-docking.md` D13 at v1. Everything here may guide analysis; none of it is
a pass mark, and none enters a paper, a Methods value or a reviewer comment until a sweep
opens and quotes a source for it (`section-docking.md` D13 keeps the writing-side rule).
- THRESHOLD BANDS on file for score, Z-score, cluster size, i-RMSD, FCC, Evdw, Eelec, Eair,
  BSA and clustering percentage: none has official standing ("There no real saying in what
  is a good of bad score", forum 1388 amjjbonvin, T2).
- Further metrics: l-RMSD, ilrmsd, fnat (meaningless without a reference); PISA ΔiG and
  interface area (not interchangeable with BSA); KFC hot spots; homology-model scores
  (GMQE, QMEAN, ERRAT, ProSA, DOPE, C-score); SPPIDER solvent-accessibility cut-offs;
  pre-docking minimisation force fields.
- Analysis readings: score vs i-RMSD, Evdw vs i-RMSD and score vs FCC scatter readings;
  per-cluster box plots; small-cluster and electrostatics-dominance red flags.
- Whether the server's Z-score is computed over the top 10 reported clusters only.
- Further readings: a very large "top" pocket may be a channel, pore or assembly artefact;
  a top cluster far from the lowest-energy structure signals several distinct solutions; a
  satisfied restraint is not evidence of a specific residue–residue contact; HADDOCK3
  caprieval warnings mean the reference-based metrics were not computed.

---

## H. CORRECTED PRACTICES — never repeat

| Earlier practice | Corrected to |
|---|---|
| Numeric cut-offs for score, Z-score, i-RMSD, cluster size, BSA, Eair, FCC, % allowed | No numeric pass marks (U; forum 1388 amjjbonvin, 6042 VGPReys) |
| CAPRI quality / "native-like" from a low i-RMSD | Needs a reference structure (D4) |
| kcal/mol; "binding affinity"; "statistically significant"; "high-affinity" | a.u.; no affinity; Z-score is not significance (D4; `section-docking.md` D8) |
| Ranking pairs ("highest quality of the three"; rank tables across pairs) | Never compare different pairs (B6) |
| "Funnel = successful docking" | Analysis signal only; absence not failure (D) |
| Lower-ranked cluster preferred for lower Eair | Score leads; Eair read within the run (D2) |
| "Electrostatics explains why cluster N is top-ranked" | No single-term explanation (D2) |
| Box-plot medians read off PNGs and reported | Decode HTML; eye-reads never reported (N4) |
| Plot markers explained without a source | Not interpreted (A1) |
| "RMSD 22 Å — disqualified" | Position relative to the best model; signal only (D4) |
| Workbook cluster treated as the top cluster | Confirm rank (C) |
| "Interface RMSD" / "i-RMSD" as the label of the results-page RMSD column | Its own name: "RMSD from the overall lowest-energy structure" (D4) |
| "The top cluster has the lowest i-RMSD from the best model by construction" | Removed: no source, and contradicted by run data |
| An intracellular receptor domain docked against an extracellular ligand | Fails eligibility (B2 c) |
