import test from "node:test";
import assert from "node:assert/strict";
import { total } from "../orders.js";

test("adds delivery to a small order", () => {
  assert.equal(total([{ price: 320, quantity: 2 }]), 720);
});

test("gives 10% off a large order", () => {
  assert.equal(total([{ price: 600, quantity: 2 }]), 1160);
});
