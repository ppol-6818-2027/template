# The exhibits for the final paper, final/final.qmd.
# The root run.R runs this file. Paths start at the repository root.
#
# Save each table and figure into final/exhibits/, and show it in
# final.qmd by its path from this folder. A figure, made with ggplot2:
#   fig <- ggplot(...) + ...
#   ggsave("final/exhibits/figure1.png", fig, width = 6.5, height = 3.6,
#          dpi = 300, bg = "white")
# shown with
#   ![Your caption.](exhibits/figure1.png){#fig-design}
# A table, made with tinytable and saved as Markdown, with a note that says
# what each number is and the source:
#   tinytable::save_tt(tinytable::tt(table1, notes = "What each number is, and the source."),
#                      "final/exhibits/table1.md", overwrite = TRUE)
# shown with
#   ::: {#tbl-balance}
#   {{< include exhibits/table1.md >}}
#
#   Your caption.
#   :::
# Only aggregates go in exhibits/, never rows of data.

dir.create("final/exhibits", showWarnings = FALSE)
