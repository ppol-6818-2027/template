# The one run file for this repository. It rebuilds every table and figure
# from a fresh clone: run it from the top, in a fresh R session, from this
# folder:
#   source("/workspaces/project-pairNN/run.R", chdir = TRUE)
# (with your pair's number), or ask your agent to run it.
#
# Each line below runs one script in R/. A new script gets a line here, in
# the week it is written; remove the # at the start of a line to turn it on.
# Every table and figure lands in exhibits/, which your slides, your landing
# page and your two papers all show. Only aggregates go there, never rows of
# data: exhibits/ is published with the minisite.

dir.create("data", showWarnings = FALSE)      # downloaded data; never committed
dir.create("exhibits", showWarnings = FALSE)  # every table and figure

# Data (week 2): download the ACS extract, then merge the policy onto it
# source("R/download.R")
# source("R/prepare.R")

# Each week's tables and figures, for that week's slides and the papers
# source("R/week-02.R")   # the policy data map: table and map
# source("R/week-03.R")   # causal diagram and simulation
# source("R/week-04.R")   # Table 1 and the pre-trend plot
# source("R/week-05.R")   # outcome trends, map and sample table
# source("R/week-07.R")   # the survey form
# source("R/week-08.R")   # survey checks and the recode check
# source("R/week-09.R")   # power by simulation
# source("R/week-10.R")   # outcome hierarchy and multiple testing
# source("R/week-11.R")   # preliminary results

# Then build the minisite: Build minisite in the PPOL 6818 section, or
# ppol6818::build_site() in the R console. Commit and push docs/ with it.
