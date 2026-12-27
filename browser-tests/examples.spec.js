const { test, expect } = require("@playwright/test");
const fs = require("fs");
const path = require("path");
const { watchErrors, pageUrl, expectDrawn } = require("./helpers.js");

const examples = fs.readdirSync(path.join(__dirname, "..", "examples"))
  .filter(file => file.endsWith(".R"))
  .map(file => "example-" + file.replace(/\.R$/, ""));

for (const name of examples) {
  test(name, async ({ page }) => {
    // Shiny applications, or packages not available
    test.skip(!fs.existsSync(path.join(__dirname, "pages", name + ".html")), "no page for this example");
    const errors = watchErrors(page);
    await page.goto(pageUrl(name));
    await expectDrawn(page);
    await page.waitForTimeout(1000); // end of animation
    expect(errors).toEqual([]);
  });
}
