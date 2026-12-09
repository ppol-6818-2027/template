# Replication package: your policy question

<!--
This file is your pair's replication package: what someone needs to remake
every table and figure in your slides and papers from nothing. Fill it in
from week 2 and keep it true as the project grows. Your agent may fill in
the run order, the map and the data section from the code; you check them.
-->

Partner One and Partner Two, PPOL 6818, Georgetown University, spring 2027.

## Data

- **American Community Survey microdata from IPUMS USA.** `R/download.R` downloads the extract through the IPUMS API (it needs an IPUMS key in `IPUMS_API_KEY`) into `data/ipums/`. The IPUMS terms do not allow sharing the data, so this repository holds none of it. Samples: *the ACS years*. Variables: *the list*.
- **The policy data map,** `data-map/policy.csv`: where and when the policy is in force, one row per *unit* and year, with the source of every value in its `source` column.
- **The survey,** from week 7: the KoboToolbox form, `week-07/form.xlsx`, and its codebook, `week-07/codebook.md`. The responses stay on KoboToolbox and are never committed.

Cite IPUMS USA in every paper that uses this extract. The course extract is IPUMS USA Version 16.0, and its citation reads:

> Steven Ruggles, Sarah Flood, Matthew Sobek, Daniel Backman, Grace Cooper, Julia A. Rivera Drew, Stephanie Richards, Renae Rodgers, Jonathan Schroeder, and Kari C.W. Williams. IPUMS USA: Version 16.0 [dataset]. Minneapolis, MN: IPUMS, 2025. https://doi.org/10.18128/D010.V16.0

If you download an extract of your own, the codebook IPUMS sends with it (the `.xml` file in `data/ipums/`) gives the citation for its version: use that one instead.

## Software

`run.R` writes the R version and every package it used into `exhibits/session-info.txt` at the end of each run. The course codespace (image `ghcr.io/ppol-6818-2027/course-image`) has them all installed.

## Run order

Run `run.R` from the top, in a fresh R session, from this folder. It runs, in order:

1. `R/download.R`: downloads the extract.
2. `R/prepare.R`: reads the people studied and merges the policy data map onto them.
3. `R/week-02.R`, `R/week-03.R`, and on: each week's tables and figures, into `exhibits/`.

Then `ppol6818::build_site()` builds the slides and papers into `docs/`.

## Exhibits and the scripts that make them

| Exhibit | Made by | Shown in |
|---------|---------|----------|
| `exhibits/week-02-table.md` | `R/week-02.R` | `slides/week-02.qmd` |
| `exhibits/week-02-figure.png` | `R/week-02.R` | `slides/week-02.qmd` |

## What is where

- You write `slides/` (one file a week, added as the week opens, and your two talks) and `papers/` (the registered report and the final paper, added in their weeks). Every sentence there is your own.
- Your agent writes `run.R`, the scripts in `R/`, and the tables and figures they save in `exhibits/`.
- `docs/` holds the PDFs of your slides and papers, as the build makes them. `_extensions/`, `_quarto.yml`, `AGENTS.md`, `CLAUDE.md` and `.Rprofile` belong to the course; do not edit them. Downloaded data go in `data/`, which Git ignores.
- `chats/` holds each partner's conversations with Claude Code or Codex about this project, one folder per partner named for their GitHub username. The course saves them there at every commit; do not edit them.
