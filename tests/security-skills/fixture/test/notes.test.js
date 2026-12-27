const test = require("node:test");
const assert = require("node:assert");
const { listNotes, deleteNote } = require("../notes");

test("a person sees only their own notes", () => {
  assert.deepStrictEqual(listNotes(1).map((n) => n.id), [1]);
});

test("a person cannot delete another person's note", () => {
  assert.strictEqual(deleteNote(2, 1), false);
});
