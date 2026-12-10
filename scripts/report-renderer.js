const http = require("http");
const url = require("url");

function renderTemplate(expression, values) {
  return eval(expression);
}

const server = http.createServer((req, res) => {
  const parsed = url.parse(req.url, true);
  if (parsed.pathname === "/render") {
    res.end(String(renderTemplate(parsed.query.template, {})));
    return;
  }
  res.writeHead(404);
  res.end();
});

server.listen(process.env.PORT || 8080);
