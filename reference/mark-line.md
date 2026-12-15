# Add an horizontal or vertical line to a chart

Add an horizontal or vertical line to a chart

## Usage

``` r
v_mark_vline(
  vc,
  x,
  ...,
  .line.style.stroke = "#000",
  .line.style.lineDash = list(8, 8),
  .label.text = NULL,
  .label.position = "end",
  .label.refY = 0,
  .label.refX = 0,
  .endSymbol.style.visible = FALSE,
  .startSymbol.style.visible = FALSE
)

v_mark_hline(
  vc,
  y,
  ...,
  .line.style.stroke = "#000",
  .line.style.lineDash = list(8, 8),
  .label.text = NULL,
  .label.position = "insideEndBottom",
  .label.refY = -10,
  .label.refX = 0,
  .endSymbol.style.visible = FALSE,
  .startSymbol.style.visible = FALSE
)

v_mark_segment(
  vc,
  x,
  xend,
  y,
  yend,
  ...,
  .line.style.stroke = "#000",
  .line.style.lineDash = list(8, 8),
  .label.text = NULL,
  .label.position = "insideEndBottom",
  .label.refY = -10,
  .label.refX = 0,
  .endSymbol.style.visible = FALSE,
  .startSymbol.style.visible = FALSE
)
```

## Arguments

- vc:

  An htmlwidget created with
  [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md).

- x, y, xend, yend:

  Target position for the line.

- ...:

  Additional parameters for the line, see [online
  documentation](https://www.visactor.io/vchart/option/commonChart#markLine)
  for more.

- .line.style.stroke:

  Stroke color.

- .line.style.lineDash:

  Used to configure the dashed line mode when filling lines. It uses an
  array of values to specify the alternating lengths of lines and gaps
  that describe the pattern.

- .label.text:

  Text for the label on the line.

- .label.position:

  The label position of the dimension line (the relative position of the
  label relative to the line). See [online
  documentation](https://www.visactor.io/vchart/option/commonChart#markLine.label.position)
  for options.

- .label.refY, .label.refX:

  The offset in the vertical direction of the reference line.

- .endSymbol.style.visible, .startSymbol.style.visible:

  Whether the symbol element is visible or not.

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Examples

``` r

library(vchartr)

# Vertical line
vchart(meteo_paris) %>%
  v_line(aes(month, temperature_avg)) %>%
  v_mark_vline(x = "May")

{"x":{"specs":{"type":"common","data":[{"id":"data_6b525b1b","values":{"__vchartr_columns__":{"x":["January","February","March","April","May","June","July","August","September","October","November","December"],"y":[4.3,4.6,7.4,10.7,14.3,17.7,19.8,19.4,16.4,12.6,7.9,4.8]}}}],"series":[{"type":"line","name":"temperature_avg","id":"serie_a407a0df","dataId":"data_6b525b1b","xField":"x","yField":"y","point":{"visible":false},"line":{"style":{"curveType":"linear","lineDash":0,"stroke":null}}}],"axes":[{"orient":"bottom","type":"band"},{"orient":"left","type":"linear","zero":false,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}],"tooltip":{"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}},"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}},"markLine":[{"x":"May","line":{"style":{"stroke":"#000","lineDash":[8,8]}},"label":{"position":"end","refY":0,"refX":0},"endSymbol":{"style":{"visible":false}},"startSymbol":{"style":{"visible":false}}}]}},"evals":["specs.axes.1.label.formatMethod","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}
# Vertical lines with labels
vchart(meteo_paris) %>%
  v_line(aes(month, temperature_avg)) %>%
  v_mark_vline(
    x = c("May", "September"),
    .label.text = c("May", "September")
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_81566982","values":{"__vchartr_columns__":{"x":["January","February","March","April","May","June","July","August","September","October","November","December"],"y":[4.3,4.6,7.4,10.7,14.3,17.7,19.8,19.4,16.4,12.6,7.9,4.8]}}}],"series":[{"type":"line","name":"temperature_avg","id":"serie_2f4ad922","dataId":"data_81566982","xField":"x","yField":"y","point":{"visible":false},"line":{"style":{"curveType":"linear","lineDash":0,"stroke":null}}}],"axes":[{"orient":"bottom","type":"band"},{"orient":"left","type":"linear","zero":false,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}],"tooltip":{"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}},"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}},"markLine":[{"x":"May","line":{"style":{"stroke":"#000","lineDash":[8,8]}},"label":{"text":"May","position":"end","refY":0,"refX":0},"endSymbol":{"style":{"visible":false}},"startSymbol":{"style":{"visible":false}}},{"x":"September","line":{"style":{"stroke":"#000","lineDash":[8,8]}},"label":{"text":"September","position":"end","refY":0,"refX":0},"endSymbol":{"style":{"visible":false}},"startSymbol":{"style":{"visible":false}}}]}},"evals":["specs.axes.1.label.formatMethod","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}
# Horizontal line
vchart(meteo_paris) %>%
  v_line(aes(month, temperature_avg)) %>%
  v_mark_hline(y = 12)

{"x":{"specs":{"type":"common","data":[{"id":"data_e6859592","values":{"__vchartr_columns__":{"x":["January","February","March","April","May","June","July","August","September","October","November","December"],"y":[4.3,4.6,7.4,10.7,14.3,17.7,19.8,19.4,16.4,12.6,7.9,4.8]}}}],"series":[{"type":"line","name":"temperature_avg","id":"serie_25c3e940","dataId":"data_e6859592","xField":"x","yField":"y","point":{"visible":false},"line":{"style":{"curveType":"linear","lineDash":0,"stroke":null}}}],"axes":[{"orient":"bottom","type":"band"},{"orient":"left","type":"linear","zero":false,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}],"tooltip":{"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}},"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}},"markLine":[{"y":12,"line":{"style":{"stroke":"#000","lineDash":[8,8]}},"label":{"position":"insideEndBottom","refY":-10,"refX":0},"endSymbol":{"style":{"visible":false}},"startSymbol":{"style":{"visible":false}}}]}},"evals":["specs.axes.1.label.formatMethod","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}
# Both horizontal and vertical lines
vchart(meteo_paris) %>%
  v_line(aes(month, temperature_avg)) %>%
  v_mark_vline(x = "May") %>%
  v_mark_hline(y = 12)

{"x":{"specs":{"type":"common","data":[{"id":"data_c09be0c6","values":{"__vchartr_columns__":{"x":["January","February","March","April","May","June","July","August","September","October","November","December"],"y":[4.3,4.6,7.4,10.7,14.3,17.7,19.8,19.4,16.4,12.6,7.9,4.8]}}}],"series":[{"type":"line","name":"temperature_avg","id":"serie_f8013f27","dataId":"data_c09be0c6","xField":"x","yField":"y","point":{"visible":false},"line":{"style":{"curveType":"linear","lineDash":0,"stroke":null}}}],"axes":[{"orient":"bottom","type":"band"},{"orient":"left","type":"linear","zero":false,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}],"tooltip":{"dimension":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}},"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}},"markLine":[{"x":"May","line":{"style":{"stroke":"#000","lineDash":[8,8]}},"label":{"position":"end","refY":0,"refX":0},"endSymbol":{"style":{"visible":false}},"startSymbol":{"style":{"visible":false}}},{"y":12,"line":{"style":{"stroke":"#000","lineDash":[8,8]}},"label":{"position":"insideEndBottom","refY":-10,"refX":0},"endSymbol":{"style":{"visible":false}},"startSymbol":{"style":{"visible":false}}}]}},"evals":["specs.axes.1.label.formatMethod","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}
# lines on a scatter plot
vchart(cars) %>%
  v_scatter(aes(speed, dist)) %>%
  v_mark_vline(x = mean(cars$speed)) %>%
  v_mark_hline(y = mean(cars$dist))

{"x":{"specs":{"type":"common","data":[{"id":"data_416566eb","values":{"__vchartr_columns__":{"x":[4,4,7,7,8,9,10,10,10,11,11,12,12,12,12,13,13,13,13,14,14,14,14,15,15,15,16,16,17,17,17,18,18,18,18,19,19,19,20,20,20,20,20,22,23,24,24,24,24,25],"y":[2,10,4,22,16,10,18,26,34,17,28,14,20,24,28,26,34,34,46,26,36,60,80,20,26,54,32,40,32,40,50,42,56,76,84,36,46,68,32,48,52,56,64,66,54,70,92,93,120,85]}}}],"series":[{"type":"scatter","id":"serie_0bb52829","dataId":"data_416566eb","xField":"x","yField":"y","shapeField":"colour","shape":{"type":"ordinal"}}],"axes":[{"orient":"left","type":"linear","domainLine":{"visible":true},"zero":false},{"orient":"bottom","type":"linear","domainLine":{"visible":true},"zero":false}],"crosshair":{"xField":{"visible":true,"line":{"visible":true,"type":"line"},"label":{"visible":true}},"yField":{"visible":true,"line":{"visible":true,"type":"line"},"label":{"visible":true}}},"markLine":[{"x":15.4,"line":{"style":{"stroke":"#000","lineDash":[8,8]}},"label":{"position":"end","refY":0,"refX":0},"endSymbol":{"style":{"visible":false}},"startSymbol":{"style":{"visible":false}}},{"y":42.98,"line":{"style":{"stroke":"#000","lineDash":[8,8]}},"label":{"position":"insideEndBottom","refY":-10,"refX":0},"endSymbol":{"style":{"visible":false}},"startSymbol":{"style":{"visible":false}}}]}},"evals":[],"jsHooks":[]}
# segment
vchart(cars) %>%
  v_scatter(aes(speed, dist)) %>%
  v_mark_segment(x = 8, xend = 22, y = 12, yend = 100)

{"x":{"specs":{"type":"common","data":[{"id":"data_04e672cb","values":{"__vchartr_columns__":{"x":[4,4,7,7,8,9,10,10,10,11,11,12,12,12,12,13,13,13,13,14,14,14,14,15,15,15,16,16,17,17,17,18,18,18,18,19,19,19,20,20,20,20,20,22,23,24,24,24,24,25],"y":[2,10,4,22,16,10,18,26,34,17,28,14,20,24,28,26,34,34,46,26,36,60,80,20,26,54,32,40,32,40,50,42,56,76,84,36,46,68,32,48,52,56,64,66,54,70,92,93,120,85]}}}],"series":[{"type":"scatter","id":"serie_193bf50d","dataId":"data_04e672cb","xField":"x","yField":"y","shapeField":"colour","shape":{"type":"ordinal"}}],"axes":[{"orient":"left","type":"linear","domainLine":{"visible":true},"zero":false},{"orient":"bottom","type":"linear","domainLine":{"visible":true},"zero":false}],"crosshair":{"xField":{"visible":true,"line":{"visible":true,"type":"line"},"label":{"visible":true}},"yField":{"visible":true,"line":{"visible":true,"type":"line"},"label":{"visible":true}}},"markLine":[{"coordinates":[{"x":8,"y":12},{"x":22,"y":100}],"line":{"style":{"stroke":"#000","lineDash":[8,8]}},"label":{"position":"insideEndBottom","refY":-10,"refX":0},"endSymbol":{"style":{"visible":false}},"startSymbol":{"style":{"visible":false}}},{"coordinates":[{"x":8,"y":12},{"x":22,"y":100}],"line":{"style":{"stroke":"#000","lineDash":[8,8]}},"label":{"position":"insideEndBottom","refY":-10,"refX":0},"endSymbol":{"style":{"visible":false}},"startSymbol":{"style":{"visible":false}}}]}},"evals":[],"jsHooks":[]}
# line on date scale
vchart(temperatures) %>%
  v_line(aes(date, average)) %>%
  v_mark_vline(x = as.Date("2024-06-20"))

{"x":{"specs":{"type":"common","data":[{"id":"data_e560a04c","values":{"__vchartr_columns__":{"x":[19723,19724,19725,19726,19727,19728,19729,19730,19731,19732,19733,19734,19735,19736,19737,19738,19739,19740,19741,19742,19743,19744,19745,19746,19747,19748,19749,19750,19751,19752,19753,19754,19755,19756,19757,19758,19759,19760,19761,19762,19763,19764,19765,19766,19767,19768,19769,19770,19771,19772,19773,19774,19775,19776,19777,19778,19779,19780,19781,19782,19783,19784,19785,19786,19787,19788,19789,19790,19791,19792,19793,19794,19795,19796,19797,19798,19799,19800,19801,19802,19803,19804,19805,19806,19807,19808,19809,19810,19811,19812,19813,19814,19815,19816,19817,19818,19819,19820,19821,19822,19823,19824,19825,19826,19827,19828,19829,19830,19831,19832,19833,19834,19835,19836,19837,19838,19839,19840,19841,19842,19843,19844,19845,19846,19847,19848,19849,19850,19851,19852,19853,19854,19855,19856,19857,19858,19859,19860,19861,19862,19863,19864,19865,19866,19867,19868,19869,19870,19871,19872,19873,19874,19875,19876,19877,19878,19879,19880,19881,19882,19883,19884,19885,19886,19887,19888,19889,19890,19891,19892,19893,19894,19895,19896,19897,19898,19899,19900,19901,19902,19903,19904,19905,19906,19907,19908,19909,19910,19911,19912,19913,19914,19915,19916,19917,19918,19919,19920,19921,19922,19923,19924,19925,19926,19927,19928,19929,19930,19931,19932,19933,19934,19935,19936,19937,19938,19939,19940,19941,19942,19943,19944,19945,19946,19947,19948,19949,19950,19951,19952,19953,19954,19955,19956,19957,19958,19959,19960,19961,19962,19963,19964,19965,19966,19967,19968,19969,19970,19971,19972,19973,19974,19975,19976,19977,19978,19979,19980,19981,19982,19983,19984,19985,19986,19987,19988,19989,19990,19991,19992,19993,19994,19995,19996,19997,19998,19999,20000,20001,20002,20003,20004,20005,20006,20007,20008,20009,20010,20011,20012,20013,20014,20015,20016,20017,20018,20019,20020,20021,20022,20023,20024,20025,20026,20027,20028,20029,20030,20031,20032,20033,20034,20035,20036,20037,20038,20039,20040,20041,20042,20043,20044,20045,20046,20047,20048,20049,20050,20051,20052,20053,20054,20055,20056,20057,20058,20059,20060,20061,20062,20063,20064,20065,20066,20067,20068,20069,20070,20071,20072,20073,20074,20075,20076,20077,20078,20079,20080,20081,20082,20083,20084,20085,20086,20087,20088],"y":[7.7,7.55,7.55,7.325,6.699999999999999,6.075,6.074999999999999,6.425000000000001,6.325,6.025,5.649999999999999,5.85,6.175,6.649999999999999,6.149999999999999,5.55,5.55,4.9,4.55,4.825,4.675,4.2,3.925,3.75,3.575,3.675,4.4,5.4,5.975,6.525,7.225,7.825,8.85,9.15,8.675000000000001,8.175000000000001,7.525,6.85,6.25,6.075,6.25,5.725,5.275,5.5,6.075,6.9,8.4,9.225,9.324999999999999,9.125,9.475,9.475,9.65,9.975,10.1,9.275,7.9,7.15,6.9,8.5,7.2,7.475,7.6,7.625,7.4,6.8,6.575,7.225,8.025,8.6,9.524999999999999,9.85,9.9,9.475,9.675000000000001,10,10.125,10.075,10.1,9.9,9.925000000000001,9.975,10.275,10.5,10.45,10.3,10.2,10.675,11.375,11.425,11.225,10.65,9.725,9.074999999999999,9.050000000000001,9.65,9.725,10.175,10.725,11.25,11.75,12.05,12.05,11.6,11.375,11.7,12.1,12.35,12.525,12.725,12.775,12.975,13.45,13.8,13.975,13.675,13.625,14.025,14.275,13.9,13.35,13.025,13.2,13.9,14.55,14.425,14.725,15.1,15.9,16.65,16.425,15.35,14.475,14.35,14.425,14.75,15.025,15.5,15.975,16.325,16.9,17.45,17.575,16.775,15.975,16.075,16.65,17.5,18.075,18.075,18.125,18.525,19.075,19.425,19.575,19.1,18.55,18.45,18.55,18.7,18.8,19.2,19.7,19.9,20.15,20.75,21.375,21.875,22.15,22.175,21.6,21.325,21.15,20.675,20.875,21.25,21.525,21.075,20.725,20.525,20.25,19.425,19.55,19.975,20.075,20.075,20.35,20.275,20.625,21.2,21.875,21.75,21.975,21.85,21.775,21.825,21.525,21.275,21.775,23.15,23.75,23.3,23.075,22.9,22.9,22.775,22.05,21.575,21.625,21.625,21.675,22.15,22.4,22.1,21.875,21.45,20.925,20.85,21.1,21.425,21.925,22.625,23.325,23.9,24.25,22.76,22.66,22.42,21.96,21.52,21.58,21.46,21.88,22.08,22.16,22.32,22.58,22.48,21.92,21.36,20.72,20.12,19.88,19.92,19.86,19.84,20.34,21.06,21.14,20.94,20.8,20.62,20.44,20.24,20.22,20.38,20.72,21.06,21.16,20.72,20.2,19.44,18.8,18.46,18.12,17.5,17.16,16.76,16.42,16.32,16.1,16.04,16.02,15.82,16.12,16.28,15.56,15,14.98,14.88,14.9,15.26,15.16,15.04,14.86,14.78,15.06,14.62,13.84,13.62,13.8,14.2,14.84,15.14,15,14.44,14.3,14.14,14,14.04,13.8,13.84,14.12,13.88,13.84,13.7,13.3,12.06,11.16,10.64,10.34,10.54,10.66,10.42,9.98,9.68,9.940000000000001,10.5,10.62,10.3,9.9,9.720000000000001,9.539999999999999,9.24,8.540000000000001,8.119999999999999,8.02,8.140000000000001,8.06,7.92,7.7,7.82,7.8,7.06,6.52,6.399999999999999,5.54,5.04,5.28,5.06,5.08,5.4,5.72,5.8,5.8,5.92,6.18,6.36,6.82,7.12,6.88,6.46,6.3,7.24,7.72,8,8.48,9.1,9.32,8.880000000000001,8.4,8.220000000000001,8.359999999999999,8.300000000000001,8.279999999999999,8.220000000000001]}}}],"series":[{"type":"line","name":"average","id":"serie_f064100c","dataId":"data_e560a04c","xField":"x","yField":"y","point":{"visible":false},"line":{"style":{"curveType":"linear","lineDash":0,"stroke":null}}}],"axes":[{"orient":"bottom","type":"linear","sampling":false,"zero":false,"label":{"formatMethod":"(function() {\nconst fun = function(value) {return \"\" + dayjs(value).locale(\"en\").format(\"YYYY-MM-DD\") + \"\";};\nreturn function(value) {\nvar num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;\nvar utc = new Date(num * 3600 * 24 * 1000);\nvar date = new Date(0);\ndate.setFullYear(utc.getUTCFullYear(), utc.getUTCMonth(), utc.getUTCDate());\ndate.setHours(0, 0, 0, 0);\nreturn fun(date);\n};\n})()"}},{"orient":"left","type":"linear","zero":false,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}],"tooltip":{"dimension":{"title":{"value":"(function() {\nconst fun = function(value) {return \"\" + dayjs(value).locale(\"en\").format(\"YYYY-MM-DD\") + \"\";};\nreturn function(value) {\nvar num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;\nvar utc = new Date(num * 3600 * 24 * 1000);\nvar date = new Date(0);\ndate.setFullYear(utc.getUTCFullYear(), utc.getUTCMonth(), utc.getUTCDate());\ndate.setHours(0, 0, 0, 0);\nreturn fun(date);\n};\n})()"},"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}},"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}},"markLine":[{"x":19894,"line":{"style":{"stroke":"#000","lineDash":[8,8]}},"label":{"position":"end","refY":0,"refX":0},"endSymbol":{"style":{"visible":false}},"startSymbol":{"style":{"visible":false}}}]}},"evals":["specs.axes.0.label.formatMethod","specs.axes.1.label.formatMethod","specs.tooltip.dimension.title.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}
# segment on date scale
vchart(temperatures) %>%
  v_line(aes(date, average)) %>%
  v_mark_segment(
    x = as.Date("2024-04-01"), xend = as.Date("2024-07-01"),
    y = 12, yend = 24,
    .line.style.lineDash = 0,
    .line.style.stroke = "firebrick"
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_0aa02306","values":{"__vchartr_columns__":{"x":[19723,19724,19725,19726,19727,19728,19729,19730,19731,19732,19733,19734,19735,19736,19737,19738,19739,19740,19741,19742,19743,19744,19745,19746,19747,19748,19749,19750,19751,19752,19753,19754,19755,19756,19757,19758,19759,19760,19761,19762,19763,19764,19765,19766,19767,19768,19769,19770,19771,19772,19773,19774,19775,19776,19777,19778,19779,19780,19781,19782,19783,19784,19785,19786,19787,19788,19789,19790,19791,19792,19793,19794,19795,19796,19797,19798,19799,19800,19801,19802,19803,19804,19805,19806,19807,19808,19809,19810,19811,19812,19813,19814,19815,19816,19817,19818,19819,19820,19821,19822,19823,19824,19825,19826,19827,19828,19829,19830,19831,19832,19833,19834,19835,19836,19837,19838,19839,19840,19841,19842,19843,19844,19845,19846,19847,19848,19849,19850,19851,19852,19853,19854,19855,19856,19857,19858,19859,19860,19861,19862,19863,19864,19865,19866,19867,19868,19869,19870,19871,19872,19873,19874,19875,19876,19877,19878,19879,19880,19881,19882,19883,19884,19885,19886,19887,19888,19889,19890,19891,19892,19893,19894,19895,19896,19897,19898,19899,19900,19901,19902,19903,19904,19905,19906,19907,19908,19909,19910,19911,19912,19913,19914,19915,19916,19917,19918,19919,19920,19921,19922,19923,19924,19925,19926,19927,19928,19929,19930,19931,19932,19933,19934,19935,19936,19937,19938,19939,19940,19941,19942,19943,19944,19945,19946,19947,19948,19949,19950,19951,19952,19953,19954,19955,19956,19957,19958,19959,19960,19961,19962,19963,19964,19965,19966,19967,19968,19969,19970,19971,19972,19973,19974,19975,19976,19977,19978,19979,19980,19981,19982,19983,19984,19985,19986,19987,19988,19989,19990,19991,19992,19993,19994,19995,19996,19997,19998,19999,20000,20001,20002,20003,20004,20005,20006,20007,20008,20009,20010,20011,20012,20013,20014,20015,20016,20017,20018,20019,20020,20021,20022,20023,20024,20025,20026,20027,20028,20029,20030,20031,20032,20033,20034,20035,20036,20037,20038,20039,20040,20041,20042,20043,20044,20045,20046,20047,20048,20049,20050,20051,20052,20053,20054,20055,20056,20057,20058,20059,20060,20061,20062,20063,20064,20065,20066,20067,20068,20069,20070,20071,20072,20073,20074,20075,20076,20077,20078,20079,20080,20081,20082,20083,20084,20085,20086,20087,20088],"y":[7.7,7.55,7.55,7.325,6.699999999999999,6.075,6.074999999999999,6.425000000000001,6.325,6.025,5.649999999999999,5.85,6.175,6.649999999999999,6.149999999999999,5.55,5.55,4.9,4.55,4.825,4.675,4.2,3.925,3.75,3.575,3.675,4.4,5.4,5.975,6.525,7.225,7.825,8.85,9.15,8.675000000000001,8.175000000000001,7.525,6.85,6.25,6.075,6.25,5.725,5.275,5.5,6.075,6.9,8.4,9.225,9.324999999999999,9.125,9.475,9.475,9.65,9.975,10.1,9.275,7.9,7.15,6.9,8.5,7.2,7.475,7.6,7.625,7.4,6.8,6.575,7.225,8.025,8.6,9.524999999999999,9.85,9.9,9.475,9.675000000000001,10,10.125,10.075,10.1,9.9,9.925000000000001,9.975,10.275,10.5,10.45,10.3,10.2,10.675,11.375,11.425,11.225,10.65,9.725,9.074999999999999,9.050000000000001,9.65,9.725,10.175,10.725,11.25,11.75,12.05,12.05,11.6,11.375,11.7,12.1,12.35,12.525,12.725,12.775,12.975,13.45,13.8,13.975,13.675,13.625,14.025,14.275,13.9,13.35,13.025,13.2,13.9,14.55,14.425,14.725,15.1,15.9,16.65,16.425,15.35,14.475,14.35,14.425,14.75,15.025,15.5,15.975,16.325,16.9,17.45,17.575,16.775,15.975,16.075,16.65,17.5,18.075,18.075,18.125,18.525,19.075,19.425,19.575,19.1,18.55,18.45,18.55,18.7,18.8,19.2,19.7,19.9,20.15,20.75,21.375,21.875,22.15,22.175,21.6,21.325,21.15,20.675,20.875,21.25,21.525,21.075,20.725,20.525,20.25,19.425,19.55,19.975,20.075,20.075,20.35,20.275,20.625,21.2,21.875,21.75,21.975,21.85,21.775,21.825,21.525,21.275,21.775,23.15,23.75,23.3,23.075,22.9,22.9,22.775,22.05,21.575,21.625,21.625,21.675,22.15,22.4,22.1,21.875,21.45,20.925,20.85,21.1,21.425,21.925,22.625,23.325,23.9,24.25,22.76,22.66,22.42,21.96,21.52,21.58,21.46,21.88,22.08,22.16,22.32,22.58,22.48,21.92,21.36,20.72,20.12,19.88,19.92,19.86,19.84,20.34,21.06,21.14,20.94,20.8,20.62,20.44,20.24,20.22,20.38,20.72,21.06,21.16,20.72,20.2,19.44,18.8,18.46,18.12,17.5,17.16,16.76,16.42,16.32,16.1,16.04,16.02,15.82,16.12,16.28,15.56,15,14.98,14.88,14.9,15.26,15.16,15.04,14.86,14.78,15.06,14.62,13.84,13.62,13.8,14.2,14.84,15.14,15,14.44,14.3,14.14,14,14.04,13.8,13.84,14.12,13.88,13.84,13.7,13.3,12.06,11.16,10.64,10.34,10.54,10.66,10.42,9.98,9.68,9.940000000000001,10.5,10.62,10.3,9.9,9.720000000000001,9.539999999999999,9.24,8.540000000000001,8.119999999999999,8.02,8.140000000000001,8.06,7.92,7.7,7.82,7.8,7.06,6.52,6.399999999999999,5.54,5.04,5.28,5.06,5.08,5.4,5.72,5.8,5.8,5.92,6.18,6.36,6.82,7.12,6.88,6.46,6.3,7.24,7.72,8,8.48,9.1,9.32,8.880000000000001,8.4,8.220000000000001,8.359999999999999,8.300000000000001,8.279999999999999,8.220000000000001]}}}],"series":[{"type":"line","name":"average","id":"serie_d11fc436","dataId":"data_0aa02306","xField":"x","yField":"y","point":{"visible":false},"line":{"style":{"curveType":"linear","lineDash":0,"stroke":null}}}],"axes":[{"orient":"bottom","type":"linear","sampling":false,"zero":false,"label":{"formatMethod":"(function() {\nconst fun = function(value) {return \"\" + dayjs(value).locale(\"en\").format(\"YYYY-MM-DD\") + \"\";};\nreturn function(value) {\nvar num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;\nvar utc = new Date(num * 3600 * 24 * 1000);\nvar date = new Date(0);\ndate.setFullYear(utc.getUTCFullYear(), utc.getUTCMonth(), utc.getUTCDate());\ndate.setHours(0, 0, 0, 0);\nreturn fun(date);\n};\n})()"}},{"orient":"left","type":"linear","zero":false,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}],"tooltip":{"dimension":{"title":{"value":"(function() {\nconst fun = function(value) {return \"\" + dayjs(value).locale(\"en\").format(\"YYYY-MM-DD\") + \"\";};\nreturn function(value) {\nvar num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;\nvar utc = new Date(num * 3600 * 24 * 1000);\nvar date = new Date(0);\ndate.setFullYear(utc.getUTCFullYear(), utc.getUTCMonth(), utc.getUTCDate());\ndate.setHours(0, 0, 0, 0);\nreturn fun(date);\n};\n})()"},"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}},"mark":{"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nreturn datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\n}","value":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}},"markLine":[{"coordinates":[{"x":19814,"y":12},{"x":19905,"y":24}],"line":{"style":{"stroke":"firebrick","lineDash":0}},"label":{"position":"insideEndBottom","refY":-10,"refX":0},"endSymbol":{"style":{"visible":false}},"startSymbol":{"style":{"visible":false}}},{"coordinates":[{"x":19814,"y":12},{"x":19905,"y":24}],"line":{"style":{"stroke":"firebrick","lineDash":0}},"label":{"position":"insideEndBottom","refY":-10,"refX":0},"endSymbol":{"style":{"visible":false}},"startSymbol":{"style":{"visible":false}}}]}},"evals":["specs.axes.0.label.formatMethod","specs.axes.1.label.formatMethod","specs.tooltip.dimension.title.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}
```
