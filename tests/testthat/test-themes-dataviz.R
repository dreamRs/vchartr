themes <- list(
  v_theme_economist, v_theme_ft, v_theme_538, v_theme_wsj,
  v_theme_ggplot2, v_theme_few, v_theme_dubois, v_theme_okabe_ito
)
df <- data.frame(x = c("a", "b"), y = 1:2)
bars <- function(...) vchart(df) %>% v_bar(aes(x, y), ...)
points <- function() vchart(mtcars) %>% v_scatter(aes(wt, mpg))
prerender <- function(vc) vchartr:::vchart_prerender(vc)$x
orients <- function(x) vapply(x$specs$axes, `[[`, character(1), "orient")

test_that("dataviz themes can be used with all charts, and options modified", {
  for (theme in themes) {
    for (vc in list(bars(), points(), vchart(df) %>% v_pie(aes(x, y)), vchart())) {
      x <- prerender(theme(vc))
      expect_type(x$specs$theme, "list")
      expect_null(x$theme_options)
    }
    vc <- theme(bars(), .backgroundColor = "#123456", .colorPalette = c("red", "blue"))
    scheme <- vc$x$specs$theme$colorScheme$default
    expect_identical(scheme$palette$backgroundColor, "#123456")
    expect_identical(scheme$dataScheme[[1]]$scheme, list("red", "blue"))
    expect_error(theme(list()), "vchart")
  }
})

test_that("grid is on the axis of values", {
  component <- v_theme_ft(bars())$x$specs$theme$component
  expect_true(component$axisY$grid$visible)
  expect_false(component$axisX$grid$visible)
  component <- v_theme_ft(bars(direction = "horizontal"))$x$specs$theme$component
  expect_true(component$axisX$grid$visible)
  expect_false(component$axisY$grid$visible)
})

test_that("v_theme_economist: axis on the right and mark", {
  x <- prerender(v_theme_economist(bars()))
  expect_setequal(orients(x), c("bottom", "right"))
  expect_length(x$specs$customMark, 1)

  x <- prerender(v_theme_economist(bars(), y_right = FALSE, mark = FALSE))
  expect_setequal(orients(x), c("bottom", "left"))
  expect_null(x$specs$customMark)

  # categories stay on the left
  x <- prerender(v_theme_economist(bars(direction = "horizontal")))
  expect_true("left" %in% orients(x))

  # facets
  vc <- points() %>% v_facet_wrap(ggplot2::vars(cyl)) %>% v_theme_economist()
  expect_false("right" %in% orients(prerender(vc)))
})

test_that("v_theme_ggplot2: panels and colors", {
  expect_length(prerender(v_theme_ggplot2(points()))$specs$customMark, 1)
  vc <- points() %>% v_facet_wrap(ggplot2::vars(cyl)) %>% v_theme_ggplot2()
  expect_length(prerender(vc)$specs$customMark, 3)
  vc <- vchart(df) %>% v_pie(aes(x, y)) %>% v_theme_ggplot2()
  expect_null(prerender(vc)$specs$customMark)

  schemes <- v_theme_ggplot2(points())$x$specs$theme$colorScheme$default$dataScheme
  expect_identical(unlist(schemes[[3]]$scheme), scales::hue_pal()(3))
})

test_that("dataviz themes as global theme, or replaced by another theme", {
  op <- options(vchartr.theme = v_theme_economist)
  on.exit(options(op))
  x <- prerender(bars())
  expect_true("right" %in% orients(x))
  expect_length(x$specs$customMark, 1)

  # theme of the chart replaces the global theme
  x <- prerender(v_theme_few(bars()))
  expect_false("right" %in% orients(x))
  expect_null(x$specs$customMark)
  expect_identical(x$specs$region[[1]]$style$stroke, "#8C8C8C")

  # last theme replaces the previous one
  expect_identical(
    v_theme_few(v_theme_wsj(bars()))$x$specs$theme,
    v_theme_few(bars())$x$specs$theme
  )
})
