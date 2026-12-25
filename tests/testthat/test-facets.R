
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

# Axes of a chart with facets displayed at a position
facet_axes <- function(vc, prefix) {
  Filter(function(x) startsWith(x$id, prefix), vc$x$specs$axes)
}
facet_df <- data.frame(
  g = rep(c("a", "b", "c"), each = 4),
  x = rep(c("u", "u", "v", "v"), 3),
  f = rep(c("p", "q"), 6),
  y = 1:12
)

test_that("v_facet_wrap() fixed scales with horizontal, stacked and percent bars", {
  limits <- function(axes) unique(lapply(axes, function(x) c(x$softMin, x$softMax)))
  vc <- vchart(facet_df) %>%
    v_bar(aes(x, y, fill = f), direction = "horizontal") %>%
    v_facet_wrap(vars(g))
  expect_length(limits(facet_axes(vc, "axe_x_")), 1)
  expect_gte(facet_axes(vc, "axe_x_")[[1]]$softMax, 12)
  expect_null(facet_axes(vc, "axe_y_")[[1]]$softMax)

  vc <- vchart(facet_df) %>%
    v_bar(aes(x, y, fill = f), stack = TRUE) %>%
    v_facet_wrap(vars(g))
  expect_gte(facet_axes(vc, "axe_y_")[[1]]$softMax, 23)

  vc <- vchart(facet_df) %>%
    v_bar(aes(x, y, fill = f), stack = TRUE, percent = TRUE) %>%
    v_facet_wrap(vars(g))
  expect_lt(facet_axes(vc, "axe_y_")[[1]]$softMax, 1.1)

  vc <- vchart(facet_df) %>%
    v_waterfall(aes(paste(x, f), y)) %>%
    v_facet_wrap(vars(g))
  expect_gte(facet_axes(vc, "axe_y_")[[1]]$softMax, sum(9:12))
})

test_that("v_facet_wrap() uses same categories in all panels with fixed scales", {
  df <- data.frame(g = c("a", "a", "b"), x = c("u", "v", "v"), y = 1:3)
  vc <- vchart(df) %>% v_bar(aes(x, y)) %>% v_facet_wrap(vars(g))
  for (axe in facet_axes(vc, "axe_x_"))
    expect_identical(axe[["domain"]], list("u", "v"))
  vc <- vchart(df) %>% v_bar(aes(x, y)) %>% v_facet_wrap(vars(g), scales = "free_x")
  expect_null(facet_axes(vc, "axe_x_")[[1]][["domain"]])
  # axes with option domainLine
  vc <- vchart(df) %>% v_heatmap(aes(x, g, fill = y)) %>% v_facet_wrap(vars(g))
  expect_identical(facet_axes(vc, "axe_y_")[[2]][["domain"]], list("a", "b"))
})

test_that("v_facet_wrap() handles missing values", {
  # in faceting variable: one more panel
  df <- facet_df
  df$g[1:4] <- NA
  vc <- vchart(df) %>% v_bar(aes(x, y)) %>% v_facet_wrap(vars(g))
  expect_length(vc$x$specs$series, 3)
  expect_equal(vc$x$specs$data[[3]]$values$y, 1:4)
  expect_identical(unlist(vc$x$specs$indicator[[3]]$content$style$text), "NA")

  # in data: rows are in the right panel
  df <- facet_df
  df$z <- c(NA, 2:12)
  vc <- vchart(df) %>% v_scatter(aes(z, y)) %>% v_facet_wrap(vars(g))
  expect_equal(lapply(vc$x$specs$data, function(x) x$values$y), list(2:4, 5:8, 9:12))
})

test_that("v_facet_wrap() labels with factor and character", {
  df <- data.frame(g = factor(c("b", "a"), levels = c("b", "a")), h = c("z", "y"), x = 1:2, y = 1:2)
  vc <- vchart(df) %>% v_scatter(aes(x, y)) %>% v_facet_wrap(vars(g, h))
  texts <- lapply(vc$x$specs$indicator, function(x) unlist(x$content$style$text))
  expect_setequal(lapply(texts, unname), list(c("a", "y"), c("b", "z")))
})

test_that("v_facet_wrap() with radar, rose and funnel", {
  vc <- vchart(facet_df) %>% v_radar(aes(paste(x, f), y)) %>% v_facet_wrap(vars(g))
  expect_length(facet_axes(vc, "axe_angle_"), 3)
  expect_length(facet_axes(vc, "axe_radius_"), 3)
  expect_gte(facet_axes(vc, "axe_radius_")[[1]]$softMax, 12)

  vc <- vchart(facet_df) %>% v_rose(aes(x, y, fill = f)) %>% v_facet_wrap(vars(g))
  expect_identical(vc$x$specs$type, "common")
  expect_length(vc$x$specs$series, 3)
  expect_identical(vc$x$specs$series[[2]]$type, "rose")
  expect_null(vc$x$specs$categoryField)
  expect_gte(facet_axes(vc, "axe_radius_")[[1]]$softMax, 23)

  vc <- vchart(facet_df) %>% v_funnel(aes(paste(x, f), y)) %>% v_facet_wrap(vars(g))
  expect_identical(vc$x$specs$series[[3]]$type, "funnel")
  expect_length(vc$x$specs$axes, 0)
})

test_that("v_facet_wrap() has informative errors", {
  vc <- vchart(facet_df) %>% v_bar(aes(x, y))
  expect_error(v_facet_wrap(vc, vars(g), nrow = 1, ncol = 2), "3 panels are needed")
  vc <- vchart(mtcars) %>% v_hist(aes(mpg))
  expect_error(v_facet_wrap(vc, vars(cyl)), "not supported yet.*hist")
  vc <- vchart(facet_df) %>% v_bar(aes(x, y, player = f))
  expect_error(v_facet_wrap(vc, vars(g)), "player")
})

test_that("legends are placed below the panels", {
  vc <- vchart(facet_df) %>% v_bar(aes(x, y, fill = f)) %>% v_facet_wrap(vars(g), ncol = 3)
  expect_identical(vc$x$specs$layout$row, 3)
  specs <- vchartr:::place_facet_legends(vc)$x$specs
  expect_identical(specs$layout$row, 4)
  ids <- vapply(specs$layout$elements, `[[`, character(1), "modelId")
  expect_true(specs$legends[[1]]$id %in% ids)

  vc <- v_specs_legend(vc, visible = FALSE)
  expect_identical(vchartr:::place_facet_legends(vc)$x$specs$layout$row, 3)
})
