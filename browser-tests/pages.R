# Create HTML pages used in tests:
#  * one page for each file in examples/
#  * one page (charts.html) with charts used in charts.spec.js, defined in charts.R
library(vchartr)

unlink("pages", recursive = TRUE)
dir.create("pages")

save_page <- function(widgets, name) {
  htmltools::save_html(
    htmltools::tagList(lapply(widgets, function(widget) {
      htmltools::tags$div(style = "width: 700px; height: 400px;", widget)
    })),
    file = file.path("pages", paste0(name, ".html")),
    libdir = "lib"
  )
}

# Examples, except Shiny applications and drafts (dev-*.R)
files <- list.files("../examples", pattern = "\\.R$", full.names = TRUE)
files <- files[!grepl("^dev-", basename(files))]
for (file in files) {
  code <- readLines(file, warn = FALSE)
  if (any(grepl("shinyApp(", code, fixed = TRUE)))
    next
  packages <- unlist(regmatches(code, gregexpr("(?<=library\\()[A-Za-z0-9.]+|[A-Za-z0-9.]+(?=::)", code, perl = TRUE)))
  if (grepl("vmap", basename(file)))
    packages <- c(packages, "geojsonio")
  missing <- Filter(function(x) !requireNamespace(x, quietly = TRUE), unique(packages))
  if (length(missing) > 0) {
    message("Skip ", basename(file), ", packages not available: ", paste(missing, collapse = ", "))
    next
  }
  set.seed(1)
  env <- new.env()
  widgets <- list()
  for (expr in parse(file, encoding = "UTF-8")) {
    result <- withVisible(eval(expr, env))
    if (result$visible && inherits(result$value, "htmlwidget"))
      widgets[[length(widgets) + 1]] <- result$value
  }
  if (length(widgets) > 0)
    save_page(widgets, paste0("example-", tools::file_path_sans_ext(basename(file))))
}

widgets <- source("charts.R")$value
for (name in names(widgets))
  widgets[[name]]$elementId <- name
save_page(widgets, "charts")
