# Update options of a chart with a proxy

Update options of a chart with a proxy

## Usage

``` r
v_proxy_specs(proxy, ...)
```

## Arguments

- proxy:

  A proxy created with
  [`vchartProxy()`](https://dreamrs.github.io/vchartr/reference/vchartProxy.md).

- ...:

  Options to update, they are merged with current options of the chart
  (see
  [`v_specs()`](https://dreamrs.github.io/vchartr/reference/v_specs.md)).
  Elements of arrays (like `series` or `axes`) are merged by position.

## Value

The `proxy` object (invisibly).

## Examples

``` r
if (FALSE) { # \dontrun{
# in server:
observeEvent(input$title, {
  vchartProxy("mychart") %>%
    v_proxy_specs(title = list(text = input$title))
})
} # }
```
