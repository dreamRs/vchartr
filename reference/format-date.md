# Format date with dayjs JavaScript library

Format date with dayjs JavaScript library

## Usage

``` r
format_date_dayjs(format, prefix = "", suffix = "", locale = "en")

format_datetime_dayjs(
  format,
  prefix = "",
  suffix = "",
  locale = "en",
  tz = NULL
)

label_format_date(format)

label_format_datetime(format, tz = NULL)
```

## Arguments

- format:

  Format for dates, see [online
  documentation](https://day.js.org/docs/en/display/format).

- prefix:

  Character string to append before formatted value.

- suffix:

  Character string to append after formatted value.

- locale:

  Localization to use, for example `"fr"` for french, see possible
  values [online](https://cdn.jsdelivr.net/npm/dayjs@1/locale.json).

- tz:

  Timezone to use.

## Value

a `JS` function.

## Examples

``` r

library(vchartr)



### Format date

# date in french in %B %y format
vchart(eco2mix) %>%
  v_line(aes(date, solar)) %>%
  v_scale_x_date(
    date_labels = format_date_dayjs("MMMM YY", locale = "fr")
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_1ef133157c6d","values":{"__vchartr_columns__":{"x":[15340,15371,15400,15431,15461,15492,15522,15553,15584,15614,15645,15675,15706,15737,15765,15796,15826,15857,15887,15918,15949,15979,16010,16040,16071,16102,16130,16161,16191,16222,16252,16283,16314,16344,16375,16405,16436,16467,16495,16526,16556,16587,16617,16648,16679,16709,16740,16770,16801,16832,16861,16892,16922,16953,16983,17014,17045,17075,17106,17136,17167,17198,17226,17257,17287,17318,17348,17379,17410,17440,17471,17501,17532,17563,17591,17622,17652,17683,17713,17744,17775,17805,17836,17866,17897,17928,17956,17987,18017,18048,18078,18109,18140,18170,18201,18231,18262,18293,18322,18353,18383,18414,18444,18475,18506,18536,18567,18597,18628,18659,18687,18718,18748,18779,18809,18840,18871,18901,18932,18962,18993,19024,19052,19083,19113,19144,19174,19205,19236,19266,19297,19327,19358,19389,19417,19448,19478,19509,19539,19570,19601,19631,19662,19692,19723,19754,19783,19814,19844,19875,19905],"y":[157,291,447,427,572,620,679,668,533,354,233,182,189,333,452,588,660,764,866,791,626,419,246,281,229,381,705,798,898,1041,908,914,873,630,331,247,328,523,708,1067,1114,1299,1244,1120,977,676,512,401,360,577,892,1085,1229,1240,1409,1403,1122,962,502,486,479,627,926,1428,1441,1545,1425,1386,1119,942,618,363,372,795,1052,1418,1555,1800,1930,1785,1632,1088,670,381,561,1161,1490,1558,1845,2012,2085,1929,1671,1048,636,573,616,996,1343,1726,2049,2010,2242,1985,1672,1011,901,462,569,914,1619,2097,2076,2236,2212,2250,1931,1590,907,699,1001,1432,1797,2397,3028,3006,3402,3006,2453,1677,1114,632,812,1896,2146,2897,3205,3736,3595,3396,3145,2129,1283,1001,1214,1550,2528,3170,3275,3751,3948]}}}],"series":[{"type":"line","name":"solar","id":"serie_1ef14cc822a1","dataId":"data_1ef133157c6d","xField":"x","yField":"y","point":{"visible":false},"line":{"style":{"curveType":"linear","lineDash":0,"stroke":null}}}],"axes":[{"orient":"bottom","type":"linear","sampling":false,"zero":false,"nice":false,"tick":{"visible":true,"tickMode":"vchartr_time_ticks(\"date\", null)"},"label":{"formatMethod":"(function() {\nconst fun = function(value) {return \"\" + dayjs(value).locale(\"fr\").format(\"MMMM YY\") + \"\";};\nreturn function(value) {\nvar num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;\nvar utc = new Date(num * 3600 * 24 * 1000);\nvar date = new Date(0);\ndate.setFullYear(utc.getUTCFullYear(), utc.getUTCMonth(), utc.getUTCDate());\ndate.setHours(0, 0, 0, 0);\nreturn fun(date);\n};\n})()","flush":true,"autoHide":true,"autoHideSeparation":10}},{"orient":"left","type":"linear","zero":false,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}],"tooltip":{"dimension":{"title":{"value":"(function() {\nconst fun = function(value) {return \"\" + dayjs(value).locale(\"fr\").format(\"MMMM YY\") + \"\";};\nreturn function(value) {\nvar num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;\nvar utc = new Date(num * 3600 * 24 * 1000);\nvar date = new Date(0);\ndate.setFullYear(utc.getUTCFullYear(), utc.getUTCMonth(), utc.getUTCDate());\ndate.setHours(0, 0, 0, 0);\nreturn fun(date);\n};\n})()"},"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"mark":{"title":{"value":"(function() {\nconst fun = function(value) {return \"\" + dayjs(value).locale(\"fr\").format(\"MMMM YY\") + \"\";};\nreturn function(value) {\nvar num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;\nvar utc = new Date(num * 3600 * 24 * 1000);\nvar date = new Date(0);\ndate.setFullYear(utc.getUTCFullYear(), utc.getUTCMonth(), utc.getUTCDate());\ndate.setHours(0, 0, 0, 0);\nreturn fun(date);\n};\n})()"},"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}}},"lazy":false},"evals":["specs.axes.0.tick.tickMode","specs.axes.0.label.formatMethod","specs.axes.1.label.formatMethod","specs.tooltip.dimension.title.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.title.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}
# date in arabic in %A %d %b %Y format
vchart(eco2mix) %>%
  v_line(aes(date, solar)) %>%
  v_scale_x_date(
    date_labels = format_date_dayjs("dddd D MMM YYYY", locale = "ar")
  )

{"x":{"specs":{"type":"common","data":[{"id":"data_1ef1256a1d23","values":{"__vchartr_columns__":{"x":[15340,15371,15400,15431,15461,15492,15522,15553,15584,15614,15645,15675,15706,15737,15765,15796,15826,15857,15887,15918,15949,15979,16010,16040,16071,16102,16130,16161,16191,16222,16252,16283,16314,16344,16375,16405,16436,16467,16495,16526,16556,16587,16617,16648,16679,16709,16740,16770,16801,16832,16861,16892,16922,16953,16983,17014,17045,17075,17106,17136,17167,17198,17226,17257,17287,17318,17348,17379,17410,17440,17471,17501,17532,17563,17591,17622,17652,17683,17713,17744,17775,17805,17836,17866,17897,17928,17956,17987,18017,18048,18078,18109,18140,18170,18201,18231,18262,18293,18322,18353,18383,18414,18444,18475,18506,18536,18567,18597,18628,18659,18687,18718,18748,18779,18809,18840,18871,18901,18932,18962,18993,19024,19052,19083,19113,19144,19174,19205,19236,19266,19297,19327,19358,19389,19417,19448,19478,19509,19539,19570,19601,19631,19662,19692,19723,19754,19783,19814,19844,19875,19905],"y":[157,291,447,427,572,620,679,668,533,354,233,182,189,333,452,588,660,764,866,791,626,419,246,281,229,381,705,798,898,1041,908,914,873,630,331,247,328,523,708,1067,1114,1299,1244,1120,977,676,512,401,360,577,892,1085,1229,1240,1409,1403,1122,962,502,486,479,627,926,1428,1441,1545,1425,1386,1119,942,618,363,372,795,1052,1418,1555,1800,1930,1785,1632,1088,670,381,561,1161,1490,1558,1845,2012,2085,1929,1671,1048,636,573,616,996,1343,1726,2049,2010,2242,1985,1672,1011,901,462,569,914,1619,2097,2076,2236,2212,2250,1931,1590,907,699,1001,1432,1797,2397,3028,3006,3402,3006,2453,1677,1114,632,812,1896,2146,2897,3205,3736,3595,3396,3145,2129,1283,1001,1214,1550,2528,3170,3275,3751,3948]}}}],"series":[{"type":"line","name":"solar","id":"serie_1ef1744627a1","dataId":"data_1ef1256a1d23","xField":"x","yField":"y","point":{"visible":false},"line":{"style":{"curveType":"linear","lineDash":0,"stroke":null}}}],"axes":[{"orient":"bottom","type":"linear","sampling":false,"zero":false,"nice":false,"tick":{"visible":true,"tickMode":"vchartr_time_ticks(\"date\", null)"},"label":{"formatMethod":"(function() {\nconst fun = function(value) {return \"\" + dayjs(value).locale(\"ar\").format(\"dddd D MMM YYYY\") + \"\";};\nreturn function(value) {\nvar num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;\nvar utc = new Date(num * 3600 * 24 * 1000);\nvar date = new Date(0);\ndate.setFullYear(utc.getUTCFullYear(), utc.getUTCMonth(), utc.getUTCDate());\ndate.setHours(0, 0, 0, 0);\nreturn fun(date);\n};\n})()","flush":true,"autoHide":true,"autoHideSeparation":10}},{"orient":"left","type":"linear","zero":false,"sampling":false,"nice":true,"tick":[],"label":{"formatMethod":"value => {\nif (value === null || typeof value !== 'object') return value;\nif (value.hasOwnProperty('y')) return value.y;\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return value.ymin + ' - ' + value.ymax;\nreturn value;\n}"}}],"tooltip":{"dimension":{"title":{"value":"(function() {\nconst fun = function(value) {return \"\" + dayjs(value).locale(\"ar\").format(\"dddd D MMM YYYY\") + \"\";};\nreturn function(value) {\nvar num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;\nvar utc = new Date(num * 3600 * 24 * 1000);\nvar date = new Date(0);\ndate.setFullYear(utc.getUTCFullYear(), utc.getUTCMonth(), utc.getUTCDate());\ndate.setHours(0, 0, 0, 0);\nreturn fun(date);\n};\n})()"},"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}},"mark":{"title":{"value":"(function() {\nconst fun = function(value) {return \"\" + dayjs(value).locale(\"ar\").format(\"dddd D MMM YYYY\") + \"\";};\nreturn function(value) {\nvar num = (value !== null && typeof value === 'object' && value.hasOwnProperty('x')) ? value.x : value;\nvar utc = new Date(num * 3600 * 24 * 1000);\nvar date = new Date(0);\ndate.setFullYear(utc.getUTCFullYear(), utc.getUTCMonth(), utc.getUTCDate());\ndate.setHours(0, 0, 0, 0);\nreturn fun(date);\n};\n})()"},"content":{"key":"datum => {\nif (datum.hasOwnProperty('colour')) return datum.colour;\nif (datum.hasOwnProperty('fill')) return datum.fill;\nvar name = datum.__VCHART_DEFAULT_DATA_SERIES_FIELD;\nreturn (typeof name === 'string' && /^serie_[0-9a-f_]+$/.test(name)) ? '' : name;\n}","value":"(function() {\nconst fun = v => {\nif (typeof v !== 'number' || !isFinite(v)) return v;\nvar a = Math.abs(v);\nreturn (a >= 1 || a === 0) ? Math.round(v * 100) / 100 : Number(v.toPrecision(3));\n};\nreturn function(value) {\nif (value === null || typeof value !== 'object') return fun(value);\nif (value.hasOwnProperty('y')) return fun(value.y);\nif (value.hasOwnProperty('ymin') && value.hasOwnProperty('ymax')) return fun(value.ymin) + ' - ' + fun(value.ymax);\nreturn fun(value);\n};\n})()"}}}},"lazy":false},"evals":["specs.axes.0.tick.tickMode","specs.axes.0.label.formatMethod","specs.axes.1.label.formatMethod","specs.tooltip.dimension.title.value","specs.tooltip.dimension.content.key","specs.tooltip.dimension.content.value","specs.tooltip.mark.title.value","specs.tooltip.mark.content.key","specs.tooltip.mark.content.value"],"jsHooks":[]}
```
