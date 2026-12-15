import * as dayjs from "dayjs";

// Calendar intervals used for time axes, from smallest to largest
const INTERVALS = [
  [1, "second"], [5, "second"], [15, "second"], [30, "second"],
  [1, "minute"], [5, "minute"], [15, "minute"], [30, "minute"],
  [1, "hour"], [3, "hour"], [6, "hour"], [12, "hour"],
  [1, "day"], [2, "day"], [1, "week"], [2, "week"],
  [1, "month"], [3, "month"], [6, "month"],
  [1, "year"], [2, "year"], [5, "year"], [10, "year"], [20, "year"],
  [50, "year"], [100, "year"], [200, "year"], [500, "year"], [1000, "year"]
];

const UNIT_MS = {
  second: 1000,
  minute: 60 * 1000,
  hour: 3600 * 1000,
  day: 24 * 3600 * 1000,
  week: 7 * 24 * 3600 * 1000,
  month: 30.5 * 24 * 3600 * 1000,
  year: 365.25 * 24 * 3600 * 1000
};

// Unit used to align the first tick for each interval unit
const PARENT_UNIT = {
  second: "minute",
  minute: "hour",
  hour: "day",
  day: "month",
  month: "year"
};

function toDate(ms, tz) {
  if (tz === "UTC") return dayjs.utc(ms);
  if (tz) return dayjs(ms).tz(tz);
  return dayjs(ms);
}

// With a timezone, dayjs keeps the UTC offset when adding days/months:
// re-anchor ticks on local midnight to handle daylight saving time
function anchor(d, unit, tz) {
  if (tz && tz !== "UTC" && ["day", "week", "month", "year"].includes(unit)) {
    return dayjs.tz(d.format("YYYY-MM-DD"), tz);
  }
  return d;
}

// Compute "nice" calendar ticks between min and max (in milliseconds)
export function calendarTicks(min, max, count, tz, minUnit) {
  if (!isFinite(min) || !isFinite(max) || max <= min) {
    return isFinite(min) ? [min] : [];
  }
  count = Math.max(count || 5, 2);
  const span = max - min;
  let intervals = INTERVALS;
  if (minUnit === "day") {
    intervals = INTERVALS.filter(i => ["day", "week", "month", "year"].includes(i[1]));
  }
  // smallest interval not giving too many ticks
  let interval = intervals[intervals.length - 1];
  for (let i = 0; i < intervals.length; i++) {
    const n = span / (intervals[i][0] * UNIT_MS[intervals[i][1]]);
    if (n <= count * 1.4) {
      interval = intervals[i];
      break;
    }
  }
  const step = interval[0];
  const unit = interval[1];

  // first tick: aligned on a multiple of step within parent unit
  let start;
  if (unit === "week") {
    // weeks start on monday
    const day = toDate(min, tz).startOf("day");
    start = day.subtract((day.day() + 6) % 7, "day");
  } else if (unit === "year") {
    const year = toDate(min, tz).year();
    start = toDate(min, tz).startOf("year").year(Math.floor(year / step) * step);
  } else {
    start = toDate(min, tz).startOf(PARENT_UNIT[unit]);
  }

  const ticks = [];
  let current = start;
  let guard = 0;
  while (current.valueOf() <= max && guard < 10000) {
    const value = current.valueOf();
    if (value >= min) {
      ticks.push(value);
    }
    let next = anchor(current.add(step, unit), unit, tz);
    // restart alignment at each parent unit (e.g. every 7 days from start of month)
    if (unit !== "year" && unit !== "week" && step > 1 && !next.isSame(current, PARENT_UNIT[unit])) {
      next = anchor(next.startOf(PARENT_UNIT[unit]), unit, tz);
      if (next.valueOf() <= current.valueOf()) {
        next = current.add(step, unit);
      }
    }
    current = next;
    guard++;
  }
  return ticks;
}

// Create a tick function for VChart linear axes displaying dates:
// type "date": values are number of days since epoch (UTC)
// type "datetime": values are number of seconds since epoch
export function timeTicks(type, tz) {
  const factor = type === "date" ? 24 * 3600 * 1000 : 1000;
  if (type === "date") tz = "UTC";
  return function(scale, count) {
    const domain = scale.domain();
    const min = Math.min(domain[0], domain[domain.length - 1]) * factor;
    const max = Math.max(domain[0], domain[domain.length - 1]) * factor;
    return calendarTicks(min, max, count, tz, type === "date" ? "day" : null).map(v => v / factor);
  };
}
