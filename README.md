# Claude Skills for Scientific Research

Custom skills for [Claude](https://claude.ai). I built them to support my research on acellular Wharton's jelly as a cell culture supplement. They cover manuscript writing, protein–protein docking analysis, statistics and publication-quality figures.

## What is a skill?

A skill is a folder of instructions, plus any reference files and scripts it needs, that teaches Claude how to do one specialised task well. Each folder in this repository is one complete skill.

## Skills in this repository

| Skill | What it does |
|---|---|
| `scientific-writing` | Writes, refines and reviews biomedical manuscript sections (Introduction, Methods, Results, Discussion, Abstract) to high-impact journal standards. |
| `docking-analysis` | Analyses HADDOCK protein–protein docking runs: cluster ranking, scores, RMSDs, energy terms and interface checks. It produces decisions and tables, not prose. |
| `bar-chart-generator` | Runs descriptive statistics, one-way ANOVA and Bonferroni post-hoc tests in R, and draws publication-quality bar charts with significance brackets. |
| `figure-assembly` | Assembles multi-panel publication figures from PyMOL, PDBsum, PROCHECK, HADDOCK and R panels. |
| `pymol-overview-fig` | Generates PyMOL scripts for cartoon and surface overview figures of docked protein complexes. |

## Using a skill

1. Download the skill's folder.
2. Compress it into a `.zip` file.
3. Upload it in Claude's skills settings.

## Author

**Haleema Usman Khan**
Pakistan
ORCID: [0000-0003-3342-7177](https://orcid.org/0000-0003-3342-7177)

## Copyright

© 2026 Haleema Usman Khan. All rights reserved.

This repository is public so the skills can be viewed. No license is granted to copy, modify or redistribute them. Please contact the author to ask about reuse.
