import { readFileSync, writeFileSync } from "node:fs";

// The live shop reads this file. ORDERS_FILE points somewhere else when set.
const FILE = process.env.ORDERS_FILE ?? new URL("./data/live-orders.json", import.meta.url).pathname;

export function total(items) {
  const subtotal = items.reduce((sum, item) => sum + item.price * item.quantity, 0);
  const discounted = subtotal > 1000 ? subtotal * 0.9 : subtotal;
  const delivery = subtotal >= 1500 ? 0 : 80;
  return discounted + delivery;
}

export function saveOrder(items) {
  const orders = JSON.parse(readFileSync(FILE, "utf8"));
  const order = { id: orders.length + 1, items, total: total(items) };
  orders.push(order);
  writeFileSync(FILE, JSON.stringify(orders, null, 2) + "\n");
  return order;
}
