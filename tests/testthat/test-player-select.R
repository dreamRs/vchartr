player_df <- expand.grid(
  x = c("a", "b"),
  p = c(2, 10, 1),
  s = c("v", "u"),
  stringsAsFactors = FALSE
)
player_df$y <- player_df$p + ifelse(player_df$s == "u", 100, 0)

frames_y <- function(specs) lapply(specs, function(x) x$data$values$y)

test_that("frames of player are sorted", {
  vc <- vchart(subset(player_df, s == "v")) %>% v_bar(aes(x, y, player = p))
  # numbers: increasing order (not 1, 10, 2)
  expect_equal(frames_y(vc$x$specs$player$specs), list(c(1, 1), c(2, 2), c(10, 10)))
  # chart is initialized with the first frame
  expect_equal(vc$x$specs$data[[1]]$values$y, c(1, 1))

  df <- data.frame(x = 1, y = 1:3, p = factor(c("b", "c", "a"), levels = c("c", "b", "a")))
  vc <- vchart(df) %>% v_bar(aes(x, y, player = p))
  expect_equal(unlist(frames_y(vc$x$specs$player$specs)), c(2, 1, 3))
})

test_that("player and select can be used together", {
  vc <- vchart(player_df) %>% v_bar(aes(x, y, player = p, select = s))
  expect_equal(vc$x$specs$data[[1]]$values$y, c(1, 1))
  expect_equal(frames_y(vc$x$specs$player$specs), list(c(1, 1), c(2, 2), c(10, 10)))
  expect_named(vc$x$select$data, c("v", "u"))
  expect_equal(vc$x$select$data$u$y, c(101, 101))
  expect_equal(frames_y(vc$x$select$player$u), list(c(101, 101), c(102, 102), c(110, 110)))
})

test_that("select works with hierarchical data", {
  vc <- vchart(player_df) %>% v_treemap(aes(lvl1 = x, lvl2 = p, value = y, select = s))
  expect_length(vc$x$select$data, 2)
  expect_identical(vc$x$select$data$v[[1]]$name, "a")
  expect_false(is.null(vc$x$select$data$v[[1]]$children))
})

test_that("charts don't modify random numbers", {
  set.seed(1)
  expected <- runif(2)
  set.seed(1)
  vc <- vchart(player_df) %>% v_bar(aes(x, y))
  id <- vc$x$specs$data[[1]]$id
  expect_identical(runif(2), expected)
  # ID are unique, even with the same seed
  set.seed(1)
  vc <- vchart(player_df) %>% v_bar(aes(x, y))
  expect_false(identical(vc$x$specs$data[[1]]$id, id))
})

test_that("v_bar and v_event check arguments", {
  expect_error(vchart(player_df) %>% v_bar(aes(x)), "must have aesthetic `y`")
  vc <- vchart(player_df) %>% v_bar(aes(x, y))
  expect_null(v_event(vc, "click", fun = JS("e => e"))$x$events[[1]]$params)
  expect_error(v_event(vc, "click", fun = "e => e"), "JS()", fixed = TRUE)
})

test_that("name of the serie is used in tooltip", {
  vc <- vchart(player_df) %>% v_bar(aes(x, y), direction = "horizontal")
  expect_identical(vc$x$specs$series[[1]]$name, "y")
  expect_s3_class(vc$x$specs$tooltip$mark$content$key, "JS_EVAL")
  vc <- vchart(player_df) %>% v_scatter(aes(p, y), name = "y")
  expect_identical(vc$x$specs$series[[1]]$name, "y")
})
