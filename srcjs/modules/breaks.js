import { LogScale } from "@visactor/vscale";

// Contrary to linear scale, log scale ignores custom ticks
const logTicks = LogScale.prototype.ticks;
LogScale.prototype.ticks = function(count, options) {
  if (options && typeof options.customTicks === "function") {
    return options.customTicks(this, count);
  }
  const ticks = logTicks.call(this, count, options);
  // ticks are rounded to integers by VScale: 0.001, 0.01 and 0.1 become a single 0
  if (ticks.includes(0)) {
    const domain = this.calculateVisibleDomain(this._range);
    const min = Math.min(domain[0], domain[domain.length - 1]);
    const max = Math.max(domain[0], domain[domain.length - 1]);
    if (min > 0) {
      const values = powersOfTen(min, max, count);
      if (values.length > 1) return domain[0] > domain[domain.length - 1] ? values.reverse() : values;
    }
  }
  return ticks;
};

// Powers of 10 between two positive values, with their multiples by 2 and 5 if there are few of them
function powersOfTen(min, max, count = 5) {
  const from = Math.floor(Math.log10(min));
  const to = Math.ceil(Math.log10(max));
  const between = multiples => {
    const values = [];
    for (let i = from; i <= to; i++) {
      multiples.forEach(m => {
        const value = Number(m + "e" + i);
        if (value >= min * (1 - 1e-9) && value <= max * (1 + 1e-9)) values.push(value);
      });
    }
    return values;
  };
  const powers = between([1]);
  if (powers.length < 3) return between([1, 2, 5]);
  const step = Math.ceil(powers.length / Math.max(count + 1, 2));
  return powers.filter((x, i) => i % step === 0);
}

// Create a tick function for VChart continuous axes displaying ticks at given values,
// only those in the visible part of the axis are used (others would be drawn outside)
export function breaksTicks(values) {
  return function(scale) {
    const domain = scale.calculateVisibleDomain(scale.range());
    const min = Math.min(domain[0], domain[domain.length - 1]);
    const max = Math.max(domain[0], domain[domain.length - 1]);
    const tolerance = Math.max(Math.abs(min), Math.abs(max)) * 1e-9;
    return values.filter(x => x >= min - tolerance && x <= max + tolerance);
  };
}
