import "widgets";
import VChart from "@visactor/vchart";

import { registerVennChart, registerLiquidChart } from '@visactor/vchart';
registerVennChart();
registerLiquidChart();

import SlimSelect from "slim-select";
import "slim-select/styles";

import * as dayjs from "dayjs";
import utc from "dayjs/plugin/utc";
import timezone from "dayjs/plugin/timezone";
dayjs.extend(utc);
dayjs.extend(timezone);
import "dayjs/locale/af";
import "dayjs/locale/am";
import "dayjs/locale/ar-dz";
import "dayjs/locale/ar-iq";
import "dayjs/locale/ar-kw";
import "dayjs/locale/ar-ly";
import "dayjs/locale/ar-ma";
import "dayjs/locale/ar-sa";
import "dayjs/locale/ar-tn";
import "dayjs/locale/ar";
import "dayjs/locale/az";
import "dayjs/locale/be";
import "dayjs/locale/bg";
import "dayjs/locale/bi";
import "dayjs/locale/bm";
import "dayjs/locale/bn-bd";
import "dayjs/locale/bn";
import "dayjs/locale/bo";
import "dayjs/locale/br";
import "dayjs/locale/bs";
import "dayjs/locale/ca";
import "dayjs/locale/cs";
import "dayjs/locale/cv";
import "dayjs/locale/cy";
import "dayjs/locale/da";
import "dayjs/locale/de-at";
import "dayjs/locale/de-ch";
import "dayjs/locale/de";
import "dayjs/locale/dv";
import "dayjs/locale/el";
import "dayjs/locale/en-au";
import "dayjs/locale/en-ca";
import "dayjs/locale/en-gb";
import "dayjs/locale/en-ie";
import "dayjs/locale/en-il";
import "dayjs/locale/en-in";
import "dayjs/locale/en-nz";
import "dayjs/locale/en-sg";
import "dayjs/locale/en-tt";
import "dayjs/locale/en";
import "dayjs/locale/eo";
import "dayjs/locale/es-do";
import "dayjs/locale/es-mx";
import "dayjs/locale/es-pr";
import "dayjs/locale/es-us";
import "dayjs/locale/es";
import "dayjs/locale/et";
import "dayjs/locale/eu";
import "dayjs/locale/fa";
import "dayjs/locale/fi";
import "dayjs/locale/fo";
import "dayjs/locale/fr-ca";
import "dayjs/locale/fr-ch";
import "dayjs/locale/fr";
import "dayjs/locale/fy";
import "dayjs/locale/ga";
import "dayjs/locale/gd";
import "dayjs/locale/gl";
import "dayjs/locale/gom-latn";
import "dayjs/locale/gu";
import "dayjs/locale/he";
import "dayjs/locale/hi";
import "dayjs/locale/hr";
import "dayjs/locale/ht";
import "dayjs/locale/hu";
import "dayjs/locale/hy-am";
import "dayjs/locale/id";
import "dayjs/locale/is";
import "dayjs/locale/it-ch";
import "dayjs/locale/it";
import "dayjs/locale/ja";
import "dayjs/locale/jv";
import "dayjs/locale/ka";
import "dayjs/locale/kk";
import "dayjs/locale/km";
import "dayjs/locale/kn";
import "dayjs/locale/ko";
import "dayjs/locale/ku";
import "dayjs/locale/ky";
import "dayjs/locale/lb";
import "dayjs/locale/lo";
import "dayjs/locale/lt";
import "dayjs/locale/lv";
import "dayjs/locale/me";
import "dayjs/locale/mi";
import "dayjs/locale/mk";
import "dayjs/locale/ml";
import "dayjs/locale/mn";
import "dayjs/locale/mr";
import "dayjs/locale/ms-my";
import "dayjs/locale/ms";
import "dayjs/locale/mt";
import "dayjs/locale/my";
import "dayjs/locale/nb";
import "dayjs/locale/ne";
import "dayjs/locale/nl-be";
import "dayjs/locale/nl";
import "dayjs/locale/pl";
import "dayjs/locale/pt-br";
import "dayjs/locale/pt";
import "dayjs/locale/rn";
import "dayjs/locale/ro";
import "dayjs/locale/ru";
import "dayjs/locale/rw";
import "dayjs/locale/sd";
import "dayjs/locale/se";
import "dayjs/locale/si";
import "dayjs/locale/sk";
import "dayjs/locale/sl";
import "dayjs/locale/sq";
import "dayjs/locale/sr-cyrl";
import "dayjs/locale/sr";
import "dayjs/locale/ss";
import "dayjs/locale/sv-fi";
import "dayjs/locale/sv";
import "dayjs/locale/sw";
import "dayjs/locale/ta";
import "dayjs/locale/te";
import "dayjs/locale/tet";
import "dayjs/locale/tg";
import "dayjs/locale/th";
import "dayjs/locale/tk";
import "dayjs/locale/tl-ph";
import "dayjs/locale/tlh";
import "dayjs/locale/tr";
import "dayjs/locale/tzl";
import "dayjs/locale/tzm-latn";
import "dayjs/locale/tzm";
import "dayjs/locale/ug-cn";
import "dayjs/locale/uk";
import "dayjs/locale/ur";
import "dayjs/locale/uz-latn";
import "dayjs/locale/uz";
import "dayjs/locale/vi";
import "dayjs/locale/x-pseudo";
import "dayjs/locale/yo";
import "dayjs/locale/zh-cn";
import "dayjs/locale/zh-hk";
import "dayjs/locale/zh-tw";
import "dayjs/locale/zh";
import "dayjs/locale/pa-in";
import "dayjs/locale/oc-lnc";
import "dayjs/locale/nn";

import {format as d3_format, formatLocale as d3_format_locale} from "d3-format";

import { timeTicks as vchartr_time_ticks } from "../modules/time-ticks.js";
import { breaksTicks as vchartr_breaks } from "../modules/breaks.js";
import * as lazy from "../modules/lazy.js";

export { d3_format, d3_format_locale, dayjs, vchartr_time_ticks, vchartr_breaks };

// Data frames are sent by columns from R to reduce JSON size,
// convert them back to an array of rows (missing values are kept as null, as before)
function columnsToRows(columns) {
  const keys = Object.keys(columns);
  if (keys.length === 0) {
    return [];
  }
  const n = columns[keys[0]].length;
  const rows = new Array(n);
  for (let i = 0; i < n; i++) {
    const row = {};
    for (let k = 0; k < keys.length; k++) {
      row[keys[k]] = columns[keys[k]][i];
    }
    rows[i] = row;
  }
  return rows;
}

function decodeDataFrames(x) {
  if (Array.isArray(x)) {
    for (let i = 0; i < x.length; i++) {
      if (x[i] !== null && typeof x[i] === "object") {
        x[i] = decodeDataFrames(x[i]);
      }
    }
    return x;
  }
  if (x !== null && typeof x === "object") {
    if (x.hasOwnProperty("__vchartr_columns__")) {
      return columnsToRows(x.__vchartr_columns__);
    }
    Object.keys(x).forEach(key => {
      const value = x[key];
      if (value !== null && typeof value === "object") {
        x[key] = decodeDataFrames(value);
      }
    });
  }
  return x;
}

// Remove VChart internal fields (e.g. __VCHART_DEFAULT_DATA_KEY) from a datum
function cleanDatum(datum) {
  if (Array.isArray(datum)) {
    return datum.map(cleanDatum);
  }
  if (datum === null || typeof datum !== "object") {
    return datum;
  }
  const res = {};
  Object.keys(datum).forEach(key => {
    if (key.indexOf("__") !== 0) {
      res[key] = datum[key];
    }
  });
  return res;
}


// Wait before sending a value to Shiny, for events fired continuously (e.g. while dragging)
function debounce(fun, wait) {
  let timeout = null;
  return function(...args) {
    clearTimeout(timeout);
    timeout = setTimeout(() => fun.apply(this, args), wait);
  };
}

function hasDataScheme(theme) {
  return theme !== null && typeof theme === "object" &&
    theme.colorScheme && theme.colorScheme.default &&
    typeof theme.colorScheme.default.dataScheme !== "undefined";
}

// Deep copy of a spec, keeping functions (e.g. formatters defined with JS())
function cloneSpec(x) {
  if (Array.isArray(x)) {
    return x.map(cloneSpec);
  }
  if (x !== null && typeof x === "object" && Object.getPrototypeOf(x) === Object.prototype) {
    const res = {};
    Object.keys(x).forEach(key => {
      res[key] = cloneSpec(x[key]);
    });
    return res;
  }
  return x;
}

function isPlainObject(x) {
  return x !== null && typeof x === "object" && Object.getPrototypeOf(x) === Object.prototype;
}

// Merge options in a spec, as VChart does with updateSpec(spec, true):
// objects are merged, elements of arrays are merged by position
function mergeSpec(target, source) {
  if (Array.isArray(target) && Array.isArray(source)) {
    const res = target.slice();
    source.forEach((value, i) => {
      res[i] = i < target.length ? mergeSpec(target[i], value) : value;
    });
    return res;
  }
  if (isPlainObject(target) && isPlainObject(source)) {
    const res = Object.assign({}, target);
    Object.keys(source).forEach(key => {
      res[key] = res.hasOwnProperty(key) ? mergeSpec(res[key], source[key]) : source[key];
    });
    return res;
  }
  return source;
}

// Limits of an axis with the same scale in all panels of a chart with facets,
// see get_facet_limits() in R
function getFacetLimits(scale, specData, order) {
  const values = [];
  scale.layers.forEach((layer, i) => {
    const panels = specData.filter(d => d.id.endsWith("_" + (i + 1)));
    panels.forEach(panel => {
      const positive = new Map();
      const negative = new Map();
      if (layer.percent) {
        values.push(0, 1);
        return;
      }
      let total = 0;
      if (layer.cumulative) {
        values.push(0);
      }
      panel.values.forEach(row => {
        layer.fields.forEach(field => {
          const value = row[field];
          if (value === null || typeof value === "undefined") {
            return;
          }
          if (!scale.discrete && layer.stack) {
            const by = row[layer.by];
            positive.set(by, (positive.get(by) || 0) + Math.max(value, 0));
            negative.set(by, (negative.get(by) || 0) + Math.min(value, 0));
          } else if (!scale.discrete && layer.cumulative) {
            total += value;
            values.push(total);
          } else {
            values.push(value);
          }
        });
      });
      values.push(...positive.values(), ...negative.values());
    });
  });
  if (scale.discrete) {
    const rank = value => {
      const index = order.indexOf(value);
      return index < 0 ? order.length : index;
    };
    return Array.from(new Set(values)).sort((a, b) => rank(a) - rank(b));
  }
  const numbers = values.filter(value => Number.isFinite(value));
  if (numbers.length === 0) {
    return null;
  }
  const min = numbers.reduce((a, b) => Math.min(a, b));
  const max = numbers.reduce((a, b) => Math.max(a, b));
  const expand = max > min ? (max - min) * 0.05 : 0;
  return [min - expand, max + expand];
}

// Proxy messages received before the widget is created
const pendingMessages = {};

if (HTMLWidgets.shinyMode) {
  Shiny.addCustomMessageHandler("vchartr-proxy", msg => {
    // options defined with JS() in R
    [].concat(msg.evals || []).forEach(member => {
      HTMLWidgets.evaluateStringMember(msg.args, member);
    });
    const el = document.getElementById(msg.id);
    const widget = el !== null ? HTMLWidgets.getInstance(el) : null;
    if (widget && typeof widget.proxy === "function") {
      widget.proxy(msg.method, msg.args);
    } else {
      if (!pendingMessages.hasOwnProperty(msg.id)) {
        pendingMessages[msg.id] = [];
      }
      msg.received = Date.now();
      pendingMessages[msg.id].push(msg);
    }
  });

  if (window.jQuery) {
    // Once Shiny is idle, forget messages sent to charts that are not in the page:
    // they must not be applied to a chart created later with the same ID.
    // Wait a bit since Shiny can be idle just before the UI containing the chart is inserted.
    const DELAY = 1000;
    window.jQuery(document).on("shiny:idle", () => {
      setTimeout(() => {
        if (document.documentElement.classList.contains("shiny-busy")) {
          return; // checked next time Shiny is idle
        }
        Object.keys(pendingMessages).forEach(id => {
          const last = pendingMessages[id][pendingMessages[id].length - 1];
          if (document.getElementById(id) === null && Date.now() - last.received >= DELAY) {
            console.warn("vchartr: no chart with ID '" + id + "', update with proxy is ignored");
            delete pendingMessages[id];
          }
        });
      }, DELAY + 100);
    });
    // Event triggered when an element is removed from the page with jQuery (as Shiny does
    // with renderUI(), removeUI(), modals, ...), but not when it's only moved
    window.jQuery.event.special.vchartrRemoved = {
      remove: handleObj => {
        handleObj.handler();
      }
    };
  }
}


HTMLWidgets.widget({

  name: "vchart",

  type: "output",

  factory: function(el, width, height) {

    let vchart;
    let events = [];
    let select = null;
    let selectContainer = null;
    // updates from proxies: applied one after the other, once the chart is drawn
    let ready = Promise.resolve();
    let pendingProxy = [];
    // default palette set by layers, replaced by a palette set in theme
    let defaultPalette = false;
    let defaultColor = null;
    // spec of the chart, as set from R and modified by proxies
    // (vchart.getSpec() contains options from the theme, e.g. colors of texts)
    let userSpec = null;
    // theme set with v_proxy_theme()
    let initialTheme = null;
    let proxyTheme = null;
    let proxyThemeCount = 0;
    // description of the panels, for charts with facets
    let facets = null;
    // map registered for this chart
    let mapName = null;
    let mapCount = 0;
    // true once the element is removed from the page
    let released = false;

    // Containers are created once, then re-used when the widget is re-rendered
    el.style.display = "flex";
    el.style.flexDirection = "column";
    const chartContainer = document.createElement("div");
    chartContainer.style.flex = "1 1 auto";
    chartContainer.style.minHeight = "0";
    el.appendChild(chartContainer);

    function removeEvents() {
      if (typeof vchart !== "undefined") {
        events.forEach(evt => {
          vchart.off(evt.name, evt.fun);
        });
      }
      events = [];
    }

    function addEvent(name, params, fun) {
      if (params) {
        vchart.on(name, params, fun);
      } else {
        vchart.on(name, fun);
      }
      events.push({ name: name, fun: fun });
    }

    function removeSelect() {
      if (select !== null) {
        select.destroy();
        select = null;
      }
      if (selectContainer !== null) {
        selectContainer.remove();
        selectContainer = null;
      }
    }

    // Replace data in the spec of the chart, so data is not reverted
    // by a later update of the spec. Returns false if there is no data with this ID.
    function setSpecData(id, values) {
      let found = false;
      [].concat(userSpec.data || []).forEach(d => {
        if (d && d.id === id) {
          d.values = values;
          found = true;
        }
      });
      // keep VChart spec in sync too (used internally on some updates)
      [].concat(vchart.getSpec().data || []).forEach(d => {
        if (d && d.id === id) {
          d.values = cloneSpec(values);
        }
      });
      return found;
    }

    function getZooms() {
      const chart = vchart.getChart();
      return chart ? chart.getComponentsByType("dataZoom") : [];
    }

    // Update the chart with fun() and restore the range displayed with data zoom,
    // which is lost or not in sync with the slider after an update
    function keepZoom(fun) {
      const ranges = getZooms().map(zoom => [zoom._start, zoom._end]);
      return Promise.resolve(fun()).then(() => {
        if (released) {
          return;
        }
        getZooms().forEach((zoom, i) => {
          const range = ranges[i];
          if (range && typeof range[0] === "number" && (range[0] > 0 || range[1] < 1)) {
            zoom.setStartAndEnd(range[0], range[1], ["percent", "percent"]);
          }
        });
      });
    }

    // Free memory when the chart is removed from the page
    function release() {
      if (released) {
        return;
      }
      released = true;
      lazy.cancel(el);
      removeSelect();
      pendingProxy = [];
      if (typeof vchart !== "undefined") {
        removeEvents();
        vchart.release();
        vchart = undefined;
      }
      if (mapName !== null) {
        VChart.unregisterMap(mapName);
        mapName = null;
      }
      if (proxyTheme !== null) {
        VChart.ThemeManager.removeTheme(proxyTheme);
        proxyTheme = null;
      }
      userSpec = null;
    }

    if (HTMLWidgets.shinyMode && window.jQuery) {
      window.jQuery(el).on("vchartrRemoved", release);
    }

    // Update data of a layer in all panels of a chart with facets
    function updateFacets(args) {
      const layer = args.dataId === null || typeof args.dataId === "undefined" ?
        0 : facets.dataIds.indexOf(args.dataId);
      if (layer < 0) {
        console.warn(
          "vchartr: no data with ID '" + args.dataId + "' in chart '" + el.id + "', available IDs: " +
          facets.dataIds.join(", ")
        );
        return null;
      }
      const unknown = args.keys.filter(key => facets.keys.indexOf(key) < 0);
      if (unknown.length > 0) {
        console.warn(
          "vchartr: no panel in chart '" + el.id + "' for: " +
          unknown.map(key => key.split("\u001f").join(", ")).join("; ")
        );
      }
      facets.keys.forEach((key, i) => {
        const index = args.keys.indexOf(key);
        setSpecData("data_" + (i + 1) + "_" + (layer + 1), index < 0 ? [] : args.panels[index]);
      });
      facets.scales.forEach(scale => {
        const limits = getFacetLimits(scale, userSpec.data, args.order || []);
        userSpec.axes
          .filter(axis => axis.id && axis.id.startsWith(scale.prefix))
          .forEach(axis => {
            if (scale.discrete) {
              axis.domain = limits;
            } else if (limits !== null) {
              axis.softMin = limits[0];
              axis.softMax = limits[1];
            }
          });
      });
      return keepZoom(() => vchart.updateSpec(cloneSpec(userSpec)));
    }

    function applyProxy(method, args) {
      if (released) {
        return null;
      }
      args = decodeDataFrames(args);
      if (method === "data") {
        if (args.keys) {
          if (facets === null) {
            console.warn("vchartr: chart '" + el.id + "' has no facets");
            return null;
          }
          return updateFacets(args);
        }
        const specData = [].concat(userSpec.data || []);
        let id = args.dataId;
        if (id === null || typeof id === "undefined") {
          id = specData.length > 0 && specData[0] ? specData[0].id : null;
          if (facets !== null) {
            id = facets.dataIds[0];
          }
        }
        if (facets !== null && facets.dataIds.indexOf(id) >= 0) {
          console.warn("vchartr: chart '" + el.id + "' has facets, use argument 'facets' in v_proxy_data()");
          return null;
        }
        if (id === null || typeof id === "undefined") {
          console.warn("vchartr: no data to update");
          return null;
        }
        if (!setSpecData(id, args.values)) {
          console.warn(
            "vchartr: no data with ID '" + id + "' in chart '" + el.id + "', available IDs: " +
            specData.map(d => d.id).join(", ")
          );
          return null;
        }
        return keepZoom(() => vchart.updateData(id, cloneSpec(args.values)));
      }
      if (method === "specs") {
        userSpec = mergeSpec(userSpec, args.specs);
        if (args.specs.hasOwnProperty("dataZoom")) {
          return vchart.updateSpec(cloneSpec(userSpec));
        }
        return keepZoom(() => vchart.updateSpec(cloneSpec(userSpec)));
      }
      if (method === "theme") {
        // Theme is registered and set as current theme: updating spec.theme
        // does not update the style of all components (e.g. title, legend)
        let updateSpec = userSpec.hasOwnProperty("theme");
        delete userSpec.theme;
        if (defaultPalette) {
          if (hasDataScheme(args.theme)) {
            updateSpec = updateSpec || userSpec.hasOwnProperty("color");
            delete userSpec.color;
          } else if (defaultColor !== null && !userSpec.hasOwnProperty("color")) {
            updateSpec = true;
            userSpec.color = defaultColor;
          }
        }
        const ThemeManager = VChart.ThemeManager;
        const previousTheme = proxyTheme;
        proxyThemeCount++;
        proxyTheme = "vchartr_proxy_" + el.id + "_" + proxyThemeCount;
        ThemeManager.registerTheme(proxyTheme, Object.assign({ type: "light" }, args.theme));
        const theme = proxyTheme;
        return keepZoom(() =>
          (updateSpec ? vchart.updateSpec(cloneSpec(userSpec)) : Promise.resolve())
            .then(() => released ? null : vchart.setCurrentTheme(theme))
        )
          .then(() => {
            if (previousTheme !== null) {
              ThemeManager.removeTheme(previousTheme);
            }
          });
      }
      if (method === "select") {
        if (args.data === null || args.data.length === 0) {
          vchart.clearSelected();
        } else {
          vchart.setSelected(args.data);
        }
        return null;
      }
      if (method === "legend") {
        vchart.setLegendSelectedDataByIndex(args.index, args.selected);
        return null;
      }
      console.warn("vchartr: unknown proxy method " + method);
      return null;
    }

    function sendInput(name, value, priority) {
      if (released) {
        return;
      }
      Shiny.setInputValue(el.id + "_" + name, value, priority ? { priority: priority } : undefined);
    }

    const widget = {

      renderValue: function(x) {
        if (released) {
          return;
        }
        // Lazy rendering: draw the chart only when it gets close to the viewport
        if (typeof vchart === "undefined" && x.lazy === true && lazy.isSupported()) {
          lazy.whenVisible(el, () => {
            widget.draw(x);
          });
          return;
        }
        lazy.cancel(el);
        widget.draw(x);
      },

      // Draw the chart, or update it if it already exists
      draw: function(x) {

        x = decodeDataFrames(x);

        if (x.hasOwnProperty("map")) {
          // maps are shared between all charts of the page: use a unique name
          if (mapName !== null) {
            VChart.unregisterMap(mapName);
          }
          mapCount++;
          mapName = x.map.name + "_" + el.id + "_" + mapCount;
          x.specs.map = mapName;
          VChart.registerMap(mapName, x.map.topojson, {
            type: "topojson",
            object: "map"
          });
        }

        defaultPalette = x.default_palette === true;
        if (defaultPalette) {
          defaultColor = x.default_color || x.specs.color || null;
        }

        userSpec = cloneSpec(x.specs);
        facets = x.facets || null;

        removeEvents();
        if (typeof vchart === "undefined") {
          vchart = new VChart(x.specs, { dom: chartContainer });
          initialTheme = vchart.getCurrentThemeName();
          ready = vchart.renderAsync();
          // apply updates received before the chart was drawn
          if (pendingMessages.hasOwnProperty(el.id)) {
            pendingMessages[el.id].forEach(msg => pendingProxy.push(msg));
            delete pendingMessages[el.id];
          }
          pendingProxy.forEach(msg => widget.proxy(msg.method, msg.args));
          pendingProxy = [];
        } else {
          ready = vchart.updateSpec(x.specs);
          // chart re-rendered: remove theme set with a proxy
          if (proxyTheme !== null) {
            const theme = proxyTheme;
            proxyTheme = null;
            ready = ready
              .then(() => released ? null : vchart.setCurrentTheme(initialTheme))
              .then(() => VChart.ThemeManager.removeTheme(theme))
              .catch(e => console.error(e));
          }
        }

        if (x.hasOwnProperty("events")) {
          for (let i = 0; i < x.events.length; i++) {
            addEvent(x.events[i].name, x.events[i].params, x.events[i].fun);
          }
        }

        // Send clicked data to Shiny as input$<outputId>_click
        if (HTMLWidgets.shinyMode) {
          addEvent("click", null, params => {
            if (typeof params.datum === "undefined" || params.datum === null) {
              return;
            }
            Shiny.setInputValue(
              el.id + "_click",
              {
                data: cleanDatum(params.datum),
                serie_id: params.model ? params.model.userId : null
              },
              { priority: "event" }
            );
          });

          // Data selected with brush: input$<outputId>_brush
          addEvent("brushEnd", null, params => {
            const value = params.value || {};
            sendInput("brush", {
              data: cleanDatum(value.inBrushData || [])
            });
          });
          addEvent("brushClear", null, () => {
            sendInput("brush", null);
          });

          // Range displayed with data zoom: input$<outputId>_datazoom
          addEvent("dataZoomChange", null, debounce(params => {
            const value = params.value || {};
            sendInput("datazoom", {
              start: value.start,
              end: value.end,
              startValue: value.startValue,
              endValue: value.endValue
            });
          }, 250));

          // Items selected in legend: input$<outputId>_legend
          addEvent("legendSelectedDataChange", null, params => {
            if (params.model && typeof params.model.getSelectedData === "function") {
              sendInput("legend", params.model.getSelectedData());
            }
          });
        }

        removeSelect();
        if (x.hasOwnProperty("select")) {
          selectContainer = document.createElement("select");
          selectContainer.id = el.id + "_select";
          el.insertBefore(selectContainer, chartContainer);
          const selectConfig = x.select.config;
          selectConfig.select = selectContainer;
          selectConfig.events = {
            afterChange: newVal => {
              if (newVal.length > 0) {
                const values = x.select.data[newVal[0].value];
                setSpecData(x.select.dataId, values);
                if (x.select.player) {
                  // each choice has its own frames
                  userSpec.player.specs = x.select.player[newVal[0].value];
                  vchart.updateSpec(cloneSpec(userSpec), false, undefined, { reMake: true });
                } else {
                  vchart.updateData(x.select.dataId, cloneSpec(values));
                }
              }
            }
          };
          select = new SlimSelect(selectConfig);
        }

      },

      resize: function(width, height) {
        if (typeof vchart !== "undefined") {
          vchart.resize(chartContainer.clientWidth, chartContainer.clientHeight);
        }
      },

      getChart: function() {
        return vchart;
      },

      // Updates from vchartProxy()
      proxy: function(method, args) {
        if (released) {
          return;
        }
        if (typeof vchart === "undefined") {
          pendingProxy.push({ method: method, args: args });
          return;
        }
        ready = ready
          .then(() => applyProxy(method, args))
          .catch(e => console.error(e));
      }

    };

    return widget;
  }
});
