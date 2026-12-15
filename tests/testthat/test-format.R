
test_that("format_num_d3() creates a JS function with locale", {
  fun <- format_num_d3(",.0f", prefix = "$", suffix = " k")
  expect_s3_class(fun, "JS_EVAL")
  expect_match(fun, "d3_format_locale")
  expect_match(fun, ",\\.0f")
  expect_match(fun, '"$" + fmt(value) + " k"', fixed = TRUE)
  # locale and formatter are created once
  expect_match(fun, "^\\(function\\(\\) \\{var fmt = d3_format_locale\\(")

  fun <- format_num_d3(".1%", locale = "fr-FR")
  expect_match(fun, "decimal", fixed = TRUE)
})

test_that("format_num_d3() checks locale", {
  expect_error(format_num_d3(".1f", locale = "xx-XX"), "Invalid D3 locale")
})

test_that("format_date_dayjs() / format_datetime_dayjs()", {
  fun <- format_date_dayjs("DD MMM YYYY", locale = "fr")
  expect_s3_class(fun, "JS_EVAL")
  expect_match(fun, 'locale("fr")', fixed = TRUE)
  expect_match(fun, "DD MMM YYYY")

  fun <- format_datetime_dayjs("HH:mm", tz = "Europe/Paris")
  expect_match(fun, 'tz("Europe/Paris")', fixed = TRUE)

  expect_identical(format_datetime_dayjs("HH:mm"), format_date_dayjs("HH:mm"))
})

test_that("label_format_date() / label_format_datetime()", {
  fun <- label_format_date("YYYY")
  expect_s3_class(fun, "JS_EVAL")
  expect_match(fun, "3600 \\* 24 \\* 1000")
  fun <- label_format_datetime("YYYY", tz = "UTC")
  expect_match(fun, "num \\* 1000")
  expect_match(fun, 'tz("UTC")', fixed = TRUE)
  # JS function are used as is
  expect_match(label_format_date(JS("d => d")), "const fun = d => d;", fixed = TRUE)

  expect_error(label_format_date(1), "character or a JS")
  expect_error(label_format_datetime(1), "character or a JS")
})

test_that("strings are escaped in JS code", {
  fun <- format_num_d3(".0f", suffix = " d'euros")
  expect_match(fun, '" d\'euros"', fixed = TRUE)
  fun <- format_date_dayjs("[Week] w", prefix = 'a "quoted" prefix')
  expect_match(fun, '"a \\"quoted\\" prefix"', fixed = TRUE)
})

test_that("label functions are created once", {
  expect_match(vchartr:::label_format_num(".1f", "y"), "^\\(function\\(\\) \\{")
  expect_match(label_format_date("YYYY"), "^\\(function\\(\\) \\{")
  expect_match(label_format_datetime("YYYY"), "^\\(function\\(\\) \\{")
})
