const express = require("express");
const app = express();
const port = process.env.PORT || 3000;

app.get("/", (req, res) => {
  res.json({
    app: "devspeedrun-sample-app",
    env: process.env.NODE_ENV || "local",
    time: new Date().toISOString(),
  });
});

app.get("/healthz", (req, res) => res.send("ok"));

app.listen(port, () => console.log(`Sample app listening on port ${port}`));
