
test_that("vchart() creates an htmlwidget", {
  vc <- vchart(mtcars, aes(mpg, wt))
  expect_s3_class(vc, "vchart")
  expect_s3_class(vc, "htmlwidget")
  expect_identical(vc$x$specs$type, "common")
  expect_s3_class(vc$x$data, "data.frame")
  expect_named(vc$x$mapping, c("x", "y"))
})

test_that("vchart() without data", {
  vc <- vchart()
  expect_s3_class(vc, "vchart")
  expect_null(vc$x$data)
  expect_identical(vc$x$specs$type, "common")
})

test_that("vchart() with a list of options use them as specs", {
  vc <- vchart(
    data = list(list(values = list(list(x = "a", y = 1)))),
    type = "bar",
    xField = "x",
    yField = "y"
  )
  expect_identical(vc$x$specs$type, "bar")
  expect_identical(vc$x$specs$xField, "x")
  expect_length(vc$x$specs$data, 1)
})

test_that("vchart() accepts a table", {
  vc <- vchart(table(cyl = mtcars$cyl)) %>%
    v_bar(aes(cyl, Freq))
  expect_length(vc$x$specs$series, 1)
  expect_identical(vc$x$specs$series[[1]]$type, "bar")
})

test_that("vchartOutput() and renderVchart() works", {
  out <- vchartOutput("mychart")
  expect_s3_class(out, "shiny.tag.list")
  expect_match(as.character(out), 'id="mychart"')
  render <- renderVchart(vchart())
  expect_true(is.function(render))
})

test_that("v_event() add events", {
  fun <- JS("() => {}")
  vc <- vchart() %>%
    v_event("click", list(level = "mark"), fun) %>%
    v_event("dblclick", list(), fun)
  expect_length(vc$x$events, 2)
  expect_identical(vc$x$events[[1]]$name, "click")
  expect_identical(vc$x$events[[2]]$name, "dblclick")
  expect_s3_class(vc$x$events[[1]]$fun, "JS_EVAL")
})

test_that("data only used in R is not sent to the browser", {
  vc <- vchart(mtcars, aes(mpg, wt)) %>% v_scatter()
  vc <- vc$preRenderHook(vc)
  expect_null(vc$x$data)
  expect_null(vc$x$mapping)
  expect_null(vc$x$type)
})

test_that("data.frames are sent by columns", {
  vc <- vchart(data.frame(x = c("a", "b"), y = c(1, NA))) %>%
    v_bar(aes(x, y))
  json <- widget_json(vc)
  expect_match(json, '"values":{"__vchartr_columns__":{"x":["a","b"],"y":[1,null]}}', fixed = TRUE)
  # one row data.frame keep arrays
  vc <- vchart(data.frame(x = "a", y = 1)) %>% v_bar(aes(x, y))
  expect_match(widget_json(vc), '{"x":["a"],"y":[1]}', fixed = TRUE)
  # data.frames in player / select are encoded too
  dat <- data.frame(x = rep(c("a", "b"), 2), y = 1:4, g = rep(c("u", "v"), each = 2))
  vc <- vchart(dat) %>% v_bar(aes(x, y, select = g))
  json <- widget_json(vc)
  expect_match(json, '"u":{"__vchartr_columns__"', fixed = TRUE)
})

test_that("data.frames with dates or list columns are still sent by rows", {
  x <- vchartr:::encode_data_frames(list(a = data.frame(d = Sys.Date(), v = 1)))
  expect_s3_class(x$a, "data.frame")
  df <- data.frame(v = 1:2)
  df$l <- list(1, 2)
  expect_s3_class(vchartr:::encode_data_frames(df), "data.frame")
  # factors are sent as character
  x <- vchartr:::encode_data_frames(data.frame(f = factor(c("a", "b"))))
  expect_identical(unclass(x$`__vchartr_columns__`$f), c("a", "b"))
})


test_that("lazy rendering option works", {
  vc <- vchart()
  expect_false(vc$x$lazy)

  vc <- vchart(lazy = TRUE)
  expect_true(vc$x$lazy)

  # list of options
  vc <- vchart(list(list(values = list(list(x = 1, y = 2)))), type = "bar", lazy = TRUE)
  expect_true(vc$x$lazy)
  expect_null(vc$x$specs$lazy)

  # default value for all charts
  op <- options(vchartr.lazy = TRUE)
  on.exit(options(op))
  vc <- vchart(mtcars) %>% v_scatter(aes(wt, mpg))
  expect_true(vc$x$lazy)

  # kept after facets and serialization
  vc <- vc %>% v_facet_wrap(vars(cyl))
  built <- htmlwidgets:::toJSON(vchartr:::vchart_prerender(vc)$x)
  expect_true(jsonlite::fromJSON(built)$lazy)
})
