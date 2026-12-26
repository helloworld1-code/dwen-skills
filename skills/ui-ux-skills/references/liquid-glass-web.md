# Liquid Glass for the web

Read this when the user asks for glass, glassmorphism or Liquid Glass on a web page, or when a page already uses `backdrop-filter`.

Contents: [Blur and refraction](#blur-and-refraction) · [Where to use it](#where-to-use-it) · [Build it in three layers](#build-it-in-three-layers) · [A lens shaped to the element](#a-lens-shaped-to-the-element) · [Mistakes to check for](#mistakes-to-check-for) · [Browser support](#browser-support) · [Finish check](#finish-check)

## Blur and refraction

- Blur averages pixels. Refraction moves them. No blur value bends an edge.
- The named CSS functions for `backdrop-filter` (`blur()`, `saturate()` and the others) never move pixels.
- Bending needs an SVG filter with `feDisplacementMap`, used through `backdrop-filter: url(#id)`. At the last check only Chromium browsers drew it.

So blur is the design. Bending is an extra that some visitors see.

## Where to use it

Use glass on controls that float above content: navigation, toolbars, menus, sheets and player controls. Keep it off long text and content blocks. Do not stack glass on glass. Glass over one flat colour looks like a grey box, so use a plain surface there.

## Build it in three layers

Each layer must work without the next one.

```html
<svg width="0" height="0" aria-hidden="true" style="position:absolute">
  <filter id="glass-ripple" x="-10%" y="-10%" width="120%" height="120%"
          color-interpolation-filters="sRGB">
    <feTurbulence type="fractalNoise" baseFrequency="0.015" numOctaves="2" result="noise"/>
    <feGaussianBlur in="noise" stdDeviation="1.4" result="smooth"/>
    <feDisplacementMap in="SourceGraphic" in2="smooth" scale="25"
                       xChannelSelector="R" yChannelSelector="G"/>
  </filter>
</svg>
```

```css
/* 1. Solid surface: always readable. */
.glass {
  background: #1c1f26;
  color: #fff;
  border: 1px solid rgb(255 255 255 / 0.25);
}

/* 2. Blur, with a dark tint that protects the text. */
@supports (backdrop-filter: blur(1px)) or (-webkit-backdrop-filter: blur(1px)) {
  .glass {
    background: rgb(20 24 32 / 0.6);
    -webkit-backdrop-filter: blur(14px) saturate(180%);
    backdrop-filter: blur(14px) saturate(180%);
  }
}

/* 3. Bending, only where the script below turned it on. */
html[data-glass="svg"] .glass {
  backdrop-filter: url(#glass-ripple) blur(4px) saturate(180%);
}

/* The visitor's settings win. Keep this last. */
@media (prefers-reduced-transparency: reduce), (prefers-contrast: more) {
  .glass,
  html[data-glass="svg"] .glass {
    background: #1c1f26;
    -webkit-backdrop-filter: none;
    backdrop-filter: none;
  }
}
```

```js
// @supports is not enough: a browser can accept the rule and draw nothing.
const isChromium = navigator.userAgentData?.brands.some((b) => b.brand === "Chromium") ?? false;
if (isChromium && document.querySelector("#glass-ripple")) {
  document.documentElement.dataset.glass = "svg";
}
```

`navigator.userAgentData` exists only on HTTPS pages and localhost. Elsewhere the page stays on layer 2, which is the safe result.

The noise filter looks like rippled water. For a clean edge, use the lens below.

If the product has a transparency setting, let it change two CSS variables, one for tint and one for blur. Set a lowest tint at which text still passes the contrast check.

## A lens shaped to the element

Use this for small signature controls such as a pill or a round button. Avoid it on large panels.

1. Describe the glass edge as a height curve, from the outer rim to the flat middle. A squircle curve gives a soft transition. A concave curve pushes light outside the shape, so avoid it.
2. For steps along that curve, use Snell's law (air 1, glass about 1.5) to find how far light shifts. The shift is largest near the rim, but it has a limit: about 1.1 times the glass depth at that point. Cap it lower only if the edge looks too strong. About 30 px suited a 36 px rim in the author's tests.
3. Turn the curve around the shape. Divide each shift by the largest one, multiply by 127 and add 128. Sideways goes to red, up and down to green, and 128 means no shift. Save it as an image, and keep the largest shift in pixels for step 5.
4. Load the image with `feImage`, sized to the element, and pass it to `feDisplacementMap` as `in2`. Set `color-interpolation-filters="sRGB"` on the filter, as in the example above, or 128 will not mean no shift.
5. Set `scale` to twice the largest shift in pixels, because the image stores shifts in both directions around the middle.
6. Add a rim highlight as a second image if the design needs one.

Rebuild the image when the size, radius or shape changes. That is the slow part, so avoid elements that resize all the time.

## Mistakes to check for

- Two components share one filter ID, so one ignores its settings. Give each its own ID. In React, make the ID with `useId()`. Before React 19.2 it contains characters such as `:` or `«`, so remove them. Use the same cleaned value in the filter's `id` and in `url()`.
- The filter region is too small and cuts off the edge. The example uses 120%.
- Shifted pixels leave clear gaps at the rim. Let the glass layer reach slightly past the element.
- `backdrop-filter` creates a stacking context and changes what fixed children are placed against.
- Glass over moving content is redrawn on each frame. Test a sticky bar on a mid-range phone.
- Animated bending ignores reduced motion. Freeze it under `prefers-reduced-motion: reduce`.
- Text was checked over the dark hero photo only. Check it over the brightest and busiest content too.

## Browser support

Checked on 26 December 2026. Check again before you rely on it.

| Feature | Support | Source |
|---|---|---|
| `backdrop-filter: blur()` | Chrome 76, Edge 79, Firefox 103, Safari 18. Safari 9 to 17 need `-webkit-` | [MDN](https://developer.mozilla.org/docs/Web/CSS/Reference/Properties/backdrop-filter) |
| `backdrop-filter: url()` with bending | Chromium browsers. Safari and Firefox still had open bugs | [WebKit 245510](https://bugs.webkit.org/show_bug.cgi?id=245510), [Mozilla 1961378](https://bugzilla.mozilla.org/show_bug.cgi?id=1961378) |
| `prefers-reduced-transparency` | Chrome 118. Off by default in Firefox. Not in Safari | [MDN](https://developer.mozilla.org/docs/Web/CSS/Reference/At-rules/@media/prefers-reduced-transparency) |

The lens method follows the explanation by [kube.io](https://kube.io/blog/liquid-glass-css-svg/).

## Finish check

- [ ] The page is readable with the SVG filter removed and with `backdrop-filter` off.
- [ ] Bending is behind the browser check, not only `@supports`.
- [ ] Reduced transparency, more contrast and reduced motion each give a calm, readable result.
- [ ] Text passes the contrast check over the brightest content behind it.
- [ ] The report names the browsers that were opened, and the ones that were not.
