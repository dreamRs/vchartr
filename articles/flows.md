# Flows and sets

``` r

library(vchartr)
```

## Sankey chart

A sankey chart displays flows between nodes. Data must have one row per
link, with the source, the target and the value of the flow, as in
`energy_sankey`:

``` r

head(energy_sankey)
#>                    source         target   value
#> 1    Agricultural 'waste' Bio-conversion 124.729
#> 2            Marine algae Bio-conversion   4.375
#> 3             Other waste Bio-conversion  77.810
#> 4 UK land based bioenergy Bio-conversion 182.010
#> 5          Bio-conversion         Liquid   0.597
#> 6         Biofuel imports         Liquid  35.000
```

The first aesthetic is the target and the second the source:

``` r

vchart(energy_sankey) %>%
  v_sankey(aes(target, source, value = value))
```

Customize nodes and links:

``` r

vchart(energy_sankey) %>%
  v_sankey(
    aes(target, source, value = value),
    nodeAlign = "left",
    nodeGap = 8,
    nodeWidth = 10,
    minNodeHeight = 4,
    link = list(
      state = list(
        hover = list(fillOpacity = 1)
      )
    )
  ) %>%
  v_labs(title = "Energy flows in the UK")
```

Data can also be a list with nodes and links. Links refer to nodes by
their position (starting at 0):

``` r

nodes <- data.frame(name = c("Coal", "Gas", "Electricity", "Heat", "Losses"))
links <- data.frame(
  source = c(0, 1, 1, 2, 2),
  target = c(2, 2, 3, 4, 3),
  value = c(40, 30, 20, 25, 5)
)

vchart() %>%
  v_sankey(data = list(nodes = nodes, links = links))
```

When data has a hierarchical structure, use `lvl*` aesthetics:

``` r

vchart(as.data.frame(Titanic)) %>%
  v_sankey(aes(lvl1 = Class, lvl2 = Sex, lvl3 = Survived, value = Freq))
```

## Venn diagram

A Venn diagram shows all possible relations between sets. Data can
contain the size of each set and of their intersections, intersections
being defined with a separator (by default `","`):

``` r

data.frame(
  sets = c("A", "B", "C", "A,B", "A,C", "B,C", "A,B,C"),
  value = c(8, 10, 12, 4, 4, 4, 2)
) %>%
  vchart() %>%
  v_venn(aes(sets = sets, value = value))
```

Or data can be in long format, with one row per element and set:
intersections are computed automatically:

``` r

set.seed(20190708)
genes <- paste0("gene", 1:1000)
genes <- list(
  A = sample(genes, 300),
  B = sample(genes, 525),
  C = sample(genes, 440)
)
head(stack(genes))
#>    values ind
#> 1 gene882   A
#> 2 gene449   A
#> 3 gene369   A
#> 4  gene78   A
#> 5 gene982   A
#> 6 gene168   A

vchart(stack(genes)) %>%
  v_venn(aes(category = ind, values = values))
```
