
mpg <- ggplot2::mpg

# v_bar -------------------------------------------------------------------

test_that("v_bar() adds data and serie", {
  vc <- vchart(table(class = mpg$class)) %>%
    v_bar(aes(class, Freq), serie_id = "myserie", data_id = "mydata")
  expect_identical(vc$x$specs$data[[1]]$id, "mydata")
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$type, "bar")
  expect_identical(serie$id, "myserie")
  expect_identical(serie$dataId, "mydata")
  expect_identical(serie$xField, "x")
  expect_identical(serie$yField, "y")
  expect_identical(serie$direction, "vertical")
  expect_identical(serie$name, "Freq")
  expect_identical(get_axis(vc, "left")$type, "linear")
  expect_identical(get_axis(vc, "bottom")$type, "band")
})

test_that("v_bar() generates ids", {
  vc <- vchart(table(class = mpg$class)) %>%
    v_bar(aes(class, Freq))
  expect_match(vc$x$specs$series[[1]]$id, "^serie_")
  expect_match(vc$x$specs$data[[1]]$id, "^data_")
  expect_identical(vc$x$specs$series[[1]]$dataId, vc$x$specs$data[[1]]$id)
})

test_that("v_bar() horizontal swaps fields and axes", {
  vc <- vchart(table(class = mpg$class)) %>%
    v_bar(aes(class, Freq), direction = "horizontal")
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$xField, "y")
  expect_identical(serie$yField, "x")
  expect_identical(get_axis(vc, "bottom")$type, "linear")
  expect_identical(get_axis(vc, "left")$type, "band")
})

test_that("v_bar() with fill: grouped or stacked", {
  dat <- as.data.frame(table(class = mpg$class, year = mpg$year))
  vc <- vchart(dat) %>%
    v_bar(aes(class, Freq, fill = year))
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$seriesField, "fill")
  expect_identical(serie$xField, c("x", "fill"))
  expect_false(serie$stack)
  expect_true(vc$x$specs$legends[[1]]$visible)
  expect_length(vc$x$specs$color, 8)

  vc <- vchart(dat) %>%
    v_bar(aes(class, Freq, fill = year), stack = TRUE)
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$xField, "x")
  expect_true(serie$stack)
})

test_that("v_bar() factors are converted to character", {
  dat <- data.frame(x = factor(c("a", "b")), y = 1:2)
  vc <- vchart(dat) %>% v_bar(aes(x, y))
  expect_type(vc$x$specs$data[[1]]$values$x, "character")
})

test_that("v_bar() additional parameters are passed to serie", {
  vc <- vchart(table(class = mpg$class)) %>%
    v_bar(aes(class, Freq), bar = list(style = list(fill = "red")))
  expect_identical(vc$x$specs$series[[1]]$bar$style$fill, "red")
})

test_that("v_bar() with select", {
  vc <- vchart(electricity_mix) %>%
    v_bar(aes(source, generation, select = country))
  n_countries <- length(unique(electricity_mix$country))
  expect_length(vc$x$select$data, n_countries)
  expect_length(vc$x$select$config$data, n_countries)
  expect_identical(vc$x$select$dataId, vc$x$specs$data[[1]]$id)
  # only first value is used for initial data
  expect_length(unique(vc$x$specs$data[[1]]$values$select), 1)
})

test_that("v_bar() with player", {
  dat <- as.data.frame(table(class = mpg$class, year = mpg$year))
  vc <- vchart(dat) %>%
    v_bar(aes(class, Freq, player = year))
  expect_length(vc$x$specs$player$specs, 2)
  expect_identical(vc$x$specs$player$specs[[1]]$data$id, vc$x$specs$data[[1]]$id)
})

test_that("layers require a vchart", {
  expect_error(v_bar(list()), "vchart")
  expect_error(v_line(list()), "vchart")
  expect_error(v_scatter(list()), "vchart")
})


# v_line / v_area ---------------------------------------------------------

test_that("v_line() chooses scale according to x", {
  vc <- vchart(dates_df()) %>% v_line(aes(date, value))
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$type, "line")
  expect_identical(serie$name, "value")
  expect_false(serie$point$visible)
  # Date are converted to number of days
  expect_identical(vc$x$specs$data[[1]]$values$x[1], as.numeric(as.Date("2024-01-01")))
  expect_s3_class(get_axis(vc, "bottom")$label$formatMethod, "JS_EVAL")
  expect_match(get_axis(vc, "bottom")$label$formatMethod, "3600 \\* 24 \\* 1000")

  vc <- vchart(datetime_df()) %>% v_line(aes(time, value))
  expect_identical(vc$x$specs$data[[1]]$values$x[1], as.numeric(as.POSIXct("2024-01-01", tz = "UTC")))
  expect_match(get_axis(vc, "bottom")$label$formatMethod, "num \\* 1000")

  vc <- vchart(data.frame(x = c("a", "b"), y = 1:2)) %>% v_line(aes(x, y))
  expect_identical(get_axis(vc, "bottom")$type, "band")

  vc <- vchart(data.frame(x = 1:2, y = 1:2)) %>% v_line(aes(x, y))
  expect_identical(get_axis(vc, "bottom")$type, "linear")
})

test_that("v_line() with colour", {
  vc <- vchart(ggplot2::economics_long) %>%
    v_line(aes(date, value01, colour = variable))
  expect_identical(vc$x$specs$series[[1]]$seriesField, "colour")
  expect_true(vc$x$specs$legends[[1]]$visible)
})

test_that("v_area() with y or ymin/ymax", {
  dat <- data.frame(x = 1:5, y = 1:5, lower = 0:4, upper = 2:6)
  vc <- vchart(dat) %>% v_area(aes(x, y))
  expect_identical(vc$x$specs$series[[1]]$type, "area")
  expect_identical(vc$x$specs$series[[1]]$yField, "y")

  vc <- vchart(dat) %>% v_area(aes(x, ymin = lower, ymax = upper))
  expect_identical(vc$x$specs$series[[1]]$type, "rangeArea")
  expect_identical(vc$x$specs$series[[1]]$yField, c("ymin", "ymax"))
  expect_identical(vc$x$specs$series[[1]]$name, "lower/upper")

  expect_error(vchart(dat) %>% v_area(aes(x)), "ymin")
})

test_that("v_area() stacked with fill", {
  vc <- vchart(eco2mix_long) %>%
    v_area(aes(date, production, fill = source), stack = TRUE)
  serie <- vc$x$specs$series[[1]]
  expect_true(serie$stack)
  expect_identical(serie$seriesField, "fill")
})


# v_smooth ----------------------------------------------------------------

test_that("v_smooth() adds a line and an area", {
  vc <- vchart(mpg, aes(displ, hwy)) %>%
    v_smooth(method = "lm", formula = y ~ x)
  types <- vapply(vc$x$specs$series, `[[`, character(1), "type")
  expect_identical(types, c("rangeArea", "line"))
  expect_identical(vc$x$specs$series[[2]]$line$style$curveType, "monotone")

  vc <- vchart(mpg, aes(displ, hwy)) %>%
    v_smooth(method = "lm", formula = y ~ x, se = FALSE)
  expect_length(vc$x$specs$series, 1)
})

test_that("v_smooth() keeps default mapping for following layers", {
  vc <- vchart(mpg, aes(displ, hwy)) %>%
    v_smooth(method = "lm", formula = y ~ x) %>%
    v_scatter()
  expect_named(vc$x$mapping, c("x", "y"))
  expect_length(vc$x$specs$series, 3)
  expect_identical(vc$x$specs$series[[3]]$type, "scatter")
})


# v_hist ------------------------------------------------------------------

test_that("v_hist() computes bins and adds a bar serie", {
  vc <- vchart(mpg) %>% v_hist(aes(hwy), bins = 10)
  expect_identical(vc$x$specs$type, "common")
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$type, "bar")
  expect_identical(serie$xField, "xmin")
  expect_identical(serie$x2Field, "xmax")
  expect_identical(serie$yField, "count")
  expect_identical(serie$tooltip$mark$title$value, "Count")
  values <- vc$x$specs$data[[1]]$values
  expect_identical(nrow(values), 10L)
  expect_identical(sum(values$count), nrow(mpg) * 1)
  # only needed variables are kept
  expect_named(values, c("xmin", "xmax", "count", "density", "ncount", "ndensity"))
  expect_identical(get_axis(vc, "bottom")$type, "linear")
  expect_identical(get_axis(vc, "left")$type, "linear")
  expect_identical(vc$x$specs$crosshair$xField$line$type, "rect")
})

test_that("v_hist() with fill", {
  vc <- vchart(mpg) %>% v_hist(aes(hwy, fill = drv), stack = TRUE)
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$seriesField, "fill")
  expect_true(serie$stack)
  expect_true("fill" %in% names(vc$x$specs$data[[1]]$values))
  expect_true(vc$x$specs$legends[[1]]$visible)
})

test_that("v_hist() can be combined with other layers", {
  dens <- density(mpg$hwy)
  vc <- vchart(mpg) %>%
    v_hist(aes(hwy), yField = "density") %>%
    v_line(aes(x, y), data = data.frame(x = dens$x, y = dens$y)) %>%
    v_mark_vline(x = mean(mpg$hwy))
  expect_identical(vc$x$specs$type, "common")
  types <- vapply(vc$x$specs$series, `[[`, character(1), "type")
  expect_identical(types, c("bar", "line"))
  expect_identical(vc$x$specs$series[[1]]$yField, "density")
  expect_length(vc$x$specs$data, 2)
  expect_length(vc$x$specs$markLine, 1)
})


# v_scatter / v_jitter ----------------------------------------------------

test_that("v_scatter() basic", {
  vc <- vchart(mpg) %>% v_scatter(aes(displ, hwy))
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$type, "scatter")
  expect_null(serie$seriesField)
  expect_false(get_axis(vc, "bottom")$zero)
  expect_true(vc$x$specs$crosshair$xField$visible)
})

test_that("v_scatter() removes missing values", {
  dat <- data.frame(x = c(1, NA, 3), y = c(1, 2, NA))
  vc <- vchart(dat) %>% v_scatter(aes(x, y))
  expect_identical(nrow(vc$x$specs$data[[1]]$values), 1L)
})

test_that("v_scatter() with discrete or continuous colour, size and shape", {
  vc <- vchart(mpg) %>% v_scatter(aes(displ, hwy, colour = class, shape = class))
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$seriesField, "colour")
  expect_identical(serie$shapeField, "colour")
  expect_identical(serie$shape$type, "ordinal")

  vc <- vchart(mpg) %>% v_scatter(aes(displ, hwy, colour = cty))
  expect_identical(vc$x$specs$color$type, "linear")
  expect_identical(vc$x$specs$legends[[1]]$type, "color")

  vc <- vchart(mpg) %>% v_scatter(aes(displ, hwy, size = cty))
  expect_identical(vc$x$specs$series[[1]]$sizeField, "size")
  expect_identical(vc$x$specs$series[[1]]$size$range, c(5, 30))
  expect_identical(vc$x$specs$legends[[1]]$type, "size")
})

test_that("v_jitter() uses a continuous axis with discrete labels", {
  vc <- vchart(mpg) %>% v_jitter(aes(class, hwy))
  expect_identical(vc$x$specs$series[[1]]$type, "scatter")
  axis <- get_axis(vc, "bottom")
  expect_identical(axis$type, "linear")
  expect_match(axis$label$formatMethod, "2seater")
})


# v_pie / v_radar ---------------------------------------------------------

test_that("v_pie()", {
  vc <- vchart(table(class = mpg$class)) %>% v_pie(aes(class, Freq))
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$type, "pie")
  expect_identical(serie$categoryField, NULL)
  expect_identical(serie$seriesField, "x")
  expect_identical(serie$valueField, "y")
  expect_true(serie$label$visible)
})

test_that("v_radar()", {
  vc <- vchart(table(class = mpg$class)) %>% v_radar(aes(class, Freq))
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$type, "radar")
  expect_identical(serie$categoryField, "x")
  orients <- vapply(vc$x$specs$axes, `[[`, character(1), "orient")
  expect_setequal(orients, c("angle", "radius"))
})


# Hierarchical charts -----------------------------------------------------

test_that("v_treemap() / v_sunburst() / v_circlepacking() create a tree", {
  dat <- data.frame(
    lvl1 = c("a", "a", "b"),
    lvl2 = c("a1", "a2", "b1"),
    value = c(1, 2, 3)
  )
  for (fun in list(v_treemap, v_sunburst, v_circlepacking)) {
    vc <- fun(vchart(dat), aes(lvl1 = lvl1, lvl2 = lvl2, value = value))
    values <- vc$x$specs$data[[1]]$values
    expect_length(values, 2)
    expect_identical(values[[1]]$name, "a")
    expect_identical(values[[1]]$value, 3)
    expect_length(values[[1]]$children, 2)
    expect_identical(values[[2]]$children[[1]]$name, "b1")
  }
})

test_that("v_treemap() with a single level", {
  vc <- vchart(table(class = mpg$class)) %>% v_treemap(aes(class, Freq))
  values <- vc$x$specs$data[[1]]$values
  expect_length(values, length(unique(mpg$class)))
  expect_named(values[[1]], c("name", "value"))
})

test_that("v_circlepacking() with root", {
  vc <- vchart(table(class = mpg$class)) %>%
    v_circlepacking(aes(class, Freq), use_root = "All")
  values <- vc$x$specs$data[[1]]$values
  expect_length(values, 1)
  expect_identical(values[[1]]$name, "All")
})


# Other charts ------------------------------------------------------------

test_that("v_heatmap() with numeric or discrete fill", {
  dat <- expand.grid(x = c("a", "b"), y = c("c", "d"), stringsAsFactors = FALSE)
  dat$value <- 1:4
  vc <- vchart(dat) %>% v_heatmap(aes(x, y, fill = value))
  expect_identical(vc$x$specs$series[[1]]$type, "heatmap")
  expect_identical(vc$x$specs$color$type, "linear")

  dat$cat <- c("u", "v", "u", "v")
  vc <- vchart(dat) %>% v_heatmap(aes(x, y, fill = cat))
  expect_identical(vc$x$specs$color$type, "ordinal")

  expect_error(vchart(dat) %>% v_heatmap(aes(x, y)), "fill")
})

test_that("v_wordcloud()", {
  vc <- vchart(top_cran_downloads) %>%
    v_wordcloud(aes(word = package, count = count, colour = package))
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$type, "wordCloud")
  expect_identical(serie$nameField, "word")
  expect_identical(serie$valueField, "count")
  expect_identical(serie$seriesField, "colour")
})

test_that("v_sankey() with source/target or levels", {
  vc <- vchart(energy_sankey) %>%
    v_sankey(aes(target, source, value = value))
  expect_identical(vc$x$specs$type, "sankey")
  values <- vc$x$specs$data[[1]]$values[[1]]
  expect_named(values, c("nodes", "links"))
  # links refer to nodes index
  expect_true(all(values$links$source %in% values$nodes$nodes_id))
  expect_true(all(values$links$target %in% values$nodes$nodes_id))

  titanic <- as.data.frame(Titanic)
  vc <- vchart(titanic) %>%
    v_sankey(aes(lvl1 = Class, lvl2 = Sex, value = Freq))
  expect_identical(vc$x$specs$categoryField, "name")
  expect_named(vc$x$specs$data[[1]]$values[[1]], "nodes")
})

test_that("v_sankey() name, list data and other options", {
  vc <- vchart(energy_sankey) %>%
    v_labs(title = "Energy") %>%
    v_sankey(aes(target, source, value = value))
  # regression: name was always NULL
  expect_identical(vc$x$specs$data[[1]]$name, "target")
  # regression: previous specs were removed
  expect_identical(vc$x$specs$title$text, "Energy")

  nodes <- data.frame(name = c("a", "b", "c"))
  links <- data.frame(source = c(0, 0), target = c(1, 2), value = c(5, 3))
  vc <- vchart() %>% v_sankey(data = list(nodes = nodes, links = links))
  expect_identical(vc$x$specs$type, "sankey")
  expect_identical(vc$x$specs$categoryField, "name")
  expect_identical(vc$x$specs$sourceField, "source")
  expect_identical(vc$x$specs$valueField, "value")
  expect_identical(vc$x$specs$data[[1]]$values[[1]]$nodes, nodes)
})

test_that("v_heatmap() legends are added to existing ones", {
  dat <- expand.grid(x = c("a", "b"), y = c("c", "d"), stringsAsFactors = FALSE)
  dat$value <- 1:4
  vc <- vchart(dat) %>%
    v_specs_legend(orient = "top") %>%
    v_heatmap(aes(x, y, fill = value))
  # regression: legend was spliced in the list of legends
  expect_length(vc$x$specs$legends, 2)
  expect_identical(vc$x$specs$legends[[2]]$type, "color")
})

test_that("v_waterfall()", {
  dat <- data.frame(x = c("a", "b", "c"), y = c(10, -5, 3))
  vc <- vchart(dat) %>% v_waterfall(aes(x, y))
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$type, "waterfall")
  expect_identical(serie$total$type, "field")
  expect_identical(get_axis(vc, "bottom")$type, "band")
  expect_true(get_axis(vc, "left")$zero)
})

test_that("v_venn() from long data", {
  dat <- data.frame(
    category = c("A", "A", "B", "B", "C"),
    values = c(1, 2, 2, 3, 3)
  )
  vc <- vchart(dat) %>% v_venn(aes(category = category, values = values))
  values <- vc$x$specs$data[[1]]$values
  sets <- vapply(values, function(x) paste(unlist(x$sets), collapse = ","), character(1))
  expect_true(all(c("A", "B", "C", "A,B", "B,C") %in% sets))
  expect_identical(vc$x$specs$series[[1]]$type, "venn")
})

test_that("v_venn() can be combined and checks mapping", {
  dat <- data.frame(category = c("A", "B"), values = c(1, 1))
  vc <- vchart(dat) %>%
    v_venn(aes(category = category, values = values), data_id = "d1") %>%
    v_venn(aes(category = category, values = values), data_id = "d2")
  # regression: data wasn't wrapped in a list
  expect_length(vc$x$specs$data, 2)
  expect_identical(vc$x$specs$data[[2]]$id, "d2")
  expect_error(vchart(dat) %>% v_venn(aes(category)), "mapping must contain")
})

test_that("v_gauge() and v_progress()", {
  vc <- vchart(data.frame(x = "Gauge", y = 0.8)) %>% v_gauge(aes(x, y))
  expect_identical(vc$x$specs$type, "gauge")
  expect_identical(vc$x$specs$valueField, "y")
  expect_identical(vc$x$specs$startAngle, -240)

  vc <- vchart(data.frame(x = 0.6)) %>% v_progress(aes(x))
  expect_identical(vc$x$specs$type, "linearProgress")
  expect_identical(vc$x$specs$data[[1]]$values$y, "Progress")
})

test_that("v_boxplot() creates a boxPlot serie on a band axis", {
  vc <- vchart(mpg) %>% v_boxplot(aes(class, hwy))
  expect_length(vc$x$specs$series, 1)
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$type, "boxPlot")
  expect_identical(serie$xField, "x")
  # regression: yField is required by VChart to draw boxes
  expect_identical(serie$yField, c("ymax", "middle", "lower", "upper", "ymin"))
  expect_identical(serie$outliersField, "outliers")
  expect_identical(get_axis(vc, "bottom")$type, "band")
  box <- vc$x$specs$data[[1]]$values
  expect_identical(box$x, sort(unique(mpg$class)))
  expect_type(box$outliers, "list")
  expect_true(any(lengths(box$outliers) > 0))
  # list column: sent by rows
  expect_s3_class(vchartr:::encode_data_frames(box), "data.frame")

  vc <- vchart(mpg) %>% v_boxplot(aes(class, hwy), outliers = FALSE)
  expect_null(vc$x$specs$series[[1]]$outliersField)
  expect_false("outliers" %in% names(vc$x$specs$data[[1]]$values))
})

test_that("v_boxplot() with color", {
  dat <- data.frame(x = rep(c("a", "b"), each = 20), y = rnorm(40), g = c("u", "v", NA, "u"))
  vc <- vchart(dat) %>% v_boxplot(aes(x, y, color = g), args_outliers = list(style = list(fill = "red")))
  serie <- vc$x$specs$series[[1]]
  expect_identical(serie$xField, c("x", "colour"))
  expect_identical(serie$seriesField, "colour")
  expect_identical(serie$outlier$style$fill, "red")
  expect_setequal(unique(vc$x$specs$data[[1]]$values$colour), c("u", "v", "NA"))
  expect_match(serie$tooltip$mark$content[[1]]$key, "Max")
})

test_that("several layers can be combined", {
  vc <- vchart(mpg, aes(displ, hwy)) %>%
    v_scatter() %>%
    v_smooth(method = "lm", formula = y ~ x, se = FALSE) %>%
    v_line(aes(displ, cty))
  expect_length(vc$x$specs$series, 3)
  expect_length(vc$x$specs$data, 3)
  ids <- vapply(vc$x$specs$data, `[[`, character(1), "id")
  data_ids <- vapply(vc$x$specs$series, `[[`, character(1), "dataId")
  expect_setequal(ids, data_ids)
})

test_that("charts can be serialized to JSON", {
  charts <- list(
    vchart(mpg) %>% v_scatter(aes(displ, hwy, colour = class)),
    vchart(dates_df()) %>% v_line(aes(date, value)),
    vchart(mpg) %>% v_boxplot(aes(class, hwy)),
    vchart(table(class = mpg$class)) %>% v_treemap(aes(class, Freq)),
    vchart(energy_sankey) %>% v_sankey(aes(target, source, value = value))
  )
  for (vc in charts) {
    json <- widget_json(vc)
    expect_type(json, "character")
    expect_true(jsonlite::validate(json))
  }
})


# player / select ---------------------------------------------------------

test_that("player and select are available in flat layers", {
  dat <- data.frame(
    x = rep(c("a", "b"), 2),
    y = 1:4,
    year = rep(c(2020, 2021), each = 2)
  )
  for (fun in list(v_bar, v_line, v_area, v_scatter, v_pie, v_radar, v_waterfall)) {
    vc <- fun(vchart(dat), aes(x, y, player = year))
    expect_length(vc$x$specs$player$specs, 2)
    # only first frame is used as initial data
    expect_identical(nrow(vc$x$specs$data[[1]]$values), 2L)

    vc <- fun(vchart(dat), aes(x, y, select = year))
    expect_length(vc$x$select$data, 2)
    expect_identical(nrow(vc$x$specs$data[[1]]$values), 2L)
  }

  dat$fill <- dat$y
  vc <- vchart(dat) %>% v_heatmap(aes(x, as.character(year), fill = fill, player = year))
  expect_length(vc$x$specs$player$specs, 2)
})

test_that("player in hierarchical charts", {
  dat <- data.frame(
    lvl1 = c("a", "a", "b", "a", "b"),
    lvl2 = c("a1", "a2", "b1", "a1", "b1"),
    value = 1:5,
    year = c(2020, 2020, 2020, 2021, 2021)
  )
  for (fun in list(v_treemap, v_sunburst, v_circlepacking)) {
    # regression: identity() was used to create the tree of each frame
    vc <- fun(vchart(dat), aes(lvl1 = lvl1, lvl2 = lvl2, value = value, player = year))
    frames <- vc$x$specs$player$specs
    expect_length(frames, 2)
    expect_identical(frames[[2]]$data$values[[1]]$name, "a")
    expect_identical(frames[[2]]$data$values[[1]]$value, 4L)
    # initial data only contains first frame
    expect_identical(vc$x$specs$data[[1]]$values[[1]]$value, 3L)
  }
})


# escaping ----------------------------------------------------------------

test_that("discrete labels with quotes are escaped", {
  dat <- data.frame(x = c("Children's", 'A "B"'), y = c(1, 2))
  vc <- vchart(dat) %>% v_jitter(aes(x, y))
  fun <- get_axis(vc, "bottom")$label$formatMethod
  expect_match(fun, '["A \\"B\\"","Children\'s"]', fixed = TRUE)
  vc <- vchart(dat) %>% v_boxplot(aes(x, y))
  expect_true("Children's" %in% vc$x$specs$data[[1]]$values$x)
})


# timezone ----------------------------------------------------------------

test_that("timezone of POSIXct is used for labels", {
  dat <- data.frame(
    time = as.POSIXct("2024-01-01", tz = "America/New_York") + 3600 * 0:9,
    value = 1:10
  )
  vc <- vchart(dat) %>% v_line(aes(time, value))
  expect_match(get_axis(vc, "bottom")$label$formatMethod, 'tz("America/New_York")', fixed = TRUE)
  # kept when scale is modified
  vc <- v_scale_x_datetime(vc, date_labels = "HH:mm")
  expect_match(get_axis(vc, "bottom")$label$formatMethod, 'tz("America/New_York")', fixed = TRUE)
  # user can override it
  vc <- v_scale_x_datetime(vc, tz = "UTC")
  expect_match(get_axis(vc, "bottom")$label$formatMethod, 'tz("UTC")', fixed = TRUE)
})


# sampling ----------------------------------------------------------------

test_that("LTTB sampling is used for large data", {
  small <- dates_df(100)
  large <- data.frame(x = seq_len(20000), y = rnorm(20000))
  vc <- vchart(small) %>% v_line(aes(date, value))
  expect_null(vc$x$specs$series[[1]]$sampling)
  vc <- vchart(large) %>% v_line(aes(x, y))
  expect_identical(vc$x$specs$series[[1]]$sampling, "lttb")
  vc <- vchart(large) %>% v_area(aes(x, y))
  expect_identical(vc$x$specs$series[[1]]$sampling, "lttb")
  # can be disabled or changed
  vc <- vchart(large) %>% v_line(aes(x, y), sampling = NULL)
  expect_false("sampling" %in% names(vc$x$specs$series[[1]]))
  vc <- vchart(large) %>% v_line(aes(x, y), sampling = "max")
  expect_identical(vc$x$specs$series[[1]]$sampling, "max")
  withr_threshold <- options(vchartr.sampling.threshold = 50)
  on.exit(options(withr_threshold))
  vc <- vchart(small) %>% v_line(aes(date, value))
  expect_identical(vc$x$specs$series[[1]]$sampling, "lttb")
})
