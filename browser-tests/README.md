# Tests in a browser

Most problems of an htmlwidget are only visible in a browser: these tests open charts in Chromium with [Playwright](https://playwright.dev/).

* `examples.spec.js`: all charts in `examples/` are drawn without JavaScript error or warning.
* `charts.spec.js`: charts defined in `charts.R` (axes, tooltips, facets, player, maps, ...).
* `shiny.spec.js`: application in `app/` (proxies, inputs, memory).

To run them, install the package then:

```
npm ci
npx playwright install chromium
npm run test:browser
```

Set `CHROME_PATH` to use a browser already installed. They are launched on GitHub Actions for each pull request, screenshots of failed tests are available in the artifact `playwright-report`.

The other job of the workflow checks that `inst/htmlwidgets/vchart.js` and `inst/COPYRIGHTS` are up to date with sources and dependencies: if it fails, run `npm run production` and `npm run copyrights` and commit the result.
