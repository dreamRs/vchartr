
test_that("v_bar with ymin/ymax creates range bars", {
  vc <- vchart(meteo_paris) %>%
    v_bar(aes(month, ymin = temperature_min, ymax = temperature_max))
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$type, "rangeColumn")
  expect_identical(serie$yField, c("ymin", "ymax"))
  expect_identical(serie$xField, "x")
  expect_null(serie$stack)
  expect_identical(serie$name, "temperature_min/temperature_max")

  # horizontal
  vc <- vchart(meteo_paris) %>%
    v_bar(aes(month, ymin = temperature_min, ymax = temperature_max), direction = "horizontal")
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$xField, c("ymin", "ymax"))
  expect_identical(serie$yField, "x")

  # classic bar still works
  vc <- vchart(meteo_paris) %>% v_bar(aes(month, precipitation))
  expect_identical(vc$x$specs$series[[1]]$type, "bar")
})

test_that("Gantt chart: dates on value axis", {
  tasks <- data.frame(
    task = c("A", "B"),
    start = as.Date(c("2025-01-06", "2025-01-27")),
    end = as.Date(c("2025-01-24", "2025-03-14")),
    team = c("x", "y")
  )
  vc <- vchart(tasks) %>%
    v_bar(aes(task, ymin = start, ymax = end, fill = team), direction = "horizontal")
  serie <- vc$x$specs$series[[1]]
  # fill doesn't split categories for range bars
  expect_identical(serie$yField, "x")
  values <- vc$x$specs$data[[1]]$values
  expect_type(values$ymin, "double")
  expect_equal(values$ymin, as.numeric(tasks$start))
  axes <- vc$x$specs$axes
  bottom <- axes[[which(vapply(axes, function(a) identical(a$orient, "bottom"), logical(1)))]]
  expect_identical(bottom$type, "linear")
  expect_s3_class(bottom$label$formatMethod, "JS_EVAL")
  # values formatted in tooltip
  expect_s3_class(vc$x$specs$tooltip$mark$content$value, "JS_EVAL")

  # datetime
  tasks$start <- as.POSIXct(tasks$start, tz = "Europe/Paris")
  tasks$end <- as.POSIXct(tasks$end, tz = "Europe/Paris")
  vc <- vchart(tasks) %>%
    v_bar(aes(task, ymin = start, ymax = end), direction = "horizontal")
  expect_equal(vc$x$specs$data[[1]]$values$ymax, as.numeric(tasks$end))
})

test_that("date scale on x axis keeps dimension tooltip", {
  vc <- vchart(temperatures) %>%
    v_line(aes(date, average))
  expect_s3_class(vc$x$specs$tooltip$dimension$title$value, "JS_EVAL")
})

test_that("v_funnel works", {
  df <- data.frame(step = c("a", "b", "c"), n = c(100, 50, 10))
  vc <- vchart(df) %>% v_funnel(aes(step, n))
  expect_identical(vc$x$specs$type, "funnel")
  expect_identical(vc$x$specs$categoryField, "x")
  expect_identical(vc$x$specs$valueField, "y")
  expect_false(vc$x$specs$isTransform)
  expect_identical(vc$x$specs$outerLabel$position, "left")
  expect_false(vc$x$specs$legends[[1]]$visible)
  expect_true(vc$x$default_palette)

  vc <- vchart(df) %>% v_funnel(aes(step, n), transform = TRUE, orient = "left", shape = "rect")
  expect_true(vc$x$specs$isTransform)
  expect_true(vc$x$specs$transformLabel$visible)
  expect_identical(vc$x$specs$outerLabel$position, "top")
  expect_identical(vc$x$specs$shape, "rect")

  vc <- vchart(df) %>% v_funnel(aes(step, n), label = list(visible = FALSE))
  expect_false(vc$x$specs$label$visible)

  expect_error(vchart(df) %>% v_funnel(aes(step)))
})

test_that("v_rose works", {
  vc <- vchart(meteo_paris) %>% v_rose(aes(month, precipitation))
  expect_identical(vc$x$specs$type, "rose")
  expect_identical(vc$x$specs$categoryField, "x")
  expect_identical(vc$x$specs$seriesField, "x")
  expect_false(vc$x$specs$stack)

  df <- data.frame(x = rep(c("a", "b"), 2), y = 1:4, g = rep(c("u", "v"), each = 2))
  vc <- vchart(df) %>% v_rose(aes(x, y, fill = g))
  expect_true(vc$x$specs$stack)
  expect_identical(vc$x$specs$seriesField, "fill")
  vc <- vchart(df) %>% v_rose(aes(x, y, fill = g), stack = FALSE)
  expect_identical(vc$x$specs$categoryField, c("x", "fill"))

  expect_error(vchart(df) %>% v_rose(aes(x)))
})

test_that("v_liquid works", {
  vc <- vchart() %>% v_liquid(aes(y = 0.654))
  expect_identical(vc$x$specs$type, "liquid")
  expect_identical(vc$x$specs$valueField, "y")
  expect_identical(vc$x$specs$maskShape, "circle")
  expect_identical(vc$x$specs$indicator$title$style$text, "65.4%")

  vc <- vchart() %>% v_liquid(aes(y = 0.5), label = "Half", shape = "drop")
  expect_identical(vc$x$specs$indicator$title$style$text, "Half")
  expect_identical(vc$x$specs$maskShape, "drop")

  vc <- vchart() %>% v_liquid(aes(y = 0.5), label = FALSE)
  expect_null(vc$x$specs$indicator)

  expect_warning(vchart(data.frame(v = c(0.1, 0.2))) %>% v_liquid(aes(y = v)))
  expect_error(vchart() %>% v_liquid(aes(x = 0.5)))
})
