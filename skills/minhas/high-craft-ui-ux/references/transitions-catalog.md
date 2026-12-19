# High-Craft Transitions & Micro-Interactions Catalog

20 tactile transitions and micro-interactions that elevate interfaces beyond generic defaults. Always wrap motion in `@media (prefers-reduced-motion: reduce)` fallbacks (instant state change or gentle opacity fade).

---

## Controls & Buttons

### 1. Toggle Squash
- **Behavior**: As the toggle knob slides across the track, it stretches horizontally (squash-and-stretch) mid-travel and settles back into a crisp circle at the destination.
- **Implementation**: Animate `width` or `scaleX` briefly during pointer-down / state transition (`scaleX(1.25)` mid-slide, spring back to `scaleX(1)` on land) alongside `translateX`.

### 2. Hold to Confirm
- **Behavior**: Destructive actions (e.g., "Hold to delete") require pressing and holding; a tinted progress fill sweeps left-to-right across the button. Releasing early cancels the action and smoothly drains the fill back to zero.
- **Implementation**: Track `pointerdown` / `pointerup` / `pointerleave` (plus `keydown`/`keyup` on Space/Enter). Drive a `clip-path: inset(0 X% 0 0)` or `scaleX` overlay with `requestAnimationFrame` or CSS transition; trigger the destructive callback only at 100%.

### 3. Magnetic Button
- **Behavior**: When the cursor hovers near or inside a CTA button, the button subtly leans toward the pointer, and its inner label/icon shifts slightly further for layered parallax depth.
- **Implementation**: On `pointermove`, compute `(dx, dy)` relative to button center. Apply `translate(dx * 0.2, dy * 0.2)` to the button container and `translate(dx * 0.35, dy * 0.35)` to the inner label. Spring back to `(0, 0)` on `pointerleave`.

### 4. Button to Progress
- **Behavior**: Clicking an async action ("Upload") morphs the button's height and border-radius into a slim horizontal progress bar that fills `0% → 100%`, then morphs back into the button (or a completed state).
- **Implementation**: Use shared layout animation (`layout` in Motion/Framer Motion) or transition `height`, `width`, `border-radius`, and crossfade label opacity out before filling the inner bar.

### 5. Liquid Heart
- **Behavior**: Toggling a like/favorite icon fills the heart from bottom to top like liquid in a glass, with a wavy surface that sloshes as it rises and settles solid.
- **Implementation**: Clip an animated SVG sine-wave `<path>` inside a `<clipPath>` shaped like the heart; translate the wave upward while translating horizontally for the slosh, then settle flat.

---

## Navigation, Search & Overlays

### 6. Tab Pill Glide
- **Behavior**: Switching tabs in a segmented control moves the active pill's leading edge first while the trailing edge stretches and catches up, creating an elastic glide.
- **Implementation**: Use shared `layoutId` with spring physics, or measure previous and next tab rects and animate `left`/`right` with slightly staggered durations (`leading: 180ms`, `trailing: 260ms`).

### 7. Origin-Aware Menu
- **Behavior**: Dropdowns and context menus scale and fade directly out from the trigger button that opened them, never floating in from screen center or nowhere.
- **Implementation**: Set `transform-origin` dynamically to match the trigger's corner/edge (e.g., `top right` for a top-right `...` button) and animate `scale(0.92) → scale(1)` with `opacity: 0 → 1`.

### 8. Search Expand
- **Behavior**: A compact circular search icon button unrolls horizontally into a full search input pill (`Search...` + shortcut hint like `⌘K`) as the magnifying glass icon glides to the leading edge.
- **Implementation**: Animate container `width` (or `clip-path`) from icon diameter to full input width; keep the icon flex-aligned left so it naturally travels aside while the `<input>` fades in and auto-focuses.

### 9. Dark-Mode Wipe
- **Behavior**: Toggling light/dark mode spreads the new theme outward from the toggle button like ink across the viewport.
- **Implementation**: Use the View Transition API (`document.startViewTransition`) and animate `::view-transition-new(root)` with `clip-path: circle(0px at x y)` to `circle(maxRadius at x y)` centered on the toggle button's bounding rect.

---

## Feedback, Loading & Data

### 10. Skeleton Handoff
- **Behavior**: Instead of abruptly swapping a skeleton placeholder for loaded content, the shimmer sweep itself acts as a mask wipe that reveals the real content underneath.
- **Implementation**: Layer the loaded content above the skeleton and synchronize a moving `clip-path: inset(0 X% 0 0)` (or gradient mask) with the shimmer sweep position.

### 11. Checkmark Draw
- **Behavior**: Success feedback draws the outer circle stroke first, then draws the checkmark tick smoothly inside.
- **Implementation**: Animate SVG `stroke-dashoffset` from `pathLength` to `0` on the `<circle>`, followed by a staggered `stroke-dashoffset` transition on the `<path>` tick (`pathLength="1"` simplifies math).

### 12. Number Odometer
- **Behavior**: Changing numeric values (counters, metrics, prices) rolls each digit vertically into place like a mechanical odometer instead of snapping instantaneously.
- **Implementation**: Render each digit position as a vertical strip `0–9` inside an `overflow: hidden; height: 1em` mask, and transition `transform: translateY(-${digit * 10}%)` with `font-variant-numeric: tabular-nums`.

### 13. Text Decode
- **Behavior**: Headlines or status labels briefly scramble through random characters/symbols and resolve left-to-right into the final string.
- **Implementation**: On mount/trigger, iterate with `requestAnimationFrame` advancing a `resolvedIndex`; characters `< resolvedIndex` show the target text while remaining characters sample from a glyph pool. Keep total duration short (400–700ms).

### 14. Toast Stack
- **Behavior**: Multiple active notifications compress into a compact, depth-layered stack (with peek edges and subtle scale/opacity falloff) and smoothly fan open into a spaced vertical list on hover or focus.
- **Implementation**: Position stacked toasts with `translateY(index * -8px) scale(1 - index * 0.05)` when collapsed, and transition to full measured heights + gap when expanded.

---

## Direct Manipulation, Lists & Media

### 15. Velocity Tilt
- **Behavior**: A slider's floating value tooltip swings/tilts dynamically in proportion to horizontal drag velocity, then springs upright when movement stops.
- **Implementation**: Compute `velocity = dx / dt` on `pointermove`, clamp rotation to e.g. `[-18deg, 18deg]`, and apply `rotate(tilt)` with spring damping back to `0deg` on settle.

### 16. Drag Lift
- **Behavior**: Grabbing a reorderable card lifts it off the surface (slight scale up + deeper diffused shadow + optional micro-tilt) while neighboring list items smoothly part and reorder around it.
- **Implementation**: Combine elevated `box-shadow` and `scale(1.03)` on the active item with FLIP / layout animations on sibling items so reordering never jumps.

### 17. Avatar Fan-Out
- **Behavior**: Overlapping stacked avatars spread apart smoothly on hover, giving each avatar breathing room and elevating the hovered face.
- **Implementation**: Transition negative `margin-left` (or `translateX`) on the avatar group from `-10px` to `+4px` on container `:hover`, and apply `scale(1.1); z-index: 10` to the individual hovered avatar.

### 18. Swipe Actions
- **Behavior**: Swiping a list row horizontally slides the row aside while underlying contextual actions (e.g., Archive, Delete) stretch smoothly into the revealed gap.
- **Implementation**: Bind horizontal drag offset `x` to row `translateX(x)` and proportionally scale/size the revealed action buttons to fill `abs(x)` with rubber-band resistance past the threshold.

### 19. Carousel Depth
- **Behavior**: In a horizontal card carousel, the centered active card remains sharp and full-size while adjacent side cards subtly scale down and blur to emphasize depth and focus.
- **Implementation**: Map each slide's distance from the active index to `scale`, `opacity`, and subtle `filter: blur(2px)` (keep blur minimal to protect GPU performance).

### 20. Delete Collapse
- **Behavior**: Deleting a row fades/folds the item away while the remaining items smoothly glide upward to close the vertical gap—never snapping abruptly.
- **Implementation**: Animate the exiting row's `opacity: 0`, `scale: 0.96`, and `height: 0` (or `grid-template-rows: 1fr → 0fr` / FLIP layout animation on siblings) before unmounting from the DOM.
