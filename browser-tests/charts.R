# Charts used in charts.spec.js, names are used as ID
day <- as.Date("2024-01-01")
stacked <- data.frame(
  g = rep(c("a", "b"), each = 4),
  x = rep(c("u", "u", "v", "v"), 2),
  f = rep(c("p", "q"), 4),
  y = c(1, 2, 3, 4, 10, 20, 30, 40)
)
frames <- expand.grid(x = c("a", "b"), p = c(2, 10, 1), s = c("v", "u"), stringsAsFactors = FALSE)
frames$y <- frames$p + ifelse(frames$s == "u", 100, 0)

# Map without {geojsonio}: a square and a triangle
fake_map <- function(name, coords) {
  vc <- vchart()
  vc$x$specs <- list(
    type = "map", map = "mymap", nameField = "name", valueField = "fill", nameProperty = "name",
    data = list(list(values = list(list(name = name, fill = 1))))
  )
  vc$x$map <- list(name = "mymap", topojson = jsonlite::toJSON(auto_unbox = TRUE, list(
    type = "Topology",
    objects = list(map = list(
      type = "GeometryCollection",
      geometries = list(list(type = "Polygon", arcs = list(list(0)), properties = list(name = name)))
    )),
    arcs = list(coords)
  )))
  vc
}

list(
  bar_dates = vchart(data.frame(d = day + c(3, 0, 1), y = 1:3)) %>%
    v_bar(aes(d, y)),
  bar_factor = vchart(data.frame(x = factor(c("high", "low"), levels = c("low", "high")), y = 1:2)) %>%
    v_bar(aes(x, y)),
  bar_horizontal = vchart(data.frame(x = c("a", "b"), y = c(3.123456, 5))) %>%
    v_bar(aes(x, y), direction = "horizontal") %>%
    v_scale_x_continuous(labels = ".1f"),
  breaks_decimal = vchart(data.frame(x = 1:10, y = seq(1, 5.5, by = 0.5))) %>%
    v_scatter(aes(x, y)) %>%
    v_scale_y_continuous(breaks = c(1.5, 2.25, 4, 10)),
  breaks_large = vchart(data.frame(x = letters[1:3], y = 1:3 * 1e8)) %>%
    v_bar(aes(x, y)) %>%
    v_scale_y_continuous(breaks = c(0, 2.5e8), labels = "~s"),
  labels_log = vchart(data.frame(x = 1:6, y = 10^(-3:2))) %>%
    v_scatter(aes(x, y)) %>%
    v_scale_y_log(),
  breaks_log = vchart(data.frame(x = 1:6, y = 10^(-2:3))) %>%
    v_scatter(aes(x, y)) %>%
    v_scale_y_log(breaks = c(0.1, 5, 100)),
  hist = vchart(data.frame(x = seq(0, 1, length.out = 100))) %>%
    v_hist(aes(x), bins = 10),
  boxplot = vchart(data.frame(x = rep(c("a", "b"), each = 20), y = c(1:20, 11:30))) %>%
    v_boxplot(aes(x, y)),
  zoom = vchart(data.frame(d = day + 0:99, y = 1:100)) %>%
    v_line(aes(d, y)) %>%
    v_specs_datazoom(brush = FALSE),
  facet_stack = vchart(stacked) %>%
    v_bar(aes(x, y, fill = f), stack = TRUE) %>%
    v_facet_wrap(vars(g)),
  facet_na = vchart(transform(stacked, g = ifelse(g == "a", NA, g))) %>%
    v_bar(aes(x, y, fill = f)) %>%
    v_facet_wrap(vars(g)),
  facet_radar = vchart(stacked) %>%
    v_radar(aes(paste(x, f), y)) %>%
    v_facet_wrap(vars(g)),
  player_select = vchart(frames) %>%
    v_bar(aes(x, y, player = p, select = s)),
  map_square = fake_map("square", list(c(0, 0), c(0, 10), c(10, 10), c(10, 0), c(0, 0))),
  map_triangle = fake_map("triangle", list(c(0, 0), c(0, 10), c(30, 0), c(0, 0))),
  lazy = vchart(stacked, lazy = TRUE) %>%
    v_bar(aes(x, y, fill = f), stack = TRUE)
)
