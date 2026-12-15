
render <- function(vc) vc$preRenderHook(vc)$x

with_theme_option <- function(value, code) {
  old <- options(vchartr.theme = value)
  on.exit(options(old))
  force(code)
}

mix <- subset(electricity_mix, country %in% c("Germany", "Brazil"))

test_that("no global theme by default", {
  with_theme_option(NULL, {
    x <- render(vchart(mix) %>% v_bar(aes(country, generation)))
    expect_null(x$specs$theme)
  })
})

test_that("global theme as a list of arguments for v_theme()", {
  with_theme_option(list(.backgroundColor = "#000", fontFamily = "Georgia"), {
    x <- render(vchart(mix) %>% v_bar(aes(country, generation)))
    expect_identical(x$specs$theme$colorScheme$default$palette$backgroundColor, "#000")
    expect_identical(x$specs$theme$fontFamily, "Georgia")
  })
})

test_that("global theme as a function", {
  my_theme <- function(vc) {
    vc %>%
      v_theme(.colorPalette = c("red", "blue"), fontFamily = "Georgia") %>%
      v_specs_legend(orient = "top") # ignored: only theme is used
  }
  with_theme_option(my_theme, {
    vc <- vchart(mix) %>%
      v_bar(aes(country, generation, fill = source)) %>%
      v_specs_legend(orient = "right")
    x <- render(vc)
    expect_identical(x$specs$theme$fontFamily, "Georgia")
    expect_identical(x$specs$theme$colorScheme$default$dataScheme[[1]]$scheme, list("red", "blue"))
    # default palette of layer is replaced by global palette
    expect_null(x$specs$color)
    # other options set by the function are ignored
    expect_identical(x$specs$legends[[1]]$orient, "right")
  })
})

test_that("chart theme takes precedence over global theme", {
  with_theme_option(list(.colorPalette = c("red", "blue"), .backgroundColor = "#000", fontFamily = "Georgia"), {
    vc <- vchart(mix) %>%
      v_bar(aes(country, generation, fill = source)) %>%
      v_theme(.colorPalette = c("green"), fontFamily = "Arial")
    x <- render(vc)
    expect_identical(x$specs$theme$fontFamily, "Arial")
    expect_identical(x$specs$theme$colorScheme$default$dataScheme[[1]]$scheme, list("green"))
    # global options not redefined are kept
    expect_identical(x$specs$theme$colorScheme$default$palette$backgroundColor, "#000")
  })
})

test_that("colors set by user take precedence over global theme", {
  with_theme_option(list(.colorPalette = c("red", "blue")), {
    vc <- vchart(mix) %>%
      v_bar(aes(country, generation, fill = source)) %>%
      v_scale_fill_discrete(c("green", "yellow"))
    expect_identical(render(vc)$specs$color, list("green", "yellow"))
  })
})

test_that("invalid global theme raises a warning", {
  with_theme_option("dark", {
    vc <- vchart(mix) %>% v_bar(aes(country, generation))
    expect_warning(x <- render(vc), "vchartr.theme")
    expect_null(x$specs$theme)
  })
  with_theme_option(function(vc) "not a chart", {
    vc <- vchart(mix) %>% v_bar(aes(country, generation))
    expect_warning(render(vc), "must return a chart")
  })
})

test_that("global theme applies to maps", {
  skip_if_not_installed("geojsonio")
  with_theme_option(list(fontFamily = "Georgia"), {
    x <- render(vmap(co2_world))
    expect_identical(x$specs$theme$fontFamily, "Georgia")
  })
})
