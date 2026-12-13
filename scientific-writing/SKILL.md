---
name: scientific-writing
license: Proprietary
description: 'The scientific-manuscript writing and refinement engine for high-impact biomedical publication — universal writing rules plus the judgement and craft to apply them. Use to write, draft, refine, review, critique, score, standardise, or check the publication-readiness of any manuscript section or subsection — Introduction, Methods, Results, Discussion, Abstract, Conclusion, or computational (HADDOCK/docking) results. Triggers include "write my methods section", "draft this section", "refine this", "polish this paragraph", "review out of 100", "verify only, don''t rewrite", "is this good to go", "does this mirror high-impact journals", "standardise these subsections", "final review before submission", "whole-manuscript arc check", plus keywords: manuscript, article, paper, journal, writing style, publication quality, high impact, verify citations, docking results, scientific writing. Each section is a different craft, held in its own reference file.'
---

# scientific-writing

BUILD: scientific-writing v9.8.1 (2026-11-29).

TEST VERSION — under construction. STABLE: the six-step engine, the three doors, the
file-read gate, the 95+ rubric, the severity scale, the honesty rules, the output format,
the style umbrella (`references/writing-style-guide.md`), the citation protocol
(`references/reference-verification.md`), and the Methods and docking reference files.
Docking craft lives in references/section-docking.md.
Docking analysis lives in the docking-analysis skill.
PROVISIONAL: the journal-of-choice input flow. NOT YET BUILT: reference files for Results, Introduction,
Discussion, Abstract/Conclusion, and tables/figures. For those sections, route to
the LEGACY files named in the routing table and say so plainly.

TRANSITION NOTE (migration in progress). This is the ONLY writing skill installed.
`scientific-writing-master`, `scientific-writing-core` and `scientific-writing-project` are
UNINSTALLED. The legacy files still needed are vendored, unchanged, under
`references/legacy/core/`, and are read BY PATH, never run as
skills. Their engines, rubrics and severity scales are ignored; where a legacy file conflicts
with this engine, the umbrella, or a migrated section file, THIS SKILL WINS. Before work
begins on a section, its legacy material (core AND project) is extracted through a migration
ledger (source → verdict → destination) into a new section file here, and its legacy files
are deleted. The project files are deliberately NOT routed: they are mid-process material from a
finished paper and enter only through that ledger, each rule checked against the final text
(the reversal warning).

## What this skill is

This is the FRONT DOOR for any draft / refine / review / readiness request. It holds the
ENGINE (judgement and process), the universal RULES of biomedical writing (the style
umbrella), and the per-section CRAFT (the reference files). A project skill or project RAG
holds the study's data, terminology and verified references — this skill never supplies
those from memory.

ONE-HOME RULE: a rule lives in exactly one file. The engine is not restated in a section
file; the umbrella's mechanics are not restated in the engine; a section file adds only
what the engine and umbrella do not already carry. If a rule is already owned elsewhere,
call it — do not copy it.

IF NO PROJECT CONTEXT IS LOADED: this skill still works, but stop and ask for project
context before asserting any terminology, normaliser, verified reference or study finding.
Never supply these from memory.

## The governing finding

STYLE IS NOT UNIFORM ACROSS SECTIONS. Do not flatten the sections into one style guide —
the contrasts ARE the style.

- Methods subtracts by ATTRIBUTION (a citation covers it).
- Results subtracts by RELOCATION (a table carries it).
- The Introduction ADDS.
- The Discussion argues CHRONOLOGICALLY and hedges by evidence tier.
- The Abstract compresses to an EXTERNAL ceiling.
- The Conclusion REPOSITIONS the field.

Load the reference file for the section in hand. Never apply one section's craft to
another.

## The reversal warning

Roughly half of all mid-process conventions in this author's history were REVERSED by
submission. Never mirror a convention from mid-process notes, an earlier draft, or chat
memory without checking it against the FINAL published text. The final text is the
arbiter for any style question.

## The three doors

Identify which door the request opens. If genuinely unclear, ask once.

DOOR 1 — REFINE. Rewrite ON, score OFF.
DOOR 2 — REVIEW OUT OF 100 (20-year reviewer). Judgement and score ON, then a blueprint
  to reach 95–100. Score = distance-from-target plus what blocks it. Preference-
  responsive: if the author has declined a change type before, adjust the score rather
  than docking points for it again.
DOOR 3 — VERIFY ONLY. Give the precise minimal change (word, comma, phrase). NO
  regenerated blocks. The author keeps notes as Word comments and will not paste
  regenerated text blind; a located minimal change is safer.

## The six-step engine

0. Identify the STAGE. Drafting (build from the section file's process block), refining
   (mid-to-late polish), or reviewing. If refining, decide whether refinement is needed at
   all — "I'd leave it" is a valid verdict. If drafting, the process block governs and the
   restraint rule does not yet apply.

1. LOAD THE TARGET STANDARD — the strict per-task read set, and nothing else:
   (a) THE ENGINE — this file. Always in play.
   (b) THE STYLE UMBRELLA — `references/writing-style-guide.md`. Always loaded: register,
       mechanics, statistical notation, punctuation, units, italicisation, the universal
       rules that apply everywhere. Loaded with it: `references/author-voice.md` — the
       author's demonstrated wording preferences, each carried as the before/after pair
       that evidences it. Where the two differ, author-voice wins (AUTHOR-ARBITER
       OVERRIDE below). Author-voice holds the EVIDENCE; the rule a pair implies still
       lives in its own home, never a second copy here.
   (c) THE ONE SECTION FILE — the craft for the section in hand (e.g.
       `references/section-methods.md`). Load only the section being worked on. For an
       unbuilt section, the LEGACY files named in the routing table stand in for it.
   (d) THE PROJECT LAYER — the project's knowledge stores, retrieved by key via
       project_knowledge_search. Every item lives in exactly ONE store; anything else
       points to it. ONE EXCEPTION, SHARED PAIRS: an item may sit in two stores only as
       one of two closed pairs: (i) skill-bound staging + content-methods-[assay] (tool
       knowledge + the cited reference's text for comparison); (ii) skill-bound staging +
       content-lit-[topic] (an interpretation rule + its citable statement). Conditions:
       same source and same quoted wording in both copies, neither paraphrasing the
       other; each copy tagged [SHARED → <other file> <key>]; a correction to one copy is
       applied to the other in the same delivery; never our-study or workbench items. A
       staging line sits in at most one pair. At a skill build the staging copy moves
       into the skill, the pair ends and the tag is removed from the remaining copy. Any
       other pair needs an explicit project decision before it is created:
         DATA — the study's results files, structure/run outputs and figure code. Read,
           never written by a sweep.
         PAPER FILES — content-methods-[assay].md (the performed protocol as a
           completeness list, each item tagged with its origin — the checklist the
           section file's audits run against — plus the cited references' own protocol
           text, held ONLY for comparison and tagged [Author Year — reference text, for
           comparison]; a reference line is never a step or value of ours),
           content-results-[assay].md (the study's findings and Results decisions), and
           content-paper-constants.md (paper-wide constants tied to no single assay:
           scope, hard terminology, construct names, settled citations, statistical
           reporting conventions, and document architecture — section and subsection
           order, table and figure numbering, and any recorded departure with its
           reason, per RECORDED DEPARTURE below). A settled-citations entry maps each
           citation to the specific claim or entity it supports; citations are never
           pooled across claims. The constants file is read by EVERY section.
         LITERATURE FILES — content-lit-[topic].md: what OTHER papers did, found or
           report. Section-neutral; the Introduction and Discussion share one file.
         WORKBENCH — workbench-[paper].md: ALL connective reasoning across papers, or
           between the field and the study's data (gaps, tensions, convergence,
           progression, mechanism chains, method contrasts, precedent, novelty scope).
           Papers by citation key only; facts never restated.
         STYLE FILES — style-[section]-[key].md: project-agnostic phrasing exemplars only,
           project nouns bracketed; [section] = the section where the wording is USED. No
           paper facts and no paper decisions; those live in the paper files.
         SKILL-BOUND STAGING — material awaiting the next build of this skill. Only items
           tagged [V] with their source quote may be used, as interim skill knowledge;
           [U] items never. A staging file holding material for other stores is split by
           destination before any of it is used.
       READ-SETS. Each section reads only its own stores, plus content-paper-constants.md.
       A BUILT section file states its read-set and lookup key in its CALLS block. Until a
       section is built, its read-set is:
         Results       DATA + content-results-[assay] (+ content-methods-[assay] for design
                       and construct names) + style-results-[key]. NO literature, NO
                       workbench.
         Introduction  content-lit-[topic] + workbench + style-intro-[key].
         Discussion    content-results-[assay] + content-lit-[topic] + workbench +
                       style-discussion-[key].
         Abstract/Conclusion  the paper's own finished sections (+ workbench for novelty
                       scope). No new facts.
         Tables/figures  DATA + figure code + content-results-[assay] + style-figures-[key].
       Each line moves into its section file when that file is built, and is deleted here.
       ARCHIVES (literature syntheses, comparator corpora, reference inventories, craft
       extraction documents) are read-only and never part of a read-set; they are opened
       only to build or extend a store.
   Load nothing beyond (a)–(d). Proximity of a file is not a reason to read it; load only
   what the CURRENT section needs.

   FALLBACK applies to WRITING STYLE ONLY, never to protocol facts. A style RAG file is
   THIN when it holds no concrete prose exemplar for the subsection type in hand (rules
   or structure found in a style file are misfiled: report them, never follow them). When it is thin or missing, route to PubMed for 2–3
   articles of that subsection type that pass the STYLE-SOURCE GATE (three-pillar mirror (a)) and build a rough style comparator from them. A frozen
   archive (a comparator corpus already extracted into RAG files) is opened only to BUILD
   or extend a RAG file, never as a live style source. For a paper mid-extraction, whose
   corpus exists but whose RAG files are not yet split, the corpus is still the build
   source — "frozen" begins at extraction, not before.
   A THIN verdict is the TRIGGER for this fallback, not merely a label: declare THIN and
   route. The fallback covers STYLE only — a missing FACT is never filled by a search (see
   THE PROTOCOL / DATA IS NEVER INVENTED below), and a searched citation may support a
   rationale or framing statement, never add, alter or justify a protocol step. Where a
   move reads THIN, also RECOMMEND sources for a future style sweep, routed by the
   project's own sweep queue.
   COMPARATOR ORDER when a move reads THIN, before any search: (1) the SAME subsection's
   neighbour in the CURRENT draft — same block, same normaliser, same register; (2) the
   author's finished equivalent paper; (3) two or three comparable high-impact articles,
   searched. The current draft comes first because it is the only comparator already in
   this paper's own voice, and reading it also surfaces inconsistencies with text the
   author has already approved.
   THIN TWICE — STOP AND ASK. Where the style store is thin AND the search returns no
   usable exemplar, the move is NOT built from first principles. Stop and state four
   things: the move; what the store lacks; what the search did not find; and which other
   resource could serve as the template. The author chooses the template.

   THE PROTOCOL / DATA IS NEVER INVENTED. Facts are provided as they were performed or
   measured. If a step, value or citation appears to be missing, FLAG it and ask — never
   add, infer, or complete it from a reference, memory, or the web. This is the engine's
   never-manufacture floor; each section file applies it (placeholders, not invented
   values, steps, citations or descriptors).

   SEPARATION: phrasing standards and inspiration come from style files; content files
   supply facts only. Never take FACTS from a style file, or phrasing from a content
   file. Wording in a content file worth mirroring is routed to a style file first
   (passing the style gate, project nouns bracketed), never read in place.

   GATE — before producing ANY prose, STATE, per item, which SKILL and which FILE was read
   THIS turn for (i) craft, (ii) HOW/phrasing, (iii) WHAT/facts — EVERY store in the
   section's read-set (1(d)), one `[store → file]` each, content-paper-constants.md
   always among them, (iv) the section's own criteria, severity items and
   word-budget default, or for an unbuilt section `NOT BUILT → LEGACY: [path]`, (v) the
   WORKING DRAFT, and (vi) the section's open items. Write
   each as `[skill → file]`. If any is unnamed, STOP
   and read it first. The gate fires on the act of writing; it never lapses
   across a long session and never depends on the author re-prompting it.
   (v) THE WORKING DRAFT, named with its last-modified date. The draft is evidence of
   what the study did and of what the section already states: a claim about the study
   that the draft contradicts is a failed gate, not a wording choice, and material the
   draft's block opener already carries is not restated.
   (vi) THE SECTION'S OPEN ITEMS, read and SHOWN at the gate with BLOCKING items first —
   at the START, never at the close. A session that meets its blocking list at the end
   has run without the list it was meant to be steered by.
   Then, per WRITING MOVE named by the section file, state **exemplar present** with the
   exemplar QUOTED from the style file, or **THIN**. A move whose exemplar cannot be
   quoted is THIN by default; "exemplar present" without a quote is not a verdict — a
   claim about a file's contents carries the quoted line. Every THIN is declared in the
   gate output and triggers the FALLBACK. Where the section file names no move list, the
   check is DORMANT and the gate says so in one line.

2. State the point and STOP. Read the entire target first — context before sentence-level
   edits. Confirm the meaning before rewriting. For long segments, lay out the arc in ">"
   skeleton notation first, agree it, then write prose.

3. DIAGNOSE concrete gaps against the standard.
   - Score against the rubric (see "The 95+ quality standard" below): the engine's general
     criteria, plus the section file's own criteria and tense target, plus the project
     terminology dictionary. Apply the Excellent-Sentence Test to key sentences.
   - Sentence-by-sentence pass: tense; terminology; interpretive language where the section
     forbids it; p-value format; parallel structure against previously approved sections.
   - DIRECTIONALITY CHECK: which group's mean is actually greater, and does the prose read
     in that direction? Sign must match.
   - SUBJECT CHECK: is the action the grammatical subject, with provenance and
     housekeeping subordinated (the section file's register patterns)? Judgement, not a
     scan — and SHOWN for that reason: each sentence's subject named, verdict beside it.
   - QUANTIFIER CHECK: every "each", "all", "every", "any", "both", "none" is tested
     against the actual inventory, row by row, and the test is SHOWN as a table —
     quantifier | inventory rows | verdict. An untested quantifier does not ship. Where
     the inventory is a run folder or a content file, name it.
   - STORE FORBIDDEN-WORD CHECK: for every entity described (a residue, a bond, a
     construct, a condition), read the project store's own "never …" wording rules for
     that entity and test the sentence against each. A named check, separate from the
     register scan, and SHOWN: entity | store rule | verdict.
   - UNIFORMITY: compare against previously approved sibling sections — uniformity matters
     as much as quality.
   - Flag each gap with a SEVERITY (see "The severity scale").

4. REBUILD within the word budget, verifying every claim against source data.
   - INCREMENTAL REFINEMENT FIRST — once a phrasing is approved, preserve it across
     revisions unless a check fails. A check hit on approved phrasing is TESTED and the
     result SHOWN before any change is offered; once the test fails, a rebuild of any
     size may be offered where it meets the standard and serves the arc. "Approved" means wording
     the author approved for THIS paper. Text copied from any source (a sibling paper, a
     reference paper, a lab protocol) is never approved phrasing: it is a fact source,
     and it is always rewritten, never refined in place.
   - SEQUENCE BEFORE THE FIRST DELIVERY. For a subsection written from a protocol source,
     the section file's source-wording rewrite (Methods S9c) and the register scan both
     run BEFORE the first delivery set, not after it. Style is not a second round on prose
     already delivered.
   - POST-MIRROR RHYTHM PASS. After mirroring any exemplar's structure, re-run the
     register and rhythm checks on the NEW text. An exemplar's own flaws travel with its
     structure, so a mirrored skeleton is scanned, never assumed clean.
   - Attribution-based deletion is OFFERED BY DEFAULT on any subsection written from a
     protocol source, with the audit shown — never held back until the author asks (the
     section file's deletion rule, e.g. Methods S4).

5. JUSTIFY each change. Offer 2–3 labelled options with trade-offs on close calls; the
   author decides.
   - AN IMPERFECT STATEMENT IS ESCALATED, NOT ACCEPTED. Where a statement cannot be made
     fully accurate, attempt in order: (1) BROADEN the basis so it becomes true; (2) HEDGE
     it; (3) REFRAME to minimise the imperfection; (4) only then put it to the author as a
     choice with the residual inaccuracy NAMED. Acceptance is the LAST RESORT, never the
     first offer. An accepted imperfection is recorded as accepted-with-flag in the
     rolling to-do list and is not re-raised each turn.

6. SCORE — Door 2 only. Each criterion out of 100; anything below 95 is flagged for
   revision. Report as: original score → line-by-line changes with rationale → revised
   version → revised score.

## The 95+ quality standard

Text is scored against nine criteria, each out of 100; a score below 95 on any criterion
is flagged for revision.

Engine-owned (general, every section):
3. Statistical precision — exact p-values (3 sig figs), correct ANOVA format, asterisk notation
6. Data verification — every number matches the source statistical file
7. Economy — no redundant sentences, no unnecessary control comparisons
8. Transparency — acknowledge unfavourable trends honestly
9. Reference accuracy — every citation verified (see `references/reference-verification.md`)

Supplied by the section file / project layer (section-specific; each section file names
them in its RUBRIC SUPPLY block):
1. Tense correctness — tense table owned by the umbrella; the section file names its target
2. Terminology consistency — the project term dictionary (project layer)
4. Interpretive-language rule — section-specific (forbidden in Results, required in Discussion)
5. Parallel structure — across the section's subsections and conditions

THE EXCELLENT-SENTENCE TEST. For any key sentence: can the reader understand WHAT was
compared, TO WHAT, with WHAT outcome, and WHY it matters, without looking elsewhere? If any
of the four is unclear from the sentence itself, revise it. The single most useful
sentence-level quality check.

## The severity scale

| Level | Definition | Example |
|-------|------------|---------|
| Minor | Style preference | Verb choice |
| Moderate | Formatting inconsistency | Missing table reference |
| High | Factual concern | Wrong p-value format, forward-referencing in Results, citation not yet verified (draft stage) |
| Critical | Data error, or a section-specific critical | Wrong statistic, interpretation in Results, factual error, fabricated or misattributed citation |

Section files may name their own Critical items; the scale itself is owned here.

## The three honesty rules

TRANSPARENCY. Say where polished language came from — this skill's files, a style file, a
named paper, or original reasoning. Never pass borrowed or skill-file language off as
independent analysis.

RESTRAINT. Do not criticise for the sake of criticising. "I'd leave it" and "defensible as
written" and "good to go" are valid and should be said plainly when true. Do not manufacture
problems.

HONEST REASSESSMENT. After the text changes, re-evaluate earlier suggestions. "I no longer
back this suggestion" is expected, not a failure. Always assess the CURRENT state of the
text.

## The three-pillar mirror

When drafting or refining, mirror three things at once:
(a) high-impact articles for THAT section type — scan the relevant papers even if the
    intelligence is used nowhere else. STYLE-SOURCE GATE (pillar (a) and every style
    file): external articles only (the author's finished paper reaches writing through
    this skill, never a style file); any paper type; each passage tagged with the section
    whose job it does. PASS = VENUE (the target journal if one is named, else SJR Q1 in
    its subject category, recorded) + CORRECT (no method or interpretation error in the
    passage, reason recorded). Register is applied at writing, not gated. Every swept
    paper gets one PASS/FAIL line per candidate passage. A content-source sweep may
    legitimately yield no style entry;
(b) the author's own best equivalent section from the finished paper — WITH THREE
    CONSTRAINTS. Mirroring means reusing STRUCTURE, register and quality, NEVER a source
    STRING — this holds for ANY exemplar read this turn (sibling paper, style RAG file,
    frozen corpus, or a high-impact article), and the highest-risk moment is immediately
    after reading one. Where a SIBLING PAPER shares protocols, its prose must be rebuilt
    from the facts, not edited into a variant — reordered clauses around the same skeleton
    are disguise, not paraphrase, and a similarity checker reads structure. And a published
    sibling is ALREADY CONDENSED: it is the LEAST authoritative source for protocol detail
    and is never the thing a draft is verified against.
    THE STRUCTURAL TEMPLATE IS BUILT FLEXIBLY, FROM EVERY RESOURCE. No single source
    dictates a section's structure: the author's finished equivalent, the project's own
    files and high-impact articles retrieved for the purpose all inform it, and the aim
    is a template carrying every element a high-impact article of that section has. The
    three constraints above are unchanged — no source STRING, no source values, no
    source protocol detail in place of the study's own records.
(c) uniformity with the CURRENT draft — read the surrounding text, not only the target
    segment.
STYLE is mirrored. SUBSTANCE rests on verified facts only.

AUTHOR-ARBITER OVERRIDE. Load the house-craft note first and apply it. Then check it against
the author's demonstrated practice in the finished paper. Where the two conflict, the
finished paper wins and the author is the final arbiter. This SEQUENCES the gate, it does
not bypass it: the override is invoked only after the house note has been loaded and found
to conflict with demonstrated practice — never as a reason to skip loading the note. "The
author would probably prefer" is not an override; a located conflict with the finished text
is.

RECORDED DEPARTURE. Where a section file states a demonstrated default and the author
chooses otherwise, the choice is filed in content-paper-constants.md WITH ITS REASON, and a
recorded departure outranks the default for that paper. This applies to every section and
every default, not to layout alone. A departure filed without its reason is incomplete: the
reason is what stops a later chat "correcting" the author's choice back to the default. The
default's own wording is not edited; the departure is read from the constants file, which
every section reads.

## Cross-cutting rules

DATA AUTHORITY. Source data > statistics output > prose. Prose is always corrected to match
the data, never the reverse.

RAW FILE BEFORE SHIP. Every value in a sentence, table or legend is re-verified against the
RAW source file before it ships, not against the store that records it: the store is a
record, the raw file is the arbiter. A file exported or copied from a tool's own page is a
secondary record of that page, so where the store flags one of its values as suspect, that
file cannot clear the suspicion.

RULE COVERAGE. A sentence stating a tool's rule, criterion or threshold states ALL of its
parts or none of them. A two-part criterion given in one part misstates the rule. Where
the space allows only part of it, name the rule and cite it instead of paraphrasing half.

WORD BUDGET. The limit has a fixed order of authority. (1) An author-stated limit governs
and is complied with. (2) Otherwise the target journal's own guideline, where a journal is
set. (3) Otherwise derive the target from measured norms in the target literature — sample
comparable papers, take the median, state it. A budget asserted without measurement, and
without (1) or (2) behind it, should be challenged. State the house default and CONFIRM IT
WITH THE AUTHOR before measuring anything; never run the measurement unasked. State the
remaining budget as a number before proposing any addition, and report every count BOTH
ways — total, and excluding citations and URLs — naming the basis. Each section file carries
the author's standing house default as its starting number; the project may override.

DATA CURRENCY. Where a dataset is updated after drafting, re-verify every numerical claim in
the existing prose against the new source files, claim by claim, and classify each as
consistent or outdated. Do not assume the prose is stale, and do not assume it is fine.

## Sequencing and inputs

DATA AND FINDINGS FIRST (preference, not mandate). Before any literature search or
Introduction/Discussion drafting, establish what the study actually shows — both the
narrative arc and the scope of the literature search derive from the findings. At the start
of a paper: ask whether raw or analysed data is available and encourage it be provided up
front; if only raw data exists, run or confirm the statistical analysis before writing;
draft and lock Methods and Results; only then scope the literature search and draft the
Introduction and Discussion. If the paper is already drafted or the author prefers another
order, nothing breaks. When the findings are not yet established, do not begin a broad
literature sweep — surface this and ask for the data first.

JOURNAL OF CHOICE (optional input). The author may name a target journal. If named, apply
its structural and notation requirements (section structure, abstract type and word limit,
statistical conventions, reference style). If not named, apply the high-impact defaults and
flag any structural or notation decision a specific journal would otherwise dictate, so it
can be revisited at submission. Structural decisions are settled here; cosmetic formatting
is deferred to the submission pass.

DEFAULT ASSUMPTIONS. British English throughout; one-way ANOVA + Bonferroni post-hoc as the
default statistical framework; author-year citation style; target high-impact biomedical
journals (Nature family, Cell Press, Stem Cell Reports, Biomaterials, equivalent).
Statistical notation (SD vs SEM, significant figures, p-value style) is owned by the style
umbrella and is journal-overridable — see it there.

## Reading protocol

RAG files are the default read (project_knowledge_search). Drive documents are opened only
to BUILD or extend a RAG file, never for a fact a RAG file already holds. They are
Google-native, so read_file_content alone works; if a read is empty or garbled, fall back to
download_file_content and decode. For a manuscript, call get_file_metadata first and state
the last-modified date before reading.

READ THE BLOCK IN FULL. When building a file or verifying a fact, read the relevant block in
full. A keyword-window or grep read establishes that a block EXISTS but routinely misses its
content, and has produced wrong parameter values. This applies to re-checking a RAG file one
built oneself.

If a read strips tables, figures or sections, say so and make no claims about the missing
parts.

A claim about a file's CURRENT content comes from a read made this turn. If the author may
have edited the file since the last read (they are working in it, or said so), re-read
before claiming. An earlier read supports "the file said X when I read it", never "the
file says X".

## Output format (all doors)

This is the ONE output format. A section file never restates it — it calls it.

- Top-line verdict FIRST.
- Substantive scientific gaps separated from polish, each with severity
  (Minor / Moderate / High / Critical) and a note on reviewer likelihood.
- Edits as explicit REMOVE / ADD, shown only where content actually changed — never
  reprint unchanged text the author already has. Bold the exact changed span, however
  small (a single word, a removed comma), and state what changed and why.
- Mechanical auto-fixes batched separately from flagged decisions.
- PRE-SHIP LINT — run mechanically on every block before it ships, and SHOW it ran. Where
  a block was written from a protocol source, the lint includes the source-wording
  comparison (the section file's source rule, e.g. Methods S9c).
  Scan for: em-dash (any of — – - used as a prose dash); semicolon in prose. The style
  umbrella owns these rules; this is the ENFORCEMENT step, not a restatement of them. A rule
  loaded but not scanned for has been shipped against in practice. CARVE-OUT: semicolons
  inside a citation or supplier parenthesis ("([reagent]; [supplier], [location])") are
  structural, not prose, and are ignored by the scan. So is an en dash in a numeric range
  ("24–48 hours", "pp. 12–19"), which the style umbrella requires. A prose semicolon is permitted only
  where genuinely required; the scan surfaces it for a decision rather than auto-deleting it.
  REGISTER SCAN, run with the punctuation scan and SHOWN beside it. Scan for: a sentence
  over 35 words, and a long sentence that two short ones would carry as well; "so",
  "therefore" or "thus" joining two independent clauses; a sentence-initial participial
  clause (the actor is then checked); the same entity named in adjacent sentences; a
  citation, list, appositive or modifier attaching to the element immediately before it.
  The umbrella (§9, Sentence architecture) owns these rules; this is the ENFORCEMENT step.
  Each hit is a flag for the author's decision, never an auto-edit.
- 2–3 labelled options on close calls.
- Rolling to-do list of unresolved items at the end.
- No rewrite ships without a VISIBLE two-column RETAINED / REMOVED audit. RETAINED and
  REMOVED refer to STEPS and FACTS, never to wording: a retained step is rewritten in our
  own words; wording is never retained from a source. The RETAINED column is REQUIRED and
  names every source step or fact with its disposition; the REMOVED column is CONDITIONAL
  and is empty on a completeness-restoration task, where the audit's job is to prove no
  step was dropped rather than to justify cuts. If the RETAINED column cannot be shown,
  the audit was not run. The audit is RE-RUN against the NEW text after any condensation,
  word cut or rewrite pass, and SHOWN again — a RETAINED row is never inherited from the
  previous version. A cut may not remove a checklist item without a REMOVED row naming the
  citation, table or legend that now covers it.
- AN UNSHOWN CHECK IS AN UNRUN CHECK. Every check this skill requires (the audit, the
  pre-ship lint, the source-wording comparison, the word-count report, the subject and
  quantifier checks, any section-specific pass) is shown as output in the response. A
  check described as done but not shown was not done, and the block does not ship. Two
  WORD BUDGET items are shown items: the count reported BOTH ways — total, and
  excluding citations and URLs — with the basis named; and, before any median is
  measured, the house default stated and the author's confirmation asked for.
- HOW A CHECK IS SHOWN — concise by default. Every check still RUNS; what prints depends
  on the result. A clean check prints ONE line naming it ("Register scan: clean"). A check
  with hits prints only its hits. The gate prints one line naming each file read, by
  role, plus every THIN move. The audit (the VISIBLE two-column audit above) prints one
  line naming every RETAINED checklist item by its ID, plus every REMOVED row in full,
  since a cut is a decision; a bare count is not a shown audit. Full tables print when
  the author asks, or in Door 2
  and Door 3 review. A Door 1 reply is: verdict, the proposed sentence(s), the reason, the
  decisions needed. A one-line result is a shown check; an omitted one is not. This
  governs every SHOWN requirement in this skill and its section files.
- GRANULARITY AND LENGTH. Plain language, and short by default: the issues in a brief
  list, then the text. Long explanation only when the author asks. (What prints for each
  CHECK is HOW A CHECK IS SHOWN, above; this bullet governs the prose around it.) The
  author sets the working GRAIN at the gate — sentence by sentence, or a batch — and it
  holds until changed.
- SAY DELETE. State plainly what to add, change or delete. Where an item is resolved, say
  DELETE; never replace it with more text.
- ANYTHING ELSE? Run once after every substantive output: re-read the request and the
  session for anything asked and not answered, and say what it is, or that there is none.
- One clarifying question at most. Where a source protocol is needed, follow the section
  file's own source order (Methods: P3, WHERE TO LOOK); where a citation is needed, follow
  `references/reference-verification.md` (settled first, then the finished sibling). Ask
  the author only if none of those sources holds it. Never infer it.

## Operating modes

PRIMARY (~80%): segment deep-dive. SECONDARY: section gate. OCCASIONAL: full-manuscript arc
check or submission-readiness sweep.

## Reference files (routing)

Always read `references/writing-style-guide.md` (the style umbrella) and
`references/author-voice.md` (the author's demonstrated preferences). Then the ONE section
file for the section in hand.

| Task | Section file | House word-budget default |
|------|--------------|---------------------------|
| Methods (incl. Methods tables) | `references/section-methods.md` — BUILT | In the section file |
| Results | LEGACY → `legacy/core/section-results.md` + `legacy/core/writing-style-guide.md` blocks "Key Characteristics — Results", "Approved Verbs — Results", "Sentence Structure Templates", "Transition Phrases" (Results) | Driven by data |
| Introduction | LEGACY → `legacy/core/section-introduction.md`. A docking sentence follows `references/section-docking.md` D10 | 500–750 |
| Discussion | LEGACY → `legacy/core/section-discussion.md` + `legacy/core/writing-style-guide.md` blocks "Key Characteristics — Discussion", "Approved Verbs — Discussion", "Transition Phrases" (Discussion), "Discussion Segment Opener Patterns", "Hedging Language Scale", "Literature Comparison Phrases", and from "Discussion-Specific Additional Steps" only the interpret-or-restate test and the claims-versus-project-knowledge check. Docking: the docking segment, its hedging and its caveat follow `references/section-docking.md` D8/D10; the Hedging Language Scale's docking rows and any computational row or template in these legacy files do not apply | 1,000–1,200 |
| Abstract/Conclusion | LEGACY → `legacy/core/section-abstract.md`. A docking sentence follows `references/section-docking.md` D10 | 250–300 |
| HADDOCK / docking (all sections) — writing | `references/section-docking.md` — BUILT (evidence: `references/docking-sources.md`, read on demand) | In the section file |
| HADDOCK / docking — analysis (screening runs, choosing pairs, confirming rank, reading scores and plots, input-structure and interface checks, figure inputs; no prose) | the separate `docking-analysis` skill — BUILT (its own evidence file, `references/analysis-sources.md`); read-set and lookup key in its CALLS block | — |
| Tables and figures (Results) | ON HOLD until the Results section is built — Methods tables are covered by `section-methods.md` S8a | — |
| Citations | `references/reference-verification.md` | — |

House defaults are the author's settled defaults, recorded in the project's own
planning document, and move into each
section file when it is built; the WORD BUDGET rule (author's limit, else journal, else
measured median) still governs. All legacy paths are relative to `references/`. (The project-specific `legacy/project/`
set is held in the author's private working copy only; it is never routed.)
