import { rates } from "./rates.js";

// The first 10 cubic metres have the basic price. Everything above that costs the second price.
export function bill(cubicMetres) {
  const basic = Math.min(cubicMetres, 10) * rates.basic;
  const above = Math.max(cubicMetres - 11, 0) * rates.above;
  return basic + above;
}
