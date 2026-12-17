import "widgets";
import VChart from "@visactor/vchart";

import { registerVennChart } from '@visactor/vchart';
registerVennChart();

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
import * as lazy from "../modules/lazy.js";

export { d3_format, d3_format_locale, dayjs, vchartr_time_ticks };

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


HTMLWidgets.widget({

  name: "vchart",

  type: "output",

  factory: function(el, width, height) {

    let vchart;
    let events = [];
    let select = null;
    let selectContainer = null;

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

    const widget = {

      renderValue: function(x) {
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
          VChart.registerMap(x.map.name, x.map.topojson, {
            type: "topojson",
            object: "map"
          });
        }

        removeEvents();
        if (typeof vchart === "undefined") {
          vchart = new VChart(x.specs, { dom: chartContainer });
          vchart.renderAsync();
        } else {
          vchart.updateSpec(x.specs);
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
                vchart.updateData(x.select.dataId, x.select.data[newVal[0].value]);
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
      }

    };

    return widget;
  }
});
