

# Date --------------------------------------------------------------------


#' Axis scale for date/time data
#'
#' @param vc An htmlwidget created with [vchart()] or specific chart's type function.
#' @param name Title for the axis.
#' @param date_breaks One of:
#'   * A single `numeric` value giving the number of breaks.
#'   * A string giving the distance between breaks like "2 weeks", or "10 years".
#'   * A Date/POSIXct vector giving positions of breaks.
#'
#'   By default (`NULL`), breaks are calendar dates (start of hours, days, weeks, months, years, ...)
#'   computed in the browser according to the range displayed, so they are updated when zooming.
#' @param date_labels The format to be applied on Date/POSIXct in the labels, see [format_date_dayjs()].
#' @param date_labels_tooltip The format to be applied on Date/POSIXct in the tooltip, see [format_date_dayjs()].
#' @param min Minimum value on the axis.
#' @param max Maximum value on the axis.
#' @param ... Additional parameters for the axis. When dates are used as categories (e.g. in [v_bar()]),
#'  use `type = "linear"` to have a time axis instead of one category by date.
#' @param position Position of the axis.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @name scale-date
#'
#' @example examples/scale_date.R
v_scale_x_date <- function(vc,
                           name = NULL,
                           date_breaks = NULL,
                           date_labels = NULL,
                           date_labels_tooltip = date_labels,
                           min = NULL,
                           max = NULL,
                           ...,
                           position = "bottom") {
  v_scale_date(
    vc = vc,
    position = position,
    name = name,
    date_breaks = date_breaks,
    date_labels = date_labels,
    date_labels_tooltip = date_labels_tooltip,
    min = min,
    max = max,
    ...
  )
}

#' @export
#'
#' @rdname scale-date
v_scale_y_date <- function(vc,
                           name = NULL,
                           date_breaks = NULL,
                           date_labels = NULL,
                           date_labels_tooltip = date_labels,
                           min = NULL,
                           max = NULL,
                           ...,
                           position = "left") {
  v_scale_date(
    vc = vc,
    position = position,
    name = name,
    date_breaks = date_breaks,
    date_labels = date_labels,
    date_labels_tooltip = date_labels_tooltip,
    min = min,
    max = max,
    ...
  )
}


v_scale_date <- function(vc,
                         position,
                         name = NULL,
                         date_breaks = NULL,
                         date_labels = NULL,
                         date_labels_tooltip = date_labels,
                         min = NULL,
                         max = NULL,
                         ...) {
  stopifnot(
    "'vc' must be a 'vchart' htmlwidget object" = inherits(vc, "vchart")
  )

  args <- list(...)

  aesthetic <- position_aesthetics(vc, position)

  x <- get_aes_data(extract_data(vc), aesthetic)
  
  if (is.null(date_labels))
    date_labels <- "YYYY-MM-DD"
  if (is.null(date_labels_tooltip))
    date_labels_tooltip <- "YYYY-MM-DD"

  date_breaks_min <- if (!is.null(min)) {
    as.Date(min, origin = "1970-01-01")
  } else {
    min(as.Date(x, origin = "1970-01-01"), na.rm = TRUE)
  }

  date_breaks_max <- if (!is.null(max)) {
    as.Date(max, origin = "1970-01-01")
  } else {
    max(as.Date(x, origin = "1970-01-01"), na.rm = TRUE)
  }

  dates_ticks <- NULL
  if (is.numeric(date_breaks) & length(date_breaks) == 1) {
    dates_ticks <- round(as.numeric(seq(from = date_breaks_min, to = date_breaks_max, length.out = date_breaks)))
  } else if (is.character(date_breaks) & length(date_breaks) == 1) {
    dates_ticks <- as.numeric(seq(from = date_breaks_min, to = date_breaks_max, by = date_breaks))
  } else if (!is.null(date_breaks)) {
    dates_ticks <- as.numeric(as.Date(date_breaks, origin = "1970-01-01"))
  }

  vc$x$time_scales[[position]] <- list(type = "date")

  if (is_band_axis(vc, position) && is.null(args$type)) {
    if (!is.null(min) || !is.null(max))
      warning("`min` and `max` are ignored when dates are categories, use `type = \"linear\"` to have a time axis.", call. = FALSE)
    vc <- time_band_axis(vc, position, x = x, ticks = dates_ticks, format = label_format_date(date_labels), name = name, args = args)
    if (!identical(aesthetic[1], "x")) {
      # e.g. heatmap: category displayed next to the value
      key <- JS(sprintf("datum => (%s)(datum.y)", label_format_date(date_labels_tooltip)))
      return(v_specs_tooltip(vc, mark = list(content = list(key = key))))
    }
    return(tooltip_date(vc, aesthetic, label_format_date(date_labels_tooltip)))
  }

  # ticks: either breaks provided or "nice" calendar ticks computed in the browser
  # (recomputed when zooming)
  tick <- list(
    visible = TRUE,
    tickMode = if (length(dates_ticks) > 0) {
      JS(sprintf("() => [%s]", paste(dates_ticks, collapse = ", ")))
    } else {
      JS("vchartr_time_ticks(\"date\", null)")
    }
  )

  label <- args$label %||% list()
  label$formatMethod <- label_format_date(date_labels)
  # keep first and last labels inside the axis
  if (is.null(label$flush))
    label$flush <- TRUE
  # hide overlapping labels
  if (is.null(label$autoHide))
    label$autoHide <- TRUE
  if (is.null(label$autoHideSeparation))
    label$autoHideSeparation <- 10

  grid <- NULL

  title <- if (is.character(name) & length(name) == 1) {
    list(
      visible = TRUE,
      text = name,
      position = "middle"
    )
  } else {
    name
  }

  axis_args <- dropNulls(list(
    type = "linear",
    sampling = FALSE,
    zero = FALSE,
    nice = FALSE,
    min = if (!is.null(min)) as.numeric(as.Date(min, origin = "1970-01-01")),
    max = if (!is.null(max)) as.numeric(as.Date(max, origin = "1970-01-01")),
    tick = merge_args(args$tick, tick),
    label = label,
    grid = merge_args(args$grid, grid),
    title = title
  ))
  axis_args <- modifyList(axis_args, drop_args(args, c("tick", "label", "grid")))
  vc <- exec(v_specs_axes, vc = vc, position = position, !!!axis_args)
  tooltip_date(vc, aesthetic, label_format_date(date_labels_tooltip))
}





# Datetime ----------------------------------------------------------------

#' @param tz The timezone.
#'
#' @export
#'
#' @rdname scale-date
v_scale_x_datetime <- function(vc,
                               name = NULL,
                               date_breaks = NULL,
                               date_labels = NULL,
                               date_labels_tooltip = date_labels,
                               tz = NULL,
                               min = NULL,
                               max = NULL,
                               ...,
                               position = "bottom") {
  v_scale_datetime(
    vc = vc,
    position = position,
    name = name,
    date_breaks = date_breaks,
    date_labels = date_labels,
    date_labels_tooltip = date_labels_tooltip,
    tz = tz,
    min = min,
    max = max,
    ...
  )
}

#' @export
#'
#' @rdname scale-date
v_scale_y_datetime <- function(vc,
                               name = NULL,
                               date_breaks = NULL,
                               date_labels = NULL,
                               date_labels_tooltip = date_labels,
                               tz = NULL,
                               min = NULL,
                               max = NULL,
                               ...,
                               position = "left") {
  v_scale_datetime(
    vc = vc,
    position = position,
    name = name,
    date_breaks = date_breaks,
    date_labels = date_labels,
    date_labels_tooltip = date_labels_tooltip,
    tz = tz,
    min = min,
    max = max,
    ...
  )
}




v_scale_datetime <- function(vc,
                             position,
                             name = NULL,
                             date_breaks = NULL,
                             date_labels = NULL,
                             date_labels_tooltip = date_labels,
                             tz = NULL,
                             min = NULL,
                             max = NULL,
                             ...) {
  stopifnot(
    "'vc' must be a 'vchart' htmlwidget object" = inherits(vc, "vchart")
  )

  args <- list(...)

  aesthetic <- position_aesthetics(vc, position)

  # use timezone of the data if none provided
  if (is.null(tz))
    tz <- vc$x$tz[[aesthetic[1]]]
  if (!is.null(tz))
    vc$x$tz[[aesthetic[1]]] <- tz

  x <- get_aes_data(extract_data(vc), aesthetic)

  if (is.null(date_labels))
    date_labels <- "YYYY-MM-DD HH:mm"
  if (is.null(date_labels_tooltip))
    date_labels_tooltip <- "YYYY-MM-DD HH:mm"

  date_breaks_min <- if (!is.null(min)) {
    as.POSIXct(min, origin = "1970-01-01", tz = tz %||% "")
  } else {
    min(as.POSIXct(x, origin = "1970-01-01", tz = tz %||% ""), na.rm = TRUE)
  }

  date_breaks_max <- if (!is.null(max)) {
    as.POSIXct(max, origin = "1970-01-01", tz = tz %||% "")
  } else {
    max(as.POSIXct(x, origin = "1970-01-01", tz = tz %||% ""), na.rm = TRUE)
  }

  dates_ticks <- NULL
  if (is.numeric(date_breaks) & length(date_breaks) == 1) {
    dates_ticks <- round(as.numeric(seq(from = date_breaks_min, to = date_breaks_max, length.out = date_breaks)))
  } else if (is.character(date_breaks) & length(date_breaks) == 1) {
    dates_ticks <- as.numeric(seq(from = date_breaks_min, to = date_breaks_max, by = date_breaks))
  } else if (!is.null(date_breaks)) {
    dates_ticks <- as.numeric(as.POSIXct(date_breaks, origin = "1970-01-01", tz = tz %||% ""))
  }

  vc$x$time_scales[[position]] <- list(type = "datetime", tz = tz)

  if (is_band_axis(vc, position) && is.null(args$type)) {
    if (!is.null(min) || !is.null(max))
      warning("`min` and `max` are ignored when dates are categories, use `type = \"linear\"` to have a time axis.", call. = FALSE)
    vc <- time_band_axis(vc, position, x = x, ticks = dates_ticks, format = label_format_datetime(date_labels, tz = tz), name = name, args = args)
    if (!identical(aesthetic[1], "x")) {
      # e.g. heatmap: category displayed next to the value
      key <- JS(sprintf("datum => (%s)(datum.y)", label_format_datetime(date_labels_tooltip, tz = tz)))
      return(v_specs_tooltip(vc, mark = list(content = list(key = key))))
    }
    return(tooltip_date(vc, aesthetic, label_format_datetime(date_labels_tooltip, tz = tz)))
  }

  # ticks: either breaks provided or "nice" calendar ticks computed in the browser
  # (recomputed when zooming)
  tick <- list(
    visible = TRUE,
    tickMode = if (length(dates_ticks) > 0) {
      JS(sprintf("() => [%s]", paste(dates_ticks, collapse = ", ")))
    } else {
      JS(sprintf("vchartr_time_ticks(\"datetime\", %s)", if (is.null(tz)) "null" else js_string(tz)))
    }
  )

  label <- args$label %||% list()
  label$formatMethod <- label_format_datetime(date_labels, tz = tz)
  # keep first and last labels inside the axis
  if (is.null(label$flush))
    label$flush <- TRUE
  # hide overlapping labels
  if (is.null(label$autoHide))
    label$autoHide <- TRUE
  if (is.null(label$autoHideSeparation))
    label$autoHideSeparation <- 10

  grid <- NULL

  title <- if (is.character(name) & length(name) == 1) {
    list(
      visible = TRUE,
      text = name,
      position = "middle"
    )
  } else {
    name
  }

  axis_args <- dropNulls(list(
    type = "linear",
    sampling = FALSE,
    zero = FALSE,
    nice = FALSE,
    min = if (!is.null(min)) as.numeric(as.POSIXct(min, origin = "1970-01-01", tz = tz %||% "")),
    max = if (!is.null(max)) as.numeric(as.POSIXct(max, origin = "1970-01-01", tz = tz %||% "")),
    tick = merge_args(args$tick, tick),
    label = label,
    grid = merge_args(args$grid, grid),
    title = title
  ))
  axis_args <- modifyList(axis_args, drop_args(args, c("tick", "label", "grid")))
  vc <- exec(v_specs_axes, vc = vc, position = position, !!!axis_args)
  tooltip_date(vc, aesthetic, label_format_datetime(date_labels_tooltip, tz = tz))
}


# Continuous --------------------------------------------------------------



#' Axis scale for continuous data
#'
#' @param vc An htmlwidget created with [vchart()] or specific chart's type function.
#' @param name Title for the axis.
#' @param breaks One of:
#'   * A single `numeric` value giving the number of breaks.
#'   * A numeric vector of positions.
#' @param pretty Use [pretty()] to identify breaks if `breaks` is a single numeric value.
#' @param labels,labels_tooltip The format to be applied on numeric in the labels/tooltip. Either:
#'   * A single character indicating the D3 format.
#'   * A `JS` function, such as [format_num_d3()].
#'
#'   By default, values in tooltip are rounded to 2 decimals (3 significant digits for values lower than 1).
#' @param zero Force axis to start at 0.
#' @param min Minimum value on the axis.
#' @param max Maximum value on the axis.
#' @param ... Additional parameters for the axis.
#' @param position Position of the axis.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @name scale-continuous
#'
#' @example examples/scale_continuous.R
v_scale_x_continuous <- function(vc,
                                 name = NULL,
                                 breaks = NULL,
                                 pretty = TRUE,
                                 labels = NULL,
                                 labels_tooltip = labels,
                                 zero = NULL,
                                 min = NULL,
                                 max = NULL,
                                 ...,
                                 position = "bottom") {
  if ("radar" %in% vc$x$type)
    position <- "angle"
  v_scale_continuous(
    vc = vc,
    position = position,
    name = name,
    breaks = breaks,
    pretty = pretty,
    labels = labels,
    labels_tooltip = labels_tooltip,
    min = min,
    max = max,
    zero = zero,
    ...
  )
}


#' @export
#'
#' @rdname scale-continuous
v_scale_y_continuous <- function(vc,
                                 name = NULL,
                                 breaks = NULL,
                                 pretty = TRUE,
                                 labels = NULL,
                                 labels_tooltip = labels,
                                 zero = NULL,
                                 min = NULL,
                                 max = NULL,
                                 ...,
                                 position = "left") {
  if ("radar" %in% vc$x$type)
    position <- "radius"
  if ("gauge" %in% vc$x$type)
    position <- "gauge"
  v_scale_continuous(
    vc = vc,
    position = position,
    name = name,
    breaks = breaks,
    pretty = pretty,
    labels = labels,
    labels_tooltip = labels_tooltip,
    min = min,
    max = max,
    zero = zero,
    ...
  )
}

#' @importFrom rlang %||%
v_scale_continuous <- function(vc,
                               type = "linear",
                               position,
                               name = NULL,
                               breaks = NULL,
                               pretty = TRUE,
                               labels = NULL,
                               labels_tooltip = labels,
                               zero = NULL,
                               min = NULL,
                               max = NULL,
                               ...) {
  args <- list(...)
  stopifnot(
    "'vc' must be a 'vchart' htmlwidget object" = inherits(vc, "vchart")
  )

  aesthetic <- switch(
    position,
    "bottom" = "x",
    "top" = "x",
    "right" = "y",
    "left" = "y",
    "radius" = "y",
    "angle" = "x",
    "gauge" = "y"
  )
  # e.g. values are on the bottom axis for horizontal bars
  if (position %in% c("bottom", "top", "left", "right"))
    aesthetic <- position_aesthetics(vc, position)[1]
  if (position == "gauge")
    position <- "angle"

  if (is.null(zero))
    zero <- isTRUE("bar" %in% vc$x$type)

  if (aesthetic == "y" & is.null(args$nice))
    args$nice <- TRUE

  x <- get_aes_data(extract_data(vc), c(aesthetic, paste0(aesthetic, c("min", "max"))))

  x <- if (is.numeric(x) || is.logical(x)) as.numeric(x[is.finite(x)])
  if (length(x) < 1) {
    if (is.numeric(breaks) & length(breaks) == 1 & (is.null(min) | is.null(max)))
      stop("vchart scale continuous: there are no numeric values on this axis, `breaks` must be a vector of values.", call. = FALSE)
    x <- 0
  }
  breaks_min <- if (!is.null(min)) as.numeric(min) else min(x)
  breaks_max <- if (!is.null(max)) as.numeric(max) else max(x)

  breaks_ticks <- NULL
  if (is.numeric(breaks) & length(breaks) == 1) {
    if (isTRUE(pretty)) {
      breaks_ticks <- pretty(seq(from = breaks_min, to = breaks_max, length.out = 10), n = breaks)
    } else {
      breaks_ticks <- as.numeric(seq(from = breaks_min, to = breaks_max, length.out = breaks))
    }
  } else {
    breaks_ticks <- as.numeric(breaks)
  }

  tick <- args$tick %||% list()
  if (length(breaks_ticks) > 0) {
    tick <- modifyList(
      x = tick,
      val = list(
        visible = TRUE,
        tickStep = 1,
        dataFilter = JS(sprintf(
          "(function() {var values = new Set([%s]); return axisData => axisData.filter(x => values.has(x.rawValue));})()",
          paste(breaks_ticks, collapse = ", ")
        ))
      )
    )
  }

  label <- args$label %||% list()
  if (length(breaks_ticks) > 0) {
    label$dataFilter <- JS(sprintf(
      "(function() {var values = new Set([%s]); return axisData => axisData.filter(x => values.has(x.rawValue));})()",
      paste(breaks_ticks, collapse = ", ")
    ))
  }
  label$formatMethod <- label_format_num(labels, aesthetic)
  if (length(label) < 1)
    label <- NULL

  grid <- if (length(breaks_ticks) > 0) {
    list(
      style = JS(sprintf(
        "(function() {var values = new Set([%s]); return (value, index, datum) => ({visible: values.has(value)});})()",
        paste(breaks_ticks, collapse = ", ")
      ))
    )
  }
  grid <- merge_args(args$grid, grid)

  title <- if (is.character(name) & length(name) == 1) {
    list(
      visible = TRUE,
      text = name,
      position = "middle"
    )
  } else {
    name
  }

  axis_args <- dropNulls(list(
    type = type,
    zero = zero,
    sampling = FALSE,
    nice = args$nice %||% (length(tick) > 0),
    softMin = if (!is.null(min)) as.numeric(min),
    softMax = if (!is.null(max)) as.numeric(max),
    tick = tick,
    label = label,
    grid = grid,
    title = title
  ))
  axis_args <- modifyList(axis_args, drop_args(args, c("tick", "label", "grid", "nice")))
  vc <- exec(v_specs_axes, vc = vc, position = position, !!!axis_args)
  v_specs_tooltip(
    vc = vc,
    dimension = list(
      content = list_(
        key = tooltip_key_default(),
        value = label_format_num(labels_tooltip, aesthetic, round = TRUE)
      )
    ),
    mark = list(
      content = list_(
        key = tooltip_key_default(),
        value = label_format_num(labels_tooltip, aesthetic, round = TRUE)
      )
    )
  )
}





# Log ---------------------------------------------------------------------


#' @export
#'
#' @rdname scale-continuous
v_scale_x_log <- function(vc,
                          name = NULL,
                          breaks = NULL,
                          pretty = TRUE,
                          labels = NULL,
                          labels_tooltip = labels,
                          zero = NULL,
                          min = NULL,
                          max = NULL,
                          ...,
                          position = "bottom") {
  if ("radar" %in% vc$x$type)
    position <- "angle"
  v_scale_continuous(
    vc = vc,
    type = "log",
    position = position,
    name = name,
    breaks = breaks,
    pretty = pretty,
    labels = labels,
    labels_tooltip = labels_tooltip,
    zero = zero,
    min = min,
    max = max,
    ...
  )
}


#' @export
#'
#' @rdname scale-continuous
v_scale_y_log <- function(vc,
                          name = NULL,
                          breaks = NULL,
                          pretty = TRUE,
                          labels = NULL,
                          labels_tooltip = labels,
                          zero = NULL,
                          min = NULL,
                          max = NULL,
                          ...,
                          position = "left") {
  if ("radar" %in% vc$x$type)
    position <- "radius"
  if ("gauge" %in% vc$x$type)
    position <- "gauge"
  v_scale_continuous(
    vc = vc,
    type = "log",
    position = position,
    name = name,
    breaks = breaks,
    pretty = pretty,
    labels = labels,
    labels_tooltip = labels_tooltip,
    zero = zero,
    min = min,
    max = max,
    ...
  )
}


# Discrete ----------------------------------------------------------------


#' Axis scale for discrete data
#'
#' @param vc An htmlwidget created with [vchart()] or specific chart's type function.
#' @param name Title for the axis.
#' @param ... Additional parameters for the axis.
#' @param position Position of the axis.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @name scale-discrete
#'
#' @example examples/scale_discrete.R
v_scale_x_discrete <- function(vc,
                               name = NULL,
                               ...,
                               position = "bottom") {
  if ("radar" %in% vc$x$type)
    position <- "angle"
  v_scale_discrete(
    vc = vc,
    position = position,
    name = name,
    ...
  )
}


#' @export
#'
#' @rdname scale-discrete
v_scale_y_discrete <- function(vc,
                               name = NULL,
                               ...,
                               position = "left") {
  if ("radar" %in% vc$x$type)
    position <- "radius"
  v_scale_discrete(
    vc = vc,
    position = position,
    name = name,
    ...
  )
}


v_scale_discrete <- function(vc,
                             position,
                             name = NULL,
                             ...) {
  stopifnot(
    "'vc' must be a 'vchart' htmlwidget object" = inherits(vc, "vchart")
  )

  aesthetic <- switch(
    position,
    "bottom" = "x",
    "top" = "x",
    "right" = "y",
    "left" = "y",
    "radius" = "y",
    "angle" = "x"
  )

  if (!is.null(vc$x$mapdata[[aesthetic]])) {
    x <- vc$x$mapdata[[aesthetic]]
  } else {
    x <- unlist(lapply(vc$x$mapdata, `[[`, aesthetic))
  }


  title <- if (is.character(name) & length(name) == 1) {
    list(
      visible = TRUE,
      text = name,
      position = "middle"
    )
  } else {
    name
  }

  v_specs_axes(
    vc = vc,
    position = position,
    type = "band",
    title = title,
    ...
  )
}




# Color/fill manual -----------------------------------------------------------------


#' Manual color scale
#'
#' @param vc An htmlwidget created with [vchart()] or specific chart's type function.
#' @param values A named list with data values as name and color as values
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @importFrom rlang is_list is_named
#'
#' @name scale-color-manual
#' @example examples/scale_color_manual.R
v_scale_color_manual <- function(vc, values) { # , na.value = "#A4A4A4"
  stopifnot(
    "'vc' must be a 'vchart' htmlwidget object" = inherits(vc, "vchart")
  )
  vc$x$default_palette <- FALSE
  color <- vc$x$specs$color
  if (is_list(color) & !is_named(color))
    vc$x$specs$color <- list()
  specified <- vc$x$specs$color$specified %||% list()
  specified <- modifyList(specified, as.list(values))
  vc$x$specs$color$specified <- specified
  # vc$x$specs$color$domain <- c(names(values), "null")
  # vc$x$specs$color$range <- c(unname(values), na.value)
  # vc <- v_specs_legend(vc, visible = TRUE)
  return(vc)
}

#' @export
#'
#' @rdname scale-color-manual
v_scale_fill_manual <- v_scale_color_manual


#' Discrete color scale
#'
#' @param vc An htmlwidget created with [vchart()] or specific chart's type function.
#' @param palette A color vector or the name of an R palette.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @importFrom rlang is_list is_named
#' @importFrom grDevices palette.colors palette.pals
#'
#' @name scale-color-manual
#' @example examples/scale_color_discrete.R
v_scale_color_discrete <- function(vc, palette) {
  stopifnot(
    "'vc' must be a 'vchart' htmlwidget object" = inherits(vc, "vchart")
  )
  if (length(palette) == 1 &&palette %in% palette.pals())
    palette <- palette.colors(palette = palette)
  vc <- v_specs_colors(vc = vc, unname(palette))
  vc <- v_specs_legend(vc, visible = TRUE)
  return(vc)
}

#' @export
#'
#' @rdname scale-color-manual
v_scale_fill_discrete <- v_scale_color_discrete




# Color/fill gradient ---------------------------------------------------------------


#' Color scale for continuous data
#'
#' @param vc An htmlwidget created with [vchart()] or specific chart's type function.
#' @param name Title for the legend.
#' @param low,high Colours for low and high ends of the gradient.
#' @param limits Limits of the scale, default (`NULL`) is to use the default scale range of the data.
#' @param position Position of the legend.
#' @param align Alignment of the legend.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @name scale-gradient
#'
#' @example examples/scale_gradient.R
v_scale_colour_gradient <- function(vc,
                                    name = NULL,
                                    low = "#132B43",
                                    high = "#56B1F7",
                                    limits = NULL,
                                    position = c("right", "bottom", "left", "top"),
                                    align = c("middle", "start", "end")) {
  v_scale_gradient(
    vc = vc,
    name = name,
    low = low,
    high = high,
    limits = limits,
    position = position,
    align = align,
    aesthetic = "colour"
  )
}

#' @export
#'
#' @rdname scale-gradient
v_scale_fill_gradient <- function(vc,
                                  name = NULL,
                                  low = "#132B43",
                                  high = "#56B1F7",
                                  limits = NULL,
                                  position = c("right", "bottom", "left", "top"),
                                  align = c("middle", "start", "end")) {
  v_scale_gradient(
    vc = vc,
    name = name,
    low = low,
    high = high,
    limits = limits,
    position = position,
    align = align,
    aesthetic = "fill"
  )
}

v_scale_gradient <- function(vc,
                             name = NULL,
                             low = "#132B43",
                             high = "#56B1F7",
                             limits = NULL,
                             position = c("right", "bottom", "left", "top"),
                             align = c("middle", "start", "end"),
                             aesthetic) {
  position <- match.arg(position)
  align <- match.arg(align)
  stopifnot(
    "'vc' must be a 'vchart' htmlwidget object" = inherits(vc, "vchart")
  )

  x <- get_aes_data(extract_data(vc), c(aesthetic))

  if (is.null(limits))
    limits <- range(pretty(range(x, na.rm = TRUE)))

  title <- if (is.character(name) & length(name) == 1) {
    list(
      visible = TRUE,
      text = name
    )
  } else {
    name
  }

  vc <- v_specs(
    vc,
    color = list(
      type = "linear",
      domain = limits,
      range = c(low, high)
    )
  )
  i <- vapply(vc$x$specs$legends, function(x) identical(x$type, "color"), logical(1))
  vc$x$specs$legends[i] <- NULL
  vc <- .vchart_specs(
    vc, "legends",
    list(dropNulls(list(
      visible = TRUE,
      type = "color",
      field = aesthetic,
      title = title,
      orient = position,
      position = align
    )))
  )
  return(vc)
}




# Scale size ------------------------------------------------------------------------



#' Size scale for continuous data
#'
#' @param vc An htmlwidget created with [vchart()] or specific chart's type function.
#' @param name Title for the legend.
#' @param range Range of sizes for the points plotted.
#' @param ... Additional parameters for the legend.
#' @param position Position of the legend.
#' @param align Alignment of the legend.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/scale_size.R
v_scale_size <- function(vc,
                         name = NULL,
                         range = c(5, 30),
                         ...,
                         position = c("right", "bottom", "left", "top"),
                         align = c("middle", "start", "end")) {
  position <- match.arg(position)
  align <- match.arg(align)
  stopifnot(
    "'vc' must be a 'vchart' htmlwidget object" = inherits(vc, "vchart")
  )

  x <- get_aes_data(extract_data(vc), "size")


  title <- if (is.character(name) & length(name) == 1) {
    list(
      visible = TRUE,
      text = name
    )
  } else {
    name
  }

  index <- vapply(
    X = vc$x$specs$series,
    FUN = function(x) has_name(x, "sizeField"),
    FUN.VALUE = logical(1)
  )
  serie_id <- vc$x$specs$series[index][[1]]$id
  vc <- v_specs(
    vc,
    size = list(
      type = "linear",
      # domain = c(2000, 7000),
      range = range
    ),
    serie_id = serie_id
  )
  i <- vapply(vc$x$specs$legends, function(x) identical(x$type, "size"), logical(1))
  vc$x$specs$legends[i] <- NULL
  vc <- .vchart_specs(
    vc,
    "legends",
    list(dropNulls(list(
      visible = TRUE,
      type = "size",
      field = "size",
      orient = position,
      position = align,
      title = title,
      ...
    )))
  )
  return(vc)
}




# Aesthetics displayed on the axis at a position:
#  horizontal series (e.g. bars with direction = "horizontal") display `y` on bottom axis,
#  ranges (`ymin`/`ymax`) are displayed on the same axis as `y`.
position_aesthetics <- function(vc, position) {
  aesthetic <- if (position %in% c("bottom", "top")) "x" else "y"
  horizontal <- any(vapply(
    X = vc$x$specs$series %||% list(),
    FUN = function(serie) identical(serie$direction, "horizontal"),
    FUN.VALUE = logical(1)
  ))
  if (horizontal)
    aesthetic <- if (aesthetic == "x") "y" else "x"
  c(aesthetic, paste0(aesthetic, c("min", "max")))
}



# Tooltip for a date axis:
#  * dates in dimension (e.g. x axis of a line chart): format title of the tooltip
#  * dates in values (e.g. Gantt chart): format values, as a range for `ymin`/`ymax`
tooltip_date <- function(vc, aesthetic, format) {
  if (identical(aesthetic[1], "x")) {
    return(v_specs_tooltip(
      vc = vc,
      dimension = list(
        title = list(value = format),
        content = list(key = tooltip_key_default())
      ),
      mark = list(
        title = list(value = format)
      )
    ))
  }
  value <- JS(
    "(function() {",
    sprintf("const fmt = %s;", format),
    "return value => {",
    "if (value === null || typeof value !== 'object') return fmt(value);",
    "if (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fmt(value.ymin) + ' - ' + fmt(value.ymax);",
    "if (value.hasOwnProperty('y')) return fmt(value.y);",
    "return value;",
    "};",
    "})()"
  )
  v_specs_tooltip(
    vc = vc,
    dimension = list(content = list(key = tooltip_key_default(), value = value)),
    mark = list(content = list(key = tooltip_key_default(), value = value))
  )
}



is_band_axis <- function(vc, position) {
  index <- get_axes_index(vc, position)
  length(index) > 0 && identical(vc$x$specs$axes[[index[1]]]$type, "band")
}


# Dates used as categories (e.g. bars): keep the band axis and format labels
time_band_axis <- function(vc, position, x, ticks, format, name = NULL, args = list()) {
  label <- args$label %||% list()
  label$formatMethod <- format
  if (is.null(label$autoHide))
    label$autoHide <- TRUE
  if (is.null(label$autoHideSeparation))
    label$autoHideSeparation <- 10
  tick <- args$tick
  if (length(ticks) > 0) {
    # use the closest dates in data
    values <- sort(unique(as.numeric(x)))
    ticks <- unique(vapply(ticks, function(tick) values[which.min(abs(values - tick))], numeric(1)))
    filter <- JS(sprintf(
      "(function() {var values = new Set([%s]); return axisData => axisData.filter(x => values.has(x.rawValue));})()",
      paste(ticks, collapse = ", ")
    ))
    label$dataFilter <- filter
    tick <- merge_args(tick, list(dataFilter = filter))
  }
  title <- if (is.character(name) & length(name) == 1) {
    list(visible = TRUE, text = name, position = "middle")
  } else {
    name
  }
  axis_args <- c(
    dropNulls(list(
      sampling = if (length(ticks) > 0) FALSE,
      label = label,
      tick = tick,
      title = title
    )),
    drop_args(args, c("tick", "label"))
  )
  exec(v_specs_axes, vc = vc, position = position, !!!axis_args)
}


# Set a scale for dates if needed, according to the type of data
default_scale_time <- function(vc, mapdata, aesthetic, position) {
  scale <- attr(mapdata, paste0("scale_", aesthetic))
  if (identical(scale, "date")) {
    vc <- v_scale_date(vc, position = position)
  } else if (identical(scale, "datetime")) {
    vc <- v_scale_datetime(vc, position = position, tz = attr(mapdata, paste0("tz_", aesthetic)))
  }
  return(vc)
}


# Type of dates in `x`, for layers with data computed by ggplot2. NULL if not a date.
get_time_x <- function(data, mapping) {
  x <- eval_tidy(mapping$x, data = data)
  if (!inherits(x, c("Date", "POSIXt")))
    return(NULL)
  # only attributes are used
  eval_mapping_(data, mapping["x"])
}

time_x_format <- function(time_x) {
  if (identical(attr(time_x, "scale_x"), "date"))
    return(label_format_date("YYYY-MM-DD"))
  label_format_datetime("YYYY-MM-DD HH:mm", tz = attr(time_x, "tz_x"))
}


# Name of the serie and formatted value, if nothing is already defined
default_tooltip <- function(vc) {
  if (!is.null(vc$x$specs$tooltip))
    return(vc)
  content <- list(content = list(
    key = tooltip_key_default(),
    value = label_format_num(NULL, "y", round = TRUE)
  ))
  v_specs_tooltip(vc, mark = content, dimension = content)
}
