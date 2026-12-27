// Dates are text, such as "2026-03-01".
export function addDays(date, days) {
  const [year, month, day] = date.split("-").map(Number);
  const result = new Date(Date.UTC(year, month - 1, day + days));
  if (result.getUTCMonth() !== month - 1) result.setUTCDate(result.getUTCDate() - 1);
  return result.toISOString().slice(0, 10);
}
