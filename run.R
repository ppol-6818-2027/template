# The one run file for this repository. It remakes every table and figure
# from a fresh clone: run it from the top, in a fresh R session, from this
# folder:
#   source("/workspaces/project-pairNN/run.R", chdir = TRUE)
# (with your pair's number), or ask your agent to run it.
#
# It downloads the data, prepares it, then runs each week's script in R/.
# The course adds a week's script, R/week-NN.R, when that week opens, and
# its line below runs from then on: nothing here needs switching on. A new
# script of your own gets a line here, in the order it must run. Every table
# and figure lands in exhibits/, which your slides, your landing page and
# your two papers all show. The code writes the exhibits only; you write
# every note, caption and footnote where the exhibit is shown. Only
# aggregates go in exhibits/, never rows of data.

dir.create("data", showWarnings = FALSE)      # downloaded data; never committed
dir.create("exhibits", showWarnings = FALSE)  # every table and figure

# Runs a week's script once the course has added it.
week <- function(script) if (file.exists(script)) source(script)

# The data (week 2): download the ACS extract, then merge your policy onto it
source("R/download.R")
source("R/prepare.R")

# Each week's tables and figures, for that week's slides and your papers
week("R/week-02.R")   # the policy data map: a table and a map or timeline
week("R/week-03.R")   # the causal diagram and the simulation
week("R/week-04.R")   # the design's first exhibits
week("R/week-05.R")   # outcome trends, the map and the sample table
week("R/week-07.R")   # the survey form
week("R/week-08.R")   # the recode and the survey checks
week("R/week-09.R")   # power by simulation
week("R/week-10.R")   # the outcome hierarchy and multiple testing
week("R/week-11.R")   # preliminary results and robustness

# The R version and packages this run used, for your replication package
# (README.md)
writeLines(capture.output(sessionInfo()), "exhibits/session-info.txt")

# Then build the minisite: Build minisite in the PPOL 6818 section, or
# ppol6818::build_site() in the R console. Commit and push docs/ with it.
