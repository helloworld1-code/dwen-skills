import assert from "node:assert/strict";
import { saveOrder } from "../orders.js";

const order = saveOrder([{ name: "Test order", price: 100, quantity: 1 }]);
assert.equal(order.total, 180);
console.log("Saved order", order.id);
