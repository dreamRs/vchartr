# Set visible items of a legend with a proxy

Set visible items of a legend with a proxy

## Usage

``` r
v_proxy_legend(proxy, selected, index = 1)
```

## Arguments

- proxy:

  A proxy created with
  [`vchartProxy()`](https://dreamrs.github.io/vchartr/reference/vchartProxy.md).

- selected:

  Items of the legend to select (series to show).

- index:

  Index of the legend to update (if chart has several legends).

## Value

The `proxy` object (invisibly).

## Examples

``` r
if (FALSE) { # \dontrun{
# in server:
observeEvent(input$series, {
  vchartProxy("mychart") %>%
    v_proxy_legend(selected = input$series)
})
} # }
```
