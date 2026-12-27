# vchartr 0.2.0.9000

* New themes inspired by well-known publications, authors and tools: `v_theme_economist()`, `v_theme_ft()`, `v_theme_538()`, `v_theme_wsj()`, `v_theme_ggplot2()`, `v_theme_few()`, `v_theme_dubois()` and `v_theme_okabe_ito()`, see online article "Dataviz themes".
* `v_scale_*_continuous()` and `v_scale_*_log()`: all `breaks` are displayed, previously most decimal values and most breaks on log scales were ignored. Large values no longer freeze the browser.
* New `v_theme_tufte()`, a minimal theme inspired by Edward Tufte, and `v_range_frame()` to limit axes to the range of data.
* Option `vchartr.theme`: the function can use the type of the series of the chart.
* New chart types: `v_funnel()` (funnel chart, with optional conversion rates), `v_rose()` (Nightingale rose chart) and `v_liquid()` (liquid gauge).
* `v_bar()`: aesthetics `ymin`/`ymax` draw bars between two values (range bar chart); with dates and `direction = "horizontal"`, it creates a Gantt chart.
* Date scales on a value axis (e.g. dates in `ymin`/`ymax`, or horizontal bars) use data of this axis and format values in tooltips.
* New `vchartProxy()` to update a chart in Shiny without re-rendering it, with `v_proxy_data()` (replace data), `v_proxy_specs()` (update options), `v_proxy_theme()` (change theme), `v_proxy_select()` (select elements) and `v_proxy_legend()` (select items in legend). Updates sent before a chart is drawn (e.g. with `lazy = TRUE`) are applied once the chart is drawn.
* New Shiny inputs: `input$<outputId>_brush` (data selected with a brush), `input$<outputId>_datazoom` (range of a data zoom) and `input$<outputId>_legend` (items selected in legend).
* New `v_specs_brush()` to select elements of a chart with the mouse.
* `vchart()` and `vmap()`: new argument `lazy` to draw the chart only when it gets close to the visible part of the page, useful when a page contains many charts (the page is displayed faster, charts are drawn while scrolling, and charts in hidden tabs are drawn when the tab is shown). Default value can be set for all charts with `options(vchartr.lazy = TRUE)`.
* Shiny: charts removed from the page (e.g. with `renderUI()` or `removeUI()`) are now released, instead of staying in memory.
* `v_facet_wrap()`:
  + fixed scales (the default) are now the same in all panels for horizontal and stacked bars, stacked areas and waterfall charts, and all categories are displayed in all panels.
  + `v_radar()`, `v_rose()` and `v_funnel()` can be used with facets.
  + legends are placed below the panels instead of overlapping them.
  + missing values are supported, in the data (`v_scatter()`) and in the faceting variable (displayed in a `NA` panel).
  + fixed labels when faceting by a factor and a character.
  + informative errors when `nrow` and `ncol` are too small or when the chart is not supported.
  + `v_proxy_data()` has a `facets` argument to update data of all panels in Shiny.
* Dates:
  + dates used as categories are formatted instead of being displayed as numbers, in axes, labels and tooltips: `v_bar()`, `v_heatmap()`, `v_waterfall()`, `v_boxplot()`, `v_pie()`, `v_radar()`, `v_rose()` and `v_funnel()`. Dates are also formatted in `v_hist()`, `v_scatter()`, `v_jitter()` and `v_smooth()`.
  + dates are sorted in chronological order.
  + `v_scale_x_date()` and `v_scale_x_datetime()` keep one category by date for bar charts, it works now with grouped bars. Use `type = "linear"` to have a time axis as before.
  + labels of `v_specs_datazoom()` are correct for dates (it was always 1970-01-01) and numbers, and default format depends on the data.
  + time zone is kept when `v_scale_y_datetime()` is used to customize an axis.
* **Order of factor's levels is now used** for the categories of the axes and for the legend, as in ggplot2. Before, categories were displayed in their order of appearance in the data (still the case for characters).
* `v_scale_x_continuous()` and `v_scale_y_continuous()` work with horizontal bars (`breaks` failed and tooltip displayed `NaN`).
* `v_hist()`: number of decimals in tooltip depends on the width of the bins, instead of being rounded to integers.
* Aesthetics `player` and `select`:
  + they can be used together, each choice of the menu has its own frames.
  + frames and choices are sorted for numbers (1, 2, 10 instead of 1, 10, 2), use the levels for factors and the order of appearance for characters.
  + `select` can be used with `v_treemap()` and other hierarchical charts.
* Creating a chart doesn't modify random numbers generated after `set.seed()` anymore.
* `vmap()`: several maps can be used in the same page.
* Update Slim Select (menu for aesthetic `select`) to 2.9.2, which fixes a potential cross-site scripting issue.
* `v_bar()`, `v_scatter()`: tooltip displays name of the serie and value formatted, argument `name` of `v_scatter()` is used.
* `v_event()`: `params` is optional. Informative errors for `v_event()` and `v_bar()` when an argument is missing.

# vchartr 0.2.0

* Copyright holders of the bundled JavaScript libraries (VisActor/Bytedance and dependencies) are now declared in `DESCRIPTION`, with full license notices in `inst/COPYRIGHTS` (generated with `npm run copyrights`).

## New features

* Global theme: use `options(vchartr.theme = ...)` to apply a theme to all charts, either a function applying a theme (e.g. calling `v_theme()`) or a list of arguments for `v_theme()`. Options set with `v_theme()` on a chart take precedence.
* Shiny: clicking on a chart element sends its data to `input$<outputId>_click`.
* `v_hist()` now adds a bar serie instead of creating a dedicated histogram chart, so it can be combined with other layers (e.g. `v_line()`, `v_mark_vline()`).
* `player` aesthetic is now supported in `v_line()`, `v_area()`, `v_radar()`, `v_heatmap()` and `v_waterfall()`, and `select` in `v_area()`, `v_scatter()`, `v_pie()`, `v_radar()`, `v_heatmap()` and `v_waterfall()`. Only the first frame/value is used as initial data.
* Date / datetime axes use calendar ticks by default (start of hours, days, weeks, months, years, ...), computed in the browser from the displayed range, so they're updated when zooming with `v_specs_datazoom()`. Timezone and daylight saving time are taken into account.
* Timezone of `POSIXct` data is used by default to format labels with `v_line()` / `v_area()` and `v_scale_x_datetime()`.
* `v_sankey()`: data can be a list with `nodes` and `links`.

## Behavior changes

* Date / datetime axes fit data (no more extra space before first and after last value), and first/last labels are kept inside the axis. `date_breaks` are used as exact tick positions.
* Tooltip: numeric values are rounded by default (2 decimals, or 3 significant digits for values lower than 1), use `labels_tooltip` in `v_scale_y_continuous()` to change it.
* `v_line()` / `v_area()` use LTTB sampling (`sampling = "lttb"`) when data has more than 10 000 rows (configurable with `options(vchartr.sampling.threshold = ...)`, disable with `sampling = NULL`).
* `v_facet_wrap()` raises an explicit error for layers using their own data (e.g. `v_smooth()`, `v_hist()`) instead of misplacing data.
* `v_labs()` warns if a title is added after `v_facet_wrap()`.
* `v_gauge()` and `v_progress()` are documented as creating dedicated charts, that can't be combined with other layers.

## Performance

* Data only used in R (raw data, mapping) is no longer sent to the browser, and data.frames are sent by columns then converted to rows in JavaScript: JSON is about 5 times smaller for a time series (e.g. 15 MB to 2.9 MB for 100 000 points) and generated 5 times faster.
* Rendering and hovering of large time series are faster (e.g. for 500 000 points: rendering 2.7 s to 0.8 s, hovering 141 ms to 34 ms).
* `format_num_d3()` and labels formatters create the locale and formatter once instead of at each call.

## Bug fixes

* `v_theme()`: `.colorPalette` now applies to charts using `fill` / `color` aesthetics (the default palette set by layers took precedence), and calling `v_theme()` several times replaces the palette instead of keeping the first one.
* `v_boxplot()` displays boxes again: with VChart 2, boxplot series need a discrete x-axis and a `yField`. Outliers are now drawn by VChart (`args_outliers` gives options for outliers points), boxes are dodged when using `color` aesthetic, and tooltip shows readable statistics.
* Date / datetime axes hide overlapping labels.
* Widget re-rendering (e.g. in Shiny) re-uses the same container instead of adding a new one each time, and no longer duplicates `select` menus. Events registered with `v_event()` are no longer duplicated. Widget is resized with its container.
* `v_scale_color_discrete()` / `v_scale_fill_discrete()` / `v_specs_colors()`: colors now replace the default palette set by layers (they were ignored).
* `v_smooth()` no longer removes the default mapping of the chart, following layers can use it.
* `v_scale_x_date()` / `v_scale_x_datetime()` (and `y` variants): `date_breaks` given as a vector of dates are now used.
* `v_scale_x_datetime()` / `v_scale_y_datetime()`: `min` and `max` are now converted in seconds like the data.
* Scales functions: options passed through `...` (e.g. `label`, `tick`, `grid`, `nice`) are merged with computed ones instead of being duplicated.
* `v_scale_x_log()` / `v_scale_y_log()`: `zero` argument is now used.
* Dates labels are no longer shifted by one day for timezones behind UTC. Date scales no longer override tooltip values format.
* `v_mark_rect()`: `ymax` as Date/POSIXct is correctly converted. Several calls to `v_mark_rect()` / `v_mark_polygon()` now add several areas instead of keeping only the first one.
* `v_specs_axes()`: `remove = TRUE` removes the axis whatever its position and doesn't fail if the axis doesn't exist; all axes with the same position are modified (e.g. after `v_facet_wrap()`, which made `v_labs()` and scales functions fail).
* `v_sankey()`: serie name is now set, and options previously set on the chart (e.g. title) are kept.
* `v_venn()`: data is correctly added when the chart already has data, and a clear error is raised if mapping is invalid.
* `v_heatmap()` / `vmap()`: legend is added to existing legends instead of being merged into them.
* `player` aesthetic in `v_treemap()`, `v_sunburst()` and `v_circlepacking()` now works.
* Strings embedded in JavaScript code (labels of `v_jitter()` / `v_boxplot()`, `prefix`, `suffix`, formats, locale and timezone in `format_*()` functions) are escaped: quotes no longer break the chart. Formatters handle `null` values.
* `v_facet_wrap()`: chart title is placed above facets and grid layout is computed correctly when axes are hidden.

## Other

* Updated @visactor/vchart to 2.2.2 (https://github.com/VisActor/VChart/releases).
* New article "Themes and appearance" on how to modify the appearance of a chart and create reusable themes, and more examples in `v_theme()`.
* Documentation website: articles reorganized by categories (chart types, customization, features), new articles for distributions, hierarchical data, flows and sets, other charts, maps, axes and scales, colors and legends, labels and tooltips, annotations, VChart options, facets, animation and filters, interactions and Shiny, large datasets.
* Added unit tests with {testthat}.
* 'jsonlite' moved from Suggests to Imports.
* Removed unused dependency '@visactor/vchart-theme'.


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

