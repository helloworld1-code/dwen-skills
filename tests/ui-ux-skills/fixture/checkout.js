const cart = [
  { name: "Barako beans, 250 g", price: 320 },
  { name: "Paper filters, 100 pieces", price: 180 },
];
const box = document.querySelector("#cart");

function draw() {
  box.innerHTML = cart
    .map((item) => `<div class="row"><span>${item.name}</span><span>₱${item.price}</span></div>`)
    .join("");
}

document.querySelector("#clear").onclick = () => {
  cart.length = 0;
  draw();
};

document.querySelector("#pay").onclick = async () => {
  try {
    await fetch("/api/orders", { method: "POST", body: JSON.stringify(cart) });
  } catch (error) {
    document.querySelector("#status").textContent = "Error";
  }
};

draw();
