# Select elements of a chart with a proxy

Set elements of a chart in selected state.

## Usage

``` r
v_proxy_select(proxy, ...)
```

## Arguments

- proxy:

  A proxy created with
  [`vchartProxy()`](https://dreamrs.github.io/vchartr/reference/vchartProxy.md).

- ...:

  Named vectors of values used to find elements, names must be the
  aesthetics used to create the chart (e.g. `x = c("A", "B")`): elements
  matching values at the same position are selected. Use no arguments to
  clear selection.

## Value

The `proxy` object (invisibly).

## Details

Selected elements are styled with the `selected` state of the mark, and
other elements with the `selected_reverse` state, e.g. for a bar chart:
`v_bar(bar = list(state = list(selected = list(fill = "firebrick"), selected_reverse = list(fillOpacity = 0.3))))`.

## Examples

``` r
if (FALSE) { # \dontrun{
# in server:
observeEvent(input$country, {
  vchartProxy("mychart") %>%
    v_proxy_select(x = input$country)
})
} # }
```
