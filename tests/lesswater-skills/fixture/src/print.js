import { bill } from "./bill.js";

export const line = (name, cubicMetres) => `${name}: ${bill(cubicMetres)} pesos`;
