import { find } from "./search.js";

export const titles = (books, text) => find(books, text).map((book) => book.title);
