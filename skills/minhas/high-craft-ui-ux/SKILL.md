---
name: high-craft-ui-ux
description: >-
  Applies high-craft UI micro-interactions, motion physics, interaction psychology,
  and conversion-focused UX patterns to web and app interfaces. Use when the user
  asks to polish a UI, add high-craft transitions or micro-interactions, improve
  UX/usability/conversion flows (forms, search, checkout, navigation, modals,
  lists), or elevate an interface beyond default AI-generated styling.
---

# High-Craft UI/UX & Micro-Interactions

Use this skill to replace generic, abrupt, or high-friction UI defaults with tactile micro-interactions, psychologically grounded motion, and low-friction UX patterns.

## Core Principles

1. **Motion must communicate state, physics, or spatial continuity** — never animate just for decoration.
2. **Respect frequency of use** — animate infrequent, meaningful moments (confirmations, reveals, theme changes); keep high-frequency actions (command palettes, keyboard navigation, repeated shortcuts) instant.
3. **Preserve spatial continuity** — expand or morph the *same* element instead of swapping disconnected elements; anchor menus and wipes to the trigger that caused them.
4. **Eliminate friction before the user hits a dead end** — validate inline on blur, forgive search typos, prefill smart defaults, show total prices upfront, and keep primary actions reachable.
5. **Respect accessibility** — honor `prefers-reduced-motion: reduce` (fall back to clean opacity/instant transitions) and keep semantic HTML, keyboard access, and visible labels.

## Quick Pattern Selector

Choose the patterns that match the UI you are building or polishing, then load the corresponding reference file for exact behavior and implementation guidance.

### 1. Micro-Interactions & Transitions (20 patterns)
Load [transitions-catalog.md](./references/transitions-catalog.md) when implementing or upgrading interactive components:

| Component / Moment | Pattern |
| :--- | :--- |
| Switches & toggles | **Toggle squash** (stretch while sliding, settle round) |
| Destructive actions | **Hold to confirm** (fill progress while held; drain back on early release) |
| Hero / primary CTAs | **Magnetic button** (button leans toward cursor; inner label leans further) |
| Segmented controls / tabs | **Tab pill glide** (leading edge moves first, trailing edge catches up) |
| Loading states | **Skeleton handoff** (shimmer sweep reveals real content directly) |
| Async submit / upload buttons | **Button to progress** (morph button into progress bar, then back) |
| Dropdowns & context menus | **Origin-aware menu** (`transform-origin` anchored to trigger button) |
| Compact search triggers | **Search expand** (icon unrolls into input pill as icon slides aside) |
| Sliders & scrubbers | **Velocity tilt** (value bubble swings proportionally to drag speed) |
| Like / favorite controls | **Liquid heart** (fills bottom-up with sloshing wave, then settles) |
| Theme switchers | **Dark-mode wipe** (new theme spreads radially like ink from toggle) |
| KPIs, counters, prices | **Number odometer** (each digit rolls vertically into place) |
| Hero headlines / reveals | **Text decode** (characters scramble then resolve left-to-right) |
| Reorderable lists / boards | **Drag lift** (card lifts, shadow deepens, siblings smoothly part) |
| Collaborator / user stacks | **Avatar fan-out** (stacked avatars spread apart on hover) |
| Notification feeds | **Toast stack** (compress into depth pile, expand on hover/focus) |
| Mobile / touch list rows | **Swipe actions** (row slides; actions stretch into revealed gap) |
| Completion states | **Checkmark draw** (circle stroke closes, then tick draws itself) |
| Media / card carousels | **Carousel depth** (side cards shrink and blur; center stays sharp) |
| Item removal | **Delete collapse** (row folds away; remaining items close gap smoothly) |

### 2. Motion Psychology & UX Usability (19 patterns)
Load [ux-usability-patterns.md](./references/ux-usability-patterns.md) when reviewing or building layouts, modals, forms, search, navigation, or e-commerce flows:

- **Motion & Interaction Psychology**: Pulse to confirm success · Expand the same element · Crossfade icons with scale + blur · Rubber-band past bounds · Mask reveals over plain fades · Stage focus by dimming background · Match animation to frequency of use · Fitts's Law (large, close targets) · Hick's Law (fewer choices).
- **Usability & Conversion UX**: Sticky action bar · One primary button per screen · Total price upfront · Live preview while editing · Forgiving (fuzzy) search · Labels under icons · Inline validation on blur · Address autocomplete · Smart defaults · Recently viewed items.

## Application Workflow

1. **Audit the target UI** against the two checklists above (identify abrupt swaps, friction points, competing CTAs, or dead-end states).
2. **Select 2–5 high-leverage upgrades** rather than cramming every animation onto one screen.
3. **Read the relevant reference file** ([transitions-catalog.md](./references/transitions-catalog.md) or [ux-usability-patterns.md](./references/ux-usability-patterns.md)) for exact mechanics and code patterns.
4. **Implement with spring/bezier physics and reduced-motion fallbacks**, using GPU-composited properties (`transform`, `opacity`, `clip-path`, `filter`) to avoid layout thrashing.
5. **Verify** smooth 60fps transitions, keyboard/focus usability, and no layout shift on state changes.
