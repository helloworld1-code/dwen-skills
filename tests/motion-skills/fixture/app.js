const $ = (s) => document.querySelector(s);
const dialog = $("#dialog");

function openDialog() {
  dialog.hidden = false;
  requestAnimationFrame(() => dialog.classList.add("open"));
  $("#task").focus();
}

function closeDialog() {
  dialog.classList.remove("open");
  setTimeout(() => {
    dialog.hidden = true;
    $("#open").focus();
  }, 400);
}

$("#open").addEventListener("click", openDialog);
$("#close").addEventListener("click", closeDialog);
document.addEventListener("keydown", (e) => {
  if (e.key === "Escape" && !dialog.hidden) closeDialog();
  if (e.key === "e" && e.target.tagName !== "INPUT") {
    e.preventDefault();
    openDialog();
  }
});

document.querySelectorAll(".tab").forEach((tab) =>
  tab.addEventListener("click", () => {
    document.querySelectorAll(".tab").forEach((t) => t.classList.toggle("active", t === tab));
    ["today", "later"].forEach((id) => ($("#" + id).hidden = id !== tab.dataset.tab));
  })
);

$("#more").addEventListener("click", () => {
  const open = $("#details").classList.toggle("open");
  $("#more").setAttribute("aria-expanded", open);
});

$("#save").addEventListener("click", () => {
  $("#toast").textContent = "Saved";
  $("#toast").classList.add("show");
  setTimeout(() => $("#toast").classList.remove("show"), 2000);
});
