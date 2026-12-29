const { test, expect } = require("@playwright/test");
const { watchErrors, pageUrl, withChart, displayed, expectDrawn } = require("./helpers.js");

let errors;

test.beforeEach(async ({ page }) => {
  errors = watchErrors(page);
  await page.goto(pageUrl("charts"));
  await page.waitForFunction(() => {
    const widget = HTMLWidgets.getInstance(document.getElementById("map_triangle"));
    return widget && widget.getChart() && widget.getChart().getChart();
  });
});

test.afterEach(() => {
  expect(errors).toEqual([]);
});

// Labels of an axis
const axisLabels = (page, id, orient) => withChart(page, id, (chart, orient) => {
  const labels = [];
  const visit = node => {
    if (node.name === "axis-label" && node.attribute.text !== undefined) labels.push(String(node.attribute.text));
    (node.children || []).forEach(visit);
  };
  chart.getChart().getAllComponents()
    .filter(c => /^cartesianAxis/.test(c.type) && c.getOrient() === orient)
    .forEach(c => c.getVRenderComponents().forEach(visit));
  return labels;
}, orient);

// Show tooltip at a position (proportion of the size of the chart)
async function tooltipAt(page, id, x, y) {
  const el = page.locator("#" + id);
  await el.scrollIntoViewIfNeeded();
  await page.waitForTimeout(1200); // end of animation
  const box = await el.boundingBox();
  await page.mouse.move(box.x + box.width * x, box.y + box.height * y, { steps: 3 });
  const tooltip = page.locator(".vchart-tooltip-element").filter({ visible: true }).first();
  await expect(tooltip).toBeVisible();
  return tooltip.innerText();
}

test("dates are formatted and sorted", async ({ page }) => {
  expect(await axisLabels(page, "bar_dates", "bottom")).toEqual(["2024-01-01", "2024-01-02", "2024-01-04"]);
  expect(await displayed(page, "bar_dates", "y")).toEqual([2, 3, 1]);
  expect(await tooltipAt(page, "bar_dates", 0.2, 0.8)).toContain("2024-01-01");
});

test("levels of factors are used", async ({ page }) => {
  expect(await axisLabels(page, "bar_factor", "bottom")).toEqual(["low", "high"]);
});

test("breaks are displayed at their position", async ({ page }) => {
  // 10 is outside of the axis
  expect(await axisLabels(page, "breaks_decimal", "left")).toEqual(["1.5", "2.25", "4"]);
  expect(await axisLabels(page, "breaks_large", "left")).toEqual(["0", "250M"]);
  expect(await axisLabels(page, "breaks_log", "left")).toEqual(["0.1", "5", "100"]);
});

test("small values are not rounded to 0 with a log scale", async ({ page }) => {
  expect(await axisLabels(page, "labels_log", "left")).toEqual(["0.001", "0.01", "0.1", "1", "10", "100"]);
});

test("tooltips have name and formatted values", async ({ page }) => {
  const bar = await tooltipAt(page, "bar_horizontal", 0.3, 0.25);
  expect(bar).toContain("5.0");
  expect(bar).toContain("y");
  expect(bar).not.toContain("NaN");
  expect(await tooltipAt(page, "hist", 0.5, 0.7)).toMatch(/0\.\d+ – 0\.\d+/);
});

test("boxplots are visible", async ({ page }) => {
  const boxes = () => withChart(page, "boxplot", chart =>
    chart.getChart().getAllSeries()[0].getMarksWithoutRoot()
      .filter(m => m.type === "boxPlot")
      .flatMap(m => m.getGraphics().map(g => g.AABBBounds.height())));
  // boxes grow during animation
  await expect.poll(async () => (await boxes()).filter(height => height > 50).length).toBe(2);
});

test("labels of data zoom are dates", async ({ page }) => {
  const label = await withChart(page, "zoom", chart =>
    chart.getSpec().dataZoom[0].startText.formatMethod(19723));
  expect(label).toBe("2024-01-01");
});

test("facets have the same scale", async ({ page }) => {
  const domains = await withChart(page, "facet_stack", chart =>
    chart.getChart().getAllComponents()
      .filter(c => /^cartesianAxis/.test(c.type) && c.getOrient() === "left")
      .map(c => c.getScale().domain()));
  expect(domains).toHaveLength(2);
  expect(domains[0]).toEqual(domains[1]);
  expect(domains[0][1]).toBeGreaterThanOrEqual(70);
});

test("axes of radar are placed in their panel", async ({ page }) => {
  const [axes, regions] = await withChart(page, "facet_radar", chart => [
    chart.getChart().getAllComponents().filter(c => /^polarAxis/.test(c.type)).map(c => c.getLayoutStartPoint()),
    chart.getChart().getAllRegions().filter(r => /^chart_/.test(r.userId)).map(r => r.getLayoutStartPoint())
  ]);
  expect(axes).toHaveLength(4);
  expect(axes).toEqual([...regions, ...regions]);
  expect(regions[0]).not.toEqual(regions[1]);
});

test("player with a select menu", async ({ page }) => {
  expect(await displayed(page, "player_select", "y")).toEqual([1, 1]);
  await page.click("#player_select .ss-main");
  await page.locator(".ss-option").filter({ hasText: "u", visible: true }).first().click();
  await expect.poll(() => displayed(page, "player_select", "y")).toEqual([101, 101]);
});

test("several maps in the same page", async ({ page }) => {
  const shape = () => withChart(page, "map_square", chart => {
    const bounds = chart.getChart().getAllSeries()[0].getMarksWithoutRoot()
      .flatMap(m => m.getGraphics().map(g => g.AABBBounds))[0];
    return bounds.width() / bounds.height();
  });
  expect(await shape()).toBeLessThan(1.2);
  // updating the first map must not use the last one
  await withChart(page, "map_square", chart => {
    chart.updateSpec(Object.assign({}, chart.getSpec(), { padding: 30 }));
  });
  await page.waitForTimeout(1000);
  expect(await shape()).toBeLessThan(1.2);
});

test("lazy charts are drawn while scrolling", async ({ page }) => {
  const canvas = page.locator("#lazy canvas");
  await expect(canvas).toHaveCount(0);
  await page.evaluate(() => window.scrollTo(0, document.body.scrollHeight));
  await expect(canvas).not.toHaveCount(0);
  await expectDrawn(page);
});
