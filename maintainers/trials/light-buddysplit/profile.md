# Project profile

> Status: Approved by Luca Lanzano · 2026-12-02 · Kit 0.4.0 · Active feature: none · Working profile: Guided · Git: used

## Product
A single web page for flatmates to split shared expenses, with the fewest payments; no accounts, no server, data in the phone's browser. Mobile first. Italian text, euro amounts. The owner is not a developer. Module: web (partly proven; accepted on 2026-12-02). Proving ground for the kit: yes.

## Way of working
Luca Lanzano approves every phase. Conversation in Italian; documents in English, boxes in Italian. The agent commits after each approval and never pushes unless asked.

## Technical profile
Plain HTML, CSS and JavaScript; Node.js 22 or newer for tools only. Browsers in the gate: Chromium and WebKit, current; 360 to 1280 px. The page is usable in under 3 s on a mid-range phone. Hosting: to decide (D2).

## Commands and gates
`npm install`, then `npx playwright install chromium webkit`. `npm run check` runs every gate: unit tests, end-to-end tests in both browsers, automated accessibility check, lint, `npm audit` with no high-severity issue, speed. No build step. A task is done only when it passes.

## Design
Mobile first, touch targets of 44×44 px, light and dark following the phone, tokens only, motion off on request. `project/design-system.md` is written in the first feature.

## Privacy and security
No analytics or outside scripts; nothing leaves the device. Personal data: flatmates' first names, deletable from the page. Stored data is untrusted and validated on load. Accepted: data lives on one phone and one browser.

## Exceptions
- W1 (trusted side): no server exists; input is checked in the page and on load.
- W7 (all engines): Firefox is not in the gate, by the owner's choice.

## Open decisions
- D2: where to publish (free static hosting; an account needs the owner's permission), before the first release.
