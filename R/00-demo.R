# Demo pipeline on built-in data: regression and figure.
# Works on a fresh clone, before any IPUMS data is downloaded.

## ---- Data ----
dat <- mtcars[, c("mpg", "wt")]

cat("Rows:", nrow(dat), "\n")
cat("Range mpg:", range(dat$mpg), "\n")
cat("Range wt :", range(dat$wt), " (1000 lb)\n")

# One row per car, no missing values, sensible positive ranges
stopifnot(nrow(dat) == 32)
stopifnot(all(complete.cases(dat)))
stopifnot(all(dat$wt > 0), all(dat$mpg > 0))

## ---- Regression ----
fit <- lm(mpg ~ wt, data = dat)

cat("\n")
print(summary(fit))

# If R reports the slope correctly, it must fall inside these bounds
stopifnot(coef(fit)[["wt"]] < -5, coef(fit)[["wt"]] > -7)
stopifnot(unname(fit$df.residual) == 30)

## ---- Figure ----
suppressPackageStartupMessages(library(ggplot2))

dir.create("output/figs", showWarnings = FALSE, recursive = TRUE)

p <- ggplot(dat, aes(wt, mpg)) +
  geom_smooth(method = "lm", formula = y ~ x,
              color = "#0072B2", fill = "#0072B2", alpha = 0.15, linewidth = 0.9) +
  geom_point(shape = 16, color = "#262626", size = 1.8) +
  scale_y_continuous(limits = c(0, NA), breaks = seq(0, 40, 10)) +
  scale_x_continuous(breaks = seq(1, 5.5, 0.5)) +
  labs(x = "Weight (1,000 lb)",
       y = "Fuel efficiency (mpg)") +
  theme_classic(base_size = 12)

ggsave("output/figs/demo-regression.pdf", p, width = 6.5, height = 4.5)
ggsave("output/figs/demo-regression.png", p, width = 6.5, height = 4.5, dpi = 300)

cat("Wrote output/figs/demo-regression.pdf and .png\n")
