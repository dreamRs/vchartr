# Changelog

## vchartr (development version)

- [`v_scale_color_discrete()`](https://dreamrs.github.io/vchartr/reference/scale-color-manual.md)
  /
  [`v_scale_fill_discrete()`](https://dreamrs.github.io/vchartr/reference/scale-color-manual.md)
  /
  [`v_specs_colors()`](https://dreamrs.github.io/vchartr/reference/v_specs_colors.md):
  colors now replace the default palette set by layers (they were
  ignored).

- Added unit tests with {testthat}.

- Shiny: clicking on a chart element sends its data to
  `input$<outputId>_click`.

- Widget re-rendering (e.g. in Shiny) re-uses the same container instead
  of adding a new one each time, and no longer duplicates `select`
  menus.

- Events registered with
  [`v_event()`](https://dreamrs.github.io/vchartr/reference/v_event.md)
  are no longer duplicated when the chart is re-rendered.

- Widget is resized with its container.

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
  UTC.

- [`v_mark_rect()`](https://dreamrs.github.io/vchartr/reference/mark-area.md):
  `ymax` as Date/POSIXct is correctly converted.

- Several calls to
  [`v_mark_rect()`](https://dreamrs.github.io/vchartr/reference/mark-area.md)
  /
  [`v_mark_polygon()`](https://dreamrs.github.io/vchartr/reference/mark-area.md)
  now add several areas instead of keeping only the first one.

- `v_specs_axes(remove = TRUE)` removes the axis whatever its position,
  and doesn’t fail if the axis doesn’t exist.

## vchartr 0.1.5

CRAN release: 2026-01-07

- Updated @visactor/vchart to 2.0.12
  (<https://github.com/VisActor/VChart/releases>).

## vchartr 0.1.4

CRAN release: 2025-01-15

- Updated @visactor/vchart to 1.13.3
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

- Updated @visactor/vchart to 1.12.8
  (<https://github.com/VisActor/VChart/releases>).
