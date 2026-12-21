# Update theme of a chart with a proxy

Update theme of a chart with a proxy

## Usage

``` r
v_proxy_theme(proxy, ...)
```

## Arguments

- proxy:

  A proxy created with
  [`vchartProxy()`](https://dreamrs.github.io/vchartr/reference/vchartProxy.md).

- ...:

  Arguments passed to
  [`v_theme()`](https://dreamrs.github.io/vchartr/reference/v_theme.md).

## Value

The `proxy` object (invisibly).

## Details

The new theme replaces the current theme of the chart (including a theme
set with option `vchartr.theme`).

## Examples

``` r
if (FALSE) { # \dontrun{
# in server:
observeEvent(input$dark, {
  vchartProxy("mychart") %>%
    v_proxy_theme(
      .backgroundColor = if (input$dark) "#1B1E23" else "#FFFFFF",
      .primaryFontColor = if (input$dark) "#FDFDFD" else "#21252C"
    )
})
} # }
```
