# Run everything in this repository from a fresh clone.
# Data is downloaded here, with your own IPUMS key, and never committed.

dir.create("data", showWarnings = FALSE)

# 0. Demo on built-in data (before any download, works on a fresh clone)
source("R/00-demo.R")
source("R/00-demo-3d.R")

# 1. Download data (example: see ppol6818's inst/examples/ipums-extract.R)
# source("R/01-download.R")

# 2. Build the analysis data
# source("R/02-build.R")

# 3. Tables and figures
# source("R/03-exhibits.R")

# Last: the outside checks, one PASS or FAIL line each (see R/99-checks.R)
source("R/99-checks.R")
