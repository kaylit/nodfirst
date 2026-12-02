# Tasks 001: Split expenses

- **Spec:** `spec.md` · **Plan:** `plan.md` · **Status:** Approved
- Each task: tests first or together with code; done when `npm run check` is green; one note line when done.

## What you are approving
- Twelve tasks, one at a time: the tools, the arithmetic, saving, the look, then each part of the page and a final pass. I stop after each one.
- One moment for you: task 6, where you look at the page and say whether colours and sizes suit you.
- Two later fixes from verification (T13, T14), small and separate.

## Tasks
- [x] **T1** Tools and the single check command. *Files:* `package.json`, lock file, `eslint.config.js`, `playwright.config.js`, `scripts/serve.js`, placeholder page. *Note:* a smoke test proves both runners in both browsers.
- [x] **T2** Text catalogue and money. *Covers:* R9, R26. *Note:* the catalogue is checked against the texts of the spec's screen.
- [x] **T3** Rules for people and expenses. *Covers:* R2–R6, R8, R10, R12, R30 (rules). *Note:* name errors in the order empty, too long, duplicate, limit; expense errors reported together.
- [x] **T4** Split, balances, minimum payments. *Covers:* R11, R15–R17. *Note:* an added case (+1 +3 +3 −5 −6 +4: 4 payments, not 5) separates the exact method from greedy pairing.
- [x] **T5** Storage with whole-record checks. *Covers:* R19–R22 (logic). *Note:* storage that is missing reads as empty and then refuses writes; reset saves an empty record.
- [x] **T6** Design system and page shell. *Covers:* R28, R29 (policy). *Human:* looks at light and dark and approves. *Note:* writes `project/design-system.md`; tokens only in the stylesheet.
- [x] **T7** People area, app state, saving. *Covers:* R1–R6, R19, R23–R25, R27 (people). *Note:* a repeated submit is ignored until the user types again.
- [x] **T8** Expense panel: add. *Covers:* R7–R12, R23–R25, R27, R30 (screen). *Note:* a native dialog; focus given back explicitly because Safari does not focus clicked buttons.
- [x] **T9** Edit and delete an expense. *Covers:* R13, R14. *Note:* a second tap on the spot of a save is swallowed so it cannot hit the page behind.
- [x] **T10** Result area. *Covers:* R15–R18. *Note:* with no people it shows only "everyone is even".
- [x] **T11** Notices, reset, reopening. *Covers:* R19–R22 (screen). *Note:* saving is tried once at load to detect refusal.
- [x] **T12** Final pass. *Covers:* R25, R26, R28, R29 everywhere, speed. *Note:* the busiest page (12 people, 500 expenses) was usable in about 1 s; phone and screen-reader checks listed for verification.
- [x] **T13** Unreadable data replaced only after confirmation. *Covers:* R20. *Note:* adding is hidden while the notice shows.
- [x] **T14** No invisible names or descriptions. *Covers:* R2, R8, R20. *Note:* visible means a letter, digit, punctuation or symbol; control characters are rejected.

## Defaults that could weaken a check
ESLint's standard rule set; no automatic test retries; no type checker (plain JavaScript).
