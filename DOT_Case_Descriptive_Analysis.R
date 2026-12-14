data_path <- "Project.csv"
dot_data <- read.csv(data_path, check.names = FALSE)

percent_under_21 <- dot_data[["Percent Under 21"]]
fatal_accidents <- dot_data[["Fatal Accidents per 1000"]]

mode_value <- function(x) {
  frequencies <- table(x)
  if (max(frequencies) == 1) {
    NA_real_
  } else {
    as.numeric(names(frequencies)[frequencies == max(frequencies)][1])
  }
}

summary_row <- function(x) {
  quartiles <- quantile(x, probs = c(0.25, 0.5, 0.75), names = FALSE)
  c(
    Count = length(x),
    Minimum = min(x),
    "1st Quartile" = quartiles[1],
    Median = quartiles[2],
    Mean = mean(x),
    "3rd Quartile" = quartiles[3],
    Maximum = max(x),
    "Standard Deviation" = sd(x),
    Range = diff(range(x)),
    Mode = mode_value(x)
  )
}

descriptive_statistics <- data.frame(
  Statistic = c(
    "Count", "Minimum", "1st Quartile", "Median", "Mean",
    "3rd Quartile", "Maximum", "Standard Deviation", "Range", "Mode"
  ),
  "Percent Under 21" = summary_row(percent_under_21),
  "Fatal Accidents per 1000" = summary_row(fatal_accidents),
  check.names = FALSE,
  row.names = NULL
)

write.csv(
  descriptive_statistics,
  "DOT_Case_Descriptive_Statistics.csv",
  row.names = FALSE
)

svg("DOT_Case_Scatter_Diagram.svg", width = 8, height = 5)
par(mar = c(5, 5, 4, 2) + 0.1)
plot(
  percent_under_21,
  fatal_accidents,
  pch = 19,
  col = "steelblue",
  main = "Fatal Accidents versus Licensed Drivers Under Age 21",
  xlab = "Percent of Licensed Drivers Under Age 21",
  ylab = "Fatal Accidents per 1000 Licenses"
)
grid(col = "gray85")
fit <- lm(fatal_accidents ~ percent_under_21)
abline(fit, col = "darkred", lwd = 2)
dev.off()

cat(sprintf(
  "Pearson correlation: %.4f\n",
  cor(percent_under_21, fatal_accidents)
))

regression <- lm(fatal_accidents ~ percent_under_21)
regression_summary <- summary(regression)

regression_results <- data.frame(
  Term = c("(Intercept)", "Percent Under 21"),
  Estimate = coef(regression),
  "Standard Error" = regression_summary$coefficients[, "Std. Error"],
  "t Statistic" = regression_summary$coefficients[, "t value"],
  "p Value" = regression_summary$coefficients[, "Pr(>|t|)"],
  check.names = FALSE,
  row.names = NULL
)
write.csv(
  regression_results,
  "DOT_Case_Regression_Coefficients.csv",
  row.names = FALSE
)

confidence_intervals <- confint(regression)
model_diagnostics <- data.frame(
  Statistic = c(
    "Observations",
    "Intercept",
    "Intercept 95% CI Lower",
    "Intercept 95% CI Upper",
    "Slope",
    "Slope 95% CI Lower",
    "Slope 95% CI Upper",
    "R-squared",
    "Adjusted R-squared",
    "Residual Standard Error",
    "F Statistic",
    "Regression Degrees of Freedom",
    "Residual Degrees of Freedom",
    "Model p Value",
    "Pearson Correlation"
  ),
  Value = c(
    nrow(dot_data),
    coef(regression)[["(Intercept)"]],
    confidence_intervals["(Intercept)", 1],
    confidence_intervals["(Intercept)", 2],
    coef(regression)[["percent_under_21"]],
    confidence_intervals["percent_under_21", 1],
    confidence_intervals["percent_under_21", 2],
    regression_summary$r.squared,
    regression_summary$adj.r.squared,
    regression_summary$sigma,
    regression_summary$fstatistic[["value"]],
    regression_summary$fstatistic[["numdf"]],
    regression_summary$fstatistic[["dendf"]],
    pf(
      regression_summary$fstatistic[["value"]],
      regression_summary$fstatistic[["numdf"]],
      regression_summary$fstatistic[["dendf"]],
      lower.tail = FALSE
    ),
    cor(percent_under_21, fatal_accidents)
  )
)
write.csv(
  model_diagnostics,
  "DOT_Case_Regression_Diagnostics.csv",
  row.names = FALSE
)
