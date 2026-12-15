# vchartr (development version)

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

