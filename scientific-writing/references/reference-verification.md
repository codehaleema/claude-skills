# Reference Verification

The single, project-agnostic protocol for verifying scientific citations. The engine calls
this whenever a citation is touched — for a factual claim (Introduction / Discussion) or a
method attribution (Methods). It is the one place citation-support is decided; a section
file's attribution rules *call* this protocol rather than re-implementing it.

---

## Top-Level Principle

**Do NOT use any reference cited within rough drafts or earlier writing rounds unless it is
SETTLED in the project layer (step 1 below), or confirmed on PubMed and passing the
Citation-Claim Match Test below.**

Rough drafts frequently contain unverified or non-existent citations — a fabricated
author/year for a mechanism, a real paper cited for a figure it never reported, or a claim
misattributed to the wrong source. Worked examples from the author's past work:

| Cited as | Status | Correct |
|----------|--------|---------|
| Goenner et al. (2021) for NRF2-EGFR | Does not exist | He et al. (2020), PMID 32105670 |
| Zhang et al. (2022) for PRP burst-release kinetics | Does not exist as cited | Marx (2004), PMID 15085519 |
| Author A (year) for a claim it does not make | Misattributed | Author B (year), the true source |

A non-existent or misattributed reference is a Critical-severity error (see the severity
scale in `SKILL.md`).

---

## Scope — claims and method attributions

The same protocol governs both kinds of citation:

- **Claim citation** (Introduction / Discussion): does the cited paper support the factual
  claim as written?
- **Method attribution** (Methods): does the cited paper's actual bench procedure match the
  author's actual steps? A citation may be *researched* freely, but is *attached* to a
  Methods sentence only after the Citation-Claim Match Test passes on its procedure — read
  from the cited paper's own Methods text, never an abstract or a reagent-lineage
  assumption. The section-methods.md attribution rules call this test.
- **Placement is a separate matter from fit.** A correctly matched citation can still
  attach to the wrong element of a sentence. See the style umbrella §9, "No false
  attachment"; this file does not restate it.

---

## Verification Workflow

Verify each citation ONCE. After the author records it, it is settled and is not
re-verified in later turns.

1. **Settled first.** A citation SETTLED in the project layer is already verified — use
   it, for what it is settled for. Settled means one of: an inline entry in a paper or
   literature file (engine step 1(d)) carrying a full-text verification tag and an
   identifier (PMID or DOI); or a settled citation listed in content-paper-constants.md.
   A bare citation tag in a content file, with no verification tag, is not settlement: it
   says where to look, not what is true (section-methods.md, P3).
2. **Then the finished sibling.** Where a finished sibling paper covers the same claim or
   step, its citation is the first candidate. For a Methods step its choice governs,
   including no citation. For a claim, the sibling's citation still passes the match test
   against this paper's wording. The sibling may be submitted rather than published; flag a
   gap it shares, and re-check the attachment when it is accepted (reversal warning).
3. **If neither holds it, verify on PubMed** (PubMed MCP), and confirm it with the
   Citation-Claim Match Test below.
4. **Hand it over.** Return the verified entry to the author as a content-addressed edit for
   the store that owns the claim: content-methods-[assay].md for a protocol citation,
   content-lit-[topic].md for a literature claim (format below). Never write to the file
   directly. Once the author applies it, the citation is settled.
5. **If the citation cannot be located on PubMed**, flag it and stop. Do not silently
   include it. Ask the author for the correct source.

---

## Citation-Claim Match Test

For every citation, ask three questions. If any answer is "no" or "unclear", the citation
does not support the claim as written.

1. **Did the cited paper study the specific system / cell type / molecule in the claim?**
   - If it studied a different cell type, are you extrapolating? Is that stated?
2. **Did it report the specific quantitative figure being cited?**
   - If you are citing "70% burst release within 10 minutes", does that paper actually
     report those numbers, or are you citing a different paper?
3. **If extrapolating from a different system, is this stated explicitly?**
   - Implicit extrapolation is a peer-review red flag.

For a **method attribution**, the equivalent question is procedural: do the cited paper's
actual steps (reagents, sequence, parameters) match the author's actual steps? A shared
reagent family or ancestry is not a match — that is lineage, not concordance.

---

## What to Check When Verifying

- **Authors:** Full surname spelling and initials match
- **Year:** Publication year matches (corrected proofs may differ from print year)
- **Journal:** Journal name and volume/page numbers correct
- **PMID:** Recorded for every verified reference
- **Claim relevance:** The cited paper's findings actually support the claim being made

---

## Common Failure Modes

| Failure | How it happens | How to catch |
|---------|----------------|--------------|
| Fabricated reference | LLM-generated rough draft includes a plausible-sounding but non-existent citation | PubMed search returns nothing |
| Misattributed claim | The cited paper exists but did not make this specific claim | Read the full text for any quantitative figure or procedure; an abstract confirms existence and topic only. If the full text is not openly available, ask the author for the PDF |
| Misattributed regulatory mechanism | A paper is cited for a mechanism it did not actually study in that protein/cell type/condition | Check what the cited paper actually studied |
| Outdated reference for an updated mechanism | The mechanism has been revised in a more recent paper | Search for recent reviews on the topic |
| Wrong cell type or species | A claim about human cells cites a study in mouse cells without acknowledgement | Check the methods section of the cited paper |
| Wrong protein / molecule | The cited paper studies a homologue or related molecule | Check the methods section |
| Protocol from a different sample type | A method validated for a different tissue or model organism is cited as if validated for yours | Check the cited paper's sample type and validation |
| Wrong year | The cited year is one or two years off from the actual publication | Cross-check PubMed |
| First author confusion | Citation lists wrong first author due to typo or carry-over | Cross-check PubMed |
| Own novel finding attributed to prior work | A result first reported by this study is cited to an earlier paper that never reported it | Check whether any cited paper actually reports it; if none does, it is this study's finding and is stated as such, uncited |

---

## When to Use the PubMed MCP

The PubMed MCP is faster than manual lookup and is the preferred verification tool. Use it
for:

- Confirming a citation exists
- Retrieving the PMID
- Reading the abstract to confirm topic and existence. A quantitative figure or a procedure needs the full text; if it is not openly available, ask the author for the PDF rather than verify from the abstract
- Finding the correct citation when the rough-draft citation is wrong
- Locating recent reviews when an older citation is the only one available

A search may freely establish whether a reference *exists*. Its result is
existence-evidence only — it never licenses attaching a citation, adding or altering a step,
or importing a method-descriptor, until the match test above has passed.

---

## Recording Verified Citations

This skill holds no inventory, and the project keeps no separate one. A verified citation
is recorded INLINE in the store that owns the claim it supports (engine step 1(d)): a
protocol citation in content-methods-[assay].md, a literature claim in
content-lit-[topic].md. The bibliography is assembled once, near submission.

An inline entry should include:

```
[Author et al., Year] (PMID/DOI, [Journal abbreviation]) [verification tag]
- One-line claim summary: [what this paper supports]
- Negative scope, if any: [what it must NOT be cited for]
- Verified: [date verified]
```

Where multiple papers support overlapping claims, record both and note the canonical
preference (e.g., "[Author A et al., 2022] preferred as the strongest single reference;
[Author B et al., 2020] supports the same point with broader sample").

---

## Handling Disputed or Contested References

If a citation supports a claim that is contested in the literature:

1. Cite the primary paper supporting the claim
2. Acknowledge the contested status in the text (or in a footnote / limitation if appropriate)
3. Cite at least one opposing paper for balance

Do not silently choose one side of a literature dispute without acknowledgement.

---

## Reference Style

| Element | Convention |
|---------|-----------|
| In-text format | Author-year, in any common form: "(Smith, 2020)" or "(Smith 2020)". Choose one and apply it identically throughout; the target journal overrides |
| Single author | "Smith (2020)" or "(Smith, 2020)" |
| Two authors | "Smith and Jones (2020)" or "(Smith and Jones, 2020)" |
| Three or more authors | "Smith et al. (2020)" or "(Smith et al., 2020)" |
| Multiple citations | Chronological order: "(Smith, 2018; Jones et al., 2020; Chen, 2024)" |
| Same authors, same year | "(Smith et al., 2020a; Smith et al., 2020b)" |
| Reference list format | Per journal — defer to target journal style |

Target-journal style sheets override these defaults at submission. Choose the journal's
required reference-manager output before the final formatting pass.
