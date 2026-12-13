# Writing Style Guide (the umbrella)

The universal style rules that apply to EVERY section — register, mechanics, notation,
punctuation, and the cross-section checking framework. Loaded on every writing task.
Section-specific style (approved verbs by section, transitions, Discussion segment
openers, the hedging scale, literature-comparison phrasing) lives in the section files,
not here. The engine owns the workflow, the rubric and the severity scale; this file owns
how the prose reads.

---

## 1. Writing Style Profile (author voice)

Classical scientific writing at Oxford standard:

- Objective and factual
- Systematic statistical reporting
- Minimal interpretation in Results (reserved for Discussion)
- Parallel structure across sections
- Quantitative precision
- Clear hierarchical organisation
- Economy of expression — removes redundant phrases; avoids repetition
- Transparency — acknowledges when a control performs numerically better but not significantly
- Formal register — "predicated on," "necessitate": formal without being archaic

---

## 2. Voice, Tense, and Register

| Section | Tense | Voice |
|---------|-------|-------|
| Introduction (established knowledge) | Present | Active |
| Introduction (specific prior studies) | Past | — |
| Introduction (cumulative evidence) | Present perfect ("Several studies have demonstrated…") | — |
| Methods | Past, uniformly | Passive ("Cells were cultured in…") |
| Results (data) | Past | Subject-first; "showed/demonstrated" |
| Results (figure/table references) | Present ("Figure 1 shows…", "As shown in Table 1…") | — |
| Discussion (interpretation) | Present | Active preferred |
| Discussion (citing prior work) | Past for specific studies; present for established knowledge | — |
| Abstract | Past for what was done and found; present for what it means | Mixed |

**Critical rule:** No mixing of voice within a single paragraph. Methods especially must be
uniformly past-tense passive. Mixing "We take the sample" with "was transferred to the
wells" in the same paragraph is a documented failure mode.

**Register-conflict note.** Some target journals (e.g., Nature, Cell) recommend active
voice in Results and Discussion. Where a project or author has an established register
(e.g., an assertive passive register), the project-level choice takes precedence over the
general preference here. Do not impose active voice on a project whose settled register is
passive — defer to the project skill or the author's stated preference.

---

## 3. Statistical Reporting Format

**Statistical notation is journal-dependent.** The formats below are house defaults, not
universal rules. The target journal's style sheet overrides them — including SD vs SEM, the
number of significant figures, and p-value presentation (exact vs threshold). When a journal
is specified, apply its conventions. When none is specified, use the defaults below and
apply one consistent convention throughout the manuscript.

### ANOVA
```
F(df_between, df_within) = value, p = value
```
Example: F(4, 15) = 12.34, p < 0.0001

### Post-hoc Pairwise
- Report **exact p-values to 3 significant figures**: p = 0.022
- Exception: p < 0.0001 for very small values
- Asterisk notation in figures: *p < 0.05, **p < 0.01, ***p < 0.001, ****p < 0.0001; ns for p ≥ 0.05

### Data Presentation
| Element | Format |
|---------|--------|
| Central tendency | Mean ± SEM (n = X) |
| Precision | 3 significant figures |
| Fold-changes | "1.3-fold" (hyphenated) |
| Percentages | "99.5%" (no space before %) |

### Absolute Rules
- Never report p < 0.05 in place of an exact value
- Never use "significant" without a p-value
- Never omit sample sizes
- Never approximate statistics beyond 3 sig figs
- Never interpret results in the Results section
- Never invent or guess statistics — always verify against source data files

---

## 4. Significance Descriptors

| Situation | Term | Example |
|-----------|------|---------|
| p = 1.00 | equivalent | "was equivalent to [control] (p = 1.00)" |
| p > 0.10 but < 1.00 | comparable | "was comparable to [control] (p = 0.378)" |
| p < 0.05 | significantly higher/lower | "was significantly higher than [control] (p = 0.022)" |
| ns favourable trend | numerically higher/lower | "showed numerically lower [metric], although not statistically significant" |

### Terms to Avoid
| Avoid | Why | Use Instead |
|-------|-----|-------------|
| approaching significance | Vague | "numerically [higher/lower]" + exact p |
| trending toward | Vague | "numerically [higher/lower]" + exact p |
| marginally significant | Undefined | Exact p-value |
| nearly significant | Undefined | Exact p-value |
| similar | Ambiguous | "equivalent" or "comparable" with p-value |

---

## 5. Verbs to Avoid

Docking Results are the one exception: `section-docking.md` (SECTION OVERRIDE) requires a calibrated interpretive clause on every metric and permits "revealed" and "indicated" there.

| Avoid | Why | Alternative |
|-------|-----|-------------|
| revealed | Too dramatic for Results | showed |
| indicated | Interpretive — avoid in Results (acceptable in Discussion) | demonstrated |
| suggested | Interpretive — Discussion only | showed (in Results) |
| confirmed (in Results) | Implies prior expectation | demonstrated |
| was seen / was found / was observed | Weak unless describing microscopy | showed |
| proves | Overclaim — never used outside mathematics | demonstrates / indicates |

*(Approved verbs differ by section — Results reporting verbs, Discussion interpretive verbs
with hedging calibration — and live in the section files.)*

---

## 6. Prohibited Emotive Language

Genuinely emotive filler should **never appear in Results, and rarely in Discussion**:

| Banned word | Why | Replacement |
|-------------|-----|-------------|
| remarkably / strikingly / striking | Emotive | Delete |
| notably / interestingly / surprisingly | Emotive | Delete |
| dramatically | Emotive | Delete |
| markedly | Imprecise | "significantly" with p-value |
| particularly (as intensifier) | Intensifier without quantification | Delete or quantify |
| transformative | Overclaim | "extends" or "advances" |
| as expected | Removes objectivity | Delete |
| clearly | Vague | Delete |
| obviously | Condescending | Delete |
| it was found that | Wordy throat-clearing | State the finding directly |

**Permitted field-standard qualifiers** (author decision, 2026-07-25, supersedes the earlier
ban): "robust", "robustly", "potent", "crucially", "attractive alternative". They carry
register, not emotion. Use them only where the claim supports them, never in place of a
reported magnitude or p-value.

**Critical rule on "significant":** Use **only** with statistical meaning + p-value. Never
as a synonym for "important" or "noteworthy."

---

## 7. Gene and Protein Name Italicisation

### Gene Names (italicised)
- Mouse/rat: first letter capitalised, italicised — e.g., *Bcl2*, *Pcna*, *Gapdh*
- Human: ALL CAPS, italicised — e.g., *BCL2*, *PCNA*, *GAPDH*
- Always italicise when referring to the gene, regardless of species

### Protein Names (non-italicised)
- BCL2, PCNA, p53, Caspase-3, GAPDH
- Hyphenated forms (Caspase-3) for proteins when descriptive
- Lowercase p53 retained as historical convention

### Expression Descriptors
| Term | Use When |
|------|----------|
| upregulated | Increased expression vs control |
| elevated | Increased levels (protein or transcript) |
| suppressed | Decreased expression |
| maintained | No change from control |
| concurrent upregulation | Multiple genes increased together |

---

## 8. Formatting and Unit Conventions

### Subsection Titles
- Neutral, 2–4 words
- Do NOT reveal findings in titles
- Good: "Protein Profiling," "Cell Viability," "Gene Expression Analysis"
- Bad: "Enhanced Viability with Extract Supplementation"

### Table/Figure References
- In-text: parenthetical — "(Table 1)" or "(Figure 2)"
- Present tense for the reference itself: "As shown in Table 1…"
- Cite table and figure together when both present the same data
- Each table/figure must be cited at least once in text, in the order it appears
- A cross-reference already made is not repeated. Once a table or figure has been cited,
  a later sentence does not cite it again unless it points to a different row or panel

### Values in prose (every section)
- A value the table already carries is not restated in prose unless that value itself
  carries the narrative. The table is the record; prose repeating it adds length only
- No value in parentheses in prose: write "of [value]" in the sentence, or leave the value
  in the table. CARVE-OUT: a percentage beside its own raw count is not a parenthetical
  value and is kept ("1 salt bridge (0.6%), 6 hydrogen bonds (3.5%)")

### Captions, legends and footnotes (every section)
- LEGEND POLARITY. Body text states a shared fact once; captions and legends obey the
  opposite rule: self-containment. Each is readable in isolation, because high-impact
  journals require it.
- Table caption above the table: "Table N." then a neutral title naming what the table
  holds (the construct, never a finding).
- Table footnotes below the table, marked with superscript lowercase letters; asterisks are
  reserved for significance.
- Every abbreviation is expanded in the footnote or legend. An abbreviation may appear in a
  table or figure where the prose uses the full term, provided it is defined there.
- A table or figure carrying DATA restates the error definition, n, normaliser and
  significance ladder it needs. Values are identical across body, tables and legends.
- Journal-dependent formatting (sentence-case captions, bold "Table N." prefix, three-rule
  borders; the target journal's requirements) is applied in
  the formatting pass, scripted where it repeats; never while drafting.

### Construct names (every section)
- An outcome label names the construct the assay actually measures, and the same name
  appears in Methods, Results, tables and legends. Where two sections name one assay with
  different constructs, raise it as a decision point rather than silently choosing.

### Units
| Measurement | Format |
|-------------|--------|
| Temperature | °C (no space before degree) |
| Time | 24 hours, 30 minutes: written in full, never abbreviated to h or min |
| Concentration | 10%, 20% (no space) |
| Weight/volume | mg/mL, μg/mL |
| Molar | μM, mM, M |
| Energy | kcal/mol or kcal·mol⁻¹ |
| Area | Å² |
| Distance | Å, nm, μm |
| Centrifugation | × g (not rpm unless rotor specified) |
| Sample size | n = 4 (lowercase italic n) |
| P-values | p = 0.022 (lowercase italic p) |

### Numerals
- Spelled out below 10 in prose; numerals for 10+ (docking counts beside a percentage are the exception: `section-docking.md` D7)
- Numerals always for measurements ("4 hours", "3 replicates")
- Decimal point not comma (1.30, not 1,30)
- Exponents: superscript (m², Å²); negative exponents acceptable (kcal·mol⁻¹)

---

## 9. Punctuation, Spelling, and Mechanics

- **British / UK spelling throughout.**
- **No em dashes in prose.** Use commas, colons, or restructure into two sentences.
- **Semicolons: permitted where genuinely required, but not overused.** Not a flat ban. The
  default is to split into two sentences; keep a semicolon only where it is genuinely
  required. The engine's pre-ship lint surfaces every prose semicolon for the author's
  decision rather than auto-deleting it. (Structural semicolons inside a citation or
  supplier parenthesis — "([reagent]; [supplier], [location])" — are exempt.)
- Parenthetical references for tables/figures: `(Table 1)`, `(Figure 2)`.
- Comma series with Oxford/serial comma.
- En dash, not hyphen, in numeric ranges ("24–48 hours"). It is not a prose dash and is
  exempt from the em-dash ban.
- **Vary the sentence subject.** Never let three or more consecutive sentences begin with
  "The", "These" or "This". Restructure the sentence rather than swapping in a synonym.
  Applies to every section. No sentence OPENS with a pronoun pointing back at the previous
  sentence ("Its", "This", "These", "They", "Such"): name the entity, or merge the two
  sentences.
- **Sentence architecture (every section).** Six rules, enforced by the engine's register
  scan:
  - **35 words is the ceiling.** A longer sentence is split or restructured. Merging
    related items (section craft) stops at this line. Count the prose only:
    parenthetical citations add no clause and are not counted. A flagged sentence
    reports both counts, prose and total.
  - **Short declaratives are the default.** The ceiling is the limit, not the target.
    Where one long sentence and two short ones carry the same content, the two short ones
    ship.
  - **"so" is not a sentence connective**, and neither are "therefore" or "thus" joining
    two independent clauses. Subordinate one clause, or split the sentence.
  - **No sentence-initial participial clause whose actor is not the subject that follows.**
    "Runs were performed, each protein docked as the domain listed in Table 1" leaves the
    participle without an owner. Rewrite so the actor is explicit.
  - **An entity is not named twice in adjacent sentences.** The second mention is a
    pronoun, a shortened form, or the two sentences merge.
  - **No false attachment.** Every citation, list, appositive and modifier is read against
    the element IMMEDIATELY PRECEDING it, as a reader meets it — not as the writer
    intended. A citation after a number attaches to that number; a colon after a noun
    attaches the list to that noun. Reposition the element or restructure the sentence.
    Attachment can carry a FACT: in "the [subunit] of [receptor], a major [ligand]
    receptor (ref)", the appositive is true of the receptor only. Splitting the sentence
    can hand the claim to the subunit. Check the attachment against the cited source.
  A fix for one rule must pass the other five: splitting a long sentence or moving an
  attached phrase can create an orphan participle or a repeated entity. Re-scan the fixed
  sentence before it ships.

---

## 10. Overclaiming and Factual-Error Checking Framework

A single cross-section checking framework. Flag each hit. The engine owns the severity
scale; the severities in the common-mistakes table calibrate it for recurring errors.

### Overclaiming patterns
| Pattern | Problem | Fix |
|---------|---------|-----|
| "synergistic" | Requires formal synergy testing (e.g., isobologram) | "convergent" or "complementary" |
| "reprogrammes the transcriptional landscape" | Overclaiming based on a few genes | "shifts gene expression toward…" |
| "[outcome] superiority" before presenting the data | Forward-referencing | Only after the data is presented |
| "kinetics" | Requires time-course data | "capacity" or "profile" for single-timepoint |
| "confirms absence of…" | Multi-pathway negative claim | "indicates" or "supports" |
| "circumvents [problem]" | Not directly tested | Defer to the translational section |
| "paradigm shift" | Overclaiming for a single study | "extends the utility of…" |
| "first to demonstrate" (without a thorough search) | May not be true | "To our knowledge, the first to…" |
| "proves" | Outside mathematics | "demonstrates" / "indicates" |

### Factual-error tests (non-citation)
Run the matching test against each claim:
- **Forward-referencing** — are you describing an outcome before presenting the data?
- **Misattributed observation** — can the subject of the sentence actually perform the verb?
  ("[Treatment] demonstrated metabolic activity" is wrong — cells demonstrate activity, not
  the treatment.)
- **Single-output overclaiming** — does a multi-gene/multi-marker conclusion rest on too few
  markers?
- **Vague vs precise mechanistic claim** — does the stated mechanism specifically apply, or
  is it being extrapolated (and is the extrapolation stated)?
- **Material property vs cellular mechanism** — is a property measured in the supplement or
  material being credited to a cellular mechanism, or the reverse? An assay run on the
  supplement measures the supplement; a cellular pathway is a separate claim.
- **Direct readout vs downstream consequence** — is the marker the direct readout of the
  named pathway, or a downstream consequence of it?
- **Biological-system identity** — are the source, origin, species and developmental stage
  of the system stated correctly (e.g. adult bone-marrow-derived, not fetal)?

*(Citation-support tests — did the cited paper study this cell type/species/molecule; does it
report the specific figure — live in `reference-verification.md`.)*

### Common mistakes to flag
| Mistake | Severity | Fix |
|---------|----------|-----|
| "showing" as a verb | Minor | Replace with "demonstrated" or rephrase |
| Repeating the treatment name twice in one sentence | Minor | Use an implicit subject |
| "it was found that" | Minor | State the finding directly |
| "as expected" | Moderate | Delete — removes objectivity |
| Emotive words (§6), e.g. "interestingly", "remarkably", "strikingly" | Moderate | Delete |
| Vague hedging without quantification | Moderate | Use exact terms with p-value or magnitude |
| Missing F-statistic df | High | Include both df values |
| Forward-referencing in Results | High | Describe only what has been shown by this point |
| "synergistic" without formal testing | High | "convergent" or "complementary" |
| "kinetics" without time-course data | High | "capacity" |
| Citation not yet verified (draft stage) | High | Verify via `reference-verification.md` before submission |
| Mixing normalisation references | Critical | Use the project's established normalisation rules |
| "significant" without a p-value | Critical | Always include the p-value |
| Interpreting results in Results (docking Results excepted: `section-docking.md` SECTION OVERRIDE) | Critical | Move to Discussion |
| Fabricated or misattributed citation | Critical | Remove; re-source via `reference-verification.md` |

**Universal principle:** a citation must directly support the specific claim — not merely
touch the topic. Verify every citation via `reference-verification.md`.
