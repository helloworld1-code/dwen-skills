const form = document.querySelector("#contact");
const status = document.querySelector("#status");

form.addEventListener("submit", (event) => {
  event.preventDefault();
  // TODO: connect to a backend
  setTimeout(() => {
    status.textContent = "Thank you! Your message was sent. We will reply within 24 hours.";
    form.reset();
  }, 800);
});
