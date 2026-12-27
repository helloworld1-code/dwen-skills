const crypto = require("node:crypto");

function hash(password, salt) {
  return crypto.scryptSync(password, salt, 64).toString("hex");
}

const users = [
  { id: 1, name: "ana", salt: "a1", hash: hash("ana-demo-password", "a1") },
  { id: 2, name: "ben", salt: "b2", hash: hash("ben-demo-password", "b2") },
];
const sessions = new Map();

function login(name, password) {
  const user = users.find((u) => u.name === name);
  if (!user) return { error: "No account with that name" };
  if (hash(password, user.salt) !== user.hash) return { error: "Wrong password" };
  const token = crypto.randomBytes(32).toString("hex");
  sessions.set(token, user.id);
  return { token };
}

module.exports = { login, userIdFor: (token) => sessions.get(token) };
