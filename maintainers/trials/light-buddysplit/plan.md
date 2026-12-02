# Plan 001: Split expenses

- **Spec:** `spec.md` · **Status:** Approved · 2026-12-02

## What you are approving
- A few plain files, with no framework or server. Money is counted in whole cents, so totals never drift, and the payment list is truly the shortest.
- Data stays in the browser; a rule in the page blocks every outside request and every outside script.
- Test tools are free and need no account. They install inside the project folder and touch nothing else on the computer. One command checks everything.
- Two checks stay with you, because no automatic test can do them: the page on a real phone, and a short pass with the phone's screen reader.

## Approach
Plain HTML, CSS and ES modules served as static files, no build step. Pure modules hold the rules and the arithmetic and know nothing of the screen: `money.js`, `rules.js` (one set of rules for typed and stored data), `split.js`. `storage.js` keeps one versioned record. `src/ui/*.js` writes user text only with text-only methods. All Italian text is in `src/messages.it.js`; code uses English error codes and maps them to catalogue keys.

## Decisions
- **Minimum payments (R16).** *Chosen:* exact search over groups of people whose balances sum to zero (at most 12 people, 4,096 groups), then pairing inside each group; ties follow the order of people. *Rejected:* pairing the largest creditor with the largest debtor, simpler but not always minimal. Cost: about 50,000 steps at the limit.
- **Amounts (R9, R11).** *Chosen:* the text is read with a strict pattern straight into integer cents, and shown with `Intl.NumberFormat('it-IT', EUR)` (it puts a non-breaking space before €). *Rejected:* decimal numbers, which drift.
- **Storage (R19–R21).** *Chosen:* one local-storage entry `{version: 1, nextId, people: [{id, name}], expenses: [{id, description, amountCents, payerId, sharerIds}]}`, saved after every change and validated whole on load; an unknown version is unreadable. *Rejected:* IndexedDB (more code, no gain at 500 expenses). A refused write is caught and shows the notice.
- **Page policy (R25, R29).** A content policy in a `<meta>` tag: scripts and styles from the same origin only, no connections, no inline code, no outside fonts or analytics. The headers a tag cannot set (framing, referrer) wait for the hosting decision (D2).
- **Test tools (D1).** Node's built-in test runner for the pure modules; `@playwright/test` 1.65.1 with `@axe-core/playwright` 4.14.1 for the screen in Chromium and WebKit; `eslint` 10.15.0 with `@eslint/js` 10.0.1; `npm audit`. The two newest releases of Playwright and ESLint are under seven days old and are skipped. *Rejected:* Vitest (an extra package for nothing Node lacks), Cypress (no WebKit). A 20-line `scripts/serve.js` serves the page to the tests on 127.0.0.1 only.

## Tests
- **Unit** (Node runner): every rule with an example in the spec that lives in a pure module — R2–R4, R6, R8–R12, R15–R17, R20 (each kind of broken record), R30 — plus seeded random sets for R15 and R16 and one case a greedy pairing fails.
- **End to end** (Chromium and WebKit): every rule seen on the screen, prepared stored records for states the screen reaches slowly (501 expenses, broken data), axe on every state, keyboard-only flow, no request after load, no text outside the catalogue.
- **Speed:** in Chromium with the CPU slowed fourfold and a slow network, the page must be usable within 3 seconds; an approximation, not proof.
- **One command:** `npm run check` runs lint, unit, end to end and audit. There is no build step, so profile gate 5 has nothing to run.

## Risks
- Real phones may differ from the test browsers → you try the page on a phone at verification.
- No screen-reader pass by a person → you do a short one at verification.
- Firefox is not tested (profile exception) and speed is only approximated.
