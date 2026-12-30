# Create a Sankey Chart

Create a Sankey Chart

## Usage

``` r
v_sankey(
  vc,
  mapping = NULL,
  data = NULL,
  name = NULL,
  ...,
  serie_id = NULL,
  data_id = NULL
)
```

## Arguments

- vc:

  A chart initialized with
  [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md).

- mapping:

  Default list of aesthetic mappings to use for chart.

- data:

  Default dataset to use for chart. If not already a `data.frame`, it
  will be coerced to with `as.data.frame`.

- name:

  Name for the serie, only used for single serie (no `color`/`fill`
  aesthetic supplied).

- ...:

  Additional parameters for the serie.

- data_id, serie_id:

  ID for the data/serie, can be used to further customize the chart with
  [`v_specs()`](https://dreamrs.github.io/vchartr/reference/v_specs.md).

## Value

A [`vchart()`](https://dreamrs.github.io/vchartr/reference/vchart.md)
`htmlwidget` object.

## Examples

``` r

library(vchartr)

# Basic Sankey Chart
vchart(energy_sankey) %>%
  v_sankey(aes(target, source, value = value))

{"x":{"specs":{"type":"sankey","label":{"visible":true,"style":{"fontSize":10}},"data":[{"name":"target","id":"data_1ef13fa9051","values":[{"nodes":{"__vchartr_columns__":{"nodes":["Agricultural 'waste'","Agriculture","Bio-conversion","Biofuel imports","Biomass imports","Coal","Coal imports","Coal reserves","District heating","Domestic aviation","Electricity grid","Gas","Gas imports","Gas reserves","Geothermal","H2","H2 conversion","Heating and cooling - commercial","Heating and cooling - homes","Hydro","Industry","International aviation","International shipping","Lighting & appliances - commercial","Lighting & appliances - homes","Liquid","Losses","Marine algae","National navigation","Ngas","Nuclear","Oil","Oil imports","Oil reserves","Other waste","Over generation / exports","Pumped heat","Rail transport","Road transport","Solar","Solar PV","Solar Thermal","Solid","Thermal generation","Tidal","UK land based bioenergy","Wave","Wind"],"nodes_id":[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47]}},"links":{"__vchartr_columns__":{"target":[2,2,2,2,25,25,25,26,26,26,26,26,42,42,42,42,11,11,5,5,8,20,20,20,20,20,17,17,17,17,18,18,18,18,10,10,10,10,10,10,10,35,16,38,38,38,1,1,1,1,37,37,23,24,29,29,43,43,43,15,22,9,21,28,31,31,40,41],"source":[0,27,34,45,2,3,31,2,11,10,16,43,2,4,5,34,2,29,6,7,43,25,42,11,8,10,11,8,10,36,8,10,36,41,43,14,19,40,44,46,47,10,10,25,10,15,25,42,11,10,25,10,10,10,12,13,42,11,30,16,25,25,25,25,32,33,39,39],"value":[124.729,4.375,77.81,182.01,0.597,35,611.99,26.862,1.401,56.691,6.242,787.129,280.322,35,75.571,56.587,81.14400000000001,122.952,11.606,63.965,79.32899999999999,121.066,46.477,48.58,10.639,342.165,0.129,22.505,40.858,70.672,46.184,113.726,193.026,19.263,525.5309999999999,7.013,6.995,59.901,9.452,19.013,289.366,104.453,27.14,135.835,37.797,20.897,3.64,0.882,2.096,4.412,4.413,7.863,90.008,93.494,40.719,82.233,400.12,151.891,839.978,20.897,128.69,14.458,206.267,33.218,504.287,107.703,59.901,19.263]}}}]}],"categoryField":"nodes","valueField":"value","sourceField":"source","targetField":"target"},"lazy":false},"evals":[],"jsHooks":[]}
# Some options
vchart(energy_sankey) %>%
  v_sankey(
    aes(target, source, value = value),
    nodeAlign = "left",
    nodeGap = 8,
    nodeWidth = 10,
    minNodeHeight = 4,
    link = list(
      state = list(
        hover = list(
          fillOpacity = 1
        )
      )
    )
  )

{"x":{"specs":{"type":"sankey","label":{"visible":true,"style":{"fontSize":10}},"nodeAlign":"left","nodeGap":8,"nodeWidth":10,"minNodeHeight":4,"link":{"state":{"hover":{"fillOpacity":1}}},"data":[{"name":"target","id":"data_1ef1236415cc","values":[{"nodes":{"__vchartr_columns__":{"nodes":["Agricultural 'waste'","Agriculture","Bio-conversion","Biofuel imports","Biomass imports","Coal","Coal imports","Coal reserves","District heating","Domestic aviation","Electricity grid","Gas","Gas imports","Gas reserves","Geothermal","H2","H2 conversion","Heating and cooling - commercial","Heating and cooling - homes","Hydro","Industry","International aviation","International shipping","Lighting & appliances - commercial","Lighting & appliances - homes","Liquid","Losses","Marine algae","National navigation","Ngas","Nuclear","Oil","Oil imports","Oil reserves","Other waste","Over generation / exports","Pumped heat","Rail transport","Road transport","Solar","Solar PV","Solar Thermal","Solid","Thermal generation","Tidal","UK land based bioenergy","Wave","Wind"],"nodes_id":[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47]}},"links":{"__vchartr_columns__":{"target":[2,2,2,2,25,25,25,26,26,26,26,26,42,42,42,42,11,11,5,5,8,20,20,20,20,20,17,17,17,17,18,18,18,18,10,10,10,10,10,10,10,35,16,38,38,38,1,1,1,1,37,37,23,24,29,29,43,43,43,15,22,9,21,28,31,31,40,41],"source":[0,27,34,45,2,3,31,2,11,10,16,43,2,4,5,34,2,29,6,7,43,25,42,11,8,10,11,8,10,36,8,10,36,41,43,14,19,40,44,46,47,10,10,25,10,15,25,42,11,10,25,10,10,10,12,13,42,11,30,16,25,25,25,25,32,33,39,39],"value":[124.729,4.375,77.81,182.01,0.597,35,611.99,26.862,1.401,56.691,6.242,787.129,280.322,35,75.571,56.587,81.14400000000001,122.952,11.606,63.965,79.32899999999999,121.066,46.477,48.58,10.639,342.165,0.129,22.505,40.858,70.672,46.184,113.726,193.026,19.263,525.5309999999999,7.013,6.995,59.901,9.452,19.013,289.366,104.453,27.14,135.835,37.797,20.897,3.64,0.882,2.096,4.412,4.413,7.863,90.008,93.494,40.719,82.233,400.12,151.891,839.978,20.897,128.69,14.458,206.267,33.218,504.287,107.703,59.901,19.263]}}}]}],"categoryField":"nodes","valueField":"value","sourceField":"source","targetField":"target"},"lazy":false},"evals":[],"jsHooks":[]}

# With data as tree structure
titanic <- as.data.frame(Titanic)
vchart(titanic) %>%
  v_sankey(aes(
    lvl1 = Class,
    lvl2 = Sex,
    lvl3 = Age,
    lvl4 = Survived,
    value = Freq
  ))

{"x":{"specs":{"type":"sankey","label":{"visible":true,"style":{"fontSize":10}},"data":[{"name":null,"id":"data_1ef1733ddca1","values":[{"nodes":[{"name":"1st","value":325,"children":[{"name":"Male","value":180,"children":[{"name":"Child","value":5,"children":[{"name":"No","value":0},{"name":"Yes","value":5}]},{"name":"Adult","value":175,"children":[{"name":"No","value":118},{"name":"Yes","value":57}]}]},{"name":"Female","value":145,"children":[{"name":"Child","value":1,"children":[{"name":"No","value":0},{"name":"Yes","value":1}]},{"name":"Adult","value":144,"children":[{"name":"No","value":4},{"name":"Yes","value":140}]}]}]},{"name":"2nd","value":285,"children":[{"name":"Male","value":179,"children":[{"name":"Child","value":11,"children":[{"name":"No","value":0},{"name":"Yes","value":11}]},{"name":"Adult","value":168,"children":[{"name":"No","value":154},{"name":"Yes","value":14}]}]},{"name":"Female","value":106,"children":[{"name":"Child","value":13,"children":[{"name":"No","value":0},{"name":"Yes","value":13}]},{"name":"Adult","value":93,"children":[{"name":"No","value":13},{"name":"Yes","value":80}]}]}]},{"name":"3rd","value":706,"children":[{"name":"Male","value":510,"children":[{"name":"Child","value":48,"children":[{"name":"No","value":35},{"name":"Yes","value":13}]},{"name":"Adult","value":462,"children":[{"name":"No","value":387},{"name":"Yes","value":75}]}]},{"name":"Female","value":196,"children":[{"name":"Child","value":31,"children":[{"name":"No","value":17},{"name":"Yes","value":14}]},{"name":"Adult","value":165,"children":[{"name":"No","value":89},{"name":"Yes","value":76}]}]}]},{"name":"Crew","value":885,"children":[{"name":"Male","value":862,"children":[{"name":"Child","value":0,"children":[{"name":"No","value":0},{"name":"Yes","value":0}]},{"name":"Adult","value":862,"children":[{"name":"No","value":670},{"name":"Yes","value":192}]}]},{"name":"Female","value":23,"children":[{"name":"Child","value":0,"children":[{"name":"No","value":0},{"name":"Yes","value":0}]},{"name":"Adult","value":23,"children":[{"name":"No","value":3},{"name":"Yes","value":20}]}]}]}]}]}],"categoryField":"name","valueField":"value","nodeKey":"datum => datum.name"},"lazy":false},"evals":["specs.nodeKey"],"jsHooks":[]}

# Only one level
titanic_class <- titanic %>%
  aggregate(data = ., Freq ~ Class + Survived, FUN = sum)

vchart(titanic_class) %>%
  v_sankey(aes(Survived, Class, value = Freq))

{"x":{"specs":{"type":"sankey","label":{"visible":true,"style":{"fontSize":10}},"data":[{"name":"Survived","id":"data_1ef152a359fa","values":[{"nodes":{"__vchartr_columns__":{"nodes":["1st","2nd","3rd","Crew","No","Yes"],"nodes_id":[0,1,2,3,4,5]}},"links":{"__vchartr_columns__":{"target":[4,4,4,4,5,5,5,5],"source":[0,1,2,3,0,1,2,3],"value":[122,167,528,673,203,118,178,212]}}}]}],"categoryField":"nodes","valueField":"value","sourceField":"source","targetField":"target"},"lazy":false},"evals":[],"jsHooks":[]}

```
