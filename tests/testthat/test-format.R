
test_that("format_num_d3() creates a JS function with locale", {
  fun <- format_num_d3(",.0f", prefix = "$", suffix = " k")
  expect_s3_class(fun, "JS_EVAL")
  expect_match(fun, "d3_format_locale")
  expect_match(fun, ",\\.0f")
  expect_match(fun, "'\\$'")
  expect_match(fun, "' k'")

  fun <- format_num_d3(".1%", locale = "fr-FR")
  expect_match(fun, "decimal", fixed = TRUE)
})

test_that("format_num_d3() checks locale", {
  expect_error(format_num_d3(".1f", locale = "xx-XX"), "Invalid D3 locale")
})

test_that("format_date_dayjs() / format_datetime_dayjs()", {
  fun <- format_date_dayjs("DD MMM YYYY", locale = "fr")
  expect_s3_class(fun, "JS_EVAL")
  expect_match(fun, "locale\\('fr'\\)")
  expect_match(fun, "DD MMM YYYY")

  fun <- format_datetime_dayjs("HH:mm", tz = "Europe/Paris")
  expect_match(fun, "tz\\('Europe/Paris'\\)")

  expect_identical(format_datetime_dayjs("HH:mm"), format_date_dayjs("HH:mm"))
})

test_that("label_format_date() / label_format_datetime()", {
  fun <- label_format_date("YYYY")
  expect_s3_class(fun, "JS_EVAL")
  expect_match(fun, "3600 \\* 24 \\* 1000")
  fun <- label_format_datetime("YYYY", tz = "UTC")
  expect_match(fun, "num \\* 1000")
  expect_match(fun, "tz\\('UTC'\\)")
  # JS function are used as is
  expect_match(label_format_date(JS("d => d")), "const fun = d => d;", fixed = TRUE)

  expect_error(label_format_date(1), "character or a JS")
  expect_error(label_format_datetime(1), "character or a JS")
})
