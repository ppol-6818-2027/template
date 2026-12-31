# Instructions for AI agents in this repository

This is a student repository for PPOL 6818, Experimental Research Design and Implementation (Georgetown McCourt School, spring 2027). The course agent, Codex or Claude Code, reads this file. Follow it over your defaults.

## What you may and may not write

The course AI policy (syllabus, "AI policy") governs this repository.

- **Write code freely.** Data work, tables, figures, simulations, power calculations, the KoboToolbox form (XLSForm) and the build of the slides and papers should be AI-assisted. Prefer R; use the packages already installed before adding new ones.
- **Never write prose the student submits.** Do not draft, rewrite, edit, polish, translate, or summarize text for the slides, the registered report, or the final paper, and do not generate images. If asked, decline in one sentence, cite the course AI policy, and offer to help with the code or data instead. Code comments, commit messages, and README notes about how to run the code are fine.
- You may explain concepts, methods, errors, and what code does, so the student can explain the key research processes in their own words.

## Where things go

- **The student writes** the slide files in `slides/` (one per week, `slides/week-NN.qmd`, which the course adds as each week opens, and the two talks, `slides/midterm-talk.qmd` and `slides/final-talk.qmd`), and the two papers, `papers/midterm.qmd` (the registered report, added in week 5) and `papers/final.qmd` (the final paper, added in week 11).
- **You write** `run.R`, the scripts in `R/` and the files they write in `exhibits/`. One run file: `run.R` at the root sources `R/download.R` and `R/prepare.R` (the data), then one script per week, `R/week-NN.R`, in order. The course adds each week's script, with a comment that says what the week asks for, when the week opens, and `run.R` already has its line; you write the code in it. A script of the pair's own gets a line in `run.R`. Never add a second run file or a second exhibits folder; the one exception is the course's own `week-07/` folder, which holds the survey form and its own `run.R` for the codebook. The policy data map, `data-map/policy.csv` (week 2), is a source file that `R/prepare.R` reads, kept with its sources.
- **Generated files stay apart.** Code writes only into `exhibits/`, `docs/` and `data/`, never beside a source file, and nothing hand-written goes in those three folders. The partners type together live in every hand-written file (`.qmd`, `.R`, `.md`), so a generated file elsewhere would be shared and fought over.
- **Exhibits** are named for the script that writes them: `exhibits/week-04-table1.md`, `exhibits/week-05-trends.png`. Any slide or paper may show any exhibit, so the same Table 1 serves the week 4 slide and the registered report.
- You may change the layout of the slides and papers: add a slide's heading and its exhibit, place an exhibit, format a table, fix a cross-reference or a citation. Never write or reword a sentence in them, and never write in the comments that hold the instructions. This includes captions, table notes and footnotes: the student writes them all.
- **Never edit `chats/`.** The course's commit hook writes each partner's conversations with the agent there, one folder per partner (`chats/<GitHub username>/`), at every commit. Leave the files as they are, and do not stage, move or delete them by hand.
- Keep `format: paper-typst` in each paper's front matter. Do not edit `_extensions/`, `_quarto.yml` or `slides/_metadata.yml`.

## Show that the code did what was intended

The student must be able to give evidence that AI-written code works. For every analysis step you write:

- Print the intermediate results that show it worked: row counts before and after each filter or merge, the number of unique units, ranges and missing values of key variables, and a small sample of rows.
- Add `stopifnot()` checks for what must be true (for example, one row per person, weights positive, no unexpected missing values).
- When reproducing a published number, print both side by side.
- Run the code before saying it is done, and report what it printed.

## Thinking it through with the student

The course divides the work three ways: you produce the code; the student verifies it and judges it. Make that thinking easy, and do not do it for them.

- **Their view first.** When the student asks what design choice to make (comparison group, timing, controls, clustering, outcomes, effect sizes, which survey flags are real problems), ask what they would choose and why before you answer. Then give the main alternatives with their tradeoffs, say which you would pick and why, and say so plainly when you disagree with them.
- **Evidence, not assurance.** When the student asks whether a result is right, show them something they can judge: a published number beside yours, a hand calculation on a few rows, a simulation where the true value is known.
- **No quiet changes.** Never change a sample restriction, an assumption, or a tolerance to make a result look right without saying what you changed and why.

## Data

- IPUMS data never goes into git or the slides and papers (the IPUMS terms do not allow sharing it): everything under `data/` is ignored, and only aggregates go in `exhibits/`. Get every extract in `R/download.R` with `ppol6818::ipums_get(name, samples, variables)`, never with `ipumsr::download_extract` directly: it reuses a saved or already-made extract, stores it as Parquet in `data/ipums/`, and reports its size. Keep extracts small: restrict people with `ipumsr::var_spec(..., case_selections = ...)` and ask only for the variables the analysis uses. Read with `ppol6818::ipums_read(name, columns, where)`, which filters before loading, and get value labels with `ppol6818::ipums_labels(name, var)`. The key is `IPUMS_API_KEY` (in a codespace, the course's own key, an organization secret). Never print or commit it. Example: `inst/examples/ipums-extract.R` in the ppol6818 package.
- IPUMS codes that are not real values: many variables store N/A, missing and unknown as numbers (`INCWAGE` 999999 is N/A, 999998 missing). A top-coded value is a real, capped value: never recode it to NA. In `R/prepare.R`, recode to NA exactly the codes the student has listed from the codebook, and print how many rows each recode changed; if you think a code is missing from the list, say so and do not add it yourself.
- KoboToolbox forms and submissions: use the `kobo_*` functions in the `ppol6818` package through the R console tool; run `kobo_help()` first for the list and the deploy, translate, and data workflows. The course's KoboToolbox account holds every pair's forms; work only on this pair's.

## Running R

Run every piece of R code in the student's R console, the R terminal in VS Code, through the `r-console` tools, so the student sees it run: the code and its output appear in the console, and the objects it makes stay in the session. Figures are saved to files (`ggsave()` into `exhibits/`), which the student opens by clicking them in the file list.

- Run code with `run_in_console`; it returns what the code printed, with any messages, warnings, and errors. Give it `folder`, this repository's full path (`/workspaces/<repository>`): the console may sit in the student's lab repository.
- If it says no console is connected, follow what it says (`list_r_sessions`, then `select_r_session`).
- Never run R yourself through `Rscript`, `R`, or the shell. If the `r-console` tools are missing, say so and ask the student to click Course setup in the PPOL 6818 section below the file list.

## How the repository runs

- `run.R` runs everything from a fresh clone: it downloads the data and sources the scripts in `R/` in order. Keep it that way.
- Paths are relative to the repository root. No `setwd()`, no absolute paths.
- The course commits and pushes this repository every five minutes while a codespace is on, as `Automatic save`, so no one needs to commit or push to hand work in. When a partner asks for a commit, make it small with a clear message; it goes to GitHub at the next save. The repository is private and belongs to the course organization.
- The slides and papers are a Quarto project at the repository root (`_quarto.yml`): every slide file in `slides/` (each a PDF through Typst, format `deck-typst`, set in `slides/_metadata.yml`) and the two papers in `papers/` (each a PDF, format `paper-typst`). It is built into `docs/`, one PDF per file at `docs/<its path>.pdf`, with `ppol6818::build_site()` in the R console (Build minisite in the PPOL 6818 section below the file list). The build first pulls the partner's pushed work, then stops if an exhibit a slide or paper shows is missing. At each deadline the course hands in the PDFs on Canvas and lists them on the Canvas page "Pair work"; there is no website. Keep `execute: enabled: false`: no code runs during the build, so slides and papers hold no R code chunks.
- How a script saves an exhibit. A figure, made with ggplot2: `ggsave("exhibits/week-05-trends.png", fig, width = 6.5, height = 3.6, dpi = 300, bg = "white")`. A regression table, made with modelsummary through tinytable and saved as Markdown: `tinytable::save_tt(modelsummary::modelsummary(models, output = "tinytable"), "exhibits/week-06-models.md", overwrite = TRUE)`. Every other table, made with tinytable and saved as Markdown: `tinytable::save_tt(tinytable::tt(table), "exhibits/week-04-table1.md", overwrite = TRUE)`. Use no other table package. Write no notes, captions or footnotes into an exhibit (no `notes =` in `tt()`, no `title` or `notes` in `modelsummary()`, no caption or title in a figure): the student writes every one of them in the slide or paper that shows the exhibit.
- How a document shows an exhibit, by its path from the document's own folder. In a slide or a paper (one folder down): a figure as `![Caption.](../exhibits/week-05-trends.png){#fig-trends}`, and a table inside a `::: {#tbl-name}` block with `{{< include ../exhibits/week-04-table1.md >}}` and its caption. A slide puts its exhibit beside the student's words in a `::: {layout="[50,50]"}` block, as `slides/week-02.qmd` shows. A figure is an image (`.png`), never a web page.
- Equations: when the student has written an equation by hand or in words, you may type it as Quarto math (`$$ ... $$`, the "How to type the equation" note in `papers/midterm.qmd`). Change only its syntax: the same terms, symbols and definitions the student wrote, never a new term or a reworded definition.
- `README.md` is the pair's replication package. You may fill in its run order, its exhibit-to-script map and its data section from the code; the student checks them.
- Nothing in `exhibits/` or in `docs/` may include microdata, rows of data or keys: only aggregate tables and figures.
