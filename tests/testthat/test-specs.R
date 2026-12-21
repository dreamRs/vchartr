
mpg <- ggplot2::mpg

test_that("v_specs() modifies global options", {
  vc <- vchart() %>%
    v_specs(title = list(text = "A")) %>%
    v_specs(title = list(subtext = "B"))
  expect_identical(vc$x$specs$title, list(text = "A", subtext = "B"))
  expect_error(v_specs(list()), "vchart")
})

test_that("v_specs() targets series by index or id", {
  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy), serie_id = "points") %>%
    v_line(aes(displ, cty), serie_id = "line")
  vc1 <- v_specs(vc, label = list(visible = TRUE), serie_id = 2)
  expect_true(vc1$x$specs$series[[2]]$label$visible)
  expect_null(vc1$x$specs$series[[1]]$label)

  vc2 <- v_specs(vc, label = list(visible = TRUE), serie_id = "points")
  expect_true(vc2$x$specs$series[[1]]$label$visible)

  expect_warning(v_specs(vc, label = list(), serie_id = "unknown"), "not found")
})

test_that("v_specs(drop_nulls = TRUE)", {
  vc <- vchart() %>% v_specs(a = NULL, b = 1, drop_nulls = TRUE)
  expect_false("a" %in% names(vc$x$specs))
  expect_identical(vc$x$specs$b, 1)
})

test_that("v_labs() sets title and axes titles", {
  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy)) %>%
    v_labs(title = "Title", subtitle = "Subtitle", x = "X", y = "Y")
  expect_identical(vc$x$specs$title, list(text = "Title", subtext = "Subtitle"))
  expect_identical(get_axis(vc, "bottom")$title$text, "X")
  expect_identical(get_axis(vc, "left")$title$text, "Y")
})

test_that("v_specs_colors()", {
  vc <- vchart() %>% v_specs_colors("#8FBCBB")
  expect_identical(vc$x$specs$color, list("#8FBCBB"))
  vc <- vchart() %>% v_specs_colors(c("red", "blue"))
  expect_identical(vc$x$specs$color, list("red", "blue"))
  # new colors replace previous ones
  vc <- v_specs_colors(vc, c("green", "yellow", "black"))
  expect_identical(vc$x$specs$color, list("green", "yellow", "black"))
  # options are merged
  vc <- vchart() %>%
    v_specs_colors(type = "ordinal", range = c("red", "blue")) %>%
    v_specs_colors(domain = c("a", "b"))
  expect_identical(vc$x$specs$color, list(type = "ordinal", range = c("red", "blue"), domain = c("a", "b")))
})

test_that("v_specs_legend() replaces or adds legends", {
  vc <- vchart() %>%
    v_specs_legend(orient = "right") %>%
    v_specs_legend(orient = "top")
  expect_length(vc$x$specs$legends, 1)
  expect_identical(vc$x$specs$legends[[1]]$orient, "top")
  vc <- v_specs_legend(vc, orient = "bottom", add = TRUE)
  expect_length(vc$x$specs$legends, 2)
})

test_that("v_specs_tooltip() updates or resets tooltip", {
  vc <- vchart() %>%
    v_specs_tooltip(visible = TRUE, mark = list(title = list(value = "A"))) %>%
    v_specs_tooltip(mark = list(content = list(value = "B")))
  expect_identical(vc$x$specs$tooltip$mark$title$value, "A")
  expect_identical(vc$x$specs$tooltip$mark$content$value, "B")
  vc <- v_specs_tooltip(vc, visible = FALSE, .reset = TRUE)
  expect_identical(vc$x$specs$tooltip, list(visible = FALSE))
})

test_that("v_specs_axes() adds, modifies and removes axes", {
  vc <- vchart() %>%
    v_specs_axes(position = "left", type = "linear") %>%
    v_specs_axes(position = "bottom", type = "band") %>%
    v_specs_axes(position = "left", zero = FALSE)
  expect_length(vc$x$specs$axes, 2)
  expect_identical(get_axis(vc, "left"), list(orient = "left", type = "linear", zero = FALSE))

  # regression: only first axis could be removed
  vc2 <- v_specs_axes(vc, position = "bottom", remove = TRUE)
  expect_length(vc2$x$specs$axes, 1)
  expect_null(get_axis(vc2, "bottom"))
  # regression: error if axis doesn't exist
  vc3 <- v_specs_axes(vc, position = "top", remove = TRUE)
  expect_length(vc3$x$specs$axes, 2)
})

test_that("v_specs_player()", {
  vc <- vchart() %>% v_specs_player(auto = TRUE, interval = 1000)
  expect_true(vc$x$specs$player$auto)
  expect_identical(vc$x$specs$player$interval, 1000)
})

test_that("v_specs_custom_mark(), v_specs_crosshair(), v_specs_indicator() add elements", {
  vc <- vchart() %>%
    v_specs_custom_mark(type = "text", style = list(text = "A")) %>%
    v_specs_custom_mark(type = "text", style = list(text = "B"))
  expect_length(vc$x$specs$customMark, 2)

  vc <- vchart() %>% v_specs_crosshair(xField = list(visible = TRUE))
  expect_length(vc$x$specs$crosshair, 1)

  vc <- vchart() %>% v_specs_indicator(title = list(text = "A"))
  expect_length(vc$x$specs$indicator, 1)
})

test_that("v_specs_datazoom()", {
  vc <- vchart(dates_df()) %>%
    v_line(aes(date, value)) %>%
    v_specs_datazoom(start = "{label:%d/%m}")
  expect_length(vc$x$specs$dataZoom, 1)
  expect_identical(vc$x$specs$dataZoom[[1]]$orient, "bottom")
  expect_identical(vc$x$specs$dataZoom[[1]]$startText$formatter, "{label:%d/%m}")
  expect_identical(vc$x$specs$brush$brushType, "x")

  vc <- vchart(dates_df()) %>%
    v_line(aes(date, value)) %>%
    v_specs_datazoom(brush = FALSE)
  expect_null(vc$x$specs$brush)
})

test_that("v_theme()", {
  vc <- vchart() %>%
    v_theme(
      .colorPalette = c("red", "blue"),
      .backgroundColor = "#000",
      .primaryFontColor = "#FFF"
    )
  theme <- vc$x$specs$theme
  expect_identical(theme$colorScheme$default$dataScheme[[1]]$scheme, list("red", "blue"))
  # palette can be changed by a second call
  vc <- v_theme(vc, .colorPalette = c("green"))
  expect_identical(vc$x$specs$theme$colorScheme$default$dataScheme[[1]]$scheme, list("green"))
  expect_identical(vc$x$specs$theme$colorScheme$default$palette$backgroundColor, "#000")
  expect_identical(theme$colorScheme$default$palette$backgroundColor, "#000")
  expect_identical(theme$colorScheme$default$palette$primaryFontColor, "#FFF")
})

test_that("v_specs_datazoom() checks input", {
  expect_error(v_specs_datazoom(list()), "vchart()", fixed = TRUE)
})

test_that("v_specs_axes() modifies all axes with same position", {
  vc <- vchart(ggplot2::mpg) %>%
    v_scatter(aes(displ, hwy)) %>%
    v_facet_wrap(vars(drv)) %>%
    v_labs(x = "Displ")
  axes_x <- Filter(function(x) identical(x$orient, "bottom"), vc$x$specs$axes)
  expect_length(axes_x, 3)
  expect_true(all(vapply(axes_x, function(x) identical(x$title$text, "Displ"), logical(1))))
})

test_that("palette in theme replaces default palette set by layers", {
  mix <- subset(electricity_mix, country %in% c("Germany", "Brazil"))
  render <- function(vc) vc$preRenderHook(vc)$x

  # default palette is kept without theme
  vc <- vchart(mix) %>% v_bar(aes(country, generation, fill = source))
  x <- render(vc)
  expect_length(x$specs$color, 8)
  expect_true(x$default_palette)

  # theme palette replaces default palette, before or after the layer
  vc <- vchart(mix) %>%
    v_bar(aes(country, generation, fill = source)) %>%
    v_theme(.colorPalette = c("red", "blue"))
  expect_null(render(vc)$specs$color)
  vc <- vchart(mix) %>%
    v_theme(.colorPalette = c("red", "blue")) %>%
    v_bar(aes(country, generation, fill = source))
  expect_null(render(vc)$specs$color)

  # theme without palette doesn't change colors
  vc <- vchart(mix) %>%
    v_bar(aes(country, generation, fill = source)) %>%
    v_theme(.backgroundColor = "#000")
  expect_length(render(vc)$specs$color, 8)

  # colors set by user take precedence over theme
  vc <- vchart(mix) %>%
    v_bar(aes(country, generation, fill = source)) %>%
    v_scale_fill_discrete(c("green", "yellow")) %>%
    v_theme(.colorPalette = c("red", "blue"))
  expect_identical(render(vc)$specs$color, list("green", "yellow"))
  vc <- vchart(mix) %>%
    v_bar(aes(country, generation, fill = source)) %>%
    v_scale_fill_manual(c(solar = "orange")) %>%
    v_theme(.colorPalette = c("red", "blue"))
  expect_identical(render(vc)$specs$color$specified, list(solar = "orange"))
})
