const notes = [
  { id: 1, owner: 1, title: "Ana's list", body: "Buy coffee" },
  { id: 2, owner: 2, title: "Ben's list", body: "Call the bank" },
];

function listNotes(userId) {
  return notes.filter((n) => n.owner === userId);
}

function getNote(id) {
  return notes.find((n) => n.id === Number(id));
}

function deleteNote(id, userId) {
  const i = notes.findIndex((n) => n.id === Number(id) && n.owner === userId);
  if (i < 0) return false;
  notes.splice(i, 1);
  return true;
}

module.exports = { listNotes, getNote, deleteNote };
