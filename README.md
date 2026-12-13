# Claude skills for scientific manuscript preparation

A suite of five [Claude Skills](https://docs.claude.com) built for preparing biomedical
manuscripts for high-impact journals — from statistical analysis and figure production
through to drafting, refining and verifying manuscript prose.

They are project-agnostic: the rules they encode are general to biomedical writing,
statistics and figure work, and carry no data from any study.

## The skills

| Skill | What it does |
|---|---|
| **`scientific-writing`** 🚧 | **Under construction — still being actively developed; rules and files may change.** The manuscript writing and refinement engine. Universal writing rules plus section-specific craft for Introduction, Methods, Results, Discussion, Abstract and computational results. Handles drafting, targeted critique, register scanning, standardisation across subsections, and pre-submission review. |
| **`docking-analysis`** | Protein–protein docking analysis (HADDOCK and equivalents): pair screening, cluster rank confirmation, reading scores, RMSDs and energy terms, input-structure checks, interface criteria. Produces decisions and tables, never prose. |
| **`bar-chart-generator`** | Descriptive statistics, one-way ANOVA with Bonferroni post-hoc comparisons, and publication-quality bar-chart figures in R, with significance brackets and asterisk notation. |
| **`figure-assembly`** | Multi-panel figure assembly: source verification, panel preparation, layout derivation with mock-ups, rendering and checking. |
| **`pymol-overview-fig`** | Generates PyMOL `.pml` scripts for cartoon and surface overview panels of docked complexes, from a PDB file and a confirmed bond list. |

The skills are designed to work together: `docking-analysis` confirms a bond list,
`pymol-overview-fig` renders it, `figure-assembly` places it in a panel, and
`scientific-writing` describes it. Each refuses to do another's job, so analysis decisions
never leak into prose and prose never invents a value.

## Using them

Each folder is a self-contained skill with a `SKILL.md` at its root. To use one, place the
folder in your Claude skills directory, or upload it where your Claude interface accepts
skills. Claude reads `SKILL.md` and loads the `references/` files as the work requires.

`bar-chart-generator` additionally requires R with `ggplot2` and `patchwork`;
`pymol-overview-fig` produces scripts for PyMOL (the open-source build is sufficient).

## What is not in this repository

Some files that the skills reference are kept in the author's private working copy and are
deliberately not published here. A `SKILL.md` may therefore point to a path you will not
find:

- `scientific-writing/references/legacy/project/` — project-specific scaffolding, kept private.
- `docking-analysis/references/analysis-sources.md` and
  `scientific-writing/references/docking-sources.md` — evidence files consisting of
  verbatim extracts from published papers and software documentation, held for citation
  checking. They are not redistributed here for copyright reasons.

None of these are needed for the skills to run; they are consulted only when a rule is
questioned or changed. The worked example in `pymol-overview-fig` uses placeholder residue
numbers rather than data from an unpublished study.

## Citation

If these skills are useful in your work, a mention is appreciated:

> Khan, H. U. *Claude skills for scientific manuscript preparation*. GitHub repository.
> ORCID: [0000-0003-3342-7177](https://orcid.org/0000-0003-3342-7177)

## Licence

MIT — see [LICENSE](LICENSE). You are free to use, modify and redistribute these skills,
including commercially, provided the copyright notice is retained.
