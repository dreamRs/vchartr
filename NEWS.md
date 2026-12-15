# vchartr (development version)

* Date / datetime axes:
  - by default, ticks are calendar dates (start of hours, days, weeks, months, years, ...) computed in the browser from the displayed range, so they're updated when zooming with `v_specs_datazoom()`. Timezone and daylight saving time are taken into account.
  - `date_breaks` are used as exact tick positions (instead of generating a tick candidate for each day/second and filtering them).
  - axis range fits data (no more extra space before first and after last value), and first/last labels are kept inside the axis.
* Tooltip: numeric values are rounded by default (2 decimals, or 3 significant digits for values lower than 1), use `labels_tooltip` in `v_scale_y_continuous()` to change it. Date scales no longer override tooltip values format.
* Performance with large data:
  - data only used in R (raw data, mapping) is no longer sent to the browser, and data.frames are sent by columns then converted to rows in JavaScript: JSON is about 5 times smaller for a time series (e.g. 15 MB to 2.9 MB for 100 000 points) and generated 5 times faster.
  - `v_line()` / `v_area()` use LTTB sampling (`sampling = "lttb"`) when data has more than 10 000 rows (configurable with `options(vchartr.sampling.threshold = ...)`, disable with `sampling = NULL`).
  - Breaks filters in scales use a `Set` created once instead of searching in an array at each call.
* Removed unused import of '@visactor/vchart-theme'.
* `v_sankey()`: serie name is now set, data can be a list with `nodes` and `links`, and options previously set on the chart (e.g. title) are kept.
* `v_venn()`: data is correctly added when the chart already has data, and a clear error is raised if mapping is invalid.
* `v_heatmap()` / `vmap()`: legend is added to existing legends instead of being merged into them.
* `player` aesthetic is now supported in `v_line()`, `v_area()`, `v_radar()`, `v_heatmap()` and `v_waterfall()`, and `select` in `v_area()`, `v_scatter()`, `v_pie()`, `v_radar()`, `v_heatmap()` and `v_waterfall()`. Only the first frame/value is used as initial data.
* `player` aesthetic in `v_treemap()`, `v_sunburst()` and `v_circlepacking()` now works.
* Strings embedded in JavaScript code (labels of `v_jitter()` / `v_boxplot()`, `prefix`, `suffix`, formats, locale and timezone in `format_*()` functions) are escaped: quotes no longer break the chart.
* `format_num_d3()` and labels formatters create the locale and formatter once instead of at each call, and handle `null` values.
* Timezone of `POSIXct` data is used by default to format labels with `v_line()` / `v_area()` and `v_scale_x_datetime()`.
* `v_facet_wrap()`: chart title is placed above facets, grid layout is computed correctly when axes are hidden, and an explicit error is raised for layers using their own data (e.g. `v_smooth()`, `v_hist()`) instead of misplacing data.
* `v_specs_axes()` (and so `v_labs()` and scales functions) modify all axes with the same position, e.g. after `v_facet_wrap()`.
* `v_labs()` warns if a title is added after `v_facet_wrap()`.
* 'jsonlite' moved from Suggests to Imports.
* `v_scale_color_discrete()` / `v_scale_fill_discrete()` / `v_specs_colors()`: colors now replace the default palette set by layers (they were ignored).
* Added unit tests with {testthat}.
* Shiny: clicking on a chart element sends its data to `input$<outputId>_click`.
* Widget re-rendering (e.g. in Shiny) re-uses the same container instead of adding a new one each time, and no longer duplicates `select` menus.
* Events registered with `v_event()` are no longer duplicated when the chart is re-rendered.
* Widget is resized with its container.

* `v_smooth()` no longer removes the default mapping of the chart, following layers can use it.
* `v_scale_x_date()` / `v_scale_x_datetime()` (and `y` variants): `date_breaks` given as a vector of dates are now used.
* `v_scale_x_datetime()` / `v_scale_y_datetime()`: `min` and `max` are now converted in seconds like the data.
* Scales functions: options passed through `...` (e.g. `label`, `tick`, `grid`, `nice`) are merged with computed ones instead of being duplicated.
* `v_scale_x_log()` / `v_scale_y_log()`: `zero` argument is now used.
* Dates labels are no longer shifted by one day for timezones behind UTC.
* `v_mark_rect()`: `ymax` as Date/POSIXct is correctly converted.
* Several calls to `v_mark_rect()` / `v_mark_polygon()` now add several areas instead of keeping only the first one.
* `v_specs_axes(remove = TRUE)` removes the axis whatever its position, and doesn't fail if the axis doesn't exist.


# vchartr 0.1.5

* Updated @visactor/vchart to 2.0.12 (https://github.com/VisActor/VChart/releases).


# vchartr 0.1.4

* Updated @visactor/vchart to 1.13.3 (https://github.com/VisActor/VChart/releases).
* `v_lien()` / `v_area()` : use correct scale for y-axis dor POSIX vectors.

# vchartr 0.1.3

* CRAN requests taken into account


# vchartr 0.1.2

* Added `v_event()` to register events on chart.


# vchartr 0.1.1

* Updated @visactor/vchart to 1.12.8 (https://github.com/VisActor/VChart/releases).

