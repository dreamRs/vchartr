axis_at <- function(vc, position) {
  vc$x$specs$axes[[vchartr:::get_axes_index(vc, position)[1]]]
}
values <- function(vc) vc$x$specs$data[[1]]$values
dates <- data.frame(
  d = as.Date("2024-01-01") + c(3, 0, 1),
  y = 1:3,
  g = c("a", "b", "a")
)

test_that("dates are categories in bar charts", {
  vc <- vchart(dates) %>% v_bar(aes(d, y))
  expect_identical(axis_at(vc, "bottom")$type, "band")
  expect_s3_class(axis_at(vc, "bottom")$label$formatMethod, "JS_EVAL")
  expect_equal(values(vc)$y, c(2, 3, 1)) # chronological order

  vc <- vchart(dates) %>%
    v_bar(aes(d, y, fill = g)) %>%
    v_scale_x_date(date_labels = "DD MMM")
  expect_identical(axis_at(vc, "bottom")$type, "band")
  expect_match(axis_at(vc, "bottom")$label$formatMethod, "DD MMM")
  expect_null(axis_at(vc, "bottom")$tick$tickMode)

  vc <- vchart(dates) %>% v_bar(aes(d, y)) %>% v_scale_x_date(type = "linear")
  expect_identical(axis_at(vc, "bottom")$type, "linear")

  vc <- vchart(dates) %>% v_bar(aes(d, y), direction = "horizontal")
  expect_s3_class(axis_at(vc, "left")$label$formatMethod, "JS_EVAL")
  expect_null(axis_at(vc, "bottom")$label$formatMethod)
})

test_that("breaks use closest dates when dates are categories", {
  vc <- vchart(dates) %>%
    v_bar(aes(d, y)) %>%
    v_scale_x_date(date_breaks = as.Date(c("2024-01-01", "2024-01-05")))
  expect_match(axis_at(vc, "bottom")$label$dataFilter, "[19723, 19726]", fixed = TRUE)
  vc <- vchart(dates) %>% v_bar(aes(d, y))
  expect_warning(v_scale_x_date(vc, min = "2024-01-02"), "ignored")
})

test_that("dates in other layers", {
  vc <- vchart(dates) %>% v_pie(aes(d, y))
  expect_identical(values(vc)$x, c("2024-01-01", "2024-01-02", "2024-01-04"))
  vc <- vchart(dates) %>% v_heatmap(aes(g, d, fill = y))
  expect_s3_class(axis_at(vc, "left")$label$formatMethod, "JS_EVAL")
  vc <- vchart(dates) %>% v_waterfall(aes(d, y))
  expect_identical(axis_at(vc, "bottom")$type, "band")
  for (layer in list(v_scatter, v_hist)) {
    vc <- vchart(dates) %>% layer(if (identical(layer, v_hist)) aes(d) else aes(d, y))
    expect_match(axis_at(vc, "bottom")$tick$tickMode, "vchartr_time_ticks")
  }
  datetimes <- data.frame(d = as.POSIXct("2024-01-01 23:00", tz = "Asia/Tokyo"), y = 1)
  vc <- vchart(datetimes) %>% v_pie(aes(d, y))
  expect_identical(values(vc)$x, "2024-01-01 23:00")
})

test_that("levels of factors are used", {
  df <- data.frame(
    x = factor(c("high", "low", "medium"), levels = c("low", "medium", "high")),
    y = 1:3
  )
  vc <- vchart(df) %>% v_bar(aes(x, y))
  expect_identical(values(vc)$x, levels(df$x))
  expect_equal(values(vc)$y, c(2, 3, 1))
  # characters: order of appearance
  vc <- vchart(transform(df, x = as.character(x))) %>% v_bar(aes(x, y))
  expect_identical(values(vc)$x, c("high", "low", "medium"))

  # panels of facets
  df$g <- c("a", "b", "b")
  vc <- vchart(df) %>% v_bar(aes(x, y)) %>% v_facet_wrap(vars(g))
  expect_identical(vc$x$specs$axes[[1]][["domain"]], as.list(levels(df$x)))
  expect_equal(vc$x$specs$data[[1]]$values$y, 1)
  expect_equal(vc$x$specs$data[[2]]$values$y, c(2, 3))

  # orders not compatible: use domain of axis
  df <- data.frame(x = factor(c("a", "b")), y = factor(c("v", "u")), z = 1:2)
  vc <- vchart(df) %>% v_heatmap(aes(x, y, fill = z))
  expect_identical(axis_at(vc, "left")[["domain"]], list("u", "v"))
})

test_that("first frame of player doesn't change", {
  df <- data.frame(x = factor(c("b", "a", "a")), y = 1:3, p = c("one", "one", "zero"))
  vc <- vchart(df) %>% v_bar(aes(x, y, player = p))
  expect_equal(values(vc)$y, c(2, 1))
})

test_that("continuous scales with horizontal bars", {
  expect_silent({
    vc <- vchart(data.frame(x = c("a", "b"), y = 1:2)) %>%
      v_bar(aes(x, y), direction = "horizontal") %>%
      v_scale_x_continuous(breaks = 3, labels = ".1f")
  })
  expect_match(vc$x$specs$tooltip$mark$content$value, "value.y", fixed = TRUE)
  expect_error(
    vchart(data.frame(x = c("a", "b"), y = 1:2)) %>%
      v_bar(aes(x, y)) %>%
      v_scale_x_continuous(breaks = 3),
    "no numeric values"
  )
})

test_that("labels of data zoom", {
  zoom <- function(vc) vchartr:::vchart_prerender(vc)$x$specs$dataZoom[[1]]
  line <- vchart(dates) %>% v_line(aes(d, y))
  expect_match(zoom(v_specs_datazoom(line))$startText$formatMethod, "YYYY-MM-DD")
  res <- zoom(v_specs_datazoom(line, start = "From {label:%d/%m %Hh}"))$startText
  expect_match(res$formatMethod, "DD/MM HH[h]", fixed = TRUE)
  expect_match(res$formatMethod, "From ", fixed = TRUE)
  expect_null(res$formatter)
  # other formatters are not modified
  res <- zoom(v_specs_datazoom(line, start = "{label:.0f}"))$startText
  expect_identical(res$formatter, "{label:.0f}")
})

test_that("time zone is kept", {
  df <- data.frame(t = "a", s = as.POSIXct("2025-01-01", tz = "America/New_York"))
  df$e <- df$s + 3600
  vc <- vchart(df) %>%
    v_bar(aes(t, ymin = s, ymax = e), direction = "horizontal") %>%
    v_scale_y_datetime(position = "bottom", date_labels = "HH:mm")
  expect_match(axis_at(vc, "bottom")$label$formatMethod, "America/New_York", fixed = TRUE)
})
