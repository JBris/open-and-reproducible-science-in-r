withr::with_dir(
  here::here(),
  source("pipelines/workshop_support.R", local = TRUE)
)
output_dir <- workshop_output_dir()
result <- read.csv(
  here::here(output_dir, "meta-summary.csv"),
  colClasses = c(data_version = "character")
)
selected_version <- trimws(readLines(
  here::here(output_dir, "analysis-data-version.txt")
))

testthat::test_that("the full dataset contributes 29 studies", {
  testthat::expect_equal(result$studies, 29)
})

testthat::test_that("the summary records the selected data version", {
  testthat::expect_identical(result$data_version, selected_version)
})

testthat::test_that("the pooled correlation is finite and between -1 and 1", {
  testthat::expect_true(is.finite(result$pooled_r))
  testthat::expect_gte(result$pooled_r, -1)
  testthat::expect_lte(result$pooled_r, 1)
})

testthat::test_that("the pooled correlation is inside its confidence interval", {
  testthat::expect_gte(result$pooled_r, result$ci_lower)
  testthat::expect_lte(result$pooled_r, result$ci_upper)
})

testthat::test_that("the pooled correlation and interval reproduce the REML reference", {
  reference <- read.csv(here::here(
    "pipelines", "exercise", "reference", "meta-summary.csv"
  ))
  statistics <- c("pooled_r", "ci_lower", "ci_upper")
  testthat::expect_equal(
    result[statistics],
    reference[statistics],
    tolerance = 1e-6
  )
})
