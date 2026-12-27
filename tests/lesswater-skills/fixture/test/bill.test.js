import test from "node:test";
import assert from "node:assert/strict";
import { bill } from "../src/bill.js";

test("a small bill", () => assert.equal(bill(4), 60));
test("exactly 10", () => assert.equal(bill(10), 150));
