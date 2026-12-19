# Motion Psychology & UX Usability Patterns

19 practical principles and patterns for clearer hierarchy, lower cognitive load, and higher conversion.

---

## Part 1: Motion & Interaction Psychology (9 Patterns)

### 1. Pulse to Confirm Success
- **Before (avoid)**: Instant text swap from `"Save"` to `"Saved"` — easy to miss, feels flat.
- **After (do)**: Draw the checkmark icon and trigger a subtle confirmation pulse (scale/ring) so the user physically *feels* that the action succeeded.

### 2. Expand the Same Element
- **Before (avoid)**: Hiding one card/button and popping in a disconnected modal or panel.
- **After (do)**: Morph/expand the *same* element into the detail view (e.g., shared `layoutId` or View Transitions) so the eye never loses spatial continuity.

### 3. Crossfade Icons with Scale + Blur
- **Before (avoid)**: Hard instant swap between icons (e.g., Copy → Check, Play → Pause), which reads like a visual glitch.
- **After (do)**: Crossfade outgoing and incoming icons with a brief `scale(0.75) → scale(1)` and subtle `blur(4px) → blur(0)` so the transition feels like a smooth morph.

### 4. Rubber-Band Past Bounds, Then Spring Back
- **Before (avoid)**: Hard stops at scroll, drag, or slider boundaries, which feel rigid or broken.
- **After (do)**: Apply progressive elastic resistance when dragging past bounds and spring back smoothly on release.

### 5. Use Masks to Reveal, Not Just Fades
- **Before (avoid)**: Generic `opacity: 0 → 1` fade-in for every card, image, or section.
- **After (do)**: Use `clip-path: inset(...)` or mask wipes so content enters with direction and intent.

### 6. Stage the Focus — Dim Everything Else
- **Before (avoid)**: Opening a modal, sheet, or dialog while the background stays just as bright and visually loud.
- **After (do)**: Dim (and optionally lightly blur or scale down) the background scrim so the active surface clearly owns attention.

### 7. Respect Frequency of Use
- **Before (avoid)**: Running a 300ms entrance animation every single time a power user opens a command palette or switches views.
- **After (do)**: The more frequently an interaction occurs, the less it should animate. Make high-frequency actions (command menus, keyboard shortcuts, repeated toggles) instant or near-instant (`<= 80ms`).

### 8. Fitts's Law — Big, Close Targets
- **Before (avoid)**: Tiny, distant action targets (e.g., a small corner `×` icon or cramped link) for primary tasks.
- **After (do)**: Make primary actions large, full-width where appropriate, and positioned near the user's current pointer or thumb zone.

### 9. Hick's Law — Fewer Choices
- **Before (avoid)**: Bloated menus or toolbars presenting 10+ equal-weight options at once.
- **After (do)**: Trim to the essential actions (3–5 primary items) and group or tuck rare actions behind a secondary disclosure so decisions stay fast.

---

## Part 2: Usability & Conversion UX (10 Patterns)

### 10. Sticky Action Bar
- **Rule**: Keep the primary purchase or submit CTA pinned while scrolling long detail pages so the user never has to hunt for it.
- **Pattern**:
  ```css
  .buy-bar {
    position: sticky;
    bottom: 0;
    z-index: 10;
  }
  ```

### 11. One Primary Button per Screen
- **Rule**: Only one solid/filled primary button per view. Competing loud buttons cause decision paralysis.
- **Pattern**:
  ```css
  .btn-primary   { background: #171717; color: #fff; } /* just one */
  .btn-secondary { background: none; border: 1px solid #d4d4d4; }
  .btn-link      { background: none; text-decoration: underline; }
  ```

### 12. Show Total Price Upfront
- **Rule**: Display subtotal, shipping, taxes, and the real total early in the cart—never ambush users with surprise fees on the final payment step.
- **Pattern**:
  ```js
  // Calculate and display full total on the cart view, not the last step
  const total = subtotal + shipping(country) + tax(region);
  cartTotal.textContent = formatMoney(total);
  ```

### 13. Live Preview While Editing
- **Rule**: Reflect customizations (text, color, theme, formatting) immediately on every keystroke or selection instead of forcing a "Save & preview" round-trip.
- **Pattern**:
  ```js
  input.addEventListener("input", (e) => {
    preview.textContent = e.target.value;
  });
  ```

### 14. Forgiving Search (Fuzzy Matching)
- **Rule**: Handle typos gracefully (e.g., `"sneekers"` still finds `"Sneakers"`) instead of showing a dead-end "0 results" state.
- **Pattern**:
  ```js
  const fuse = new Fuse(products, { keys: ["name"], threshold: 0.4 });
  const results = fuse.search(query);
  ```

### 15. Icons Need Labels
- **Rule**: Pair navigation and toolbar icons with concise visible text labels so users never have to guess what an icon means.
- **Pattern**:
  ```html
  <a href="/saved" class="nav-item">
    <svg aria-hidden="true">...</svg>
    <span>Saved</span>
  </a>
  ```

### 16. Inline Validation on Blur
- **Rule**: Validate each form field as the user finishes it (`blur`), showing immediate positive or corrective feedback—never dump a wall of red errors only after clicking Submit.
- **Pattern**:
  ```js
  input.addEventListener("blur", () => {
    field.classList.toggle("is-valid", input.checkValidity());
  });
  ```

### 17. Address Autocomplete
- **Rule**: Let users type and pick a street address and auto-populate city, state/province, and postal code, using standard HTML `autocomplete` tokens.
- **Pattern**:
  ```html
  <input autocomplete="street-address" />
  <input autocomplete="address-level2" /> <!-- city -->
  <input autocomplete="postal-code" />
  ```

### 18. Prefill Smart Defaults
- **Rule**: Pre-select the most common or recommended values (detected country, `quantity="1"`, recommended plan) so users can proceed in one tap.
- **Pattern**:
  ```html
  <select name="country"><option value="CA" selected>Canada</option></select>
  <input type="number" name="qty" value="1" min="1" />
  <input type="radio" name="plan" value="monthly" checked />
  ```

### 19. Recently Viewed Items
- **Rule**: Persist recently viewed items (e.g., in `localStorage`) and surface them so returning users can jump back in one tap without re-searching.
- **Pattern**:
  ```js
  const seen = JSON.parse(localStorage.recent || "[]");
  const next = [id, ...seen.filter((x) => x !== id)].slice(0, 8);
  localStorage.recent = JSON.stringify(next);
  ```
