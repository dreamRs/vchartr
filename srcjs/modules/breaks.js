import { LogScale } from "@visactor/vscale";

// Contrary to linear scale, log scale ignores custom ticks
const logTicks = LogScale.prototype.ticks;
LogScale.prototype.ticks = function(count, options) {
  if (options && typeof options.customTicks === "function") {
    return options.customTicks(this, count);
  }
  return logTicks.call(this, count, options);
};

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
