
#' @title Create interactive charts with VChart
#'
#' @description
#' VChart is a charting component library, see more about it here : [https://www.visactor.io/vchart](https://www.visactor.io/vchart).
#'
#' @param data Can be a `data.frame` if function used with other layers functions or a list of parameters for configuring a chart.
#' @param mapping Default list of aesthetic mappings to use for chart, only used if `data` is a `data.frame`.
#' @param ... Additional parameters.
#' @inheritParams htmlwidgets::createWidget
#' @param lazy Draw the chart only when it gets close to the visible part
#'  of the page, instead of when the page is loaded. Useful when a page
#'  contains many charts (long report, Shiny tab with lots of charts):
#'  the page is displayed faster, and charts are drawn while scrolling.
#'  Charts in a hidden container (e.g. an inactive tab) are drawn when
#'  the container is shown. Default value can be changed for all charts with
#'  `options("vchartr.lazy" = TRUE)`.
#'
#' @note
#' This function allow you to use JavaScript function `VChart` directly,
#'  see [https://www.visactor.io/vchart/option/](https://www.visactor.io/vchart/option/) for how to specify options.
#'
#' @return A [vchart()] `htmlwidget` object.
#'
#' @importFrom htmlwidgets createWidget sizingPolicy
#'
#' @export
#'
#' @example examples/vchart.R
vchart <- function(data = NULL,
                   mapping = NULL,
                   ...,
                   width = NULL,
                   height = NULL,
                   elementId = NULL,
                   lazy = getOption("vchartr.lazy", default = FALSE)) {
  if (inherits(data, c("data.frame", "table")) | is.null(data)) {
    x <- list(
      specs = list(type = "common"),
      data = data,
      mapping = mapping,
      ...
    )
  } else {
    x <- list(
      specs = list(data = data, ...)
    )
  }
  x$lazy <- isTRUE(lazy)
  attr(x, "TOJSON_ARGS") <- list(dataframe = "rows")
  createWidget(
    name = "vchart",
    x = x,
    width = width,
    height = height,
    package = "vchartr",
    elementId = elementId,
    preRenderHook = vchart_prerender,
    sizingPolicy = sizingPolicy(
      defaultWidth = "100%",
      defaultHeight = "100%",
      viewer.defaultHeight = "100%",
      viewer.defaultWidth = "100%",
      knitr.figure = FALSE,
      knitr.defaultWidth = "100%",
      knitr.defaultHeight = "400px",
      browser.fill = TRUE,
      viewer.suppress = FALSE,
      browser.external = TRUE,
      padding = 0
    )
  )
}





# Prepare widget before it's serialized to JSON:
#  * remove elements only used in R (raw data, mapping, ...)
#  * send data.frames by columns (smaller JSON), they are converted back to rows in JS
vchart_prerender <- function(widget) {
  widget$x$data <- NULL
  widget$x$mapping <- NULL
  widget$x$mapdata <- NULL
  widget$x$type <- NULL
  widget$x$tz <- NULL
  widget <- format_datazoom(widget)
  widget <- format_crosshair(widget)
  widget$x$time_scales <- NULL
  widget <- apply_global_theme(widget)
  widget <- apply_theme_options(widget)
  widget <- place_facet_legends(widget)
  # a palette defined in theme replaces the default palette set by layers
  theme_palette <- widget$x$specs$theme$colorScheme$default$dataScheme
  if (isTRUE(widget$x$default_palette) && !is.null(theme_palette)) {
    # kept to restore the default palette if theme is changed with a proxy
    widget$x$default_color <- widget$x$specs$color
    widget$x$specs$color <- NULL
  }
  if (!isTRUE(widget$x$default_palette))
    widget$x$default_palette <- NULL
  widget$x <- encode_data_frames(widget$x)
  return(widget)
}

encode_data_frames <- function(x) {
  if (is.data.frame(x)) {
    is_plain <- vapply(
      X = x,
      FUN = function(col) {
        !is.array(col) && !inherits(col, c("Date", "POSIXt", "difftime")) &&
          (is.numeric(col) || is.character(col) || is.logical(col) || is.factor(col))
      },
      FUN.VALUE = logical(1)
    )
    if (!all(is_plain))
      return(x) # serialized by rows as before
    columns <- lapply(x, function(col) {
      if (is.factor(col))
        col <- as.character(col)
      attributes(col) <- NULL
      I(col) # keep arrays even with one element
    })
    return(list(`__vchartr_columns__` = columns))
  }
  if (is.list(x) && !inherits(x, "JS_EVAL")) {
    attrs <- attributes(x)
    x[] <- lapply(x, encode_data_frames)
    attributes(x) <- attrs
    return(x)
  }
  return(x)
}



# Global theme ------------------------------------------------------------

# Theme defined with options(vchartr.theme = ...), either a function
# applied to a chart (like a function calling v_theme()) or a list of arguments for v_theme()
get_global_theme <- function(series = NULL) {
  opt <- getOption("vchartr.theme")
  if (is.null(opt))
    return(NULL)
  if (is.function(opt)) {
    # the theme can depend on the type of chart
    vc <- vchart()
    vc$x$specs$series <- series
    vc <- opt(vc)
    if (!inherits(vc, "vchart")) {
      warning(
        "Option 'vchartr.theme': the function must return a chart created with vchart(), theme is ignored.",
        call. = FALSE
      )
      return(NULL)
    }
  } else if (is.list(opt)) {
    vc <- exec(v_theme, vchart(), !!!opt)
  } else {
    warning(
      "Option 'vchartr.theme' must be a function or a list of arguments for v_theme(), theme is ignored.",
      call. = FALSE
    )
    return(NULL)
  }
  # only theme is used, other options set by the function are ignored
  theme <- vc$x$specs$theme
  if (!is.null(theme))
    attr(theme, "theme_options") <- vc$x$theme_options
  theme
}

apply_global_theme <- function(widget) {
  # chart already has a ready to use theme, e.g. v_theme_tufte()
  if (!is.null(widget$x$theme_options))
    return(widget)
  theme <- get_global_theme(widget$x$specs$series)
  if (is.null(theme))
    return(widget)
  widget$x$theme_options <- attr(theme, "theme_options")
  attr(theme, "theme_options") <- NULL
  widget$x$specs$theme <- merge_theme(theme, widget$x$specs$theme)
  return(widget)
}

# Merge theme of a chart into global theme, chart's options take precedence
merge_theme <- function(base, theme) {
  if (is.null(theme))
    return(base)
  res <- modifyList(base, theme)
  # palette is an unnamed list, not replaced by modifyList()
  scheme <- theme$colorScheme$default$dataScheme
  if (!is.null(scheme))
    res$colorScheme$default$dataScheme <- scheme
  return(res)
}
