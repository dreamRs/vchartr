
# Fake Shiny session recording messages sent
fake_session <- function(ns = "") {
  env <- new.env()
  env$messages <- list()
  session <- list(
    ns = function(id) if (is.null(id)) sub("-$", "", ns) else paste0(ns, id),
    sendCustomMessage = function(type, message) {
      env$messages[[length(env$messages) + 1]] <- list(type = type, message = message)
    }
  )
  list(session = session, env = env)
}

last_message <- function(fake) {
  msg <- fake$env$messages[[length(fake$env$messages)]]
  expect_identical(msg$type, "vchartr-proxy")
  msg$message
}

test_that("vchartProxy works", {
  fake <- fake_session()
  proxy <- vchartProxy("chart", session = fake$session)
  expect_s3_class(proxy, "vchart_proxy")
  expect_identical(proxy$id, "chart")

  # in a module
  fake <- fake_session(ns = "mod-")
  proxy <- vchartProxy("chart", session = fake$session)
  expect_identical(proxy$id, "mod-chart")
  proxy <- vchartProxy("mod-chart", session = fake$session)
  expect_identical(proxy$id, "mod-chart")

  expect_error(vchartProxy("chart", session = NULL))
  expect_error(v_proxy_specs(list(id = "chart"), title = list(text = "a")))
})

test_that("v_proxy_data works", {
  fake <- fake_session()
  proxy <- vchartProxy("chart", session = fake$session)
  res <- v_proxy_data(proxy, mtcars, aes(wt, mpg, fill = factor(cyl)), data_id = "mydata")
  expect_identical(res, proxy)
  msg <- last_message(fake)
  expect_identical(msg$id, "chart")
  expect_identical(msg$method, "data")
  expect_identical(msg$args$dataId, "mydata")
  columns <- msg$args$values$`__vchartr_columns__`
  expect_identical(names(columns), c("x", "y", "fill"))
  # sorted by levels of the factor
  expect_equal(as.numeric(columns$x), mtcars$wt[order(mtcars$cyl)])
  expect_type(unclass(columns$fill), "character")

  # without mapping, dates converted to numbers
  df <- data.frame(x = as.Date("2024-01-01") + 0:1, y = 1:2)
  v_proxy_data(proxy, df)
  msg <- last_message(fake)
  expect_null(msg$args$dataId)
  columns <- msg$args$values$`__vchartr_columns__`
  expect_equal(as.numeric(columns$x), as.numeric(df$x))
})

test_that("v_proxy_specs and v_proxy_theme work", {
  fake <- fake_session()
  proxy <- vchartProxy("chart", session = fake$session)

  v_proxy_specs(proxy, title = list(text = "My title"))
  msg <- last_message(fake)
  expect_identical(msg$method, "specs")
  expect_identical(msg$args$specs$title$text, "My title")

  v_proxy_theme(proxy, .backgroundColor = "#000", .colorPalette = c("red", "blue"))
  msg <- last_message(fake)
  expect_identical(msg$method, "theme")
  expect_identical(msg$args$theme$colorScheme$default$palette$backgroundColor, "#000")
  expect_length(msg$args$theme$colorScheme$default$dataScheme[[1]]$scheme, 2)

  v_proxy_theme(proxy)
  msg <- last_message(fake)
  expect_length(msg$args$theme, 0)
})

test_that("v_proxy_select and v_proxy_legend work", {
  fake <- fake_session()
  proxy <- vchartProxy("chart", session = fake$session)

  v_proxy_select(proxy, x = c("a", "b"), fill = "c")
  msg <- last_message(fake)
  expect_identical(msg$method, "select")
  columns <- msg$args$data$`__vchartr_columns__`
  expect_equal(as.character(columns$x), c("a", "b"))
  expect_equal(as.character(columns$fill), c("c", "c"))

  v_proxy_select(proxy)
  expect_null(last_message(fake)$args$data)
  v_proxy_select(proxy, x = NULL)
  expect_null(last_message(fake)$args$data)
  expect_error(v_proxy_select(proxy, "a"))

  v_proxy_legend(proxy, selected = "a", index = 2)
  msg <- last_message(fake)
  expect_identical(msg$method, "legend")
  expect_equal(as.character(msg$args$selected), "a")
  expect_equal(msg$args$index, 1)
})

test_that("v_specs_brush works", {
  vc <- vchart(mtcars) %>%
    v_scatter(aes(wt, mpg)) %>%
    v_specs_brush(type = "x", removeOnClick = FALSE)
  expect_identical(vc$x$specs$brush$brushType, "x")
  expect_false(vc$x$specs$brush$removeOnClick)
  expect_equal(vc$x$specs$brush$outOfBrush$fillOpacity, 0.2)
  expect_error(v_specs_brush(vc, type = "circle"))
})

test_that("JS() options are evaluated with proxies", {
  fake <- fake_session()
  proxy <- vchartProxy("chart", session = fake$session)
  v_proxy_specs(
    proxy,
    title = list(text = "a"),
    axes = list(list(label = list(formatMethod = JS("v => v + 1"))))
  )
  msg <- last_message(fake)
  expect_length(msg$evals, 1)
  expect_match(msg$evals, "axes.*label\\.formatMethod$")

  v_proxy_specs(proxy, title = list(text = "a"))
  expect_length(last_message(fake)$evals, 0)
})

test_that("v_proxy_data sends all types of columns", {
  fake <- fake_session()
  proxy <- vchartProxy("chart", session = fake$session)
  df <- data.frame(
    x = c("a", "b"),
    y = 1:2,
    day = as.Date(c("2024-01-01", NA)),
    time = as.POSIXct("2024-01-01 10:00:00", tz = "UTC") + 0:1
  )
  df$duration <- as.difftime(c(1, 2), units = "hours")
  df$lst <- list(1, 2:3)
  v_proxy_data(proxy, df)
  columns <- last_message(fake)$args$values$`__vchartr_columns__`
  expect_identical(names(columns), c("x", "y", "day", "time", "duration"))
  expect_identical(as.character(columns$day), c("2024-01-01", NA))
  expect_identical(as.character(columns$time), c("2024-01-01 10:00:00", "2024-01-01 10:00:01"))
  expect_equal(as.numeric(columns$duration), c(1, 2))
})

test_that("v_proxy_data works with facets", {
  df <- data.frame(g = c("a", "a", "b", NA), h = 1, x = 1:4, y = 1:4)
  vc <- vchart(df) %>%
    v_scatter(aes(x, y), data_id = "mydata") %>%
    v_facet_wrap(vars(g, h))
  expect_identical(vc$x$facets$dataIds, list("mydata"))

  fake <- fake_session()
  proxy <- vchartProxy("chart", session = fake$session)
  v_proxy_data(proxy, df[2:4, ], aes(x, y), facets = vars(g, h))
  msg <- last_message(fake)
  # panels are identified in the same way as in the chart
  expect_identical(msg$args$keys, vc$x$facets$keys)
  expect_length(msg$args$panels, 3)
  expect_equal(as.numeric(msg$args$panels[[1]]$`__vchartr_columns__`$x), 2)

  v_proxy_data(proxy, df[0, ], aes(x, y), facets = c("g", "h"))
  expect_length(last_message(fake)$args$panels, 0)
})
