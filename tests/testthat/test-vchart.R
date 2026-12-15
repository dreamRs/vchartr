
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

test_that("vchart() serializes data.frame by rows", {
  vc <- vchart(data.frame(x = c("a", "b"), y = 1:2)) %>%
    v_bar(aes(x, y))
  json <- widget_json(vc)
  expect_match(json, '"values":\\[\\{"x":"a","y":1\\},\\{"x":"b","y":2\\}\\]')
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
