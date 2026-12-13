# Writing Style Guide (Core)

The style umbrella for all scientific writing. Applies to every section, every project. Read this file first for any writing task, then read the section-specific file.

## Table of Contents

1. Writing Style Profile
2. Voice, Tense, and Register
3. Verb Preferences
4. Sentence Structure Templates
5. Statistical Reporting Format
6. Significance Descriptors
7. Gene and Protein Name Italicisation
8. Formatting and Unit Conventions
9. Punctuation Conventions
10. Prohibited Emotive Language
11. Transition Phrases
12. Discussion Segment Opener Patterns
13. Hedging Language Scale
14. Literature Comparison Phrases
15. Overclaiming Patterns to Avoid
16. Factual Error Categories
17. Common Mistakes to Flag
18. The 95+ Quality Standard
19. Severity Scale
20. Refinement Workflow

---

## 1. Writing Style Profile

Classical scientific writing at Oxford standard:

- Objective and factual
- Systematic statistical reporting
- Minimal interpretation in Results (reserved for Discussion)
- Parallel structure across sections
- Quantitative precision
- Clear hierarchical organisation

### Key Characteristics — Results
| Feature | Example |
|---------|---------|
| Subject-first constructions | "[Treatment] showed numerically lower [metric] compared to [control]" |
| Elegant transitions | Uses "although" for statistical caveats |
| Economy of expression | Removes redundant phrases; avoids repetition |
| Standard scientific phrasing | "this difference was not statistically significant" (widely used in Nature, Cell) |
| Transparency | Acknowledges when control performs numerically better but not significantly |

### Key Characteristics — Discussion
| Feature | Example |
|---------|---------|
| Finding-forward openers | "The functional superiority of [treatment] was underpinned by..." |
| Narrative-bridge openers | "Functional validation confirmed that the biochemical advantages translate to..." |
| Significance through contrast | "extends beyond [prior framing] to [new framing]" |
| Narrative callbacks | Reference earlier sections by description, not re-citation |
| Biology woven into interpretation | Never as standalone textbook definitions — embed in the sentence interpreting the data |
| Formal register | "predicated on," "necessitate" — formal without being archaic |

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

**Critical rule:** No mixing of voice within a single paragraph. Methods especially must be uniformly past-tense passive. Mixing "We take the sample" with "was transferred to the wells" in the same paragraph is a documented failure mode.

**Register-conflict note.** Some target journals (e.g., Nature, Cell) recommend active voice in Results and Discussion. Where a project or author has an established register (e.g., an assertive passive register), the project-level choice takes precedence over the general preference here. Do not impose active voice on a project whose settled register is passive — defer to the project skill or the author's stated preference.

---

## 3. Verb Preferences

### Approved Verbs — Results
| Verb | Context |
|------|---------|
| showed | Primary reporting verb |
| demonstrated | Strong findings |
| exhibited | Behavioural patterns |
| maintained | Equivalence/preservation |
| displayed | Observable characteristics |
| was comparable to | p > 0.10 but < 1.00 |
| was equivalent to | p = 1.00 |
| was significantly higher/lower than | With p-value |
| contained | For composition findings |
| generated | For produced/output measurements |

### Approved Verbs — Discussion (with hedging calibration)
| Verb | Context | Hedging Level |
|------|---------|---------------|
| suggests | Mechanistic interpretation | Moderate |
| indicates | Direct data interpretation | Moderate-minimal |
| is consistent with | Two-step inference (upstream ligand + downstream readout) | Moderate |
| aligns with | Literature comparison | Moderate |
| supports | Computational + experimental convergence | Moderate |
| **confirms** | **Reserved for convergence of two independent datasets ONLY** | Strong claim |
| establishes | Novel finding with direct support | Strong claim |
| represents | Computational prediction | Moderate-strong |

### Verbs to Avoid
| Avoid | Why | Alternative |
|-------|-----|-------------|
| revealed | Too dramatic for Results | showed |
| indicated | Interpretive — Results only | demonstrated |
| suggested | Interpretive — Discussion only | showed (in Results) |
| confirmed (in Results) | Implies prior expectation | demonstrated |
| was seen / was found / was observed | Weak unless describing microscopy | showed |
| proves | Overclaim — never used outside mathematics | demonstrates / indicates |

---

## 4. Sentence Structure Templates

### Significant difference
> "[Treatment] showed significantly [higher/lower] [metric] compared to [control] (p = X.XX) (Table/Figure X)."

### Non-significant with favourable trend
> "[Treatment] showed numerically [higher/lower] [metric] compared to [control], although this difference was not statistically significant (p = X.XX) (Table X)."

### Equivalence (p = 1.00)
> "[Treatment] maintained [metric] equivalent to [control] (p = 1.00) (Table X)."

### Comparable (p > 0.10 but < 1.00)
> "[Metric] in [Treatment] was comparable to [control] (p = X.XX) (Table X)."

### ANOVA opening
> "One-way ANOVA revealed a statistically significant effect of treatment on [metric] (F(df₁, df₂) = X.XX, p = X.XX)."

### Subsection closing (integrative)
> "Collectively, these findings demonstrate that [integrative statement]."

### Finding-first paragraph (after a table)
> "[Key finding statement]. [Treatment] contained [metric] significantly [higher/lower] than [control] (p = X.XX) (Table X)."

### Framing-first statement (before a table)
> "[Assay name] assessed [what was measured] in [conditions], with [control] serving as [type of control]."

---

## 5. Statistical Reporting Format

**Statistical Notation Is Journal-Dependent.** The formats below are house defaults, not universal rules. The target journal's style sheet overrides them — including SD vs SEM, the number of significant figures, and p-value presentation (exact vs threshold). When a journal is specified, apply its conventions. When none is specified, use the defaults below and treat them as provisional, applying one consistent convention throughout the manuscript.

### ANOVA
```
F(df_between, df_within) = value, p = value
```
Example: F(4, 15) = 12.34, p < 0.0001

### Post-hoc Pairwise
- Report **exact p-values to 3 significant figures**: p = 0.022
- Exception: p < 0.0001 for very small values
- Include asterisk notation in figures: *p < 0.05, **p < 0.01, ***p < 0.001, ****p < 0.0001; ns for p ≥ 0.05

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

### Statistical Methods Subsection Must Include
- Name of test(s) used (one-way ANOVA, t-test, etc.)
- Post-hoc correction applied (Bonferroni, Tukey, etc.)
- Software used and version
- Significance threshold (typically α = 0.05)
- How sample sizes were determined / justified
- Whether data met test assumptions (normality, variance homogeneity)

---

## 6. Significance Descriptors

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
- Cite table and figure together when both present same data
- Each table/figure must be cited at least once in text in the order it appears

### Units
| Measurement | Format |
|-------------|--------|
| Temperature | °C (no space before degree) |
| Time | 24 h, 30 min (space before unit) |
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
- Spelled out below 10 in prose; numerals for 10+
- Numerals always for measurements ("4 hours", "3 replicates")
- Decimal point not comma (1.30, not 1,30)
- Exponents: superscript (m², Å²); negative exponents acceptable (kcal·mol⁻¹)

---

## 9. Punctuation Conventions (explicit personal preference)

- **No em dashes in prose.** Use commas, colons, or restructure into two sentences.
- **No semicolons.** Split into two sentences.
- Parenthetical references for tables/figures: `(Table 1)`, `(Figure 2)`.
- Comma series with Oxford/serial comma.

---

## 10. Prohibited Emotive Language

These words should **never appear in Results, and rarely in Discussion**:

| Banned word | Why | Replacement |
|-------------|-----|-------------|
| remarkably | Emotive | Delete |
| strikingly | Emotive | Delete |
| notably | Emotive | Delete |
| interestingly | Emotive | Delete |
| surprisingly | Emotive | Delete |
| dramatically | Emotive | Delete |
| robustly | Emotive | Delete |
| markedly | Imprecise | "significantly" with p-value |
| **particularly** (as intensifier) | Intensifier without quantification | Delete or quantify |
| **robust** (e.g., "robust molecular shift") | Vague qualifier | Specify magnitude |
| **potent** (e.g., "potent proliferative signals") | Pharmacological term misused | "strong" or quantify |
| **striking** | Emotive | Delete |
| **transformative** | Overclaim | "extends" or "advances" |
| as expected | Removes objectivity | Delete |
| crucially | Emotive | Delete |
| clearly | Vague | Delete |
| obviously | Condescending | Delete |
| it was found that | Wordy throat-clearing | State finding directly |

**Critical rule on "significant":** Use **only** with statistical meaning + p-value. Never as a synonym for "important" or "noteworthy."

---

## 11. Transition Phrases

### Results
| Purpose | Phrase |
|---------|--------|
| Continuing same finding | "Similarly," |
| Contrasting finding | "In contrast," / "Conversely," |
| Adding detail | "Furthermore," / "Additionally," |
| Statistical caveat | ", although this difference was not statistically significant" |
| Closing subsection | "Collectively, these findings demonstrate that…" |

### Discussion
| Purpose | Phrase |
|---------|--------|
| Agreement with literature | "In agreement with [Author et al., Year]…" / "Consistent with…" |
| Extension of prior work | "These findings extend those of [Author et al., Year] by…" |
| Contrast with prior work | "Unlike [Author et al., Year], who…" |
| Mechanistic explanation | "This may be attributed to…" |
| Limitation acknowledgment | "While demonstrated in [system], validation across [other systems] would strengthen…" |
| Narrative callback | "…through the [feature] established in the [earlier section]" |

---

## 12. Discussion Segment Opener Patterns

High-impact discussions vary openers between three modes. Never use the same pattern for consecutive paragraphs.

### Mode 1 — Finding-Forward (PREFERRED)
Opens with the interpretive conclusion, not the method.
> "The functional superiority of [treatment] was underpinned by a transcriptional shift toward [pathway]."

### Mode 2 — Narrative-Bridge (PREFERRED)
Explicitly connects to the preceding section's conclusion.
> "[Section topic] confirmed that the [prior finding] translate to enhanced [outcome]."
> "[Section type] provided initial experimental validation, establishing [system] as a [character]."

### Mode 3 — Method-Forward (USE SPARINGLY)
Opens with what was done. Acceptable only when the method itself has narrative significance.
> "[Method] was performed prior to experimental work to assess whether [hypothesis]."

**Flag for review:** 3+ consecutive sentences beginning with "The/These/This."

---

## 13. Hedging Language Scale

| Evidence Level | Hedging | Example Phrases |
|---|---|---|
| Docking only | Strong | "may suggest," "could potentially," "provides a structural basis for" |
| Docking + favourable metrics | Strong-moderate | "suggests," "is consistent with" |
| Two-step inference (upstream + downstream readout) | Moderate | "consistent with activation of," "likely triggered by" |
| Docking + experimental support | Moderate | "supports," "provides evidence for" |
| Direct experimental evidence | Minimal | "demonstrates," "establishes," "indicating" |
| Convergence of two independent datasets | None | "confirms" |
| Statistical significance | None | "was significantly higher" (with p-value) |

### Hedging Phrases by Context

**Strong (computational):**
- "These computational predictions provide a structural basis for…"
- "The predicted binding interface is consistent with…"
- "represents a candidate mechanism for…"

**Moderate (mechanistic interpretation):**
- "This profile is consistent with [pathway] activation through…"
- "This may be attributed to…"
- "aligns with the known regulatory function of…"

**Minimal (direct experimental):**
- "[Treatment] demonstrated significantly enhanced…"
- "These data establish that…"
- "indicating active [process]"

---

## 14. Literature Comparison Phrases

| Purpose | Phrase |
|---------|--------|
| Agreement with literature | "In agreement with [Author et al., Year]…" / "Consistent with…" |
| Extension of prior work | "These findings extend those of [Author et al., Year] by…" |
| Contrast with prior work | "Unlike [Author et al., Year], who…" / "In contrast to…" |
| Mechanistic explanation | "This may be attributed to…" / "These observations suggest that…" |
| Limitation acknowledgment | "While demonstrated in…, validation across… would strengthen…" |
| Conceptual framing | "extends beyond," "distinguishes from," "positions as" |
| Narrative callback | "consistent with [mechanism] through the [feature] established in the [earlier section]" |

---

## 15. Overclaiming Patterns to Avoid

| Pattern | Problem | Fix |
|---------|---------|-----|
| "synergistic" | Requires formal synergy testing (e.g., isobologram) | "convergent" or "complementary" |
| "reprogrammes the transcriptional landscape" | Overclaiming based on a few genes | "shifts gene expression toward…" |
| "[outcome] superiority" before presenting data | Forward-referencing | Only use after data is presented |
| "kinetics" | Requires time-course data | "capacity" or "profile" for single-timepoint |
| "confirms absence of…" | Multi-pathway negative claim | "indicates" or "supports" |
| "circumvents [problem]" | Not directly tested | Defer to translational section |
| "paradigm shift" | Overclaiming for a single study | "extends the utility of…" |
| "first to demonstrate" (without thorough search) | May not be true | "To our knowledge, the first to…" |
| "proves" | Outside mathematics | "demonstrates" / "indicates" |

---

## 16. Factual Error Categories

Categories of error that recurred across past manuscript work. Use these as a checking framework — for each claim, run the corresponding test.

| Error Category | Test |
|----------------|------|
| Misattributed regulatory mechanism | Did the cited paper actually study that protein/cell type/condition? |
| Vague vs precise mechanistic claim | Does the cited mechanism specifically apply, or is it being extrapolated? |
| Forward-referencing | Are you describing the outcome before presenting the data? |
| Single-output overclaiming | Does a multi-gene/multi-marker conclusion rest on too few markers? |
| Misattributed observation | Can the subject of your sentence actually perform that verb? ("[Treatment] demonstrated metabolic activity" is wrong — cells demonstrate activity, not the treatment.) |
| Cell-type or species mismatch | Did the cited study use the same cell type/species? |
| Plant or model-organism protocols on different sample types | Were the assay conditions validated for your sample type? |

**Universal principle:** A citation must directly support the specific claim — not just touch the topic.

---

## 17. Common Mistakes to Flag

| Mistake | Severity | Fix |
|---------|----------|-----|
| "showing" as a verb | Minor | Replace with "demonstrated" or rephrase |
| Repeating treatment name twice in one sentence | Minor | Use implicit subject |
| "as expected" | Moderate | Delete — removes objectivity |
| "interestingly" / "remarkably" / "strikingly" | Moderate | Delete — emotive |
| "it was found that" | Minor | State finding directly |
| Mixing normalisation references | Critical | Use project's established normalisation rules |
| Missing F-statistic df | High | Include both df values |
| "significant" without p-value | Critical | Always include p-value |
| Interpreting results in Results | Critical | Move to Discussion |
| Forward-referencing in Results | High | Only describe what has been shown by this point |
| Vague hedging without quantification | Moderate | Use exact terms with p-value or magnitude |
| "synergistic" without formal testing | High | Replace with "convergent" / "complementary" |
| "kinetics" without time-course data | High | Replace with "capacity" |
| Citation not verified | High | Verify before submission |

---

## 18. The 95+ Quality Standard

Every piece of text is evaluated against these nine criteria, each scored out of 100:

1. **Tense correctness** — past for results, present for figure/table references
2. **Terminology consistency** — project-specific term dictionary applied (in project skill)
3. **Statistical precision** — exact p-values (3 sig figs), correct ANOVA format, asterisk notation
4. **No interpretive language in Results**
5. **Parallel structure** across subsections and (where applicable) cell types or experimental conditions
6. **Data verification** — every number matches the source statistical file
7. **Economy** — no redundant sentences, no unnecessary control comparisons
8. **Transparency** — acknowledge unfavourable trends honestly
9. **Reference accuracy** — every citation verified against the verified-references inventory

### The Excellent-Sentence Test

Beyond the nine criteria, apply this test to any key sentence: can the reader understand WHAT was compared, TO WHAT, with WHAT outcome, and WHY it matters, without looking elsewhere? If any of the four is unclear from the sentence itself, revise it. This is the single most useful sentence-level quality check.

A score below 95 on any criterion is flagged for revision.

---

## 19. Severity Scale for Flagging Issues

| Level | Definition | Example |
|-------|------------|---------|
| Minor | Style preference | Verb choice |
| Moderate | Formatting inconsistency | Missing table reference |
| High | Factual concern | Wrong p-value format, forward-referencing in Results |
| **Critical** | Data error or interpretive language in Results | Wrong statistic, interpretation in Results, factual error, unverified citation |

---

## 20. Refinement Workflow

When reviewing or refining text:

1. **Read entire text first** — understand context and flow before sentence-level edits
2. **Sentence-by-sentence analysis:**
   - Check tense (past for results, present for figure/table references)
   - Check terminology against project dictionary
   - Flag any interpretive language in Results
   - Verify p-value format (3 sig figs, with asterisks where appropriate)
   - Check parallel structure with previously approved sections
3. **Score** each criterion out of 100
4. **Compare against previously approved sections** for consistency — uniformity matters as much as quality
5. **Cross-check citations** against the verified-references inventory (in project skill)
6. **Flag issues with severity** (Minor / Moderate / High / Critical)
7. **Provide:** original score → line-by-line changes with rationale → revised version → revised score
8. **Present 2–3 options for changes with rationale.** The author decides.
9. **Incremental refinement over architectural rebuilds** — once a phrasing is approved, preserve it across revisions

### Discussion-Specific Additional Steps

10. Check word count against target BEFORE adding content
11. For each sentence, ask: does this INTERPRET results or RESTATE them? Discussion should interpret
12. Verify every reference — do NOT use references cited within rough draft material unless independently verified (see `references/reference-verification.md`)
13. Check biological claims against verified knowledge (project skill's knowledge base)
14. Ensure narrative arc follows the established structure
15. Apply hedging calibration (Section 13)
16. Check for prohibited patterns (Sections 10, 15, 16)
17. Ensure segment openers vary in pattern (Section 12)
18. Count sentence-initial words — flag if 3+ consecutive sentences start with "The/These/This"
