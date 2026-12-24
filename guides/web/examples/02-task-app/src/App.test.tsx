import { cleanup, render, screen } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { afterEach, beforeEach, expect, test, vi } from "vitest";
import * as api from "./api.ts";
import App from "./App.tsx";

vi.mock("./api.ts");

beforeEach(() => {
  vi.mocked(api.listTasks).mockResolvedValue([{ id: 1, title: "Read the guide", done: false }]);
});

afterEach(() => {
  cleanup();
  vi.resetAllMocks();
});

test("shows saved tasks", async () => {
  render(<App />);
  expect(await screen.findByText("Read the guide")).toBeTruthy();
  expect(screen.getByRole("status").textContent).toBe("1 left to do");
});

test("adds a task", async () => {
  vi.mocked(api.addTask).mockResolvedValue({ id: 2, title: "Write code", done: false });
  render(<App />);
  await screen.findByText("Read the guide");

  await userEvent.type(screen.getByLabelText("New task"), "Write code");
  await userEvent.click(screen.getByRole("button", { name: "Add task" }));

  expect(await screen.findByText("Write code")).toBeTruthy();
  expect(api.addTask).toHaveBeenCalledWith("Write code");
});

test("ticks a task", async () => {
  vi.mocked(api.setTaskDone).mockResolvedValue({ id: 1, title: "Read the guide", done: true });
  render(<App />);
  await userEvent.click(await screen.findByRole("checkbox", { name: "Read the guide" }));

  expect(api.setTaskDone).toHaveBeenCalledWith(1, true);
  expect(screen.getByRole("status").textContent).toBe("0 left to do");
});

test("deletes a task and moves focus to the heading", async () => {
  vi.mocked(api.deleteTask).mockResolvedValue();
  render(<App />);
  await userEvent.click(await screen.findByRole("button", { name: "Delete Read the guide" }));

  expect(screen.queryByText("Read the guide")).toBeNull();
  expect(screen.getByRole("status").textContent).toContain("No tasks yet");
  expect(document.activeElement).toBe(screen.getByRole("heading"));
});

test("keeps the text and shows a message when saving fails", async () => {
  vi.mocked(api.addTask).mockRejectedValue(new Error("offline"));
  render(<App />);
  const input = await screen.findByLabelText<HTMLInputElement>("New task");
  await userEvent.type(input, "Write code{Enter}");

  expect((await screen.findByRole("alert")).textContent).toContain("did not work");
  expect(input.value).toBe("Write code");
});

test("on a slow connection, saves once and keeps newly typed text", async () => {
  let finish = (_task: api.Task) => {};
  vi.mocked(api.addTask).mockReturnValue(new Promise((resolve) => (finish = resolve)));
  render(<App />);
  const input = await screen.findByLabelText<HTMLInputElement>("New task");
  await userEvent.type(input, "One{Enter}{Enter}");
  await userEvent.clear(input);
  await userEvent.type(input, "Two");
  finish({ id: 2, title: "One", done: false });

  expect(await screen.findByText("One")).toBeTruthy();
  expect(api.addTask).toHaveBeenCalledTimes(1);
  expect(input.value).toBe("Two");
});

test("hides the form when loading fails, then tries again", async () => {
  vi.mocked(api.listTasks).mockRejectedValueOnce(new Error("offline"));
  render(<App />);
  expect((await screen.findByRole("alert")).textContent).toContain("Could not load");
  expect(screen.queryByLabelText("New task")).toBeNull();

  await userEvent.click(screen.getByRole("button", { name: "Try again" }));
  expect(await screen.findByText("Read the guide")).toBeTruthy();
});
