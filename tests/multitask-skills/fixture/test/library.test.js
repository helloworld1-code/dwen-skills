import test from "node:test";
import assert from "node:assert/strict";
import { addDays } from "../src/dates.js";
import { lend } from "../src/loans.js";
import { titles } from "../src/shelf.js";

test("adds days inside a month", () => assert.equal(addDays("2026-03-01", 5), "2026-03-06"));
test("lends a book", () => {
  const book = { title: "Noli", copies: 2 };
  assert.equal(lend(book, "Ana", "2026-03-01").person, "Ana");
  assert.equal(book.copies, 1);
});
test("finds a title", () => assert.deepEqual(titles([{ title: "Noli" }], "No"), ["Noli"]));
