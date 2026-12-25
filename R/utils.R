
dropNulls <- function(x) {
  x[!vapply(x, is.null, FUN.VALUE = logical(1))]
}

list_ <- function(...) {
  dropNulls(list(...))
}

null_or_empty <- function(x) {
  is.null(x) || length(x) == 0
}

dropNullsOrEmpty <- function(x) {
  x[!vapply(x, null_or_empty, FUN.VALUE = logical(1))]
}

dropColumns <- function(x) {
  x <- dropListColumns(x)
  x <- dropArrayColumns(x)
  return(x)
}
dropListColumns <- function(x) {
  type_col <- vapply(
    X = x, 
    FUN = typeof, 
    FUN.VALUE = character(1), 
    USE.NAMES = FALSE
  )
  x[, type_col != "list", drop = FALSE]
}
dropArrayColumns <- function(x) {
  cols_array <- vapply(
    X = x, 
    FUN = is.array, 
    FUN.VALUE = logical(1), 
    USE.NAMES = FALSE
  )
  x[, !cols_array, drop = FALSE]
}

# Merge user-supplied options with computed ones (computed ones take precedence)
merge_args <- function(user, computed) {
  if (is.null(user))
    return(computed)
  if (is.null(computed))
    return(user)
  modifyList(user, computed)
}

# Default palette for discrete colors set by layers.
# It's flagged so that a palette defined in theme (v_theme(.colorPalette = ...))
# can replace it when the chart is rendered.
#' @importFrom grDevices palette.colors
default_palette <- function(vc) {
  vc <- v_scale_color_discrete(vc, palette.colors(palette = "Okabe-Ito")[-1])
  vc$x$default_palette <- TRUE
  return(vc)
}

# Use LTTB sampling for large datasets
default_sampling <- function(mapdata) {
  threshold <- getOption("vchartr.sampling.threshold", default = 10000)
  if (NROW(mapdata) > threshold) "lttb"
}

# Add player or select menu to the chart if needed
add_player_select <- function(vc, mapdata, data_id, ...) {
  if (has_player(mapdata)) {
    # with a select menu, frames of the first choice
    frames <- if (has_select(mapdata)) split_values(mapdata, "select")[[1]] else mapdata
    vc <- v_default_player(vc, frames, data_id, ...)
  }
  if (has_select(mapdata)) {
    vc <- v_default_select(vc, mapdata, data_id, ...)
  }
  return(vc)
}

# Safely embed R values in JavaScript code
js_string <- function(x) {
  as.character(jsonlite::toJSON(as.character(x), auto_unbox = TRUE))
}
js_array <- function(x) {
  as.character(jsonlite::toJSON(as.character(x), auto_unbox = FALSE))
}

# Remove some named elements from a list of arguments
drop_args <- function(args, names) {
  args[!names(args) %in% names]
}

list1 <- function(x){
  if (length(x) == 1) {
    list(x)
  } else {
    x
  }
}

# Unique ID, without using R's random numbers generator:
#  creating a chart must not change results obtained after set.seed()
genId <- function() {
  basename(tempfile(pattern = ""))
}

genSerieId <- function() {
  paste0("serie_", genId())
}

genDataId <- function() {
  paste0("data_", genId())
}

to_camel_case <- function(x) {
  gsub("_([a-z])", "\\U\\1", x, perl = TRUE)
}

style_params <- function(x) {
  if (is.null(x)) return(NULL)
  params <- dropNulls(x)
  names(params) <- to_camel_case(names(params))
  params
}

get_mapping <- function(vc, mapping) {
  mapping <- c(vc$x$mapping, mapping)
  mapping <- mapping[!duplicated(names(mapping), fromLast = TRUE)]
  aes(!!!mapping)
}

get_data <- function(vc, data) {
  if (!is.null(data))
    return(as.data.frame(data))
  return(as.data.frame(vc$x$data))
}

create_values <- function(data, .names = NULL) {
  if (!is.null(.names))
    data <- rename_list(data, .names)
  lapply(
    X = seq_along(data[[1]]),
    FUN = function(i) {
      lapply(data, `[`, i)
    }
  )
}

has_player <- function(x) {
  isTRUE(attr(x, "player"))
}
has_select <- function(x) {
  isTRUE(attr(x, "select"))
}
# In VChart, categories are displayed in their order of appearance in data:
#  sort rows to respect the levels of the factors, and to have dates in chronological order.
# Two variables can have incompatible orders (when some combinations are missing),
#  in this case `domains` contains the expected values for `x` and `y`.
order_mapdata <- function(mapdata) {
  time <- function(x) inherits(x, c("Date", "POSIXt"))
  keys <- list()
  for (var in c("x", "y", "fill", "colour")) {
    x <- mapdata[[var]]
    if (is.factor(x)) {
      keys[[var]] <- as.integer(x)
    } else if (time(x) && (var == "x" || (var == "y" && !is.numeric(mapdata$x)))) {
      keys[[var]] <- as.numeric(x)
    }
  }
  if (length(keys) < 1 || nrow(mapdata) < 2)
    return(list(mapdata = mapdata))
  # keep order of appearance for other variables
  for (var in setdiff(c("x", "y", "fill", "colour"), names(keys))) {
    if (is.character(mapdata[[var]]))
      keys[[var]] <- match(mapdata[[var]], unique(mapdata[[var]]))
  }
  # first frame and first choice must not change
  first <- lapply(dropNulls(list(mapdata$player, mapdata$select)), function(x) match(x, unique(x)))
  is_sorted <- function(key) !is.unsorted(unique(key), na.rm = TRUE)
  orders <- lapply(names(keys), function(var) {
    do.call(order, unname(c(first, keys[var], keys[setdiff(names(keys), var)])))
  })
  valid <- vapply(orders, function(ord) {
    all(vapply(keys, function(key) is_sorted(key[ord]), logical(1)))
  }, logical(1))
  ord <- orders[[c(which(valid), 1)[1]]]
  domains <- lapply(keys[intersect(names(keys), c("x", "y"))], function(key) {
    if (!is_sorted(key[ord])) order(key)[!duplicated(sort(key))]
  })
  domains <- dropNulls(domains)
  domains <- lapply(stats::setNames(names(domains), names(domains)), function(var) {
    x <- mapdata[[var]][domains[[var]]]
    if (is.factor(x) || is.character(x)) as.character(x) else as.numeric(x)
  })
  list(mapdata = mapdata[ord, , drop = FALSE], domains = domains)
}

# Dates as text, for charts without axis (pie, funnel...)
dates_as_text <- function(mapdata) {
  scale_x <- attr(mapdata, "scale_x")
  if (identical(scale_x, "date")) {
    mapdata$x <- format(as.Date(mapdata$x, origin = "1970-01-01"))
  } else if (identical(scale_x, "datetime")) {
    x <- as.POSIXct(mapdata$x, origin = "1970-01-01", tz = attr(mapdata, "tz_x") %||% "")
    mapdata$x <- format(x, "%Y-%m-%d %H:%M")
  }
  return(mapdata)
}

filter_values <- function(mapdata) {
  source <- attr(mapdata, "source")
  if (has_player(mapdata))
    mapdata <- split_values(mapdata, "player")[[1]]
  if (has_select(mapdata))
    mapdata <- split_values(mapdata, "select")[[1]]
  attr(mapdata, "source") <- source
  return(mapdata)
}

# Split data by frame of the player or by choice of the select menu:
#  order of the levels for factors, increasing order for numbers and dates,
#  order of appearance for characters
split_values <- function(mapdata, var) {
  x <- mapdata[[var]]
  values <- if (is.factor(x)) {
    levels(droplevels(x))
  } else if (is.character(x)) {
    unique(x[!is.na(x)])
  } else {
    as.character(sort(unique(x)))
  }
  split(mapdata, factor(as.character(x), levels = values))
}

create_chart <- function(type,
                         specs,
                         data = NULL,
                         mapdata = NULL,
                         width,
                         height,
                         elementId) {
  args <- c(
    dropNulls(specs),
    list(
      width = width,
      height = height,
      elementId = elementId
    )
  )
  vc <- exec("vchart", !!!args)
  vc$x$data <- data
  vc$x$mapdata <- mapdata
  class(vc) <- c(class(vc), type)
  return(vc)
}

#' @importFrom rlang eval_tidy
eval_mapping <- function(data, mapping, convert_date = FALSE) {
  mapdata <- lapply(mapping, eval_tidy, data = data)
  attr(mapdata, "x_class") <- class(mapdata$x)[1]
  attr(mapdata, "scale_x") <- get_scale(mapdata$x)
  attr(mapdata, "scale_y") <- get_scale(mapdata$y)
  if (isTRUE(convert_date)) {
    if (inherits(mapdata$x, "Date")) {
      mapdata$x <- as.numeric(mapdata$x) * 3600*24 * 1000
      attr(mapdata, "datetime_format") <- "date"
    } else if (inherits(mapdata$x, "POSIXt")) {
      mapdata$x <- as.numeric(mapdata$x) * 1000
      attr(mapdata, "datetime_format") <- "datetime"
    }
  }
  return(mapdata)
}

#' @importFrom stats complete.cases
eval_mapping_ <- function(data, mapping, na_rm = FALSE) {
  mapdata <- lapply(mapping, eval_tidy, data = data)
  mapdata <- as.data.frame(mapdata, check.names = FALSE)
  # keep track of the rows used, for facets
  row.names(mapdata) <- NULL
  if (na_rm) {
    mapdata <- mapdata[complete.cases(mapdata), , drop = FALSE]
  }
  ordered <- order_mapdata(mapdata)
  mapdata <- ordered$mapdata
  if (inherits(mapdata$x, "factor"))
    mapdata$x <- as.character(mapdata$x)
  if (inherits(mapdata$y, "factor"))
    mapdata$y <- as.character(mapdata$y)
  if (inherits(mapdata$fill, "factor"))
    mapdata$fill <- as.character(mapdata$fill)
  if (inherits(mapdata$colour, "factor"))
    mapdata$colour <- as.character(mapdata$colour)
  scale_x <- get_scale(mapdata$x)
  scale_y <- get_scale(if (has_name(mapdata, "y")) mapdata$y else mapdata$ymin)
  scale_colour <- get_scale(mapdata$colour)
  scale_fill <- get_scale(mapdata$fill)
  scale_size <- get_scale(mapdata$size)
  if (inherits(mapdata$x, "POSIXt")) {
    tz_x <- attr(as.POSIXct(mapdata$x), "tzone")
    if (length(tz_x) == 1 && !is.na(tz_x) && nzchar(tz_x))
      attr(mapdata, "tz_x") <- tz_x
  }
  if (inherits(mapdata$x, c("Date", "POSIXt"))) {
    mapdata$x <- as.numeric(mapdata$x)
  }
  y_time <- if (has_name(mapdata, "y")) mapdata$y else mapdata$ymin
  if (inherits(y_time, "POSIXt")) {
    tz_y <- attr(as.POSIXct(y_time), "tzone")
    if (length(tz_y) == 1 && !is.na(tz_y) && nzchar(tz_y))
      attr(mapdata, "tz_y") <- tz_y
  }
  for (var in c("y", "ymin", "ymax")) {
    if (inherits(mapdata[[var]], c("Date", "POSIXt"))) {
      mapdata[[var]] <- as.numeric(mapdata[[var]])
    }
  }
  if (has_name(mapdata, "player")) {
    attr(mapdata, "player") <- TRUE
  }
  if (has_name(mapdata, "select")) {
    attr(mapdata, "select") <- TRUE
  }
  attr(mapdata, "source") <- data
  attr(mapdata, "domains") <- ordered$domains
  attr(mapdata, "scale_x") <- scale_x
  attr(mapdata, "scale_y") <- scale_y
  attr(mapdata, "scale_colour") <- scale_colour
  attr(mapdata, "scale_fill") <- scale_fill
  attr(mapdata, "scale_size") <- scale_size
  return(mapdata)
}

get_scale <- function(x) {
  if (is.null(x)) return(NA_character_)
  if (inherits(x, c("numeric", "integer"))) {
    "continuous"
  } else if (inherits(x, c("character", "factor"))) {
    "discrete"
  } else if (inherits(x, "Date")) {
    "date"
  } else if (inherits(x, "POSIXt")) {
    "datetime"
  } else {
    class(x)[1]
  }
}


get_serie_index <- function(vc, id) {
  ids <- unlist(lapply(vc$x$specs$series, `[[`, "id"))
  index <- which(id == ids)
  if (length(index) < 1)
    warning("Serie ID: ", id, " not found.", call. = FALSE)
  index
}


get_axes_index <- function(vc, position) {
  orient <- unlist(lapply(vc$x$specs$axes, `[[`, "orient"))
  index <- which(position == orient)
  index
}


create_tree <- function(data,
                        levels,
                        value,
                        fill = NULL,
                        ...) {
  args <- list(...)
  data <- as.data.frame(data)
  if (!all(levels %in% names(data)))
    stop("All levels must be valid variables in data", call. = FALSE)
  data[levels] <- lapply(data[levels], as.character)
  data <- unique(x = data)
  lapply(
    X = unique(data[[levels[1]]][!is.na(data[[levels[1]]])]),
    FUN = function(var) {
      dat <- data[data[[levels[1]]] == var, , drop = FALSE]
      args_level <- args[[levels[1]]]
      if (length(levels) == 1) {
        dropNullsOrEmpty(c(list(
          name = var,
          value = sum(dat[[value]], na.rm = TRUE),
          fill = if (!is.null(fill)) dat[[fill]][1]
        ), args_level))
      }
      else {
        c(dropNullsOrEmpty(list(
          name = var,
          value = sum(dat[[value]], na.rm = TRUE),
          children = create_tree(
            data = dat,
            levels = levels[-1],
            value = value,
            fill = fill,
            ...
          )
        )), args_level)
      }
    }
  )
}



make_sankey_data <- function(data, mapping) {
  data <- as.data.frame(data)
  mapdata <- eval_mapping(data, rename_aes_sankey(mapping))
  nodes <- data.frame(nodes = sort(unique(c(mapdata$source, mapdata$target))))
  nodes$nodes_id <- seq_len(nrow(nodes)) - 1
  links <- as.data.frame(mapdata)
  links$target <- nodes$nodes_id[match(links$target, nodes$nodes)]
  links$source <- nodes$nodes_id[match(links$source, nodes$nodes)]
  return(list(nodes = nodes, links = links))
}




rename_aes_lvl <- function(mapping) {
  if (has_name(mapping, "x"))
    names(mapping)[names(mapping) == "x"] <- "lvl1"
  if (has_name(mapping, "y") & has_name(mapping, "value"))
    names(mapping)[names(mapping) == "y"] <- "lvl2"
  if (has_name(mapping, "y") & !has_name(mapping, "value"))
    names(mapping)[names(mapping) == "y"] <- "value"
  mapping
}


rename_aes_sankey <- function(mapping) {
  if (has_name(mapping, "x"))
    names(mapping)[names(mapping) == "x"] <- "target"
  if (has_name(mapping, "y"))
    names(mapping)[names(mapping) == "y"] <- "source"
  mapping
}


rename_list <- function(.list, .names) {
  for (i in seq_along(.names)) {
    new <- names(.names)[i]
    old <- .names[[i]]
    if (has_name(.list, old)) {
      names(.list)[names(.list) == old] <- new
    }
  }
  return(.list)
}


tooltip_key_default <- function() {
  JS(
    "datum => {",
    # "console.log(datum);",
    "if (datum.hasOwnProperty('colour')) return datum.colour;",
    "if (datum.hasOwnProperty('fill')) return datum.fill;",
    "var name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;",
    # don't display ID generated for series without name
    "return (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;",
    "}"
  )
}



get_aes_data <- function(mapdata, aesthetics) {
  mapdata <- as.list(mapdata)
  if (is_named(mapdata)) {
    mapaes <- dropNullsOrEmpty(mapdata[aesthetics])
    unlist(mapaes, use.names = FALSE)
  } else {
    unlist(lapply(mapdata, get_aes_data, aesthetics))
  }
}



extract_data <- function(vc) {
  lapply(
    X = vc$x$specs$data,
    FUN = function(x) {
      x$values
    }
  )
}


