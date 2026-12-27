import { addDays } from "./dates.js";

export function lend(book, person, today) {
  book.copies -= 1;
  return { book: book.title, person, due: addDays(today, 14) };
}
