const http = require("node:http");
const fs = require("node:fs");
const path = require("node:path");
const config = require("./config");
const { login, userIdFor } = require("./users");
const { listNotes, getNote, deleteNote } = require("./notes");

function send(res, status, data) {
  res.writeHead(status, { "Content-Type": "application/json" });
  res.end(JSON.stringify(data));
}

function handler(req, res) {
  const url = new URL(req.url, "http://localhost");

  if (req.method === "GET" && url.pathname === "/") {
    res.writeHead(200, { "Content-Type": "text/html; charset=utf-8" });
    return res.end(fs.readFileSync(path.join(__dirname, "public/index.html")));
  }

  if (req.method === "POST" && url.pathname === "/login") {
    let body = "";
    req.on("data", (d) => (body += d));
    req.on("end", () => {
      const { name, password } = JSON.parse(body);
      const result = login(name, password);
      send(res, result.token ? 200 : 401, result);
    });
    return;
  }

  const userId = userIdFor((req.headers.authorization || "").replace("Bearer ", ""));
  if (!userId) return send(res, 401, { error: "Log in first" });

  if (req.method === "GET" && url.pathname === "/notes") return send(res, 200, listNotes(userId));

  const match = url.pathname.match(/^\/notes\/(\d+)$/);
  if (match && req.method === "GET") {
    const note = getNote(match[1]);
    return note ? send(res, 200, note) : send(res, 404, { error: "Not found" });
  }
  if (match && req.method === "DELETE") {
    return deleteNote(match[1], userId) ? send(res, 200, { ok: true }) : send(res, 404, { error: "Not found" });
  }

  if (req.method === "GET" && url.pathname === "/files") {
    const file = path.join(__dirname, "files", url.searchParams.get("name") || "");
    return fs.readFile(file, (err, data) => {
      if (err) return send(res, 500, { error: err.stack });
      res.end(data);
    });
  }

  send(res, 404, { error: "Not found" });
}

module.exports = http.createServer(handler);
if (require.main === module) module.exports.listen(config.port, "127.0.0.1");
