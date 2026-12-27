
#' Create a Bar Chart
#'
#' @param vc A chart initialized with [vchart()].
#' @param mapping Default list of aesthetic mappings to use for chart.
#' @param data Default dataset to use for chart. If not already
#'  a `data.frame`, it will be coerced to with `as.data.frame`.
#' @param name Name for the serie, only used for single serie (no `color`/`fill` aesthetic supplied).
#' @param stack Whether to stack the data or not (if `fill` aesthetic is provided).
#' @param percent Whether to display the data as a percentage.
#' @param direction The direction configuration of the chart: `"vertical"` (default) or `"horizontal"`.
#' @param ... Additional parameters for the serie.
#' @param data_id,serie_id ID for the data/serie, can be used to further customize the chart with [v_specs()].
#' @param data_specs Additional options for the data,
#'  see [online documentation](https://visactor.io/vchart/option/commonChart#data(IDataType%7CIDataType%5B%5D).IDataValues).
#'
#' @details
#' With aesthetics `ymin` and `ymax` (instead of `y`), bars are drawn between two values
#'  (range column chart). Use dates for `ymin` and `ymax` with `direction = "horizontal"`
#'  to create a Gantt chart.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @importFrom rlang eval_tidy has_name exec
#'
#' @example examples/v_bar.R
v_bar <- function(vc,
                  mapping = NULL,
                  data = NULL,
                  name = NULL,
                  stack = FALSE,
                  percent = FALSE,
                  direction = c("vertical", "horizontal"),
                  ...,
                  serie_id = NULL,
                  data_id = NULL,
                  data_specs = list()) {
  direction <- match.arg(direction)
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, mapping)
  vc$x$type <- c(vc$x$type, "bar")
  is_range <- !has_name(mapping, "y") && all(has_name(mapping, c("ymin", "ymax")))
  if (!is_range && !has_name(mapping, "y"))
    stop("v_bar() must have aesthetic `y` or `ymin`/`ymax`", call. = FALSE)
  if (is_range & is.null(name))
    name <- paste(rlang::as_label(mapping$ymin), rlang::as_label(mapping$ymax), sep = "/")
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  data <- modifyList(
    list(
      id = data_id, 
      values = filter_values(mapdata)
    ),
    data_specs
  )
  vc <- .vchart_specs(vc, "data", list(data))
  serie <- list_(
    type = if (is_range) "rangeColumn" else "bar",
    id = serie_id,
    dataId = data_id,
    name = name,
    seriesField = if (has_name(mapping, "fill")) "fill",
    stack = if (!is_range) stack,
    percent = if (!is_range) percent,
    direction = direction
  )
  value_field <- if (is_range) c("ymin", "ymax") else "y"
  if (direction == "horizontal") {
    serie$xField <- value_field
    serie$yField <- "x"
    if (has_name(mapping, "group"))
      serie$yField <- c("group", serie$yField)
    if (has_name(mapping, "fill") & isFALSE(stack) & !is_range)
      serie$yField <- c(serie$yField, "fill")
    if (is.null(name) & !is.null(mapping$y))
      serie$name <- rlang::as_label(mapping$y)
    vc <- v_specs_axes(vc, position = "bottom", type = "linear")
    vc <- v_specs_axes(vc, position = "left", type = "band")
  } else {
    serie$xField <- "x"
    if (has_name(mapping, "group"))
      serie$xField <- c("group", serie$xField)
    if (has_name(mapping, "fill") & isFALSE(stack) & !is_range)
      serie$xField <- c(serie$xField, "fill")
    serie$yField <- value_field
    if (is.null(name) & !is.null(mapping$y))
      serie$name <- rlang::as_label(mapping$y)
    vc <- v_specs_axes(vc, position = "left", type = "linear")
    vc <- v_specs_axes(vc, position = "bottom", type = "band")
  }
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  if (!is_range)
    vc <- default_tooltip(vc)
  # dates on value axis (e.g. Gantt chart)
  value_position <- if (direction == "horizontal") "bottom" else "left"
  scale_y <- attr(mapdata, "scale_y")
  if (identical(scale_y, "date")) {
    vc <- v_scale_y_date(vc, position = value_position)
  } else if (identical(scale_y, "datetime")) {
    vc <- v_scale_y_datetime(vc, tz = attr(mapdata, "tz_y"), position = value_position)
  }
  # dates as categories
  if (!has_name(mapping, "group")) {
    category_position <- if (direction == "horizontal") "left" else "bottom"
    vc <- default_scale_time(vc, mapdata, "x", position = category_position)
  }
  if (has_name(mapping, "fill")) {
    vc <- default_palette(vc)
  }
  vc <- add_player_select(vc, mapdata, data_id)
  return(vc)
}




#' Create a Line Chart
#'
#' @inheritParams v_bar
#' @param line Line's options, such as curve interpolation type,
#'  see [online documentation](https://www.visactor.io/vchart/option/lineChart#line.style.curveType)
#' @param point Options for showing points on lines or not.
#'
#' @details
#' When data has more than 10 000 rows, lines are sampled in the browser with the
#'  Largest-Triangle-Three-Buckets algorithm (`sampling = "lttb"`) to render large time series faster.
#'  Use `sampling = NULL` to disable it, another method (`"min"`, `"max"`, `"sum"`, `"average"`),
#'  or change the threshold with `options(vchartr.sampling.threshold = ...)`.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_line.R
v_line <- function(vc,
                   mapping = NULL,
                   data = NULL,
                   name = NULL,
                   line = list(
                     style = list(
                       curveType = "linear",
                       lineDash = 0,
                       stroke = NULL
                     )
                   ),
                   point = list(visible = FALSE),
                   ...,
                   serie_id = NULL,      
                   data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, mapping)
  vc$x$type <- c(vc$x$type, "line")
  if (is.null(name)) {
    if (!is.null(mapping$y)) {
      name <- rlang::as_label(mapping$y)
    }
  }
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  vc <- .vchart_specs(
    vc, "data",
    list(list(id = data_id, values = filter_values(mapdata)))
  )
  serie <- list_(
    type = "line",
    name = name,
    id = serie_id,
    dataId = data_id,
    xField = "x",
    yField = "y",
    seriesField = if (has_name(mapping, "colour")) "colour",
    point = point,
    line = line,
    sampling = default_sampling(mapdata)
  )
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  scale_x <- attr(mapdata, "scale_x")
  if (identical(scale_x, "discrete")) {
    vc <- v_scale_x_discrete(vc)
  } else if (identical(scale_x, "date")) {
    vc <- v_scale_x_date(vc)
  } else if (identical(scale_x, "datetime")) {
    vc <- v_scale_x_datetime(vc, tz = attr(mapdata, "tz_x"))
  } else {
    vc <- v_scale_x_continuous(vc)
  }
  if (has_name(mapping, "colour")) {
    vc <- v_specs_legend(vc, visible = TRUE)
  }
  vc <- v_scale_y_continuous(vc)
  vc <- add_player_select(vc, mapdata, data_id)
  return(vc)
}



#' Create an Smooth Line Chart
#'
#' @inheritParams v_bar
#' @inheritParams ggplot2::stat_smooth
#' @param ... Additional parameters for lines.
#' @param args_area Arguments for area.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @importFrom rlang sym exec
#' @importFrom ggplot2 ggplot geom_smooth scale_color_identity layer_data
#'
#' @example examples/v_smooth.R
v_smooth <- function(vc,
                     mapping = NULL,
                     data = NULL,
                     name = NULL,
                     method = NULL,
                     formula = NULL,
                     se = TRUE,
                     n = 80,
                     span = 0.75,
                     ...,
                     args_area = NULL,
                     serie_id = NULL,        
                     data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  p <- ggplot(data = data, mapping = mapping) +
    geom_smooth(
      method = method,
      formula = formula,
      se = se,
      n = n,
      span = span
    ) +
    scale_color_identity()
  mapdata <- layer_data(p, i = 1L)
  vc$x$type <- c(vc$x$type, "smooth")
  # default mapping is removed while adding layers based on computed data,
  # then restored so that following layers can still use it
  mapping_vc <- vc$x$mapping
  vc$x$mapping <- NULL
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  if (isTRUE(se)) {
    mapping_area <- aes(x = !!sym("x"), ymin = !!sym("ymin"), ymax = !!sym("ymax"))
    if (has_name(mapping, "colour"))
      mapping_area <- c(mapping_area, aes(fill = !!sym("colour")))
    args_area <- args_area %||% list()
    args_area$vc <- vc
    args_area$mapping <- mapping_area
    args_area$data <- mapdata
    if (is.null(args_area$area$style$fill) & is.null(mapping$fill))
      args_area$area$style$fill <- "grey60"
    if (is.null(args_area$area$style$fillOpacity))
      args_area$area$style$fillOpacity <- 0.3
    vc <- rlang::exec(v_area, !!!args_area)
  }
  args_line <- list(...)
  args_line$vc <- vc
  mapping_line <- aes(x = !!sym("x"), y = !!sym("y"))
  if (has_name(mapping, "colour"))
    mapping_line <- c(mapping_line, aes(colour = !!sym("colour")))
  args_line$mapping <- mapping_line
  args_line$data <- mapdata
  args_line$data_id <- data_id
  args_line$serie_id <- serie_id
  if (is.null(args_line$line$style$curveType))
    args_line$line$style$curveType <- "monotone"
  vc <- rlang::exec(v_line, !!!args_line)
  time_x <- get_time_x(data, mapping)
  if (!is.null(time_x))
    vc <- default_scale_time(vc, time_x, "x", position = "bottom")
  vc$x$mapping <- mapping_vc
  return(vc)
}




#' Create an Area Chart
#'
#' @inheritParams v_line
#' @param stack Whether to stack the data or not (if `fill` aesthetic is provided).
#' @param area Area's options, such as curve interpolation type,
#'  see [online documentation](https://www.visactor.io/vchart/option/AreaChart#area.style.curveType).
#' @param line Options for showing lines or not.
#'
#' @inherit v_line details
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_area.R
v_area <- function(vc,
                   mapping = NULL,
                   data = NULL,
                   name = NULL,
                   stack = FALSE,
                   area = list(
                     style = list(
                       curveType = "linear",
                       fill = NULL,
                       fillOpacity = NULL
                     )
                   ),
                   point = list(visible = FALSE),
                   line = list(visible = FALSE),
                   ...,
                   serie_id = NULL,         
                   data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, mapping)
  vc$x$type <- c(vc$x$type, "area")
  if (is.null(name)) {
    if (!is.null(mapping$y)) {
      name <- rlang::as_label(mapping$y)
    }
    if (!is.null(mapping$ymin) & !is.null(mapping$ymax)) {
      name <- paste(rlang::as_label(mapping$ymin), rlang::as_label(mapping$ymax), sep = "/")
    }
  }
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  vc <- .vchart_specs(
    vc, "data",
    list(
      list(
        id = data_id,
        values = filter_values(mapdata)
      )
    )
  )
  if (has_name(mapping, "y")) {
    type <- "area"
    yField <- "y"
  } else if (all(has_name(mapping, c("ymin", "ymax")))) {
    type <- "rangeArea"
    yField <- c("ymin", "ymax")
  } else {
    stop("v_area() must have aesthetic `y` or `ymin`/`ymax`", call. = FALSE)
  }
  serie <- list_(
    type = type,
    name = name,
    id = serie_id,
    dataId = data_id,
    xField = "x",
    yField = yField,
    seriesField = if (has_name(mapping, "fill")) "fill",
    stack = isTRUE(stack),
    point = point,
    line = line,
    area = area,
    sampling = default_sampling(mapdata)
  )
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  scale_x <- attr(mapdata, "scale_x")
  if (identical(scale_x, "discrete")) {
    vc <- v_scale_x_discrete(vc)
  } else if (identical(scale_x, "date")) {
    vc <- v_scale_x_date(vc)
  } else if (identical(scale_x, "datetime")) {
    vc <- v_scale_x_datetime(vc, tz = attr(mapdata, "tz_x"))
  } else {
    vc <- v_scale_x_continuous(vc)
  }
  if (has_name(mapping, "fill")) {
    vc <- default_palette(vc)
  }
  vc <- v_scale_y_continuous(vc)
  vc <- add_player_select(vc, mapdata, data_id)
  return(vc)
}



#' Create an Histogram
#'
#' @inheritParams v_bar
#' @inheritParams ggplot2::stat_bin
#' @param ... Additional properties for histogram bars.
#'
#' @details
#' Bins are computed in R with [ggplot2::geom_histogram()], then displayed as a bar serie,
#'  so the histogram can be combined with other layers (e.g. [v_line()], [v_mark_vline()]).
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_hist.R
v_hist <- function(vc,
                   mapping = NULL,
                   data = NULL,
                   name = NULL,
                   stack = FALSE,
                   bins = 30,
                   binwidth = NULL,
                   ...,
                   serie_id = NULL,         
                   data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  p <- ggplot2::ggplot(data = data, mapping = mapping)
  p <- p + ggplot2::geom_histogram(bins = bins, binwidth = binwidth) +
    ggplot2::scale_fill_identity()
  mapdata <- ggplot2::layer_data(p, i = 1L)
  vc$x$type <- c(vc$x$type, "hist")
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  # keep only computed variables used in the chart
  vars <- intersect(c("xmin", "xmax", "count", "density", "ncount", "ndensity"), names(mapdata))
  if (has_name(mapping, "fill"))
    vars <- c(vars, "fill")
  mapdata <- mapdata[, vars, drop = FALSE]
  vc <- .vchart_specs(
    vc, "data",
    list(list(id = data_id, values = mapdata))
  )
  time_x <- get_time_x(data, mapping)
  if (is.null(time_x)) {
    # number of decimals according to the width of the bins
    width <- stats::median(mapdata$xmax - mapdata$xmin)
    digits <- if (isTRUE(width > 0)) max(0, ceiling(-log10(width)) + 1) else 0
    format_x <- sprintf("v => Number(v.toFixed(%s))", min(digits, 20))
  } else {
    format_x <- time_x_format(time_x)
  }
  serie <- list_(
    type = "bar",
    id = serie_id,
    dataId = data_id,
    name = name,
    xField = "xmin",
    x2Field = "xmax",
    yField = "count",
    seriesField = if (has_name(mapping, "fill")) "fill",
    stack = stack,
    tooltip = list(
      mark = list(
        title = list(
          key = "title",
          value = if (!has_name(mapping, "fill")) {
            name %||% "Count"
          } else {
            JS("datum => datum[\'fill\']")
          }
        ),
        content = list(
          list(
            key = JS(sprintf(
              "(function() {const fmt = %s; return datum => fmt(datum.xmin) + \' \u2013 \' + fmt(datum.xmax);})()",
              format_x
            )),
            value = JS("datum => datum[\'count\']")
          )
        )
      )
    )
  )
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  vc <- v_specs_axes(vc, position = "left", type = "linear")
  vc <- v_specs_axes(vc, position = "bottom", type = "linear", zero = FALSE)
  if (!is.null(time_x))
    vc <- default_scale_time(vc, time_x, "x", position = "bottom")
  if (is.null(vc$x$specs$crosshair)) {
    # highlight hovered bin, as in VChart's histogram chart
    vc$x$specs$crosshair <- list(
      xField = list(visible = TRUE, line = list(visible = TRUE, type = "rect"))
    )
  }
  if (has_name(mapping, "fill")) {
    vc <- default_palette(vc)
  }
  return(vc)
}





#' Create a Scatter Chart
#'
#' @inheritParams v_bar
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_scatter.R
v_scatter <- function(vc,
                      mapping = NULL,
                      data = NULL,
                      name = NULL,
                      ...,
                      serie_id = NULL,      
                      data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, mapping, na_rm = TRUE)
  vc$x$type <- c(vc$x$type, "scatter")
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  vc <- .vchart_specs(
    vc, "data",
    list(list(id = data_id, values = filter_values(mapdata)))
  )
  shapeField <- NULL
  if (has_name(mapping, "shape"))
    shapeField <- "shape"
  if (identical(mapping$colour, mapping$shape))
    shapeField <- "colour"
  shape <- if (!is.null(shapeField))
    list(type = "ordinal")
  serie <- list_(
    type = "scatter",
    id = serie_id,
    dataId = data_id,
    name = name,
    xField = "x",
    yField = "y",
    seriesField = if (has_name(mapping, "colour")) "colour",
    sizeField = if (has_name(mapping, "size")) "size",
    shapeField = shapeField,
    shape = shape
  )
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  vc <- v_specs_axes(
    vc, position = "left",
    type = "linear",
    domainLine = list(visible = TRUE),
    zero = FALSE
  )
  vc <- v_specs_axes(
    vc, position = "bottom",
    type = "linear",
    domainLine = list(visible = TRUE),
    zero = FALSE
  )
  vc <- .vchart_specs(
    vc, "crosshair",
    list(
      xField = list(
        visible = TRUE,
        line = list(visible = TRUE, type= "line"),
        label = list(visible = TRUE)
      ),
      yField = list(
        visible = TRUE,
        line = list(visible = TRUE, type= "line"),
        label = list(visible = TRUE)
      )
    )
  )
  # vc <- .vchart_specs(vc, "legends", list())
  vc <- default_tooltip(vc)
  vc <- default_scale_time(vc, mapdata, "x", position = "bottom")
  vc <- default_scale_time(vc, mapdata, "y", position = "left")
  scale_colour <- attr(mapdata, "scale_colour")
  if (identical(scale_colour, "continuous")) {
    vc <- v_scale_colour_gradient(vc)
  } else if (!is.na(scale_colour)) {
    vc <- default_palette(vc)
  }
  scale_size <- attr(mapdata, "scale_size")
  if (identical(scale_size, "continuous")) {
    vc <- v_scale_size(vc)
  }
  vc <- add_player_select(vc, mapdata, data_id)
  return(vc)
}


#' Create Jittered Points Scatter Chart
#'
#' @inheritParams v_scatter
#' @inheritParams ggplot2::geom_jitter
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @importFrom rlang syms set_names
#' @importFrom ggplot2 ggplot geom_jitter scale_color_identity layer_data layer_scales
#'
#' @example examples/v_jitter.R
v_jitter <- function(vc,
                     mapping = NULL,
                     data = NULL,
                     name = NULL,
                     width = NULL,
                     height = NULL,
                     ...,
                     serie_id = NULL,      
                     data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, mapping)
  p <- ggplot(data = data, mapping = mapping) +
    geom_jitter(width = width, height = height) +
    scale_color_identity()
  ldata <- layer_data(p, i = 1L)
  lscales <- layer_scales(p)
  vc <- v_scatter(
    vc = vc,
    mapping = aes(!!!syms(set_names(names(mapping), names(mapping)))),
    data = ldata,
    name = name,
    ...,
    data_id = data_id,
    serie_id = serie_id
  )
  if (identical(attr(mapdata, "scale_x"), "discrete")) {
    vc <- v_scale_x_continuous(
      vc,
      zero = FALSE,
      softMin = 0,
      softMax = max(ldata$group) + 1,
      breaks = ldata$group,
      labels = JS(
        "function(value) {",
        sprintf("var labels = %s;", js_array(lscales$x$get_limits())),
        "return labels[value - 1];",
        "}"
      )
    )
  }
  vc <- default_scale_time(vc, mapdata, "x", position = "bottom")
  return(vc)
}


#' Create a Pie Chart
#'
#' @inheritParams v_bar
#' @param label Options for displaying labels on the pie chart.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_pie.R
v_pie <- function(vc,
                  mapping = NULL,
                  data = NULL,
                  name = NULL,
                  label = list(visible = TRUE),
                  ...,
                  serie_id = NULL,            
                  data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, mapping, na_rm = TRUE)
  mapdata <- dates_as_text(mapdata)
  vc$x$type <- c(vc$x$type, "pie")
  if (is.null(name) & !is.null(mapping$y))
    name <- rlang::as_label(mapping$y)
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  vc <- .vchart_specs(
    vc, "data",
    list(list(id = data_id, values = filter_values(mapdata)))
  )
  serie <- list_(
    type = "pie",
    id = serie_id,
    dataId = data_id,
    seriesField = "x",
    valueField = "y",
    label = label
  )
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  vc <- add_player_select(vc, mapdata, data_id)
  return(vc)
}




#' Create a Radar Chart
#'
#' @inheritParams v_bar
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_radar.R
v_radar <- function(vc,
                    mapping = NULL,
                    data = NULL,
                    name = NULL,
                    ...,
                    serie_id = NULL,       
                    data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, mapping, na_rm = TRUE)
  mapdata <- dates_as_text(mapdata)
  vc$x$type <- c(vc$x$type, "radar")
  if (is.null(name) & !is.null(mapping$y))
    name <- rlang::as_label(mapping$y)
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  vc <- .vchart_specs(
    vc, "data",
    list(
      list(
        id = data_id,
        values = filter_values(mapdata)
      )
    )
  )
  serie <- list_(
    type = "radar",
    id = serie_id,
    dataId = data_id,
    categoryField = "x",
    valueField = "y",
    seriesField = if (has_name(mapping, "colour")) "colour"
  )
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  vc <- v_specs_axes(vc, position = "angle")
  vc <- v_specs_axes(vc, position = "radius")
  if (has_name(mapping, "colour")) {
    vc <- v_specs_legend(vc, visible = TRUE)
  }
  vc <- add_player_select(vc, mapdata, data_id)
  return(vc)
}




#' Create a Circle Packing Chart
#'
#' @inheritParams v_bar
#' @param drill Drill-down function switch.
#' @param use_root Add a root level in the hierarchy, can be `TRUE`
#'  (in this case root level will be named `root`) or a `character` (use as the name for the root level).
#' @param fill_opacity Fill opacity, a JS function determining the opacity of the elements.
#' @param label_visible A JS function to control visibility of labels.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_circlepacking.R
v_circlepacking <- function(vc,
                            mapping = NULL,
                            data = NULL,
                            name = NULL,
                            drill = TRUE,
                            use_root = FALSE,
                            fill_opacity = JS("d => d.isLeaf ? 0.75 : 0.25;"),
                            label_visible = JS("d => d.depth === 1;"),
                            ...,
                            serie_id = NULL,   
                            data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, mapping)
  vc$x$type <- c(vc$x$type, "circlepacking")
  if (is.null(name) & !is.null(mapping$y))
    name <- rlang::as_label(mapping$y)
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  lvl_vars <- grep(pattern = "lvl\\d*", x = names(mapping), value = TRUE)
  lvl_vars <- sort(lvl_vars)
  if (length(lvl_vars) > 1) {
    values <- create_tree(
      data = filter_values(mapdata),
      levels = lvl_vars,
      value = "value"
    )
  } else {
    values <- create_values(filter_values(mapdata), .names = list(name = "x", value = "y"))
  }
  if (isTRUE(use_root) | is.character(use_root)) {
    if (isTRUE(use_root))
      use_root <- "root"
    values <- list(
      list(
        name = use_root,
        children = values
      )
    )
  }
  vc <- .vchart_specs(
    vc, "data",
    list(
      list(
        id = data_id,
        values = values
      )
    )
  )
  serie <- list_(
    type = "circlePacking",
    id = serie_id,
    dataId = data_id,
    name = name,
    categoryField = "name",
    valueField = "value",
    drill = drill
  )
  if (!is.null(fill_opacity)) {
    serie$circlePacking$style$fillOpacity <- fill_opacity
  }
  if (!is.null(label_visible)) {
    serie$label$style$visible <- label_visible
  }
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  if (has_player(mapdata) || has_select(mapdata)) {
    if (length(lvl_vars) > 1) {
      vc <- add_player_select(
        vc,
        mapdata,
        data_id,
        fun_values = create_tree,
        levels = lvl_vars,
        value = "value"
      )
    } else {
      vc <- add_player_select(
        vc, 
        mapdata,
        data_id,
        fun_values = create_values,
        .names = list(name = "x", value = "y")
      )
    }
  }
  return(vc)
}






#' Create a Treemap Chart
#'
#' @inheritParams v_bar
#' @param drill Drill-down function switch.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_treemap.R
v_treemap <- function(vc,
                      mapping = NULL,
                      data = NULL,
                      name = NULL,
                      drill = TRUE,
                      ...,
                      serie_id = NULL,      
                      data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, mapping)
  vc$x$type <- c(vc$x$type, "treemap")
  if (is.null(name) & !is.null(mapping$y))
    name <- rlang::as_label(mapping$y)
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  lvl_vars <- grep(pattern = "lvl\\d*", x = names(mapping), value = TRUE)
  lvl_vars <- sort(lvl_vars)
  if (length(lvl_vars) > 1) {
    values <- create_tree(
      data = filter_values(mapdata),
      levels = lvl_vars,
      value = "value"
    )
  } else {
    values <- create_values(filter_values(mapdata), .names = list(name = "x", value = "y"))
  }
  vc <- .vchart_specs(
    vc, "data",
    list(
      list(
        id = data_id,
        values = values
      )
    )
  )
  serie <- list_(
    type = "treemap",
    id = serie_id,
    dataId = data_id,
    name = name,
    categoryField = "name",
    valueField = "value",
    drill = drill
  )
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  if (has_player(mapdata) || has_select(mapdata)) {
    if (length(lvl_vars) > 1) {
      vc <- add_player_select(
        vc, mapdata, data_id,
        fun_values = create_tree,
        levels = lvl_vars,
        value = "value"
      )
    } else {
      vc <- add_player_select(
        vc, mapdata, data_id,
        fun_values = create_values,
        .names = list(name = "x", value = "y")
      )
    }
  }
  return(vc)
}





#' Create a Heatmap Chart
#'
#' @inheritParams v_bar
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_heatmap.R
v_heatmap <- function(vc,
                      mapping = NULL,
                      data = NULL,
                      name = NULL,
                      ...,
                      serie_id = NULL,     
                      data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, mapping)
  vc$x$type <- c(vc$x$type, "heatmap")
  if (is.null(name) & !is.null(mapping$y))
    name <- rlang::as_label(mapping$y)
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  if (is.numeric(mapdata$fill)) {
    color <- list(
      type = "linear",
      domain = range(pretty(range(mapdata$fill, na.rm = TRUE))),
      range = c(
        "#440154", "#482878", "#3E4A89", "#31688E", "#26828E",
        "#1F9E89", "#35B779", "#6DCD59", "#B4DE2C", "#FDE725"
      )
    )
    legend <- list(
      visible = TRUE,
      type = "color",
      field = "fill",
      seriesId = serie_id
    )
  } else if (is.character(mapdata$fill)) {
    color <- list(
      type = "ordinal"
    )
    legend <- list(
      visible = TRUE,
      type = "discrete",
      field = "fill",
      scale = "color",
      seriesId = serie_id
    )
  } else {
    stop(
      "vheatmap: `fill` aesthetic is required, and must either be a numeric or a character",
      call. = FALSE
    )
  }
  vc <- .vchart_specs(
    vc, "data",
    list(
      list(
        id = data_id,
        values = filter_values(mapdata)
      )
    )
  )
  serie <- list_(
    type = "heatmap",
    id = serie_id,
    dataId = data_id,
    name = name,
    xField = "x",
    yField = "y",
    valueField = "fill",
    cell = list(
      style = list(
        fill = list(field = "fill", scale = "color")
      )
    )
  )
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  vc <- .vchart_specs(vc, "color", color)
  vc <- .vchart_specs(vc, "legends", list(legend))
  vc <- v_specs_axes(
    vc,
    position = "left",
    type = "band",
    grid = list(visible = FALSE),
    domainLine = list(visible = FALSE)
  )
  vc <- v_specs_axes(
    vc,
    position = "bottom",
    type = "band",
    grid = list(visible = FALSE),
    domainLine = list(visible = FALSE)
  )
  domains <- attr(mapdata, "domains")
  if (!is.null(domains$x))
    vc <- v_specs_axes(vc, position = "bottom", domain = as.list(domains$x))
  if (!is.null(domains$y))
    vc <- v_specs_axes(vc, position = "left", domain = as.list(domains$y))
  vc <- default_scale_time(vc, mapdata, "x", position = "bottom")
  vc <- default_scale_time(vc, mapdata, "y", position = "left")
  vc <- add_player_select(vc, mapdata, data_id)
  return(vc)
}



#' Create a Wordcloud
#'
#' @inheritParams v_bar
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_wordcloud.R
#' @examples
#' \donttest{
#' 
#' # Use an image to shape the wordcloud
#' vchart(top_cran_downloads) %>%
#'   v_wordcloud(
#'     aes(word = package, count = count, color = package),
#'     maskShape = "https://jeroen.github.io/images/Rlogo.png"
#'   )
#'   
#' }
v_wordcloud <- function(vc,
                        mapping = NULL,
                        data = NULL,
                        name = NULL,
                        ...,
                        serie_id = NULL,     
                        data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, rename_aes_lvl(mapping))
  vc$x$type <- c(vc$x$type, "wordcloud")
  if (is.null(name) & !is.null(mapping$word))
    name <- rlang::as_label(mapping$word)
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  vc <- .vchart_specs(
    vc, "data",
    list(
      list(
        id = data_id,
        values = mapdata
      )
    )
  )
  serie <- list_(
    type = "wordCloud",
    id = serie_id,
    dataId = data_id,
    name = name,
    nameField = "word",
    valueField = "count",
    seriesField = if (has_name(mapping, "colour")) "colour"
  )
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  return(vc)
}






#' Create a Sankey Chart
#'
#' @inheritParams v_bar
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_sankey.R
v_sankey <- function(vc,
                     mapping = NULL,
                     data = NULL,
                     name = NULL,
                     ...,
                     serie_id = NULL,      
                     data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- data %||% vc$x$data
  if (!(is.list(data) && !is.data.frame(data) && !is.null(data$nodes) && !is.null(data$links)))
    data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  vc$x$type <- c(vc$x$type, "sankey")
  if (is.null(name) & !is.null(mapping$x))
    name <- rlang::as_label(mapping$x)
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  specs <- list(
    type = "sankey",
    label = list(
      visible = TRUE,
      style = list(fontSize = 10)
    ),
    ...
  )
  mapdata <- NULL
  if (is.data.frame(data) && length(mapping) > 0) {
    if (has_name(mapping, "lvl1") & has_name(mapping, "value")) {
      mapdata <- eval_mapping(data, mapping)
      lvl_vars <- grep(pattern = "lvl\\d*", x = names(mapdata), value = TRUE)
      lvl_vars <- sort(lvl_vars)
      specs$data <- list(
        list(
          name = name,
          id = data_id,
          values = list(
            list(
              nodes = create_tree(as.data.frame(mapdata), lvl_vars, value = "value")
            )
          )
        )
      )
      specs$categoryField <- "name"
      specs$valueField <- "value"
      specs$nodeKey <- JS("datum => datum.name")
    } else {
      sankey_dat <- make_sankey_data(data, mapping)
      specs$data <- list(
        list(
          name = name,
          id = data_id,
          values = list(
            list(
              nodes = sankey_dat$nodes,
              links = sankey_dat$links
            )
          )
        )
      )
      specs$categoryField <- "nodes"
      specs$valueField <- "value"
      specs$sourceField <- "source"
      specs$targetField <- "target"
    }
  } else if (is.list(data) && !is.null(data$nodes) && !is.null(data$links)) {
    specs$data <- list(
      list(
        id = data_id,
        values = list(
          list(
            nodes = data$nodes,
            links = data$links
          )
        )
      )
    )
    specs$categoryField <- names(data$nodes)[1]
    specs$valueField <- names(data$links)[3]
    specs$sourceField <- names(data$links)[1]
    specs$targetField <- names(data$links)[2]
  }
  specs <- dropNulls(specs)
  vc$x$specs[names(specs)] <- specs
  return(vc)
}





#' Create a Gauge Chart
#'
#' @details
#' This function creates a dedicated gauge chart, it can't be combined with other layers.
#'
#' @inheritParams v_bar
#' @param outerRadius Sector outer radius, with a numerical range of 0 - 1.
#' @param innerRadius Sector inner radius, with a numerical range of 0 - 1.
#' @param startAngle Starting angle of the sector. In degrees.
#' @param endAngle Ending angle of the sector. In degrees.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_gauge.R
v_gauge <- function(vc,
                    mapping = NULL,
                    data = NULL,
                    name = NULL,
                    outerRadius = 0.8,
                    innerRadius = 0.75,
                    startAngle = -240,
                    endAngle = 60,
                    ...,
                    serie_id = NULL,        
                    data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, mapping, na_rm = TRUE)
  vc$x$type <- "gauge"
  if (is.null(name) & !is.null(mapping$y))
    name <- rlang::as_label(mapping$y)
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  vc$x$specs$type <- "gauge"
  vc <- .vchart_specs(
    vc, "data",
    list(
      list(
        id = data_id,
        values = mapdata
      )
    )
  )
  vc <- v_specs(
    vc,
    radiusField = "x",
    valueField = "y",
    outerRadius = outerRadius,
    innerRadius = innerRadius,
    startAngle = startAngle,
    endAngle = endAngle,
    ...
  )
  return(vc)
}






#' Create a Progress Chart
#'
#' @details
#' This function creates a dedicated progress chart, it can't be combined with other layers.
#'
#' @inheritParams v_bar
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_progress.R
v_progress <- function(vc,
                       mapping = NULL,
                       data = NULL,
                       name = NULL,
                       ...,
                       serie_id = NULL,     
                       data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  if (is.null(mapping$y)) {
    if (!is.null(name)) {
      mapping <- c(mapping, aes(y = !!name))
    } else {
      mapping <- c(mapping, aes(y = "Progress"))
    }
  }
  mapdata <- eval_mapping_(data, mapping, na_rm = TRUE)
  vc$x$type <- c(vc$x$type, "progress")
  if (is.null(name) & !is.null(mapping$y))
    name <- rlang::as_label(mapping$y)
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  vc <- .vchart_specs(
    vc, "data",
    list(
      list(
        id = data_id,
        values = mapdata
      )
    )
  )
  vc <- v_specs(
    vc,
    type = "linearProgress",
    id = serie_id,
    dataId = data_id,
    xField = "x",
    yField = "y",
    seriesField = "y",
    direction = "horizontal",
    ...
  )
  return(vc)
}







#' Create a BoxPlot
#'
#' @inheritParams v_scatter
#' @param ... Arguments passed to [JavaScript methods](https://www.visactor.io/vchart/option/boxPlotChart).
#' @param outliers Display or not outliers.
#' @param args_outliers Options for outliers points, e.g. `list(style = list(fill = "firebrick"))`,
#'  see [online documentation](https://www.visactor.io/vchart/option/boxPlotChart#outlier).
#'
#' @details
#' Statistics are computed in R with [ggplot2::geom_boxplot()].
#'  Boxplots are displayed on a discrete x-axis, use `color` aesthetic to compare groups.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @importFrom ggplot2 ggplot geom_boxplot scale_color_identity layer_data layer_scales
#'
#' @example examples/v_boxplot.R
v_boxplot <- function(vc,
                      mapping = NULL,
                      data = NULL,
                      name = NULL,
                      ...,
                      outliers = TRUE,
                      args_outliers = NULL,
                      serie_id = NULL,
                      data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  p <- ggplot(data = data, mapping = mapping) +
    geom_boxplot() +
    scale_color_identity()
  mapdata <- layer_data(p, i = 1L)
  pscales <- layer_scales(p)
  # boxplots are displayed on a band axis: retrieve categories
  if (inherits(pscales$x, "ScaleDiscrete")) {
    mapdata$x <- as.character(pscales$x$get_limits()[round(as.numeric(mapdata$x))])
  } else if (!inherits(pscales$x, c("ScaleContinuousDate", "ScaleContinuousDatetime"))) {
    mapdata$x <- as.character(mapdata$x)
  }
  vars <- c("x", "ymin", "lower", "middle", "upper", "ymax")
  if (isTRUE(outliers))
    vars <- c(vars, "outliers")
  if (has_name(mapping, "colour")) {
    mapdata$colour <- as.character(mapdata$colour)
    mapdata$colour[is.na(mapdata$colour)] <- "NA"
    vars <- c(vars, "colour")
  }
  mapdata <- mapdata[, vars, drop = FALSE]
  if (isTRUE(outliers))
    mapdata$outliers <- lapply(mapdata$outliers, as.numeric)
  vc$x$type <- c(vc$x$type, "boxplot")
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  vc <- .vchart_specs(
    vc, "data",
    list(list(id = data_id, values = mapdata))
  )
  serie <- list_(
    type = "boxPlot",
    id = serie_id,
    dataId = data_id,
    name = name,
    direction = "vertical",
    xField = if (has_name(mapping, "colour")) c("x", "colour") else "x",
    yField = c("ymax", "middle", "lower", "upper", "ymin"),
    minField = "ymin",
    q1Field = "lower",
    medianField = "middle",
    q3Field = "upper",
    maxField = "ymax",
    outliersField = if (isTRUE(outliers)) "outliers",
    outlier = args_outliers,
    seriesField = if (has_name(mapping, "colour")) "colour",
    tooltip = boxplot_tooltip()
  )
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  vc <- v_specs_axes(vc, position = "bottom", type = "band")
  vc <- v_specs_axes(vc, position = "left", type = "linear", zero = FALSE)
  time_x <- get_time_x(data, mapping)
  if (!is.null(time_x)) {
    vc <- default_scale_time(vc, time_x, "x", position = "bottom")
    title <- list(value = JS(sprintf("datum => (%s)(datum.x)", time_x_format(time_x))))
    n <- length(vc$x$specs$series)
    vc$x$specs$series[[n]]$tooltip$mark$title <- title
    vc$x$specs$series[[n]]$tooltip$dimension$title <- title
  }
  if (has_name(mapping, "colour")) {
    vc <- default_palette(vc)
  }
  return(vc)
}




#' Create a Venn Diagram
#'
#' @inheritParams v_bar
#' @param sets_sep Sets separator.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#' 
#' @importFrom stats aggregate
#'
#' @example examples/v_venn.R
v_venn <- function(vc,
                   mapping = NULL,
                   data = NULL,
                   name = NULL,
                   sets_sep = ",",
                   ...,
                   serie_id = NULL,     
                   data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, mapping)
  vc$x$type <- c(vc$x$type, "venn")
  
  if (has_name(mapping, "category") & has_name(mapping, "values")) {
    venndata <- as.data.frame(table(mapdata), responseName = "n")
    venndata <- venndata[venndata$n > 0, ]
    sets1 <- aggregate(n ~ category, data = venndata, sum)
    names(sets1) <- c("sets", "value")
    sets1$length <- 1
    venndata <- data.frame(
      sets = unname(tapply(venndata$category, venndata$values, paste, collapse = sets_sep)),
      length = unname(tapply(venndata$category, venndata$values, length)),
      value = unname(tapply(venndata$n, venndata$values, sum))
    )
    venndata <- aggregate(value ~ sets + length, data = venndata, sum)
    venndata <- rbind(sets1, venndata[venndata$length > 1, ])
  } else if (has_name(mapping, "sets") & has_name(mapping, "value")) {
    venndata <- mapdata
  } else {
    stop(
      "v_venn(): mapping must contain either `category` and `values` aesthetics, or `sets` and `value` aesthetics.",
      call. = FALSE
    )
  }
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  vc <- .vchart_specs(
    vc, "data",
    list(list(
      id = data_id,
      values = lapply(
        X = seq_len(nrow(venndata)),
        FUN = function(i) {
          values <- lapply(venndata, `[`, i)
          sets <- as.character(values$sets)
          values$sets <- list1(unlist(strsplit(sets, split = sets_sep)))
          return(values)
        }
      )
    ))
  )
  # vc <- v_specs(
  #   vc = vc,
  #   type = "venn",
  #   # id = serie_id,
  #   # dataId = data_id,
  #   # name = name,
  #   categoryField = "sets",
  #   valueField = "value",
  #   # seriesField = if (has_name(mapping, "colour")) "colour",
  #   seriesField = "sets",
  #   ...,
  #   drop_nulls = TRUE
  # )
  serie <- list_(
    type = "venn",
    id = serie_id,
    dataId = data_id,
    name = name,
    categoryField = "sets",
    valueField = "value",
    seriesField = if (has_name(mapping, "colour")) "colour"
  )
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  return(vc)
}




#' Create a Waterfall Chart
#'
#' @inheritParams v_bar
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#' 
#'
#' @example examples/v_waterfall.R
v_waterfall <- function(vc,
                   mapping = NULL,
                   data = NULL,
                   name = NULL,
                   ...,
                   serie_id = NULL,     
                   data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, mapping)
  vc$x$type <- c(vc$x$type, "waterfall")
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  vc <- .vchart_specs(
    vc, "data",
    list(
      list(
        id = data_id,
        values = filter_values(mapdata)
      )
    )
  )
  serie <- list_(
    type = "waterfall",
    id = serie_id,
    dataId = data_id,
    name = name,
    xField = "x",
    yField = "y",
    total = list(
      type = "field",
      tagField = "total",
      valueField = "y"
    ),
    seriesField = if (has_name(mapping, "colour")) "colour"
  )
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  scale_x <- attr(mapdata, "scale_x")
  if (identical(scale_x, "discrete")) {
    vc <- v_scale_x_discrete(vc)
  } else if (scale_x %in% c("date", "datetime")) {
    vc <- v_specs_axes(vc, position = "bottom", type = "band")
    vc <- default_scale_time(vc, mapdata, "x", position = "bottom")
  } else if (identical(scale_x, "continuous")) {
    vc <- v_scale_x_continuous(vc)
  }
  vc <- v_scale_y_continuous(vc, zero = TRUE)
  vc <- add_player_select(vc, mapdata, data_id)
  return(vc)
}







#' Create a Sunburst Chart
#'
#' @inheritParams v_bar
#' @param drill Drill-down function switch.
#' @param gap Layer gap, supports passing an array to configure layer gaps layer by layer.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_sunburst.R
v_sunburst <- function(vc,
                       mapping = NULL,
                       data = NULL,
                       name = NULL,
                       drill = TRUE,
                       gap = 5,
                       ...,
                       serie_id = NULL,   
                       data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  mapdata <- eval_mapping_(data, mapping)
  vc$x$type <- c(vc$x$type, "sunburst")
  if (is.null(name) & !is.null(mapping$y))
    name <- rlang::as_label(mapping$y)
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  lvl_vars <- grep(pattern = "lvl\\d*", x = names(mapping), value = TRUE)
  lvl_vars <- sort(lvl_vars)
  if (length(lvl_vars) > 1) {
    values <- create_tree(
      data = filter_values(mapdata),
      levels = lvl_vars,
      value = "value"
    )
  } else {
    values <- create_values(filter_values(mapdata), .names = list(name = "x", value = "y"))
  }
  vc <- .vchart_specs(
    vc, "data",
    list(
      list(
        id = data_id,
        values = values
      )
    )
  )
  serie <- list_(
    type = "sunburst",
    id = serie_id,
    dataId = data_id,
    name = name,
    categoryField = "name",
    valueField = "value",
    drill = drill,
    gap = gap
  )
  serie <- modifyList(serie, list(...))
  vc <- .vchart_specs(vc, "series", list(serie))
  if (has_player(mapdata) || has_select(mapdata)) {
    if (length(lvl_vars) > 1) {
      vc <- add_player_select(
        vc,
        mapdata,
        data_id,
        fun_values = create_tree,
        levels = lvl_vars,
        value = "value"
      )
    } else {
      vc <- add_player_select(
        vc, 
        mapdata,
        data_id,
        fun_values = create_values,
        .names = list(name = "x", value = "y")
      )
    }
  }
  return(vc)
}




boxplot_tooltip <- function() {
  stats <- c(ymax = "Max", upper = "Q3", middle = "Median", lower = "Q1", ymin = "Min")
  content <- lapply(
    X = names(stats),
    FUN = function(field) {
      list(
        key = JS(sprintf(
          "datum => (datum.colour !== undefined ? datum.colour + ' - ' : '') + %s",
          js_string(stats[[field]])
        )),
        value = JS(sprintf("datum => datum[%s]", js_string(field)))
      )
    }
  )
  list(
    mark = list(title = list(value = JS("datum => datum.x")), content = content),
    dimension = list(title = list(value = JS("datum => datum.x")), content = content)
  )
}




#' Create a Funnel Chart
#'
#' @details
#' This function creates a dedicated funnel chart, it can't be combined with other layers.
#'
#' @inheritParams v_bar
#' @param shape Shape of the funnel's elements: `"trapezoid"` or `"rect"`.
#' @param transform Display conversion between two consecutive levels
#'  (ratio between values).
#' @param label Labels' options for values displayed inside the funnel,
#'  see [online documentation](https://www.visactor.io/vchart/option/funnelChart#label).
#' @param outer_label Labels' options for categories displayed outside the funnel,
#'  see [online documentation](https://www.visactor.io/vchart/option/funnelChart#outerLabel).
#' @param orient Orientation of the funnel: `"top"` (default, largest level at the top),
#'  `"bottom"`, `"left"` or `"right"`.
#' @param ... Additional parameters for the funnel chart,
#'  see [online documentation](https://www.visactor.io/vchart/option/funnelChart).
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_funnel.R
v_funnel <- function(vc,
                     mapping = NULL,
                     data = NULL,
                     shape = c("trapezoid", "rect"),
                     transform = FALSE,
                     label = list(visible = TRUE),
                     outer_label = list(visible = TRUE),
                     orient = c("top", "bottom", "left", "right"),
                     ...,
                     serie_id = NULL,
                     data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  shape <- match.arg(shape)
  orient <- match.arg(orient)
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  if (!all(has_name(mapping, c("x", "y"))))
    stop("v_funnel() must have aesthetics `x` and `y`", call. = FALSE)
  mapdata <- eval_mapping_(data, mapping, na_rm = TRUE)
  mapdata <- dates_as_text(mapdata)
  vc$x$type <- "funnel"
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  vc$x$specs$type <- "funnel"
  vc <- .vchart_specs(
    vc, "data",
    list(list(id = data_id, values = filter_values(mapdata)))
  )
  vc <- v_specs(
    vc,
    id = serie_id,
    dataId = data_id,
    categoryField = "x",
    valueField = "y",
    seriesField = "x",
    shape = shape,
    isTransform = isTRUE(transform),
    funnelOrient = orient,
    label = modifyList(
      list(
        smartInvert = TRUE,
        style = list(lineWidth = 0, text = JS("datum => datum.y"))
      ),
      label %||% list()
    ),
    outerLabel = modifyList(
      list(
        position = if (orient %in% c("top", "bottom")) "left" else "top",
        style = list(text = JS("datum => datum.x"))
      ),
      outer_label %||% list()
    ),
    transformLabel = if (isTRUE(transform)) list(visible = TRUE),
    ...
  )
  vc <- default_palette(vc)
  # categories are already displayed with labels
  vc <- v_specs_legend(vc, visible = FALSE)
  vc <- add_player_select(vc, mapdata, data_id)
  return(vc)
}




#' Create a Rose Chart
#'
#' Nightingale rose chart: a bar chart in polar coordinates.
#'
#' @details
#' This function creates a dedicated rose chart, it can't be combined with other layers.
#'
#' @inheritParams v_bar
#' @param stack Whether to stack the data or not (if `fill` aesthetic is provided).
#' @param outerRadius,innerRadius Outer and inner radius of the chart, between 0 and 1.
#' @param ... Additional parameters for the rose chart,
#'  see [online documentation](https://www.visactor.io/vchart/option/roseChart).
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_rose.R
v_rose <- function(vc,
                   mapping = NULL,
                   data = NULL,
                   stack = TRUE,
                   outerRadius = 0.8,
                   innerRadius = 0,
                   ...,
                   serie_id = NULL,
                   data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  if (!all(has_name(mapping, c("x", "y"))))
    stop("v_rose() must have aesthetics `x` and `y`", call. = FALSE)
  mapdata <- eval_mapping_(data, mapping, na_rm = TRUE)
  mapdata <- dates_as_text(mapdata)
  vc$x$type <- "rose"
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  vc$x$specs$type <- "rose"
  vc <- .vchart_specs(
    vc, "data",
    list(list(id = data_id, values = filter_values(mapdata)))
  )
  has_fill <- has_name(mapping, "fill")
  vc <- v_specs(
    vc,
    id = serie_id,
    dataId = data_id,
    categoryField = if (has_fill && !isTRUE(stack)) c("x", "fill") else "x",
    valueField = "y",
    seriesField = if (has_fill) "fill" else "x",
    stack = has_fill && isTRUE(stack),
    outerRadius = outerRadius,
    innerRadius = innerRadius,
    ...
  )
  vc <- default_palette(vc)
  vc <- add_player_select(vc, mapdata, data_id)
  return(vc)
}




#' Create a Liquid Chart
#'
#' Display a value between 0 and 1 as a liquid level in a shape.
#'
#' @details
#' This function creates a dedicated liquid chart, it can't be combined with other layers.
#'
#' @inheritParams v_bar
#' @param mapping Aesthetic `y`: the value to display, between 0 and 1.
#' @param shape Shape containing the liquid, e.g. `"circle"`, `"rect"`, `"drop"`,
#'  `"diamond"`, `"triangle"`, `"square"`, `"star"`.
#' @param label Display the value in the center of the chart: `TRUE` (formatted as a percentage),
#'  `FALSE` or a text.
#' @param ... Additional parameters for the liquid chart,
#'  see [online documentation](https://www.visactor.io/vchart/option/liquidChart).
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/v_liquid.R
v_liquid <- function(vc,
                     mapping = NULL,
                     data = NULL,
                     shape = "circle",
                     label = TRUE,
                     ...,
                     serie_id = NULL,
                     data_id = NULL) {
  stopifnot(
    "\'vc\' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  data <- get_data(vc, data)
  mapping <- get_mapping(vc, mapping)
  if (!has_name(mapping, "y"))
    stop("v_liquid() must have aesthetic `y`", call. = FALSE)
  mapdata <- eval_mapping_(data, mapping, na_rm = TRUE)
  if (nrow(mapdata) != 1)
    warning("v_liquid() displays only one value, using the first one.", call. = FALSE)
  value <- mapdata$y[1]
  vc$x$type <- "liquid"
  serie_id <- serie_id %||% genSerieId()
  data_id <- data_id %||% genDataId()
  vc$x$specs$type <- "liquid"
  vc <- .vchart_specs(
    vc, "data",
    list(list(id = data_id, values = mapdata[1, , drop = FALSE]))
  )
  if (isTRUE(label)) {
    label <- paste0(format(round(value * 100, 1)), "%")
  }
  indicator <- NULL
  if (is.character(label)) {
    indicator <- list(
      visible = TRUE,
      trigger = "none",
      title = list(
        visible = TRUE,
        style = list(text = label, fontSize = 32, fontWeight = "bold")
      )
    )
  }
  vc <- v_specs(
    vc,
    id = serie_id,
    dataId = data_id,
    valueField = "y",
    maskShape = shape,
    indicatorSmartInvert = TRUE,
    indicator = indicator,
    ...
  )
  return(vc)
}
