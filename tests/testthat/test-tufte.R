axis_at <- function(vc, position) {
  vc$x$specs$axes[[vchartr:::get_axes_index(vc, position)[1]]]
}

test_that("v_theme_tufte works", {
  bars <- vchart(mtcars) %>% v_hist(aes(mpg)) %>% v_theme_tufte()
  theme <- bars$x$specs$theme
  expect_identical(theme$colorScheme$default$palette$backgroundColor, "#FFFFF8")
  # grid over the bars, same color as background
  expect_true(theme$component$axisY$grid$visible)
  expect_identical(theme$component$axisY$grid$style$stroke, "#FFFFF8")
  expect_false(theme$component$axisX$grid$visible)

  df <- data.frame(x = c("a", "b"), y = 1:2)
  theme <- (vchart(df) %>% v_bar(aes(x, y), direction = "horizontal") %>% v_theme_tufte())$x$specs$theme
  expect_true(theme$component$axisX$grid$visible)
  expect_false(theme$component$axisY$grid$visible)

  # options can be modified
  theme <- (vchart(mtcars) %>%
    v_scatter(aes(wt, mpg)) %>%
    v_theme_tufte(
      background = "#FFFFFF",
      .colorPalette = c("red", "blue"),
      component = list(axis = list(grid = list(visible = TRUE)))
    ))$x$specs$theme
  expect_identical(theme$colorScheme$default$palette$backgroundColor, "#FFFFFF")
  expect_length(theme$colorScheme$default$dataScheme[[1]]$scheme, 2)
  expect_true(theme$component$axis$grid$visible)
  expect_true(theme$component$axis$tick$visible)
  expect_false(theme$component$axisY$grid$visible)
})

test_that("v_theme_tufte can be used as global theme", {
  op <- options(vchartr.theme = v_theme_tufte)
  on.exit(options(op))
  vc <- vchartr:::vchart_prerender(vchart(mtcars) %>% v_hist(aes(mpg)))
  expect_true(vc$x$specs$theme$component$axisY$grid$visible)
  vc <- vchartr:::vchart_prerender(vchart(mtcars) %>% v_scatter(aes(wt, mpg)))
  expect_false(vc$x$specs$theme$component$axisY$grid$visible)
})

test_that("v_range_frame works", {
  vc <- vchart(mtcars) %>% v_scatter(aes(wt, mpg)) %>% v_range_frame()
  bottom <- axis_at(vc, "bottom")
  expect_equal(c(bottom$min, bottom$max), range(mtcars$wt))
  expect_match(bottom$tick$tickMode, "[1.513, 2.000, 3.000, 4.000, 5.000, 5.424]", fixed = TRUE)
  expect_equal(axis_at(vc, "left")$offsetX, -8)

  vc <- vchart(mtcars) %>% v_scatter(aes(wt, mpg)) %>% v_range_frame(axes = "y", n = 0)
  expect_null(axis_at(vc, "bottom")$min)
  expect_match(axis_at(vc, "left")$tick$tickMode, "[10.4, 33.9]", fixed = TRUE)

  # calendar ticks are kept for dates
  vc <- vchart(temperatures) %>% v_line(aes(date, average)) %>% v_range_frame()
  expect_equal(axis_at(vc, "bottom")$min, as.numeric(min(temperatures$date)))
  expect_match(axis_at(vc, "bottom")$tick$tickMode, "vchartr_time_ticks")

  expect_error(vchart(mtcars) %>% v_hist(aes(mpg)) %>% v_range_frame(), "points and lines")
  expect_error(v_range_frame(vchart()), "points and lines")
})
