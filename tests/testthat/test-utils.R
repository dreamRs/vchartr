
test_that("get_scale() identifies scale type", {
  expect_identical(vchartr:::get_scale(1:3), "continuous")
  expect_identical(vchartr:::get_scale(c(1.5, 2)), "continuous")
  expect_identical(vchartr:::get_scale(letters), "discrete")
  expect_identical(vchartr:::get_scale(factor(letters)), "discrete")
  expect_identical(vchartr:::get_scale(Sys.Date()), "date")
  expect_identical(vchartr:::get_scale(Sys.time()), "datetime")
  expect_identical(vchartr:::get_scale(NULL), NA_character_)
})

test_that("eval_mapping_() converts types and stores scales", {
  dat <- data.frame(
    x = as.Date("2024-01-01") + 0:2,
    y = 1:3,
    fill = factor(c("a", "b", "c"))
  )
  mapdata <- vchartr:::eval_mapping_(dat, aes(x, y, fill = fill))
  expect_type(mapdata$x, "double")
  expect_type(mapdata$fill, "character")
  expect_identical(attr(mapdata, "scale_x"), "date")
  expect_identical(attr(mapdata, "scale_y"), "continuous")
  expect_identical(attr(mapdata, "scale_fill"), "discrete")

  dat$y[2] <- NA
  expect_identical(nrow(vchartr:::eval_mapping_(dat, aes(x, y), na_rm = TRUE)), 2L)
})

test_that("create_tree() builds nested lists", {
  dat <- data.frame(l1 = c("a", "a", "b"), l2 = c("x", "y", "z"), v = 1:3)
  tree <- vchartr:::create_tree(dat, levels = c("l1", "l2"), value = "v")
  expect_length(tree, 2)
  expect_identical(tree[[1]]$value, 3L)
  expect_identical(vapply(tree[[1]]$children, `[[`, character(1), "name"), c("x", "y"))
  expect_error(vchartr:::create_tree(dat, levels = "unknown", value = "v"), "levels")
})

test_that("merge_args() and drop_args()", {
  expect_identical(vchartr:::merge_args(NULL, list(a = 1)), list(a = 1))
  expect_identical(vchartr:::merge_args(list(a = 1), NULL), list(a = 1))
  expect_identical(
    vchartr:::merge_args(list(a = 1, b = 2), list(b = 3)),
    list(a = 1, b = 3)
  )
  expect_identical(vchartr:::drop_args(list(a = 1, b = 2), "a"), list(b = 2))
})

test_that("dropNulls() / list_()", {
  expect_identical(vchartr:::dropNulls(list(a = NULL, b = 1)), list(b = 1))
  expect_identical(vchartr:::list_(a = NULL, b = 1), list(b = 1))
  expect_identical(vchartr:::dropNullsOrEmpty(list(a = list(), b = 1)), list(b = 1))
})

test_that("to_camel_case()", {
  expect_identical(vchartr:::to_camel_case("fill_opacity"), "fillOpacity")
  expect_identical(vchartr:::to_camel_case("line_dash_offset"), "lineDashOffset")
})
