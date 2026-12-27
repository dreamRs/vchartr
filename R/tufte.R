
#' Theme inspired by Edward Tufte
#'
#' Minimal theme following principles of Edward Tufte (*The Visual Display of Quantitative Information*):
#'  maximize the share of ink used for data, by removing grid, lines of the axes and decorations.
#'
#' @param vc An htmlwidget created with [vchart()].
#' @param background Background color, use `"#FFFFFF"` for a white background.
#' @param ... Other options passed to [v_theme()], they take precedence over the ones of this theme.
#'
#' @details
#' For bar charts and histograms, the grid is drawn over the bars with the color of the background.
#'  The type of chart must be known: use `v_theme_tufte()` after adding layers.
#'
#' The font used is [ET Book](https://edwardtufte.github.io/et-book/) if available in the page
#'  (it's not included in the package), Palatino or Georgia otherwise.
#'
#' Can be used as a global theme with `options(vchartr.theme = v_theme_tufte)`.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @seealso [v_range_frame()] to limit axes to the range of data.
#'
#' @example examples/theme_tufte.R
v_theme_tufte <- function(vc, background = "#FFFFF8", ...) {
  stopifnot(
    "'vc' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  hidden <- list(visible = FALSE)
  thin <- list(lineWidth = 0.75)
  component <- list(
    axis = list(
      grid = hidden,
      domainLine = hidden,
      tick = list(visible = TRUE, tickSize = 4, style = thin)
    ),
    axisLinear = list(domainLine = hidden),
    axisBand = list(domainLine = hidden, tick = hidden),
    axisX = list(grid = hidden),
    axisY = list(grid = hidden, label = list(space = 6)),
    title = list(
      textStyle = list(fontWeight = "normal", fontSize = 18),
      subtextStyle = list(fontStyle = "italic")
    ),
    tooltip = list(
      panel = list(
        border = list(width = 0.5, color = "#777777", radius = 0),
        shadow = list(x = 0, y = 0, blur = 0, spread = 0, color = "transparent")
      )
    )
  )
  # grid over bars, on the axis of values
  series <- vc$x$specs$series
  types <- vapply(series, function(x) x$type %||% "", character(1))
  if (length(types) > 0 && all(types %in% c("bar", "waterfall"))) {
    horizontal <- any(vapply(series, function(x) identical(x$direction, "horizontal"), logical(1)))
    axis <- if (horizontal) "axisX" else "axisY"
    component[[axis]]$grid <- list(
      visible = TRUE,
      zIndex = 500,
      style = list(stroke = background, lineWidth = 1.5)
    )
    component[[axis]]$tick <- hidden
  }
  theme <- list(
    .colorPalette = c("#4D4D4D", "#A6473E", "#5B7F95", "#B8956A", "#7A8F6A", "#8C7A9B", "#A9A9A3"),
    .backgroundColor = background,
    .primaryFontColor = "#111111",
    .secondaryFontColor = "#444444",
    .tertiaryFontColor = "#666666",
    .axisLabelFontColor = "#444444",
    .axisDomainColor = "#777777",
    fontFamily = "'ET Book', et-book, Palatino, 'Palatino Linotype', 'Book Antiqua', Georgia, serif",
    component = component,
    markByName = list(
      line = list(style = list(lineWidth = 1.25)),
      point = list(style = list(size = 5)),
      boxPlot = list(style = list(fill = background))
    )
  )
  args <- list(...)
  theme <- modifyList(theme, args)
  exec(v_theme, vc, !!!theme)
}


#' Range frame
#'
#' Limit axes to the range of data and display minimum and maximum values,
#'  as suggested by Edward Tufte: the axes give information about data.
#'
#' @param vc A chart with continuous axes, like [v_scatter()] or [v_line()].
#' @param axes Axes to modify: `"both"`, `"x"` or `"y"`.
#' @param n Approximate number of labels between minimum and maximum, `0` to display only
#'  minimum and maximum. Not used for dates.
#' @param labels Format for labels, see [v_scale_x_continuous()]. Not used for dates.
#' @param offset Space between the axes and data, in pixels.
#'
#' @return A [vchart()] `htmlwidget` object.
#' @export
#'
#' @note Axes don't start at zero, so range frames must not be used with bars or areas.
#'
#' @seealso [v_theme_tufte()]
#'
#' @example examples/theme_tufte.R
v_range_frame <- function(vc, axes = c("both", "x", "y"), n = 3, labels = NULL, offset = 8) {
  stopifnot(
    "'vc' must be a chart constructed with vchart()" = inherits(vc, "vchart")
  )
  axes <- match.arg(axes)
  types <- vapply(vc$x$specs$series, function(x) x$type %||% "", character(1))
  if (length(types) < 1 || !all(types %in% c("scatter", "line"))) {
    stop("v_range_frame() can only be used with points and lines.", call. = FALSE)
  }
  positions <- switch(axes, "both" = c("bottom", "left"), "x" = "bottom", "y" = "left")
  for (position in positions) {
    aesthetic <- if (position == "bottom") "x" else "y"
    values <- get_aes_data(extract_data(vc), aesthetic)
    if (!is.numeric(values) || is_band_axis(vc, position))
      next # categories
    limits <- range(values[is.finite(values)])
    options <- list(
      min = limits[1],
      max = limits[2],
      nice = FALSE,
      zero = FALSE,
      domainLine = list(visible = TRUE, style = list(lineWidth = 0.75))
    )
    if (position == "bottom") {
      options$offsetY <- offset
    } else {
      options$offsetX <- -offset
    }
    if (is.null(vc$x$time_scales[[position]])) {
      breaks <- if (n > 0) pretty(limits, n = n + 1)
      # keep space for minimum and maximum
      margin <- diff(limits) * 0.08
      breaks <- breaks[breaks > limits[1] + margin & breaks < limits[2] - margin]
      breaks <- unique(c(limits[1], breaks, limits[2]))
      options$tick <- list(
        visible = TRUE,
        tickMode = JS(sprintf("() => [%s]", paste(format(breaks, digits = 15, trim = TRUE), collapse = ", ")))
      )
      options$sampling <- FALSE
      # minimum and maximum must never be truncated
      options$label <- list(autoLimit = FALSE)
      if (!is.null(labels))
        options$label$formatMethod <- label_format_num(labels, aesthetic)
    }
    vc <- exec(v_specs_axes, vc = vc, position = position, !!!options)
  }
  return(vc)
}
