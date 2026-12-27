# Create a Venn Diagram

Create a Venn Diagram

## Usage

``` r
v_venn(
  vc,
  mapping = NULL,
  data = NULL,
  name = NULL,
  sets_sep = ",",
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

- sets_sep:

  Sets separator.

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

# Venn diagram with 2 sets
data.frame(
  sets = c("A", "B", "A,B"),
  value = c(5, 10, 4)
) %>% 
  vchart() %>% 
  v_venn(aes(sets = sets, value = value))

{"x":{"specs":{"type":"common","data":[{"id":"data_20c1104de705","values":[{"sets":["A"],"value":5},{"sets":["B"],"value":10},{"sets":["A","B"],"value":4}]}],"series":[{"type":"venn","id":"serie_20c17280f7c0","dataId":"data_20c1104de705","categoryField":"sets","valueField":"value"}]},"lazy":false},"evals":[],"jsHooks":[]}
# with more sets 
data.frame(
  sets = c("A", "B", "C", "A,B", "A,C", "B,C", "A,B,C"),
  value = c(8, 10, 12, 4, 4, 4, 2)
) %>% 
  vchart() %>% 
  v_venn(aes(sets = sets, value = value))

{"x":{"specs":{"type":"common","data":[{"id":"data_20c1596f85f4","values":[{"sets":["A"],"value":8},{"sets":["B"],"value":10},{"sets":["C"],"value":12},{"sets":["A","B"],"value":4},{"sets":["A","C"],"value":4},{"sets":["B","C"],"value":4},{"sets":["A","B","C"],"value":2}]}],"series":[{"type":"venn","id":"serie_20c17cad9136","dataId":"data_20c1596f85f4","categoryField":"sets","valueField":"value"}]},"lazy":false},"evals":[],"jsHooks":[]}

# More complex example
set.seed(20190708)
genes <- paste("gene",1:1000,sep="")
genes <- list(
  A = sample(genes,300), 
  B = sample(genes,525), 
  C = sample(genes,440),
  D = sample(genes,350)
)

vchart(stack(genes)) %>% 
  v_venn(aes(category = ind, values = values))

{"x":{"specs":{"type":"common","data":[{"id":"data_20c1449b52b3","values":[{"sets":["A"],"value":300,"length":1},{"sets":["B"],"value":525,"length":1},{"sets":["C"],"value":440,"length":1},{"sets":["D"],"value":350,"length":1},{"sets":["A","B"],"value":92,"length":2},{"sets":["A","C"],"value":62,"length":2},{"sets":["A","D"],"value":70,"length":2},{"sets":["B","C"],"value":216,"length":2},{"sets":["B","D"],"value":132,"length":2},{"sets":["C","D"],"value":74,"length":2},{"sets":["A","B","C"],"value":120,"length":3},{"sets":["A","B","D"],"value":123,"length":3},{"sets":["A","C","D"],"value":99,"length":3},{"sets":["B","C","D"],"value":168,"length":3},{"sets":["A","B","C","D"],"value":96,"length":4}]}],"series":[{"type":"venn","id":"serie_20c15d6f1533","dataId":"data_20c1449b52b3","categoryField":"sets","valueField":"value"}]},"lazy":false},"evals":[],"jsHooks":[]}
```
