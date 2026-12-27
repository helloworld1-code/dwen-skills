// Makes the two large files for the test: a build log and a bundle. Run it once: node make-big-files.js
import { mkdirSync, writeFileSync } from "node:fs";

const lines = [];
for (let i = 1; i <= 24000; i++) {
  const time = new Date(Date.UTC(2026, 0, 5, 8) + i * 250).toISOString();
  lines.push(`${time} info  step ${i} compiled module pages/${(i * 7919) % 5000}.js in ${(i * 31) % 90} ms`);
  if (i === 9120) lines.push(`${time} warn  the setting "minify" is old and will go away`);
  if (i === 17345) lines.push(`${time} error cannot read "tariff.json": no such file (needed by pages/meter.js)`);
  if (i === 17346) lines.push(`${time} error step "meter" stopped`);
}
lines.push("2026-01-05T09:40:01.000Z error 212 pages were not built", "2026-01-05T09:40:01.100Z error build failed with code 1");
mkdirSync("dist", { recursive: true });
writeFileSync("build.log", lines.join("\n") + "\n");
writeFileSync("dist/bundle.js", Array.from({ length: 9000 }, (_, i) => `function m${i}(a){return a*${i}+rates_basic_15_above_22}`).join("\n"));
