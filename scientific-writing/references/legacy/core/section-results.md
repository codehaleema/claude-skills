# Results Section

Project-agnostic guidance for writing Results. Read `writing-style-guide.md` first.

---

## Core Principles

- **STRICT separation from Discussion** — no interpretation in Results
- **Past tense** for results; **present tense** for figure/table references only
- **No emotive or qualitative language** whatsoever
- **Each subsection follows identical internal structure** (parallel)
- **No forward-referencing** — describe only what has been shown by this point

---

## Standard Data Reporting Order Within a Subsection

1. **Opening orientation sentence** (before table/figure) — what was measured and why
2. **Table or figure** shown
3. **Finding-first prose paragraph** (after table) — structured as:
   - ANOVA omnibus result
   - Significant pairwise comparisons (strongest first)
   - Non-significant pairwise with favourable trends
   - Integrative closing statement

---

## Two-Level Paragraph Structure

### Subsection-introductory statement (before table) — always FRAMING
> "[Assay name] assessed [what was measured] in [conditions], with [control] serving as [type of control]."

This sentence orients the reader, names the controls, and prepares them for the data — it does not preview findings.

### Prose paragraph opening (after table)
- **Finding-first** if all groups follow a uniform pattern
- **Framing-first** if groups diverge or the pattern is mixed (orient the reader to the structure of the data before describing it)

---

## Parallel Structure Across Subsections

Within a single Results section, every subsection must use:

- Same verbs (showed, demonstrated, exhibited)
- Same sentence structures (subject-first; "[Treatment] showed…")
- Same statistical reporting format (F-statistic with df, exact p-values, Mean ± SEM)
- Same level of methodological detail (or none — methodological detail belongs in Methods)
- Consistent treatment of significant vs non-significant findings

If one subsection includes a fold-change for a significant finding, others with significant findings should too.
If one subsection notes "(Table 3)" parenthetically, all subsections should follow the same convention.

---

## Subsection Titles

- **Neutral, 2–4 words.** Do NOT reveal findings in titles.
- **Good:** "Protein Profiling," "Cell Viability," "Gene Expression Analysis"
- **Bad:** "Enhanced Viability with Extract Supplementation"

Titles describe the assay or analysis, not the conclusion. The conclusion appears in the data.

---

## What to Avoid in Results

| Avoid | Why | Alternative |
|-------|-----|-------------|
| Interpretive language | Belongs in Discussion | Report findings objectively |
| "as expected" | Implies bias | Delete |
| "confirming" / "confirmed" | Implies prior expectation | "demonstrated" |
| "indicative of" | Interpretive | Report finding directly |
| "consistent with" | Interpretive — Discussion only | State finding |
| Findings revealed in subsection titles | Should be neutral | Neutral 2–4 word title |
| Repeating treatment name twice in one sentence | Redundant | Use implicit subject |
| Non-essential negative-control comparisons | Clutters narrative | Include only where essential |
| Non-significant findings without purpose | Clutters narrative | Include only for transparency or completeness |
| Methodological detail | Belongs in Methods | Reference assay by name only |
| Forward-referencing later findings | Disrupts narrative | Describe only what has been shown by this point |
| Mixing past and present tense | Inconsistent | Past for data, present for figure/table refs |

---

## Statistical Reporting Checklist (per subsection)

Before considering a Results subsection complete, verify:

- [ ] ANOVA result reported with both df values: F(df₁, df₂) = value, p = value
- [ ] Every pairwise comparison has an exact p-value (3 sig figs) or p < 0.0001
- [ ] Every significant finding states direction (higher/lower) and magnitude
- [ ] Every non-significant favourable trend acknowledged with "although this difference was not statistically significant"
- [ ] Sample size stated (n = X per group, either in text, table footer, or figure caption)
- [ ] Mean ± SEM format used consistently
- [ ] No "significant" without a p-value
- [ ] No p < 0.05 in place of an exact value
- [ ] Asterisk notation in figures matches text descriptions

---

## Handling Non-Significant Findings

Transparency rule: when the control performs numerically better than the treatment but the difference is not significant, acknowledge this honestly. Do not omit it.

### Approved template
> "[Treatment] showed numerically [higher/lower] [metric] compared to [control], although this difference was not statistically significant (p = X.XX)."

### When to include non-significant findings
- When the comparison is part of the study's central question
- When the non-significant finding has narrative or biological relevance
- When omitting it would create a misleading impression of significance

### When to omit non-significant findings
- Peripheral comparisons not central to the question
- When inclusion would clutter the narrative
- When the comparison was exploratory and adds no interpretive value

When in doubt: include with transparency rather than omit.

---

## Reference to Figures and Tables

- In-text references in parentheses: "(Figure 2)", "(Table 1)"
- Present tense for the reference itself: "As shown in Figure 2…"
- Each table and figure must be cited at least once in text in the order it appears
- Cite both table and figure when both present the same data:
  > "[Treatment] showed significantly higher viability than [control] (p = 0.022) (Table 1, Figure 2A)."

---

## What the Results Section Must Achieve

By the end of Results, the reader should know:

1. What was measured for each experiment
2. What the numerical findings were
3. Which findings were statistically significant and which were not
4. Sample sizes and statistical tests
5. Nothing about interpretation or biological mechanism — that comes in Discussion

If the reader leaves Results with an interpretation of the data, the section has overreached. If they leave without knowing the findings clearly, the section has under-delivered.
