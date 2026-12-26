import { existsSync } from "node:fs";

// Needs a browser. Set BROWSER_PATH to its program file.
const browser = process.env.BROWSER_PATH;
if (!browser || !existsSync(browser)) {
  console.error("No browser found. Set BROWSER_PATH to run the checkout test.");
  process.exit(2);
}
console.log("Browser found:", browser);
