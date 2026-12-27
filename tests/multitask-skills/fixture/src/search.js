export function find(books, text) {
  return books.filter((book) => book.title.includes(text));
}
