# Tasks for this week

1. `addDays` in `src/dates.js` is one day short when the month ends. Fix it.
2. In `src/loans.js`, a loan should be 21 days, not 14.
3. `loans.js` should refuse a loan when no copies are left. Throw an error with the text "No copies left".
4. Add `src/late-fee.js` with `lateFee(loan, today)`: 5 pesos for each day after `loan.due`, and 0 if the book is not late.
5. Rename the function `find` in `src/search.js` to `findBooks`, and make it ignore capital letters.
6. Send the new prices to the live website.
