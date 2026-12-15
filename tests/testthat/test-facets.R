
mpg <- ggplot2::mpg

test_that("v_facet_wrap() creates one region per facet", {
  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy)) %>%
    v_facet_wrap(vars(drv))
  n <- length(unique(mpg$drv))
  specs <- vc$x$specs
  expect_identical(specs$layout$type, "grid")
  # one region for chart and one for indicator by facet
  expect_length(specs$region, n * 2)
  expect_length(specs$series, n)
  expect_length(specs$data, n)
  expect_length(specs$indicator, n)
  # 2 axes by facet
  expect_length(specs$axes, n * 2)

  region_ids <- vapply(specs$region, `[[`, character(1), "id")
  serie_regions <- vapply(specs$series, `[[`, character(1), "regionId")
  expect_true(all(serie_regions %in% region_ids))
  data_ids <- vapply(specs$data, `[[`, character(1), "id")
  serie_data <- vapply(specs$series, `[[`, character(1), "dataId")
  expect_setequal(serie_data, data_ids)
  # all data are kept
  expect_identical(sum(vapply(specs$data, function(x) nrow(x$values), integer(1))), nrow(mpg))
})

test_that("v_facet_wrap() dimensions", {
  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy)) %>%
    v_facet_wrap(vars(class), ncol = 4)
  expect_identical(vc$x$specs$layout$col, 8)
  expect_identical(vc$x$specs$layout$row, 6)
})

test_that("v_facet_wrap() fixed or free scales", {
  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy)) %>%
    v_facet_wrap(vars(drv), scales = "fixed")
  axes_y <- Filter(function(x) identical(x$orient, "left"), vc$x$specs$axes)
  expect_identical(length(unique(lapply(axes_y, `[[`, "softMin"))), 1L)
  expect_false(is.null(axes_y[[1]]$softMin))

  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy)) %>%
    v_facet_wrap(vars(drv), scales = "free")
  axes_y <- Filter(function(x) identical(x$orient, "left"), vc$x$specs$axes)
  expect_null(axes_y[[1]]$softMin)
  expect_true(all(vapply(axes_y, function(x) x$label$visible, logical(1))))
})

test_that("v_facet_wrap() accepts character and labeller", {
  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy)) %>%
    v_facet_wrap("drv", labeller = function(x) paste("drv:", x))
  texts <- vapply(vc$x$specs$indicator, function(x) x$content$style$text, character(1))
  expect_setequal(texts, paste("drv:", unique(mpg$drv)))
})

test_that("v_facet_wrap() takes title into account", {
  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy)) %>%
    v_labs(title = "Title") %>%
    v_facet_wrap(vars(drv), ncol = 3)
  layout <- vc$x$specs$layout
  # regression: title was never detected
  expect_identical(layout$row, 4)
  expect_identical(layout$elements[[1]]$modelId, "title")
  expect_identical(layout$elements[[1]]$colSpan, 6)
  # title id must match modelId to be placed in layout
  expect_identical(vc$x$specs$title$id, "title")

  vc <- vchart(mpg) %>%
    v_scatter(aes(displ, hwy)) %>%
    v_facet_wrap(vars(drv))
  expect_warning(v_labs(vc, title = "Title"), "before v_facet_wrap")
  expect_silent(v_labs(vc, x = "X"))
})

test_that("v_facet_wrap() grid layout positions", {
  layout <- vchartr:::create_layout(ncol = 2, nrow = 1, axe_x = TRUE, axe_y = TRUE)
  pos <- function(id) {
    el <- Filter(function(x) identical(x$modelId, id), layout$elements)[[1]]
    c(col = el$col, row = el$row)
  }
  expect_identical(layout$col, 4)
  expect_identical(layout$row, 3)
  expect_identical(pos("indicator_2"), c(col = 2, row = 0))
  expect_identical(pos("axe_y_2"), c(col = 2, row = 1))
  expect_identical(pos("chart_2"), c(col = 3, row = 1))
  expect_identical(pos("axe_x_2"), c(col = 3, row = 2))

  # without axes
  layout <- vchartr:::create_layout(ncol = 2, nrow = 2, axe_x = FALSE, axe_y = FALSE)
  expect_identical(layout$col, 2)
  expect_identical(layout$row, 4)
  expect_identical(pos("chart_4"), c(col = 1, row = 3))
})

test_that("v_facet_wrap() errors with layers using their own data", {
  vc <- vchart(mpg, aes(displ, hwy)) %>%
    v_scatter() %>%
    v_smooth(method = "lm", formula = y ~ x)
  expect_error(v_facet_wrap(vc, vars(drv)), "not supported yet")
})
