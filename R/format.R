
#' Format numbers with D3
#'
#' @param format Format for numbers, currency, percentage, e.g. `".0\%"` for rounded percentage.
#'  See online documentation : [https://github.com/d3/d3-format](https://github.com/d3/d3-format).
#' @param prefix Character string to append before formatted value.
#' @param suffix Character string to append after formatted value.
#' @param locale Localization to use, for example `"fr-FR"` for french,
#'  see possible values here: [https://github.com/d3/d3-format/tree/master/locale](https://github.com/d3/d3-format/tree/master/locale).
#'
#' @return a `JS` function.
#' @export
#'
#'
#' @importFrom htmlwidgets JS
#'
#' @example examples/format-numbers.R
format_num_d3 <- function(format, prefix = "", suffix = "", locale = "en-US") {
  check_locale_d3(locale)
  path <- system.file(file.path("d3-format-locale", paste0(locale, ".json")), package = "vchartr")
  locale <- paste(readLines(con = path, encoding = "UTF-8", warn = FALSE), collapse = "")
  # locale and formatter are created once, not each time the function is called
  JS(sprintf(
    "(function() {var fmt = d3_format_locale(%s).format(%s); return function(value) {return %s + fmt(value) + %s;};})()",
    locale, js_string(format), js_string(prefix), js_string(suffix)
  ))
}


label_format_num <- function(fmt, aesthetic, round = FALSE) {
  if (is.null(fmt) && isTRUE(round)) {
    # default: 2 decimals, or 3 significant digits for values lower than 1
    fmt <- JS(
      "v => {",
      "if (typeof v !== 'number' || !isFinite(v)) return v;",
      "var a = Math.abs(v);",
      "return (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));",
      "}"
    )
  }
  if (is.null(fmt)) {
    fun <- JS(
      "value => {",
      "if (value === null || typeof value !== 'object') return value;",
      sprintf(
        "if (value.hasOwnProperty('%1$s')) return value.%1$s;",
        aesthetic
      ),
      sprintf(
        "if (value.hasOwnProperty('%1$smin') && value.hasOwnProperty('%1$smax')) return value.%1$smin + ' - ' + value.%1$smax;",
        aesthetic
      ),
      "return value;",
      "}"
    )
    return(fun)
  }
  if (!inherits(fmt, c("JS_EVAL", "character"))) {
    stop("vchart scale continuous : `labels` must either be a character or a JS function.", call. = FALSE)
  }
  if (!inherits(fmt, "JS_EVAL"))
    fmt <- format_num_d3(fmt)
  JS(
    "(function() {",
    sprintf("const fun = %s;", fmt),
    "return function(value) {",
    "if (value === null || typeof value !== 'object') return fun(value);",
    sprintf(
      "if (value.hasOwnProperty('%1$s')) return fun(value.%1$s);",
      aesthetic
    ),
    sprintf(
      "if (value.hasOwnProperty('%1$smin') && value.hasOwnProperty('%1$smax')) return fun(value.%1$smin) + ' - ' + fun(value.%1$smax);",
      aesthetic
    ),
    "return fun(value);",
    "};",
    "})()"
  )
}



check_locale_d3 <- function(x, path = "d3-format-locale") {
  json <- list.files(system.file(path, package = "vchartr"))
  njson <- gsub("\\.json", "", json)
  if (!x %in% njson) {
    stop(paste(
      "Invalid D3 locale, must be one of:",
      paste(njson, collapse = ", ")
    ), call. = FALSE)
  }
}



#' Format date with dayjs JavaScript library
#'
#' @param format Format for dates, see [online documentation](https://day.js.org/docs/en/display/format).
#' @param prefix Character string to append before formatted value.
#' @param suffix Character string to append after formatted value.
#' @param locale Localization to use, for example `"fr"` for french,
#'  see possible values [online](https://cdn.jsdelivr.net/npm/dayjs@1/locale.json).
#' @param tz Timezone to use.
#'
#' @return a `JS` function.
#' @export
#'
#' @name format-date
#'
#' @example examples/format-dates.R
format_date_dayjs <- function(format, prefix = "", suffix = "", locale = "en") {
  JS(sprintf(
    "function(value) {return %s + dayjs(value).locale(%s).format(%s) + %s;}",
    js_string(prefix), js_string(locale), js_string(format), js_string(suffix)
  ))
}

#' @export
#'
#' @rdname format-date
format_datetime_dayjs <- function(format, prefix = "", suffix = "", locale = "en", tz = NULL) {
  if (is.null(tz))
    return(format_date_dayjs(format, prefix, suffix, locale))
  JS(sprintf(
    "function(value) {return %s + dayjs(value).tz(%s).locale(%s).format(%s) + %s;}",
    js_string(prefix), js_string(tz), js_string(locale), js_string(format), js_string(suffix)
  ))
}

#' @export
#'
#' @rdname format-date
label_format_date <- function(format) {
  if (!inherits(format, c("JS_EVAL", "character"))) {
    stop("vchart scale date : `date_labels` must either be a character or a JS function.", call. = FALSE)
  }
  if (!inherits(format, "JS_EVAL"))
    format <- format_date_dayjs(format)
  JS(
    "(function() {",
    sprintf("const fun = %s;", format),
    "return function(value) {",
    "var num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;",
    "var utc = new Date(num * 3600 * 24 * 1000);",
    "var date = new Date(0);",
    "date.setFullYear(utc.getUTCFullYear(), utc.getUTCMonth(), utc.getUTCDate());",
    "date.setHours(0, 0, 0, 0);",
    "return fun(date);",
    "};",
    "})()"
  )
}

#' @export
#'
#' @rdname format-date
label_format_datetime <- function(format, tz = NULL) {
  if (!inherits(format, c("JS_EVAL", "character"))) {
    stop("vchart scale date : `date_labels` must either be a character or a JS function.", call. = FALSE)
  }
  if (!inherits(format, "JS_EVAL"))
    format <- format_datetime_dayjs(format, tz = tz)
  JS(
    "(function() {",
    sprintf("const fun = %s;", format),
    "return function(value) {",
    "var num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;",
    "var date = new Date(num * 1000);",
    "return fun(date);",
    "};",
    "})()"
  )
}


