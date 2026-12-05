# Demo pipeline on built-in data: 3-D scatter with an OLS regression plane.
# Works on a fresh clone, before any IPUMS data is downloaded.

suppressPackageStartupMessages(library(scatterplot3d))

## ---- Data ----
dat <- mtcars[, c("mpg", "wt", "hp")]

cat("Rows:", nrow(dat), "\n")
cat("Range mpg:", range(dat$mpg), "\n")
cat("Range wt :", range(dat$wt), " (1000 lb)\n")
cat("Range hp :", range(dat$hp), "\n")

# One row per car, no missing values, sensible positive ranges
stopifnot(nrow(dat) == 32)
stopifnot(all(complete.cases(dat)))
stopifnot(all(dat$wt > 0), all(dat$hp > 0), all(dat$mpg > 0))

## ---- Regression (plane over wt and hp) ----
fit3d <- lm(mpg ~ wt + hp, data = dat)

cat("\n")
print(summary(fit3d))

# If R reports the coefficients correctly, they must fall inside these bounds
# (both effects reduce efficiency; the slope on weight is milder here than in
# the model without horsepower, so the bounds are looser than in 00-demo.R)
stopifnot(coef(fit3d)[["wt"]] < -1, coef(fit3d)[["wt"]] > -5)
stopifnot(coef(fit3d)[["hp"]] < -0.001, coef(fit3d)[["hp"]] > -0.1)
stopifnot(unname(fit3d$df.residual) == 29)

cat("\nPlane: mpg =",
    round(coef(fit3d)[["(Intercept)"]], 2), "-",
    round(-coef(fit3d)[["wt"]], 2), "* wt -",
    round(-coef(fit3d)[["hp"]], 3), "* hp\n")

## ---- Figure (drawn once, saved for each device) ----
mgp3d <- function() {
  s3d <- scatterplot3d(
    dat$wt, dat$hp, dat$mpg,
    xlab = "Weight (1,000 lb)",
    ylab = "Gross horsepower",
    zlab = "Fuel efficiency (mpg)",
    color = "#262626",
    pch = 16,
    grid = TRUE,
    box = FALSE,
    zlim = c(0, 35), # includes plane whose lowest box corner is at ~5 mpg
    angle = 55,
    main = "mtcars: efficiency vs. weight and horsepower"
  )

  # Translucent blue plane + solid grid lines; plane fits inside the box
  # because zlim starts at 0 (see scatterplot3d call below).
  # NOTE: plane colors belong in polygon_args; styling passes via ... to segments
  s3d$plane3d(fit3d,
              draw_polygon = TRUE, draw_lines = TRUE,
              lty = "solid", lty.box = "solid",
              polygon_args = list(col = "#0072B216", border = NA),
              col = "#0072B2", lwd = 0.8)
  # Fitted values lie exactly on the plane; visualize them as projections
  points(s3d$xyz.convert(dat$wt, dat$hp, fitted.values(fit3d)),
         pch = 16, color = "#0072B2", cex = 0.5)

  invisible(s3d)
}

dir.create("output/figs", showWarnings = FALSE, recursive = TRUE)

g <- mgp3d() # shown live in the Plots pane

pdf("output/figs/demo-regression-3d.pdf", width = 7, height = 5.5)
mgp3d()
dev.off()

png("output/figs/demo-regression-3d.png", width = 7, height = 5.5,
    units = "in", res = 300)
mgp3d()
dev.off()

cat("Wrote output/figs/demo-regression-3d.pdf and .png\n")
