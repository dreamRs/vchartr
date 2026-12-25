const { test, expect } = require("@playwright/test");
const { watchErrors, withChart, displayed } = require("./helpers.js");

let errors;

test.beforeEach(async ({ page }) => {
  errors = watchErrors(page);
  await page.goto("http://127.0.0.1:8799");
  await page.waitForFunction(() => ["bar", "menu", "facet", "zoom", "dynamic"].every(id => {
    const el = document.getElementById(id);
    const widget = el && window.HTMLWidgets && HTMLWidgets.getInstance(el);
    return widget && widget.getChart() && widget.getChart().getChart();
  }));
});

const spec = (page, id, fun) => withChart(page, id, fun);
const instances = page => withChart(page, "bar", chart => chart.constructor.InstanceManager.instances.size);

test("update data with a proxy", async ({ page }) => {
  await page.click("#data");
  await expect.poll(() => displayed(page, "bar", "y")).toEqual([10, 20, 30, 40]);
  // new data is kept after an update of the options
  await page.click("#specs");
  await expect.poll(() => spec(page, "bar", c => c.getSpec().title && c.getSpec().title.text)).toBe("New title");
  expect(await displayed(page, "bar", "y")).toEqual([10, 20, 30, 40]);
  await page.click("#dates");
  await expect.poll(() => displayed(page, "bar", "y")).toEqual([1, 2, 3, 4]);
  expect(errors).toEqual([]);
});

test("update options and theme with a proxy", async ({ page }) => {
  await page.click("#js");
  await expect.poll(() => spec(page, "bar", c => {
    const fun = c.getSpec().axes[0].label && c.getSpec().axes[0].label.formatMethod;
    return typeof fun === "function" ? fun(3) : null;
  })).toBe("3 EUR");
  await page.click("#theme");
  await expect.poll(() => page.evaluate(() => {
    const canvas = document.querySelector("#bar canvas");
    return Array.from(canvas.getContext("2d").getImageData(2, 2, 1, 1).data).slice(0, 3);
  })).toEqual([0, 0, 0]);
  expect(errors).toEqual([]);
});

test("choice of the select menu is kept", async ({ page }) => {
  await page.click("#menu .ss-main");
  await page.locator(".ss-option").filter({ hasText: "q", visible: true }).first().click();
  await expect.poll(() => displayed(page, "menu", "y")).toEqual([2, 4]);
  await page.click("#select_title");
  await expect.poll(() => spec(page, "menu", c => c.getSpec().title && c.getSpec().title.text)).toBe("New title");
  await page.waitForTimeout(500);
  expect(await displayed(page, "menu", "y")).toEqual([2, 4]);
  expect(errors).toEqual([]);
});

test("update facets with a proxy", async ({ page }) => {
  await page.click("#facets");
  const domains = () => spec(page, "facet", chart => chart.getChart().getAllComponents()
    .filter(c => /^cartesianAxis/.test(c.type) && c.getOrient() === "left")
    .map(c => c.getScale().domain()[1]));
  await expect.poll(async () => (await domains()).every(max => max >= 700)).toBe(true);
  const max = await domains();
  expect(max[0]).toBe(max[1]);
  expect(errors).toEqual([]);
});

test("range of data zoom is kept", async ({ page }) => {
  const range = () => spec(page, "zoom", chart => {
    const zoom = chart.getChart().getComponentsByType("dataZoom")[0];
    return [zoom._start, zoom._end].map(x => Math.round(x * 100) / 100);
  });
  await spec(page, "zoom", chart => {
    chart.getChart().getComponentsByType("dataZoom")[0].setStartAndEnd(0.4, 0.6, ["percent", "percent"]);
  });
  await expect(page.locator("#inputs")).toContainText("startValue");
  for (const id of ["#zoom_title", "#zoom_data"]) {
    await page.click(id);
    await page.waitForTimeout(1000);
    expect(await range()).toEqual([0.4, 0.6]);
  }
  expect(errors).toEqual([]);
});

test("click, brush and legend are sent to Shiny", async ({ page }) => {
  await page.click("#legend");
  await expect(page.locator("#inputs")).toContainText(/legend: chr "p"/);
  await page.waitForTimeout(1200);
  const box = await page.locator("#bar canvas").first().boundingBox();
  const y = box.y + box.height * 0.6;
  await page.mouse.move(box.x + box.width * 0.1, y);
  await page.mouse.down();
  await page.mouse.move(box.x + box.width * 0.95, y, { steps: 10 });
  await page.mouse.up();
  await expect(page.locator("#inputs")).toContainText(/brush +:List of 1/);
  expect(errors).toEqual([]);
});

test("removed charts are released", async ({ page }) => {
  const n = await instances(page);
  for (let i = 0; i < 4; i++) {
    await page.click("#recreate");
    await page.waitForTimeout(400);
  }
  await expect.poll(() => instances(page)).toBe(n);
  await page.click("#remove");
  await expect.poll(() => instances(page)).toBe(n - 1);
  expect(errors).toEqual([]);

  // updates sent to a removed chart are ignored
  await page.click("#ghost");
  await expect.poll(() => errors.length, { timeout: 5000 }).toBe(1);
  expect(errors[0]).toContain("no chart with ID 'dynamic'");
  await page.click("#add");
  await expect.poll(() => instances(page)).toBe(n);
  expect(await spec(page, "dynamic", c => c.getSpec().title.text)).toBe("Initial");
});
