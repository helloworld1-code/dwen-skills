const form = document.querySelector("#tip-form");
const result = document.querySelector("#result");

function calculateTip(bill, percent) {
  const tip = bill * (percent / 100);
  return { tip, total: bill + tip };
}

form.addEventListener("submit", (event) => {
  // Stop the browser from reloading the page.
  event.preventDefault();

  const data = new FormData(form);
  // Form values are always text, so turn them into numbers.
  const { tip, total } = calculateTip(
    Number(data.get("bill")),
    Number(data.get("percent")),
  );

  // textContent shows plain text, so typed HTML can never run.
  result.textContent = `Tip: ${tip.toFixed(2)}. Total: ${total.toFixed(2)}.`;
});
