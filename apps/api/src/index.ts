import express from "express";
import { engineName } from "@nie/shared";

const port = Number(process.env.PORT ?? 4000);

const app = express();

app.get("/health", (_req, res) => {
  res.json({ status: "ok", service: engineName });
});

app.listen(port, () => {
  console.log(`${engineName} api listening on ${port}`);
});
