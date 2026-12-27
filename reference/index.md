# Package index

## Create a chart

- [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md) :
  Create interactive charts with VChart

- [`vmap()`](https://dreamrs.github.io/vchartr/reference/vmap.md) :
  Create a Map

- [`vchartOutput()`](https://dreamrs.github.io/vchartr/reference/vchart-shiny.md)
  [`renderVchart()`](https://dreamrs.github.io/vchartr/reference/vchart-shiny.md)
  : Shiny bindings for vchart

- [`vchartr`](https://dreamrs.github.io/vchartr/reference/vchartr-package.md)
  [`vchartr-package`](https://dreamrs.github.io/vchartr/reference/vchartr-package.md)
  :

  An `htmlwidget` interface to the VChart javascript chart library

## Chart types

Layers to add to a chart created with
[`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md).

- [`v_bar()`](https://dreamrs.github.io/vchartr/reference/v_bar.md) :
  Create a Bar Chart
- [`v_line()`](https://dreamrs.github.io/vchartr/reference/v_line.md) :
  Create a Line Chart
- [`v_area()`](https://dreamrs.github.io/vchartr/reference/v_area.md) :
  Create an Area Chart
- [`v_scatter()`](https://dreamrs.github.io/vchartr/reference/v_scatter.md)
  : Create a Scatter Chart
- [`v_smooth()`](https://dreamrs.github.io/vchartr/reference/v_smooth.md)
  : Create an Smooth Line Chart
- [`v_jitter()`](https://dreamrs.github.io/vchartr/reference/v_jitter.md)
  : Create Jittered Points Scatter Chart
- [`v_hist()`](https://dreamrs.github.io/vchartr/reference/v_hist.md) :
  Create an Histogram
- [`v_boxplot()`](https://dreamrs.github.io/vchartr/reference/v_boxplot.md)
  : Create a BoxPlot
- [`v_pie()`](https://dreamrs.github.io/vchartr/reference/v_pie.md) :
  Create a Pie Chart
- [`v_radar()`](https://dreamrs.github.io/vchartr/reference/v_radar.md)
  : Create a Radar Chart
- [`v_heatmap()`](https://dreamrs.github.io/vchartr/reference/v_heatmap.md)
  : Create a Heatmap Chart
- [`v_waterfall()`](https://dreamrs.github.io/vchartr/reference/v_waterfall.md)
  : Create a Waterfall Chart
- [`v_treemap()`](https://dreamrs.github.io/vchartr/reference/v_treemap.md)
  : Create a Treemap Chart
- [`v_sunburst()`](https://dreamrs.github.io/vchartr/reference/v_sunburst.md)
  : Create a Sunburst Chart
- [`v_circlepacking()`](https://dreamrs.github.io/vchartr/reference/v_circlepacking.md)
  : Create a Circle Packing Chart
- [`v_sankey()`](https://dreamrs.github.io/vchartr/reference/v_sankey.md)
  : Create a Sankey Chart
- [`v_venn()`](https://dreamrs.github.io/vchartr/reference/v_venn.md) :
  Create a Venn Diagram
- [`v_wordcloud()`](https://dreamrs.github.io/vchartr/reference/v_wordcloud.md)
  : Create a Wordcloud
- [`v_gauge()`](https://dreamrs.github.io/vchartr/reference/v_gauge.md)
  : Create a Gauge Chart
- [`v_progress()`](https://dreamrs.github.io/vchartr/reference/v_progress.md)
  : Create a Progress Chart
- [`v_funnel()`](https://dreamrs.github.io/vchartr/reference/v_funnel.md)
  : Create a Funnel Chart
- [`v_rose()`](https://dreamrs.github.io/vchartr/reference/v_rose.md) :
  Create a Rose Chart
- [`v_liquid()`](https://dreamrs.github.io/vchartr/reference/v_liquid.md)
  : Create a Liquid Chart

## Scales

Configure axes, colors and sizes according to data.

- [`v_scale_x_continuous()`](https://dreamrs.github.io/vchartr/reference/scale-continuous.md)
  [`v_scale_y_continuous()`](https://dreamrs.github.io/vchartr/reference/scale-continuous.md)
  [`v_scale_x_log()`](https://dreamrs.github.io/vchartr/reference/scale-continuous.md)
  [`v_scale_y_log()`](https://dreamrs.github.io/vchartr/reference/scale-continuous.md)
  : Axis scale for continuous data
- [`v_scale_x_discrete()`](https://dreamrs.github.io/vchartr/reference/scale-discrete.md)
  [`v_scale_y_discrete()`](https://dreamrs.github.io/vchartr/reference/scale-discrete.md)
  : Axis scale for discrete data
- [`v_scale_x_date()`](https://dreamrs.github.io/vchartr/reference/scale-date.md)
  [`v_scale_y_date()`](https://dreamrs.github.io/vchartr/reference/scale-date.md)
  [`v_scale_x_datetime()`](https://dreamrs.github.io/vchartr/reference/scale-date.md)
  [`v_scale_y_datetime()`](https://dreamrs.github.io/vchartr/reference/scale-date.md)
  : Axis scale for date/time data
- [`v_scale_color_manual()`](https://dreamrs.github.io/vchartr/reference/scale-color-manual.md)
  [`v_scale_fill_manual()`](https://dreamrs.github.io/vchartr/reference/scale-color-manual.md)
  [`v_scale_color_discrete()`](https://dreamrs.github.io/vchartr/reference/scale-color-manual.md)
  [`v_scale_fill_discrete()`](https://dreamrs.github.io/vchartr/reference/scale-color-manual.md)
  : Manual color scale
- [`v_scale_colour_gradient()`](https://dreamrs.github.io/vchartr/reference/scale-gradient.md)
  [`v_scale_fill_gradient()`](https://dreamrs.github.io/vchartr/reference/scale-gradient.md)
  : Color scale for continuous data
- [`v_scale_size()`](https://dreamrs.github.io/vchartr/reference/v_scale_size.md)
  : Size scale for continuous data

## Chart options

- [`v_labs()`](https://dreamrs.github.io/vchartr/reference/v_labs.md) :
  Set chart title and subtitle

- [`v_specs()`](https://dreamrs.github.io/vchartr/reference/v_specs.md)
  :

  Specify configuration options for a
  [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md).

- [`v_specs_axes()`](https://dreamrs.github.io/vchartr/reference/v_specs_axes.md)
  : Axes configuration

- [`v_specs_colors()`](https://dreamrs.github.io/vchartr/reference/v_specs_colors.md)
  : Set color(s) for chart

- [`v_specs_legend()`](https://dreamrs.github.io/vchartr/reference/v_specs_legend.md)
  : Set legend options

- [`v_specs_tooltip()`](https://dreamrs.github.io/vchartr/reference/v_specs_tooltip.md)
  : Set tooltip options

- [`v_specs_crosshair()`](https://dreamrs.github.io/vchartr/reference/v_specs_crosshair.md)
  : Add crosshair to chart

- [`v_specs_indicator()`](https://dreamrs.github.io/vchartr/reference/v_specs_indicator.md)
  : Add indicator to chart

- [`v_specs_datazoom()`](https://dreamrs.github.io/vchartr/reference/v_specs_datazoom.md)
  : Add data zoom to a chart

- [`v_specs_brush()`](https://dreamrs.github.io/vchartr/reference/v_specs_brush.md)
  : Add brush to a chart

- [`v_specs_player()`](https://dreamrs.github.io/vchartr/reference/v_specs_player.md)
  : Set player options

- [`v_specs_custom_mark()`](https://dreamrs.github.io/vchartr/reference/v_specs_custom_mark.md)
  : Add custom mark to chart

- [`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md)
  : Theme for Charts

- [`v_theme_economist()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md)
  [`v_theme_ft()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md)
  [`v_theme_538()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md)
  [`v_theme_wsj()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md)
  [`v_theme_ggplot2()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md)
  [`v_theme_few()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md)
  [`v_theme_dubois()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md)
  [`v_theme_okabe_ito()`](https://dreamrs.github.io/vchartr/reference/themes-dataviz.md)
  : Dataviz themes

- [`v_theme_tufte()`](https://dreamrs.github.io/vchartr/reference/v_theme_tufte.md)
  : Theme inspired by Edward Tufte

- [`v_range_frame()`](https://dreamrs.github.io/vchartr/reference/v_range_frame.md)
  : Range frame

## Annotations

- [`v_mark_vline()`](https://dreamrs.github.io/vchartr/reference/mark-line.md)
  [`v_mark_hline()`](https://dreamrs.github.io/vchartr/reference/mark-line.md)
  [`v_mark_segment()`](https://dreamrs.github.io/vchartr/reference/mark-line.md)
  : Add an horizontal or vertical line to a chart
- [`v_mark_rect()`](https://dreamrs.github.io/vchartr/reference/mark-area.md)
  [`v_mark_polygon()`](https://dreamrs.github.io/vchartr/reference/mark-area.md)
  : Add a rectangle annotation to a chart

## Facets

- [`v_facet_wrap()`](https://dreamrs.github.io/vchartr/reference/v_facet_wrap.md)
  : Facets for vchart

## Formatting

Format numbers and dates in labels and tooltips.

- [`format_num_d3()`](https://dreamrs.github.io/vchartr/reference/format_num_d3.md)
  : Format numbers with D3
- [`format_date_dayjs()`](https://dreamrs.github.io/vchartr/reference/format-date.md)
  [`format_datetime_dayjs()`](https://dreamrs.github.io/vchartr/reference/format-date.md)
  [`label_format_date()`](https://dreamrs.github.io/vchartr/reference/format-date.md)
  [`label_format_datetime()`](https://dreamrs.github.io/vchartr/reference/format-date.md)
  : Format date with dayjs JavaScript library

## Events

- [`v_event()`](https://dreamrs.github.io/vchartr/reference/v_event.md)
  : VChart events

## Shiny proxy

Update a chart in Shiny without re-rendering it.

- [`vchartProxy()`](https://dreamrs.github.io/vchartr/reference/vchartProxy.md)
  : Proxy for vchart in Shiny
- [`v_proxy_data()`](https://dreamrs.github.io/vchartr/reference/v_proxy_data.md)
  : Update data of a chart with a proxy
- [`v_proxy_specs()`](https://dreamrs.github.io/vchartr/reference/v_proxy_specs.md)
  : Update options of a chart with a proxy
- [`v_proxy_theme()`](https://dreamrs.github.io/vchartr/reference/v_proxy_theme.md)
  : Update theme of a chart with a proxy
- [`v_proxy_select()`](https://dreamrs.github.io/vchartr/reference/v_proxy_select.md)
  : Select elements of a chart with a proxy
- [`v_proxy_legend()`](https://dreamrs.github.io/vchartr/reference/v_proxy_legend.md)
  : Set visible items of a legend with a proxy

## Datasets

- [`co2_emissions`](https://dreamrs.github.io/vchartr/reference/co2_emissions.md)
  : CO2 emissions
- [`co2_world`](https://dreamrs.github.io/vchartr/reference/co2_world.md)
  : World CO2 emissions
- [`countries_gdp`](https://dreamrs.github.io/vchartr/reference/countries_gdp.md)
  : Countries GDP
- [`eco2mix`](https://dreamrs.github.io/vchartr/reference/eco2mix.md) :
  Monthly electricity generation by source in France
- [`eco2mix_long`](https://dreamrs.github.io/vchartr/reference/eco2mix_long.md)
  : Monthly electricity generation by source in France (long format)
- [`electricity_mix`](https://dreamrs.github.io/vchartr/reference/electricity_mix.md)
  : Electricity mix for 10 countries
- [`energy_sankey`](https://dreamrs.github.io/vchartr/reference/energy_sankey.md)
  : Data for Sankey Chart
- [`meteo_paris`](https://dreamrs.github.io/vchartr/reference/meteo_paris.md)
  : Paris climate
- [`temperatures`](https://dreamrs.github.io/vchartr/reference/temperatures.md)
  : Temperature data
- [`top_cran_downloads`](https://dreamrs.github.io/vchartr/reference/top_cran_downloads.md)
  : Top CRAN downloads
- [`top_generation`](https://dreamrs.github.io/vchartr/reference/top_generation.md)
  : Top electricity-generating countries
- [`world_electricity`](https://dreamrs.github.io/vchartr/reference/world_electricity.md)
  : World low carbon & fossil electricity generation 2014 - 2023
