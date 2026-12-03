# Week 2: the code for this week's exhibits. The week 2 sheet (Assignment)
# says what they are. run.R runs this file, after R/download.R and
# R/prepare.R, so it can use the data they make. Paths start at the
# repository root.
#
# Save each exhibit into exhibits/, its name starting with week-02-.
# A figure, made with ggplot2:
#   ggsave("exhibits/week-02-figure.png", fig, width = 6.5, height = 3.6,
#          dpi = 300, bg = "white")
# A table, made with tinytable and saved as Markdown:
#   tinytable::save_tt(tinytable::tt(table), "exhibits/week-02-table.md",
#                      overwrite = TRUE)
# The code writes the exhibit only: no title on a figure and no note in a
# table. You write every caption, note and footnote in the slide or paper
# that shows it. Only aggregates go in exhibits/, never rows of data.
