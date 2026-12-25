
#' @importFrom utils modifyList
.vchart_specs <- function(vc, name, options) {
  stopifnot(
    "'vc' must be a 'vchart' htmlwidget object" = inherits(vc, "vchart")
  )
  if (is.null(vc$x$specs[[name]])) {
    vc$x$specs[[name]] <- dropNulls(options)
  } else {
    if (name %in% c("data", "series", "legends", "markLine", "markArea", "markPoint")) {
      vc$x$specs[[name]] <- c(
        vc$x$specs[[name]],
        options
      )
    } else {
      vc$x$specs[[name]] <- modifyList(
        x = vc$x$specs[[name]],
        val = dropNulls(options),
        keep.null = TRUE
      )
    }
  }
  return(vc)
}


.vchart_specs2 <- function(vc, name, options) {
  stopifnot(
    "'vc' must be a 'vchart' htmlwidget object" = inherits(vc, "vchart")
  )
  if (is.null(vc$x$specs[[name]])) {
    vc$x$specs[[name]] <- list()
  }
  vc$x$specs[[name]][[length(vc$x$specs[[name]]) + 1]] <- dropNulls(options)
  return(vc)
}



#' Specify configuration options for a [vchart()].
#'
#' @param vc An htmlwidget created with [vchart()].
#' @param ... List of options to specify for the chart, see [https://www.visactor.io/vchart/option/](https://www.visactor.io/vchart/option/).
#' @param serie_id Used to set or modify options for a chart where there are multiple series. You can use :
#'   * a `numeric` to target the position of the serie in the order where it's added to the chart
#'   * a `character` to refer to a `serie_id` set when the serie was added to the plot.
#' @param drop_nulls Drop NULL elements from the options.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @examples
#' library(vchartr)
#' data("mpg", package = "ggplot2")
#'
#' vchart(table(Class = mpg$class)) %>%
#'   v_bar(aes(Class, Freq)) %>%
#'   v_specs(
#'     label = list(visible = TRUE),
#'     color = list("firebrick")
#'   )
v_specs <- function(vc, ..., serie_id = NULL, drop_nulls = FALSE) {
  stopifnot(
    "'vc' must be a 'vchart' htmlwidget object" = inherits(vc, "vchart")
  )
  val <- list(...)
  if (drop_nulls)
    val <- dropNulls(val)
  if (is.null(serie_id)) {
    vc$x$specs <- modifyList(
      x = vc$x$specs,
      val = val,
      keep.null = TRUE
    )
  } else if (is.numeric(serie_id)) {
    vc$x$specs$series[[serie_id]] <- dropNulls(modifyList(
      x = vc$x$specs$series[[serie_id]],
      val = val,
      keep.null = TRUE
    ))
  } else if (is.character(serie_id)) {
    serie <- get_serie_index(vc, serie_id)
    if (length(serie) == 1) {
      vc$x$specs$series[[serie]] <- dropNulls(modifyList(
        x = vc$x$specs$series[[serie]],
        val = val,
        keep.null = TRUE
      ))
    }
  }
  return(vc)
}






#' Set chart title and subtitle
#'
#' @param vc An htmlwidget created with [vchart()].
#' @param title Title for the chart.
#' @param subtitle Subtitle for the chart.
#' @param x,y Axes titles.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @examples
#' library(vchartr)
#' data("mpg", package = "ggplot2")
#'
#' vchart(table(Class = mpg$class), aes(Class, Freq)) %>%
#'   v_bar() %>%
#'   v_labs(
#'     title = "Title for the chart",
#'     subtitle = "A subtitle to be placed under the title"
#'   )
v_labs <- function(vc, title = NULL, subtitle = NULL, x = NULL, y = NULL) {
  if (identical(vc$x$specs$layout$type, "grid") && is.null(vc$x$specs$title) &&
      (!is.null(title) || !is.null(subtitle))) {
    warning(
      "v_labs(): title can't be placed in a faceted chart, use v_labs() before v_facet_wrap().",
      call. = FALSE
    )
  }
  vc <- .vchart_specs(
    vc,
    "title",
    list(
      text = title,
      subtext = subtitle
    )
  )
  if (!is.null(x)) {
    x <- if (is.character(x) & length(x) == 1) {
      list(
        visible = TRUE,
        text = x,
        position = "middle"
      )
    }
    index_top <- get_axes_index(vc, "top")
    if (length(index_top) > 0) {
      vc <- v_specs_axes(
        vc = vc,
        position = "top",
        title = x
      )
    }
    index_bottom <- get_axes_index(vc, "bottom")
    if (length(index_bottom) > 0 | length(index_top) < 1) {
      vc <- v_specs_axes(
        vc = vc,
        position = "bottom",
        title = x
      )
    }
  }
  if (!is.null(y)) {
    y <- if (is.character(y) & length(y) == 1) {
      list(
        visible = TRUE,
        text = y,
        position = "middle"
      )
    }
    index_right <- get_axes_index(vc, "right")
    if (length(index_right) > 0) {
      vc <- v_specs_axes(
        vc = vc,
        position = "right",
        title = y
      )
    }
    index_left <- get_axes_index(vc, "left")
    if (length(index_left) > 0 | length(index_right) < 1) {
      vc <- v_specs_axes(
        vc = vc,
        position = "left",
        title = y
      )
    }
  }
  return(vc)
}



#' Set color(s) for chart
#'
#' @param vc An htmlwidget created with [vchart()].
#' @param ... Colors options, can be a single color code, a vector of colors to use or a list with more options.
#'  For `v_colors_manual` it should be a named list with data values as name and color as values.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @importFrom rlang is_named
#'
#' @examples
#' library(vchartr)
#' data("mpg", package = "ggplot2")
#'
#' vchart(table(Class = mpg$class)) %>%
#'   v_bar(aes(Class, Freq)) %>%
#'   v_specs_colors("#8FBCBB")
#'
v_specs_colors <- function(vc, ...) {
  vc$x$default_palette <- FALSE
  args <- list(...)
  if (length(args) == 1 && is.character(args[[1]]) && !is_named(args))
    args <- as.list(args[[1]])
  if (!is_named(args) || !is_named(vc$x$specs$color)) {
    # a vector of colors replaces previous colors
    # (modifyList() would keep the previous unnamed list as is)
    vc$x$specs$color <- dropNulls(args)
  } else {
    vc <- .vchart_specs(
      vc,
      "color",
      args
    )
  }
  return(vc)
}





#' Set legend options
#'
#' @param vc An htmlwidget created with [vchart()].
#' @param ... Options for the legend, see examples or
#'  [online documentation](https://www.visactor.io/vchart/guide/tutorial_docs/Chart_Concepts/Legend).
#' @param add Add the legend to exiting ones or overwrite all previous legends.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @examples
#' library(vchartr)
#' data("mpg", package = "ggplot2")
#'
#' vchart(table(Class = mpg$class, Year = mpg$year)) %>%
#'   v_bar(aes(Class, Freq, fill = Year)) %>%
#'   v_specs_legend(
#'     title = list(text = "Title", visible = TRUE),
#'     orient = "right",
#'     position = "start",
#'     item = list(focus = TRUE)
#'   )
v_specs_legend <- function(vc, ..., add = FALSE) {
  if (isTRUE(add)) {
    vc <- .vchart_specs(
      vc,
      "legends",
      list(list(...))
    )
  } else {
    vc$x$specs$legends <- list(list(...))
  }
  return(vc)
}



#' Set tooltip options
#'
#' @param vc An htmlwidget created with [vchart()].
#' @param ... Options for the tooltip, see examples or
#'  [online documentation](https://www.visactor.io/vchart/guide/tutorial_docs/Chart_Concepts/Tooltip).
#' @param .reset Reset previous tooltip configuration before updating.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @examples
#' library(vchartr)
#' data("mpg", package = "ggplot2")
#'
#' vchart(table(Class = mpg$class, Year = mpg$year)) %>%
#'   v_bar(aes(Class, Freq, fill = Year)) %>%
#'   v_specs_tooltip(
#'     visible = FALSE
#'   )
v_specs_tooltip <- function(vc, ..., .reset = FALSE) {
  if (isTRUE(.reset))
    vc$x$specs$tooltip <- NULL
  vc <- .vchart_specs(
    vc,
    "tooltip",
    list(...)
  )
  return(vc)
}



#' Axes configuration
#'
#' @param vc An htmlwidget created with [vchart()].
#' @param position Position of the axe on the chart.
#' @param ... Configuration options.
#' @param remove If `TRUE` then axe is removed and other parameters are ignored.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/axes.R
v_specs_axes <- function(vc,
                         position = c("left", "bottom", "right", "top", "angle", "radius"),
                         ...,
                         remove = FALSE) {
  position <- match.arg(position)
  index <- get_axes_index(vc, position)
  if (isTRUE(remove)) {
    if (length(index) > 0)
      vc$x$specs$axes[index] <- NULL
  } else if (length(index) < 1) {
    vc$x$specs$axes[[length(vc$x$specs$axes) + 1]] <- dropNulls(list(orient = position, ...))
  } else {
    # several axes can have the same position (e.g. with facets)
    for (i in index) {
      vc$x$specs$axes[[i]] <- modifyList(
        x = vc$x$specs$axes[[i]],
        val = dropNulls(list(orient = position, ...)),
        keep.null = TRUE
      )
    }
  }
  return(vc)
}





#' Set player options
#'
#' @param vc An htmlwidget created with [vchart()].
#' @param ... Options for the legend, see examples or
#'  [online documentation](https://www.visactor.io/vchart/option/commonChart#player).
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/player.R
v_specs_player <- function(vc, ...) {
  vc <- .vchart_specs(
    vc,
    "player",
    list(...)
  )
  return(vc)
}


v_default_player <- function(vc,
                             mapdata,
                             data_id,
                             fun_values = identity,
                             ...) {
  v_specs_player(
    vc,
    auto = FALSE,
    loop = FALSE,
    alternate = TRUE,
    interval = 500,
    width = 500,
    position = "middle",
    type = "discrete",
    specs = player_frames(mapdata, data_id, fun_values, ...)
  )
}

player_frames <- function(mapdata, data_id, fun_values = identity, ...) {
  lapply(
    X = unname(split_values(mapdata, "player")),
    FUN = function(dat) {
      list(
        data = list(
          id = data_id,
          values = fun_values(dat, ...)
        )
      )
    }
  )
}



#' Add custom mark to chart
#'
#' @param vc An htmlwidget created with [vchart()].
#' @param ... Options for the legend, see examples or
#'  [online documentation](https://www.visactor.io/vchart/option/commonChart#customMark).
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#' 
#' @example examples/custom_mark.R
v_specs_custom_mark <- function(vc, ...) {
  vc <- .vchart_specs2(
    vc,
    "customMark",
    list(...)
  )
  return(vc)
}




#' Add crosshair to chart
#'
#' @param vc An htmlwidget created with [vchart()].
#' @param ... Options for the legend, see examples or
#'  [online documentation](https://www.visactor.io/vchart/option/commonChart#crosshair).
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#' 
#' @example examples/crosshair.R
v_specs_crosshair <- function(vc, ...) {
  vc <- .vchart_specs2(
    vc,
    "crosshair",
    list(...)
  )
  return(vc)
}



#' Add indicator to chart
#'
#' @param vc An htmlwidget created with [vchart()].
#' @param ... Options for the legend, see examples or
#'  [online documentation](https://www.visactor.io/vchart/option/commonChart#indicator).
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#' 
#' @example examples/indicator.R
v_specs_indicator <- function(vc, ...) {
  vc <- .vchart_specs2(
    vc,
    "indicator",
    list(...)
  )
  return(vc)
}


#' Add data zoom to a chart
#'
#' @param vc A chart created with [vchart()].
#' @param start,end Formatter for the start/end label. By default, it depends on the type of data (dates or numbers).
#'  Can be for example: `"Start: \{label:%Y-%m-%d\}"`,
#'  where the part between braces will be replaced by the date with the format specified.
#' @param ... Additional parameters for dataZoom property,
#'  see [online documentation](https://www.visactor.io/vchart/option/commonChart#dataZoom).
#' @param brush Logical, add the ability to brush the chart to zoom in.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/datazoom.R
v_specs_datazoom <- function(vc,
                             start = NULL,
                             end = NULL,
                             ...,
                             brush = TRUE) {
  stopifnot(
    "'vc' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  vc <- v_specs(
    vc = vc,
    dataZoom = list(
      modifyList(
        list_(
          orient = "bottom",
          startText = list_(formatter = start),
          endText = list_(formatter = end)
        ),
        list(...)
      )
    )
  )
  if (isTRUE(brush)) {
    vc <- v_specs(
      vc = vc,
      brush = list(
        brushType = "x",
        zoomAfterBrush = TRUE
      )
    )
  }
  return(vc)
}




#' Add brush to a chart
#'
#' Brush allows to select elements of a chart by drawing an area with the mouse.
#'  In Shiny, the data of selected elements is available in `input$<outputId>_brush`
#'  (see [vchart-shiny]).
#'
#' @param vc A chart created with [vchart()].
#' @param type Type of brush: `"rect"` (select an area), `"x"` (select a range on horizontal axis),
#'  `"y"` (select a range on vertical axis) or `"polygon"` (free selection).
#' @param in_brush,out_of_brush Style for elements inside / outside of the selection.
#' @param ... Additional parameters for brush property,
#'  see [online documentation](https://www.visactor.io/vchart/option/commonChart#brush).
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @example examples/brush.R
v_specs_brush <- function(vc,
                          type = c("rect", "x", "y", "polygon"),
                          in_brush = NULL,
                          out_of_brush = list(fillOpacity = 0.2, strokeOpacity = 0.2),
                          ...) {
  stopifnot(
    "'vc' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  type <- match.arg(type)
  v_specs(
    vc = vc,
    brush = modifyList(
      list_(
        brushType = type,
        brushMode = "single",
        removeOnClick = TRUE,
        inBrush = in_brush,
        outOfBrush = out_of_brush
      ),
      list(...)
    )
  )
}


# Labels of the crosshair for dates
format_crosshair <- function(widget) {
  scales <- widget$x$time_scales
  positions <- c(xField = "bottom", yField = "left")
  for (i in which(names(widget$x$specs$crosshair) %in% names(positions))) {
    scale <- scales[[positions[[names(widget$x$specs$crosshair)[i]]]]]
    field <- widget$x$specs$crosshair[[i]]
    if (is.null(scale) || !is.list(field$label) || !is.null(field$label$formatMethod))
      next
    widget$x$specs$crosshair[[i]]$label$formatMethod <- if (identical(scale$type, "date")) {
      label_format_date("YYYY-MM-DD")
    } else {
      label_format_datetime("YYYY-MM-DD HH:mm", tz = scale$tz)
    }
  }
  return(widget)
}


# Labels of data zoom: dates are sent as numbers (days or seconds), so
#  the formatter of VChart (which needs milliseconds) can't be used
format_datazoom <- function(widget) {
  tokens <- c(
    "%Y" = "YYYY", "%y" = "YY", "%m" = "MM", "%B" = "MMMM", "%b" = "MMM", "%d" = "DD", "%e" = "D",
    "%A" = "dddd", "%a" = "ddd", "%H" = "HH", "%I" = "hh", "%M" = "mm", "%S" = "ss", "%p" = "A"
  )
  format_text <- function(text, scale) {
    text <- text %||% list()
    if (!is.null(text$formatMethod))
      return(text)
    pattern <- "^(.*)\\{label:([^}]*%[^}]*)\\}(.*)$"
    if (is.null(text$formatter)) {
      text$formatMethod <- switch(
        scale$type %||% "other",
        "date" = label_format_date("YYYY-MM-DD"),
        "datetime" = label_format_datetime("YYYY-MM-DD HH:mm", tz = scale$tz),
        label_format_num(NULL, "x", round = TRUE)
      )
    } else if (!is.null(scale) && is.character(text$formatter) && grepl(pattern, text$formatter)) {
      format <- sub(pattern, "\\2", text$formatter)
      # split format in tokens and text, text must be escaped for dayjs
      parts <- regmatches(format, gregexpr("%[A-Za-z]|[^%]+", format))[[1]]
      format <- paste(vapply(parts, function(part) {
        if (part %in% names(tokens)) {
          tokens[[part]]
        } else if (grepl("[A-Za-z]", part)) {
          paste0("[", part, "]")
        } else {
          part
        }
      }, character(1)), collapse = "")
      prefix <- sub(pattern, "\\1", text$formatter)
      suffix <- sub(pattern, "\\3", text$formatter)
      text$formatMethod <- if (identical(scale$type, "date")) {
        label_format_date(format_date_dayjs(format, prefix = prefix, suffix = suffix))
      } else {
        label_format_datetime(format_datetime_dayjs(format, prefix = prefix, suffix = suffix, tz = scale$tz))
      }
      text$formatter <- NULL
    }
    return(text)
  }
  if (is.null(widget$x$specs$dataZoom))
    return(widget)
  widget$x$specs$dataZoom <- lapply(widget$x$specs$dataZoom, function(zoom) {
    if (!is.list(zoom))
      return(zoom)
    scale <- widget$x$time_scales[[zoom$orient %||% "bottom"]]
    zoom$startText <- format_text(zoom$startText, scale)
    zoom$endText <- format_text(zoom$endText, scale)
    zoom
  })
  return(widget)
}
