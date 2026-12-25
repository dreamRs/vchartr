// Tests of the charts in a browser, see browser-tests/README.md
const { defineConfig } = require("@playwright/test");

module.exports = defineConfig({
  testDir: ".",
  outputDir: "../test-results",
  timeout: 60000,
  retries: process.env.CI ? 1 : 0,
  reporter: process.env.CI ? [["list"], ["html", { outputFolder: "../playwright-report", open: "never" }]] : "list",
  globalSetup: require.resolve("./setup.js"),
  use: {
    viewport: { width: 1000, height: 900 },
    screenshot: "only-on-failure",
    launchOptions: process.env.CHROME_PATH ? { executablePath: process.env.CHROME_PATH } : {}
  },
  webServer: {
    command: "Rscript -e \"shiny::runApp('app', port = 8799)\"",
    cwd: __dirname,
    url: "http://127.0.0.1:8799",
    timeout: 120000,
    reuseExistingServer: false
  }
});
