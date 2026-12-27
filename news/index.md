# Changelog

## vchartr 0.2.0.9000

- New themes inspired by well-known publications, authors and tools:
  [`v_theme_economist()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md),
  [`v_theme_ft()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md),
  [`v_theme_538()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md),
  [`v_theme_wsj()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md),
  [`v_theme_ggplot2()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md),
  [`v_theme_few()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md),
  [`v_theme_dubois()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md)
  and
  [`v_theme_okabe_ito()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md),
  see online article “Dataviz themes”.
- `v_scale_*_continuous()` and `v_scale_*_log()`: all `breaks` are
  displayed, previously most decimal values and most breaks on log
  scales were ignored. Large values no longer freeze the browser.
- New
  [`v_theme_tufte()`](https://dreamrs.github.io/vchartr/reference/v_theme_tufte.md),
  a minimal theme inspired by Edward Tufte, and
  [`v_range_frame()`](https://dreamrs.github.io/vchartr/reference/v_range_frame.md)
  to limit axes to the range of data.
- Option `vchartr.theme`: the function can use the type of the series of
  the chart.
- New chart types:
  [`v_funnel()`](https://dreamrs.github.io/vchartr/reference/v_funnel.md)
  (funnel chart, with optional conversion rates),
  [`v_rose()`](https://dreamrs.github.io/vchartr/reference/v_rose.md)
  (Nightingale rose chart) and
  [`v_liquid()`](https://dreamrs.github.io/vchartr/reference/v_liquid.md)
  (liquid gauge).
- [`v_bar()`](https://dreamrs.github.io/vchartr/reference/v_bar.md):
  aesthetics `ymin`/`ymax` draw bars between two values (range bar
  chart); with dates and `direction = "horizontal"`, it creates a Gantt
  chart.
- Date scales on a value axis (e.g. dates in `ymin`/`ymax`, or
  horizontal bars) use data of this axis and format values in tooltips.
- New
  [`vchartProxy()`](https://dreamrs.github.io/vchartr/reference/vchartProxy.md)
  to update a chart in Shiny without re-rendering it, with
  [`v_proxy_data()`](https://dreamrs.github.io/vchartr/reference/v_proxy_data.md)
  (replace data),
  [`v_proxy_specs()`](https://dreamrs.github.io/vchartr/reference/v_proxy_specs.md)
  (update options),
  [`v_proxy_theme()`](https://dreamrs.github.io/vchartr/reference/v_proxy_theme.md)
  (change theme),
  [`v_proxy_select()`](https://dreamrs.github.io/vchartr/reference/v_proxy_select.md)
  (select elements) and
  [`v_proxy_legend()`](https://dreamrs.github.io/vchartr/reference/v_proxy_legend.md)
  (select items in legend). Updates sent before a chart is drawn
  (e.g. with `lazy = TRUE`) are applied once the chart is drawn.
- New Shiny inputs: `input$<outputId>_brush` (data selected with a
  brush), `input$<outputId>_datazoom` (range of a data zoom) and
  `input$<outputId>_legend` (items selected in legend).
- New
  [`v_specs_brush()`](https://dreamrs.github.io/vchartr/reference/v_specs_brush.md)
  to select elements of a chart with the mouse.
- [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
  and [`vmap()`](https://dreamrs.github.io/vchartr/reference/vmap.md):
  new argument `lazy` to draw the chart only when it gets close to the
  visible part of the page, useful when a page contains many charts (the
  page is displayed faster, charts are drawn while scrolling, and charts
  in hidden tabs are drawn when the tab is shown). Default value can be
  set for all charts with `options(vchartr.lazy = TRUE)`.
- Shiny: charts removed from the page (e.g. with
  [`renderUI()`](https://rdrr.io/pkg/shiny/man/renderUI.html) or
  [`removeUI()`](https://rdrr.io/pkg/shiny/man/insertUI.html)) are now
  released, instead of staying in memory.
- [`v_facet_wrap()`](https://dreamrs.github.io/vchartr/reference/v_facet_wrap.md):
  - fixed scales (the default) are now the same in all panels for
    horizontal and stacked bars, stacked areas and waterfall charts, and
    all categories are displayed in all panels.
  - [`v_radar()`](https://dreamrs.github.io/vchartr/reference/v_radar.md),
    [`v_rose()`](https://dreamrs.github.io/vchartr/reference/v_rose.md)
    and
    [`v_funnel()`](https://dreamrs.github.io/vchartr/reference/v_funnel.md)
    can be used with facets.
  - legends are placed below the panels instead of overlapping them.
  - missing values are supported, in the data
    ([`v_scatter()`](https://dreamrs.github.io/vchartr/reference/v_scatter.md))
    and in the faceting variable (displayed in a `NA` panel).
  - fixed labels when faceting by a factor and a character.
  - informative errors when `nrow` and `ncol` are too small or when the
    chart is not supported.
  - [`v_proxy_data()`](https://dreamrs.github.io/vchartr/reference/v_proxy_data.md)
    has a `facets` argument to update data of all panels in Shiny.
- Dates:
  - dates used as categories are formatted instead of being displayed as
    numbers, in axes, labels and tooltips:
    [`v_bar()`](https://dreamrs.github.io/vchartr/reference/v_bar.md),
    [`v_heatmap()`](https://dreamrs.github.io/vchartr/reference/v_heatmap.md),
    [`v_waterfall()`](https://dreamrs.github.io/vchartr/reference/v_waterfall.md),
    [`v_boxplot()`](https://dreamrs.github.io/vchartr/reference/v_boxplot.md),
    [`v_pie()`](https://dreamrs.github.io/vchartr/reference/v_pie.md),
    [`v_radar()`](https://dreamrs.github.io/vchartr/reference/v_radar.md),
    [`v_rose()`](https://dreamrs.github.io/vchartr/reference/v_rose.md)
    and
    [`v_funnel()`](https://dreamrs.github.io/vchartr/reference/v_funnel.md).
    Dates are also formatted in
    [`v_hist()`](https://dreamrs.github.io/vchartr/reference/v_hist.md),
    [`v_scatter()`](https://dreamrs.github.io/vchartr/reference/v_scatter.md),
    [`v_jitter()`](https://dreamrs.github.io/vchartr/reference/v_jitter.md)
    and
    [`v_smooth()`](https://dreamrs.github.io/vchartr/reference/v_smooth.md).
  - dates are sorted in chronological order.
  - [`v_scale_x_date()`](https://dreamrs.github.io/vchartr/reference/scale-date.md)
    and
    [`v_scale_x_datetime()`](https://dreamrs.github.io/vchartr/reference/scale-date.md)
    keep one category by date for bar charts, it works now with grouped
    bars. Use `type = "linear"` to have a time axis as before.
  - labels of
    [`v_specs_datazoom()`](https://dreamrs.github.io/vchartr/reference/v_specs_datazoom.md)
    are correct for dates (it was always 1970-01-01) and numbers, and
    default format depends on the data.
  - time zone is kept when
    [`v_scale_y_datetime()`](https://dreamrs.github.io/vchartr/reference/scale-date.md)
    is used to customize an axis.
- **Order of factor’s levels is now used** for the categories of the
  axes and for the legend, as in ggplot2. Before, categories were
  displayed in their order of appearance in the data (still the case for
  characters).
- [`v_scale_x_continuous()`](https://dreamrs.github.io/vchartr/reference/scale-continuous.md)
  and
  [`v_scale_y_continuous()`](https://dreamrs.github.io/vchartr/reference/scale-continuous.md)
  work with horizontal bars (`breaks` failed and tooltip displayed
  `NaN`).
- [`v_hist()`](https://dreamrs.github.io/vchartr/reference/v_hist.md):
  number of decimals in tooltip depends on the width of the bins,
  instead of being rounded to integers.
- Aesthetics `player` and `select`:
  - they can be used together, each choice of the menu has its own
    frames.
  - frames and choices are sorted for numbers (1, 2, 10 instead of 1,
    10, 2), use the levels for factors and the order of appearance for
    characters.
  - `select` can be used with
    [`v_treemap()`](https://dreamrs.github.io/vchartr/reference/v_treemap.md)
    and other hierarchical charts.
- Creating a chart doesn’t modify random numbers generated after
  [`set.seed()`](https://rdrr.io/r/base/Random.html) anymore.
- [`vmap()`](https://dreamrs.github.io/vchartr/reference/vmap.md):
  several maps can be used in the same page.
- Update Slim Select (menu for aesthetic `select`) to 2.9.2, which fixes
  a potential cross-site scripting issue.
- [`v_bar()`](https://dreamrs.github.io/vchartr/reference/v_bar.md),
  [`v_scatter()`](https://dreamrs.github.io/vchartr/reference/v_scatter.md):
  tooltip displays name of the serie and value formatted, argument
  `name` of
  [`v_scatter()`](https://dreamrs.github.io/vchartr/reference/v_scatter.md)
  is used.
- [`v_event()`](https://dreamrs.github.io/vchartr/reference/v_event.md):
  `params` is optional. Informative errors for
  [`v_event()`](https://dreamrs.github.io/vchartr/reference/v_event.md)
  and [`v_bar()`](https://dreamrs.github.io/vchartr/reference/v_bar.md)
  when an argument is missing.

## vchartr 0.2.0

CRAN release: 2026-12-16

- Copyright holders of the bundled JavaScript libraries
  (VisActor/Bytedance and dependencies) are now declared in
  `DESCRIPTION`, with full license notices in `inst/COPYRIGHTS`
  (generated with `npm run copyrights`).

### New features

- Global theme: use `options(vchartr.theme = ...)` to apply a theme to
  all charts, either a function applying a theme (e.g. calling
  [`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md))
  or a list of arguments for
  [`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md).
  Options set with
  [`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md)
  on a chart take precedence.
- Shiny: clicking on a chart element sends its data to
  `input$<outputId>_click`.
- [`v_hist()`](https://dreamrs.github.io/vchartr/reference/v_hist.md)
  now adds a bar serie instead of creating a dedicated histogram chart,
  so it can be combined with other layers
  (e.g. [`v_line()`](https://dreamrs.github.io/vchartr/reference/v_line.md),
  [`v_mark_vline()`](https://dreamrs.github.io/vchartr/reference/mark-line.md)).
- `player` aesthetic is now supported in
  [`v_line()`](https://dreamrs.github.io/vchartr/reference/v_line.md),
  [`v_area()`](https://dreamrs.github.io/vchartr/reference/v_area.md),
  [`v_radar()`](https://dreamrs.github.io/vchartr/reference/v_radar.md),
  [`v_heatmap()`](https://dreamrs.github.io/vchartr/reference/v_heatmap.md)
  and
  [`v_waterfall()`](https://dreamrs.github.io/vchartr/reference/v_waterfall.md),
  and `select` in
  [`v_area()`](https://dreamrs.github.io/vchartr/reference/v_area.md),
  [`v_scatter()`](https://dreamrs.github.io/vchartr/reference/v_scatter.md),
  [`v_pie()`](https://dreamrs.github.io/vchartr/reference/v_pie.md),
  [`v_radar()`](https://dreamrs.github.io/vchartr/reference/v_radar.md),
  [`v_heatmap()`](https://dreamrs.github.io/vchartr/reference/v_heatmap.md)
  and
  [`v_waterfall()`](https://dreamrs.github.io/vchartr/reference/v_waterfall.md).
  Only the first frame/value is used as initial data.
- Date / datetime axes use calendar ticks by default (start of hours,
  days, weeks, months, years, …), computed in the browser from the
  displayed range, so they’re updated when zooming with
  [`v_specs_datazoom()`](https://dreamrs.github.io/vchartr/reference/v_specs_datazoom.md).
  Timezone and daylight saving time are taken into account.
- Timezone of `POSIXct` data is used by default to format labels with
  [`v_line()`](https://dreamrs.github.io/vchartr/reference/v_line.md) /
  [`v_area()`](https://dreamrs.github.io/vchartr/reference/v_area.md)
  and
  [`v_scale_x_datetime()`](https://dreamrs.github.io/vchartr/reference/scale-date.md).
- [`v_sankey()`](https://dreamrs.github.io/vchartr/reference/v_sankey.md):
  data can be a list with `nodes` and `links`.

### Behavior changes

- Date / datetime axes fit data (no more extra space before first and
  after last value), and first/last labels are kept inside the axis.
  `date_breaks` are used as exact tick positions.
- Tooltip: numeric values are rounded by default (2 decimals, or 3
  significant digits for values lower than 1), use `labels_tooltip` in
  [`v_scale_y_continuous()`](https://dreamrs.github.io/vchartr/reference/scale-continuous.md)
  to change it.
- [`v_line()`](https://dreamrs.github.io/vchartr/reference/v_line.md) /
  [`v_area()`](https://dreamrs.github.io/vchartr/reference/v_area.md)
  use LTTB sampling (`sampling = "lttb"`) when data has more than 10 000
  rows (configurable with `options(vchartr.sampling.threshold = ...)`,
  disable with `sampling = NULL`).
- [`v_facet_wrap()`](https://dreamrs.github.io/vchartr/reference/v_facet_wrap.md)
  raises an explicit error for layers using their own data
  (e.g. [`v_smooth()`](https://dreamrs.github.io/vchartr/reference/v_smooth.md),
  [`v_hist()`](https://dreamrs.github.io/vchartr/reference/v_hist.md))
  instead of misplacing data.
- [`v_labs()`](https://dreamrs.github.io/vchartr/reference/v_labs.md)
  warns if a title is added after
  [`v_facet_wrap()`](https://dreamrs.github.io/vchartr/reference/v_facet_wrap.md).
- [`v_gauge()`](https://dreamrs.github.io/vchartr/reference/v_gauge.md)
  and
  [`v_progress()`](https://dreamrs.github.io/vchartr/reference/v_progress.md)
  are documented as creating dedicated charts, that can’t be combined
  with other layers.

### Performance

- Data only used in R (raw data, mapping) is no longer sent to the
  browser, and data.frames are sent by columns then converted to rows in
  JavaScript: JSON is about 5 times smaller for a time series (e.g. 15
  MB to 2.9 MB for 100 000 points) and generated 5 times faster.
- Rendering and hovering of large time series are faster (e.g. for 500
  000 points: rendering 2.7 s to 0.8 s, hovering 141 ms to 34 ms).
- [`format_num_d3()`](https://dreamrs.github.io/vchartr/reference/format_num_d3.md)
  and labels formatters create the locale and formatter once instead of
  at each call.

### Bug fixes

- [`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md):
  `.colorPalette` now applies to charts using `fill` / `color`
  aesthetics (the default palette set by layers took precedence), and
  calling
  [`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md)
  several times replaces the palette instead of keeping the first one.
- [`v_boxplot()`](https://dreamrs.github.io/vchartr/reference/v_boxplot.md)
  displays boxes again: with VChart 2, boxplot series need a discrete
  x-axis and a `yField`. Outliers are now drawn by VChart
  (`args_outliers` gives options for outliers points), boxes are dodged
  when using `color` aesthetic, and tooltip shows readable statistics.
- Date / datetime axes hide overlapping labels.
- Widget re-rendering (e.g. in Shiny) re-uses the same container instead
  of adding a new one each time, and no longer duplicates `select`
  menus. Events registered with
  [`v_event()`](https://dreamrs.github.io/vchartr/reference/v_event.md)
  are no longer duplicated. Widget is resized with its container.
- [`v_scale_color_discrete()`](https://dreamrs.github.io/vchartr/reference/scale-color-manual.md)
  /
  [`v_scale_fill_discrete()`](https://dreamrs.github.io/vchartr/reference/scale-color-manual.md)
  /
  [`v_specs_colors()`](https://dreamrs.github.io/vchartr/reference/v_specs_colors.md):
  colors now replace the default palette set by layers (they were
  ignored).
- [`v_smooth()`](https://dreamrs.github.io/vchartr/reference/v_smooth.md)
  no longer removes the default mapping of the chart, following layers
  can use it.
- [`v_scale_x_date()`](https://dreamrs.github.io/vchartr/reference/scale-date.md)
  /
  [`v_scale_x_datetime()`](https://dreamrs.github.io/vchartr/reference/scale-date.md)
  (and `y` variants): `date_breaks` given as a vector of dates are now
  used.
- [`v_scale_x_datetime()`](https://dreamrs.github.io/vchartr/reference/scale-date.md)
  /
  [`v_scale_y_datetime()`](https://dreamrs.github.io/vchartr/reference/scale-date.md):
  `min` and `max` are now converted in seconds like the data.
- Scales functions: options passed through `...` (e.g. `label`, `tick`,
  `grid`, `nice`) are merged with computed ones instead of being
  duplicated.
- [`v_scale_x_log()`](https://dreamrs.github.io/vchartr/reference/scale-continuous.md)
  /
  [`v_scale_y_log()`](https://dreamrs.github.io/vchartr/reference/scale-continuous.md):
  `zero` argument is now used.
- Dates labels are no longer shifted by one day for timezones behind
  UTC. Date scales no longer override tooltip values format.
- [`v_mark_rect()`](https://dreamrs.github.io/vchartr/reference/mark-area.md):
  `ymax` as Date/POSIXct is correctly converted. Several calls to
  [`v_mark_rect()`](https://dreamrs.github.io/vchartr/reference/mark-area.md)
  /
  [`v_mark_polygon()`](https://dreamrs.github.io/vchartr/reference/mark-area.md)
  now add several areas instead of keeping only the first one.
- [`v_specs_axes()`](https://dreamrs.github.io/vchartr/reference/v_specs_axes.md):
  `remove = TRUE` removes the axis whatever its position and doesn’t
  fail if the axis doesn’t exist; all axes with the same position are
  modified (e.g. after
  [`v_facet_wrap()`](https://dreamrs.github.io/vchartr/reference/v_facet_wrap.md),
  which made
  [`v_labs()`](https://dreamrs.github.io/vchartr/reference/v_labs.md)
  and scales functions fail).
- [`v_sankey()`](https://dreamrs.github.io/vchartr/reference/v_sankey.md):
  serie name is now set, and options previously set on the chart
  (e.g. title) are kept.
- [`v_venn()`](https://dreamrs.github.io/vchartr/reference/v_venn.md):
  data is correctly added when the chart already has data, and a clear
  error is raised if mapping is invalid.
- [`v_heatmap()`](https://dreamrs.github.io/vchartr/reference/v_heatmap.md)
  / [`vmap()`](https://dreamrs.github.io/vchartr/reference/vmap.md):
  legend is added to existing legends instead of being merged into them.
- `player` aesthetic in
  [`v_treemap()`](https://dreamrs.github.io/vchartr/reference/v_treemap.md),
  [`v_sunburst()`](https://dreamrs.github.io/vchartr/reference/v_sunburst.md)
  and
  [`v_circlepacking()`](https://dreamrs.github.io/vchartr/reference/v_circlepacking.md)
  now works.
- Strings embedded in JavaScript code (labels of
  [`v_jitter()`](https://dreamrs.github.io/vchartr/reference/v_jitter.md)
  /
  [`v_boxplot()`](https://dreamrs.github.io/vchartr/reference/v_boxplot.md),
  `prefix`, `suffix`, formats, locale and timezone in `format_*()`
  functions) are escaped: quotes no longer break the chart. Formatters
  handle `null` values.
- [`v_facet_wrap()`](https://dreamrs.github.io/vchartr/reference/v_facet_wrap.md):
  chart title is placed above facets and grid layout is computed
  correctly when axes are hidden.

### Other

- Updated [@visactor](https://github.com/visactor)/vchart to 2.2.2
  (<https://github.com/VisActor/VChart/releases>).
- New article “Themes and appearance” on how to modify the appearance of
  a chart and create reusable themes, and more examples in
  [`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md).
- Documentation website: articles reorganized by categories (chart
  types, customization, features), new articles for distributions,
  hierarchical data, flows and sets, other charts, maps, axes and
  scales, colors and legends, labels and tooltips, annotations, VChart
  options, facets, animation and filters, interactions and Shiny, large
  datasets.
- Added unit tests with {testthat}.
- ‘jsonlite’ moved from Suggests to Imports.
- Removed unused dependency ‘@visactor/vchart-theme’.

## vchartr 0.1.5

CRAN release: 2026-01-07

- Updated [@visactor](https://github.com/visactor)/vchart to 2.0.12
  (<https://github.com/VisActor/VChart/releases>).

## vchartr 0.1.4

CRAN release: 2025-01-15

- Updated [@visactor](https://github.com/visactor)/vchart to 1.13.3
  (<https://github.com/VisActor/VChart/releases>).
- `v_lien()` /
  [`v_area()`](https://dreamrs.github.io/vchartr/reference/v_area.md) :
  use correct scale for y-axis dor POSIX vectors.

## vchartr 0.1.3

CRAN release: 2024-10-31

- CRAN requests taken into account

## vchartr 0.1.2

- Added
  [`v_event()`](https://dreamrs.github.io/vchartr/reference/v_event.md)
  to register events on chart.

## vchartr 0.1.1

- Updated [@visactor](https://github.com/visactor)/vchart to 1.12.8
  (<https://github.com/VisActor/VChart/releases>).
