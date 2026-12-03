# Your pair's project

This is the repository you and your partner share for the whole term. Everything you hand in for the project lives here. What you have pushed to GitHub by each Sunday deadline is your submission; the course hands it in on Canvas for you.

## What is where

You write in four places:

- `index.qmd` is your landing page, the front page of your public website.
- `slides/` holds your slides: one file for each week, such as `slides/week-02.qmd`, and later your two talks, `slides/midterm-talk.qmd` and `slides/final-talk.qmd`.
- `papers/midterm.qmd` is your registered report, the plan you hand in at the mid-term.
- `papers/final.qmd` is your final paper.

Every sentence in those files is your own. Your agent writes the code:

- `run.R` is the one run file. It runs every script in `R/` in order and remakes every table and figure from nothing.
- `R/` holds those scripts: `R/download.R` and `R/prepare.R` for the data, then one script for each week, such as `R/week-02.R`.
- `exhibits/` holds every table and figure the scripts make. Your slides, your landing page and both papers all take their tables and figures from here.

You never edit the rest: `docs/` is your built website, and `site/`, `_extensions/`, `_quarto.yml`, `AGENTS.md`, `CLAUDE.md` and `.Rprofile` belong to the course. Downloaded data go in `data/`, which never leaves your codespace.

## Every week, in this order

1. **Bring in your partner's work.** In Source Control, click the three dots beside your pair repository and choose Pull.
2. **Read the week's sheet.** It is in your lab repository, in `week-NN/instructions.pdf`, and on Canvas. Its Assignment section says what your pair does this week.
3. **Ask your agent for the week's code.** It goes in `R/week-NN.R` with a line in `run.R`. Then ask the agent to run `run.R` from the top. It must finish with no error.
4. **Check the tables and figures yourself.** Click each new file in `exhibits/` to open it. The week's Verification and judgment questions say what to check.
5. **Write your words.** Your two slides go in `slides/week-NN.qmd`, and some weeks also add a section to a paper (the table below says which).
6. **Build the website.** Click Build minisite in the PPOL 6818 section, below the file list. Open the new PDF in `docs/` to look at it.
7. **Commit and push.** In Source Control, click the plus beside each changed file, type a short message, click Commit, then Sync Changes. Nothing counts until it is pushed.

## What you hand in, week by week

| Week | You write | Your agent writes | What is handed in |
|------|-----------|-------------------|-------------------|
| 2 | `index.qmd` (your policy and the ideal experiment), `slides/week-02.qmd` | `data-map/policy.csv`, `R/download.R`, `R/prepare.R`, `R/week-02.R` | your week 2 slides |
| 3 | `slides/week-03.qmd` | `R/week-03.R` | your week 3 slides |
| 4 | `index.qmd` (your estimating equation), `slides/week-04.qmd` | `R/week-04.R` | your week 4 slides |
| 5 | `papers/midterm.qmd` (your design memo), `slides/week-05.qmd` | `R/week-05.R` | your week 5 slides and your report |
| 6 | `papers/midterm.qmd` (your registered report), `slides/midterm-talk.qmd` (five slides), `index.qmd` | nothing new | your mid-term talk and your report |
| 7 | `papers/final.qmd` (survey section), `slides/week-07.qmd` | `survey/form.xlsx`, `R/week-07.R` | your week 7 slides and your paper |
| 8 | `papers/final.qmd` (survey checks), `slides/week-08.qmd` | `R/week-08.R` | your week 8 slides and your paper |
| 9 | `papers/midterm.qmd` (a dated amendment: power), `slides/week-09.qmd` | `R/week-09.R` | your week 9 slides and your report |
| 10 | `papers/midterm.qmd` (a dated amendment: analysis plan), `slides/week-10.qmd` | `R/week-10.R` | your week 10 slides and your report |
| 11 | `papers/final.qmd` (preliminary results), `slides/week-11.qmd` | `R/week-11.R` | your week 11 slides and your paper |
| 12 | `slides/final-talk.qmd` | fixes from your code audit | your final talk |
| 13 and 14 | `papers/final.qmd` | anything the paper still needs | your draft paper, then your final paper |

Each week's slide file appears in `slides/` when its week opens, with a note at the top that says what goes on it.

## Typing together

You and your partner can type in the same file at the same time, as in a shared document. Every file you or your agent write by hand is shared this way: your landing page, your slides, your papers, `run.R` and the scripts in `R/`. Files the code makes are never shared live, because each of you makes them again by running `run.R` or building the website: the tables and figures in `exhibits/`, the website in `docs/`, and the data in `data/`. Those move through Pull and Sync Changes.

## Your website

Only `docs/` is public, at `https://ppol-6818-2027.github.io/<your repository name>/`. It shows your landing page, your slides, your registered report and your final paper. Only tables and figures of totals and averages go in `exhibits/`, never rows of data.
