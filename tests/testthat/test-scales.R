
mpg <- ggplot2::mpg

# Date / datetime ---------------------------------------------------------

test_that("v_scale_x_date() date_breaks as number, string or vector", {
  vc <- vchart(dates_df()) %>% v_line(aes(date, value))

  axis <- get_axis(v_scale_x_date(vc, date_breaks = 5), "bottom")
  expect_match(axis$tick$tickMode, as.character(as.numeric(as.Date("2024-01-01"))))

  axis <- get_axis(v_scale_x_date(vc, date_breaks = "1 month"), "bottom")
  expect_match(axis$tick$tickMode, as.character(as.numeric(as.Date("2024-02-01"))))

  # regression: vector of breaks was ignored
  breaks <- as.Date(c("2024-02-15", "2024-03-15"))
  axis <- get_axis(v_scale_x_date(vc, date_breaks = breaks), "bottom")
  expect_match(axis$tick$tickMode, as.character(as.numeric(breaks[1])))
  expect_match(axis$tick$tickMode, as.character(as.numeric(breaks[2])))

  axis <- get_axis(v_scale_x_date(vc, date_breaks = c("2024-02-15", "2024-03-15")), "bottom")
  expect_match(axis$tick$tickMode, as.character(as.numeric(breaks[1])))
})

test_that("v_scale_x_date() min, max, name and labels", {
  vc <- vchart(dates_df()) %>%
    v_line(aes(date, value)) %>%
    v_scale_x_date(
      name = "Date",
      min = "2024-01-10",
      max = as.Date("2024-02-10"),
      date_labels = "DD/MM"
    )
  axis <- get_axis(vc, "bottom")
  expect_identical(axis$min, as.numeric(as.Date("2024-01-10")))
  expect_identical(axis$max, as.numeric(as.Date("2024-02-10")))
  expect_identical(axis$title$text, "Date")
  expect_match(axis$label$formatMethod, "DD/MM")
  expect_match(vc$x$specs$tooltip$dimension$title$value, "DD/MM")
})

test_that("date labels are not shifted with timezones behind UTC", {
  fun <- label_format_date("YYYY-MM-DD")
  # regression: date was created at midnight UTC then formatted in local time
  expect_match(fun, "getUTCFullYear")
  expect_match(fun, "setHours\\(0, 0, 0, 0\\)")
})

test_that("v_scale_x_datetime() min/max are in seconds", {
  vc <- vchart(datetime_df()) %>% v_line(aes(time, value))
  start <- as.POSIXct("2024-01-01 06:00", tz = "UTC")
  axis <- get_axis(v_scale_x_datetime(vc, min = start, max = start + 86400), "bottom")
  # regression: min/max were converted in days
  expect_identical(axis$min, as.numeric(start))
  expect_identical(axis$max, as.numeric(start) + 86400)
})

test_that("v_scale_x_datetime() breaks and timezone", {
  vc <- vchart(datetime_df()) %>% v_line(aes(time, value))
  br <- as.POSIXct("2024-01-02 12:00", tz = "UTC")
  axis <- get_axis(v_scale_x_datetime(vc, date_breaks = br), "bottom")
  expect_match(axis$tick$tickMode, as.character(as.numeric(br)))

  axis <- get_axis(v_scale_x_datetime(vc, date_breaks = "6 hours"), "bottom")
  expect_match(axis$tick$tickMode, as.character(as.numeric(as.POSIXct("2024-01-01 06:00", tz = "UTC"))))

  vc <- v_scale_x_datetime(vc, tz = "Europe/Paris", date_labels = "HH:mm")
  expect_match(get_axis(vc, "bottom")$label$formatMethod, "Europe/Paris")
})

test_that("date axes use calendar ticks computed in browser by default", {
  vc <- vchart(dates_df()) %>% v_line(aes(date, value))
  axis <- get_axis(vc, "bottom")
  expect_identical(as.character(axis$tick$tickMode), 'vchartr_time_ticks("date", null)')
  # axis fits data
  expect_false(axis$nice)
  expect_true(axis$label$flush)
  expect_true(axis$label$autoHide)

  dat <- data.frame(
    time = as.POSIXct("2024-01-01", tz = "Europe/Paris") + 3600 * 0:9,
    value = 1:10
  )
  vc <- vchart(dat) %>% v_line(aes(time, value))
  axis <- get_axis(vc, "bottom")
  expect_identical(as.character(axis$tick$tickMode), 'vchartr_time_ticks("datetime", "Europe/Paris")')

  # breaks provided are used as is
  vc <- v_scale_x_datetime(vc, date_breaks = "2 hours")
  expect_match(get_axis(vc, "bottom")$tick$tickMode, "^\\(\\) => \\[")
})

test_that("tooltip values are rounded by default", {
  vc <- vchart(dates_df()) %>% v_line(aes(date, value))
  value <- vc$x$specs$tooltip$dimension$content$value
  expect_match(value, "Math.round(v * 100) / 100", fixed = TRUE)
  # date scale doesn't override value format
  vc <- v_scale_x_date(vc, date_labels = "DD/MM")
  expect_identical(vc$x$specs$tooltip$dimension$content$value, value)
  # custom format
  vc <- v_scale_y_continuous(vc, labels_tooltip = ".1%")
  expect_match(vc$x$specs$tooltip$dimension$content$value, ".1%", fixed = TRUE)
})

test_that("v_scale_y_date() targets left axis", {
  dat <- dates_df()
  vc <- vchart(dat) %>%
    v_scatter(aes(value, date)) %>%
    v_scale_y_date(date_labels = "MMM")
  expect_match(get_axis(vc, "left")$label$formatMethod, "MMM")
})


# Continuous / log --------------------------------------------------------

test_that("v_scale_x_continuous() breaks, labels and bounds", {
  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy)) %>%
    v_scale_x_continuous(name = "Displ", breaks = c(2, 4, 6), labels = ".1f", min = 1, max = 7)
  axis <- get_axis(vc, "bottom")
  expect_match(axis$tick$tickMode, "vchartr_breaks([2, 4, 6])", fixed = TRUE)
  expect_match(axis$label$formatMethod, "\\.1f")
  expect_identical(axis$softMin, 1)
  expect_identical(axis$softMax, 7)
  expect_identical(axis$title$text, "Displ")
  expect_match(vc$x$specs$tooltip$mark$content$value, "\\.1f")
})

test_that("v_scale_x_continuous() breaks as number of breaks", {
  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy)) %>%
    v_scale_x_continuous(breaks = 3, pretty = FALSE)
  axis <- get_axis(vc, "bottom")
  expect_match(axis$tick$tickMode, "vchartr_breaks([1.6, 4.3, 7])", fixed = TRUE)
})

test_that("breaks can be decimal, small or large numbers", {
  # regression: only values at integer distance from the minimum were displayed
  vc <- vchart(mpg) %>% v_scatter(aes(displ, hwy))
  tick <- get_axis(v_scale_x_continuous(vc, breaks = c(2.25, 1/3, 2.5e6, NA)), "bottom")$tick
  expect_match(tick$tickMode, "[2.25, 0.333333333333333, 2500000]", fixed = TRUE)
  # one tick by unit was computed: browser freezes with large values
  expect_null(tick$tickStep)
  tick <- get_axis(v_scale_y_log(vc, breaks = c(0.1, 1, 100)), "left")$tick
  expect_match(tick$tickMode, "[0.1, 1, 100]", fixed = TRUE)
})

test_that("v_scale_x_continuous() labels must be character or JS", {
  vc <- vchart(mpg) %>% v_scatter(aes(displ, hwy))
  expect_error(v_scale_x_continuous(vc, labels = 1), "character or a JS")
  vc <- v_scale_x_continuous(vc, labels = JS("x => x"))
  expect_match(get_axis(vc, "bottom")$label$formatMethod, "x => x")
})

test_that("scales options passed through ... are merged, not duplicated", {
  # regression: options in ... were duplicated with computed ones
  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy)) %>%
    v_scale_x_continuous(breaks = 5, tick = list(tickSize = 8), grid = list(visible = FALSE), nice = FALSE)
  axis <- get_axis(vc, "bottom")
  expect_false(has_duplicated_names(vc$x$specs))
  expect_identical(axis$tick$tickSize, 8)
  expect_s3_class(axis$tick$tickMode, "JS_EVAL")
  expect_false(axis$grid$visible)
  expect_false(axis$nice)

  vc <- vchart(dates_df()) %>%
    v_line(aes(date, value)) %>%
    v_scale_x_date(
      date_breaks = "1 month",
      label = list(style = list(fill = "red")),
      tick = list(tickSize = 8),
      zero = TRUE
    )
  axis <- get_axis(vc, "bottom")
  expect_false(has_duplicated_names(vc$x$specs))
  expect_identical(axis$label$style$fill, "red")
  expect_s3_class(axis$label$formatMethod, "JS_EVAL")
  expect_identical(axis$tick$tickSize, 8)
  expect_true(axis$zero)
})

test_that("v_scale_y_continuous() on bar chart starts at zero", {
  vc <- vchart(table(class = mpg$class)) %>%
    v_bar(aes(class, Freq)) %>%
    v_scale_y_continuous()
  expect_true(get_axis(vc, "left")$zero)
  expect_true(get_axis(vc, "left")$nice)
})

test_that("v_scale_x_log() / v_scale_y_log()", {
  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy)) %>%
    v_scale_x_log() %>%
    v_scale_y_log(zero = FALSE)
  expect_identical(get_axis(vc, "bottom")$type, "log")
  expect_identical(get_axis(vc, "left")$type, "log")
  # regression: zero was not passed
  expect_false(get_axis(vc, "left")$zero)
})

test_that("scales on radar target angle/radius axes", {
  vc <- vchart(table(class = mpg$class)) %>%
    v_radar(aes(class, Freq)) %>%
    v_scale_y_continuous(min = 0)
  expect_identical(get_axis(vc, "radius")$softMin, 0)
})


# Discrete ----------------------------------------------------------------

test_that("v_scale_x_discrete() / v_scale_y_discrete()", {
  vc <- vchart(table(class = mpg$class)) %>%
    v_bar(aes(class, Freq)) %>%
    v_scale_x_discrete(name = "Class", label = list(autoRotate = TRUE))
  axis <- get_axis(vc, "bottom")
  expect_identical(axis$type, "band")
  expect_identical(axis$title$text, "Class")
  expect_true(axis$label$autoRotate)

  vc <- v_scale_y_discrete(vc, name = "Y")
  expect_identical(get_axis(vc, "left")$type, "band")
})


# Colors ------------------------------------------------------------------

test_that("v_scale_color_manual() sets specified colors", {
  vc <- vchart(table(class = mpg$class)) %>%
    v_bar(aes(class, Freq, fill = class)) %>%
    v_scale_fill_manual(c(compact = "red", suv = "blue")) %>%
    v_scale_fill_manual(c(suv = "green"))
  expect_identical(vc$x$specs$color$specified, list(compact = "red", suv = "green"))
})

test_that("v_scale_color_discrete() with palette name or colors", {
  vc <- vchart(mpg) %>% v_scatter(aes(displ, hwy, colour = drv))
  vc1 <- v_scale_color_discrete(vc, "Tableau 10")
  expect_identical(vc1$x$specs$color[[1]], unname(palette.colors(palette = "Tableau 10"))[1])
  vc2 <- v_scale_color_discrete(vc, c("red", "blue"))
  expect_identical(vc2$x$specs$color, list("red", "blue"))
})

test_that("v_scale_fill_discrete() replaces default palette set by layer", {
  # regression: palette was ignored since layer already set colors
  vc <- vchart(electricity_mix) %>%
    v_bar(aes(country, generation, fill = source)) %>%
    v_scale_fill_discrete("ggplot2")
  expect_identical(vc$x$specs$color, as.list(unname(palette.colors(palette = "ggplot2"))))
})

test_that("v_scale_colour_gradient() replaces previous color legend", {
  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy, colour = cty)) %>%
    v_scale_colour_gradient(name = "City", low = "white", high = "black", limits = c(0, 40))
  expect_identical(vc$x$specs$color$domain, c(0, 40))
  expect_identical(vc$x$specs$color$range, c("white", "black"))
  is_color <- vapply(vc$x$specs$legends, function(x) identical(x$type, "color"), logical(1))
  expect_identical(sum(is_color), 1L)
  expect_identical(vc$x$specs$legends[is_color][[1]]$title$text, "City")
})

test_that("v_scale_size()", {
  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy, size = cty)) %>%
    v_scale_size(range = c(2, 10), name = "Size")
  expect_identical(vc$x$specs$series[[1]]$size$range, c(2, 10))
  is_size <- vapply(vc$x$specs$legends, function(x) identical(x$type, "size"), logical(1))
  expect_identical(sum(is_size), 1L)
})

test_that("small values are not rounded to 0 with a log scale", {
  vc <- vchart(mpg) %>% v_scatter(aes(displ, hwy))
  label <- get_axis(v_scale_y_log(vc), "left")$label
  expect_match(as.character(label$formatMethod), "toPrecision", all = FALSE)
  label <- get_axis(v_scale_y_continuous(vc), "left")$label
  expect_false(any(grepl("toPrecision", label$formatMethod)))
})
