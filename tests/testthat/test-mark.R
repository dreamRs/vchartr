
test_that("v_mark_vline() / v_mark_hline()", {
  vc <- vchart(dates_df()) %>%
    v_line(aes(date, value)) %>%
    v_mark_vline(x = as.Date(c("2024-02-01", "2024-03-01")), .label.text = c("A", "B")) %>%
    v_mark_hline(y = 50)
  marks <- vc$x$specs$markLine
  expect_length(marks, 3)
  expect_identical(marks[[1]]$x, as.numeric(as.Date("2024-02-01")))
  expect_identical(marks[[2]]$label$text, "B")
  expect_identical(marks[[3]]$y, 50)
  expect_identical(marks[[3]]$line$style$stroke, "#000")
})

test_that("v_mark_line() options in ... take precedence over defaults", {
  vc <- vchart(dates_df()) %>%
    v_line(aes(date, value)) %>%
    v_mark_hline(y = 50, line = list(style = list(stroke = "red")))
  expect_identical(vc$x$specs$markLine[[1]]$line$style$stroke, "red")
})

test_that("v_mark_segment()", {
  vc <- vchart(dates_df()) %>%
    v_line(aes(date, value)) %>%
    v_mark_segment(x = as.Date("2024-01-10"), xend = as.Date("2024-02-10"), y = 10, yend = 40)
  coords <- vc$x$specs$markLine[[1]]$coordinates
  expect_length(coords, 2)
  expect_identical(coords[[1]]$x, as.numeric(as.Date("2024-01-10")))
  expect_identical(coords[[2]]$y, 40)
})

test_that("v_mark_rect() converts dates", {
  vc <- vchart(dates_df(), aes(value, date)) %>%
    v_scatter() %>%
    v_mark_rect(ymin = as.Date("2024-01-10"), ymax = as.Date("2024-01-20"))
  area <- vc$x$specs$markArea[[1]]
  expect_identical(area$y, as.numeric(as.Date("2024-01-10")))
  # regression: ymax wasn't converted
  expect_identical(area$y1, as.numeric(as.Date("2024-01-20")))
  expect_identical(area$area$style$fill, "grey35")
})

test_that("several v_mark_rect() add several areas", {
  vc <- vchart(dates_df()) %>%
    v_line(aes(date, value)) %>%
    v_mark_rect(xmin = as.Date("2024-01-10"), xmax = as.Date("2024-01-20")) %>%
    v_mark_rect(xmin = as.Date("2024-02-10"), xmax = as.Date("2024-02-20"), .label.text = "B")
  # regression: second area was ignored
  expect_length(vc$x$specs$markArea, 2)
  expect_identical(vc$x$specs$markArea[[2]]$label$text, "B")

  vc <- vchart(dates_df()) %>%
    v_line(aes(date, value)) %>%
    v_mark_rect(xmin = as.Date(c("2024-01-10", "2024-02-10")), xmax = as.Date(c("2024-01-20", "2024-02-20")))
  expect_length(vc$x$specs$markArea, 2)
})

test_that("v_mark_polygon()", {
  coords <- data.frame(x = c(1, 2, 3), y = c(1, 3, 1))
  vc <- vchart(data.frame(x = 1:3, y = 1:3)) %>%
    v_scatter(aes(x, y)) %>%
    v_mark_polygon(coords)
  poly <- vc$x$specs$markArea[[1]]$coordinates
  expect_length(poly, 3)
  expect_identical(poly[[2]], list(x = 2, y = 3))
  expect_error(v_mark_polygon(vc, data.frame(x = 1)), "two columns")
})
