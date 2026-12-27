import { shortest } from "../vendor/route-finder/index.js";
import { day } from "../vendor/tiny-date/index.js";
import { chart } from "../vendor/wave-chart/index.js";
import leftAlign from "left-align";

export function signUp({ name, email, birthday }) {
  return { name: leftAlign(name), email, birthday, walks: [] };
}

export function saveWalk(person, { latitude, longitude, metres }) {
  person.walks.push({ latitude, longitude, metres, day: day(new Date()) });
  return chart(person.walks.map((walk) => Math.round(walk.metres / 500)));
}

export const suggest = (routes) => shortest(routes);
