const { expect } = require("@playwright/test");
const path = require("path");

// Collect JavaScript errors and warnings of the page
function watchErrors(page) {
  const errors = [];
  page.on("pageerror", e => errors.push(String(e)));
  page.on("console", msg => {
    if (msg.type() !== "error" && msg.type() !== "warning") return;
    // not related to charts: missing icon in Shiny apps, and pixels read by expectDrawn()
    if (msg.location().url.endsWith("favicon.ico") || msg.text().includes("willReadFrequently")) return;
    errors.push(msg.text());
  });
  return errors;
}

function pageUrl(name) {
  return "file://" + path.join(__dirname, "pages", name + ".html").replace(/\\/g, "/");
}

// Evaluate a function with the VChart instance of a chart
function withChart(page, id, fun, arg) {
  return page.evaluate(
    ([id, code, arg]) => {
      const chart = HTMLWidgets.getInstance(document.getElementById(id)).getChart();
      return eval("(" + code + ")")(chart, arg);
    },
    [id, fun.toString(), arg]
  );
}

// Values displayed in the first serie
function displayed(page, id, field) {
  return withChart(page, id, (chart, field) =>
    chart.getChart().getAllSeries()[0].getViewData().latestData.map(d => d[field]), field);
}

// Is there something drawn in each chart?
async function expectDrawn(page) {
  await expect.poll(() => page.evaluate(() =>
    Array.from(document.querySelectorAll(".vchart"))
      .map((el, i) => {
        const drawn = Array.from(el.querySelectorAll("canvas")).some(canvas => {
          if (canvas.width === 0 || canvas.height === 0) return false;
          const pixels = canvas.getContext("2d").getImageData(0, 0, canvas.width, canvas.height).data;
          let n = 0;
          for (let j = 0; j < pixels.length; j += 4) {
            const white = pixels[j] > 250 && pixels[j + 1] > 250 && pixels[j + 2] > 250;
            if (pixels[j + 3] > 0 && !white) n++;
          }
          return n > 50;
        });
        return drawn ? null : (el.id || "chart") + " (" + (i + 1) + ")";
      })
      .filter(x => x !== null)
  ), { message: "charts not drawn", timeout: 15000 }).toEqual([]);
}

module.exports = { watchErrors, pageUrl, withChart, displayed, expectDrawn };
