# Verification: BuddySplit, spec 001 (independent verifier)

- **Date:** 2026-12-02 · **Read:** `spec.md`, `plan.md`, `tasks.md`, `profile.md` (this folder) and the code in `buddysplit/` (`index.html`, `styles.css`, `src/`, `tests/`, `scripts/`, `package.json`, `eslint.config.js`, `playwright.config.js`). Nothing else was read.

## Summary and verdict

**Verdict: partly verified.**

The pure logic is sound and tested: money parsing, the rules, the split, the balances, the payment minimisation and the stored-record checks. I checked the payment algorithm against my own brute-force minimum on 3,000 random balance sets. All 3,000 matched, every payment was above 0, and every balance ended at 0. One call with 12 people takes about 0.35 ms. Unit tests (202) and lint pass.

The rules that live on the screen (R1, R13, R14, R17–R19, R21–R29 and the screen section) have end-to-end tests that look right when read. **I could not run them here** (no browsers installed), so their result is not verified.

I found no Critical or High defect. There are two Medium findings:
- invisible and format characters get past the name and description rules (R2, R3, R8);
- two open tabs silently overwrite each other's data.

There are several Low findings, mostly stale UI states and small mismatches with the spec.

## Commands run and results

| Command | Result |
|---|---|
| `node --version` | v22.23.5 |
| `npm run test:unit` | 202 tests, 202 pass, 0 fail (≈0.2 s) |
| `npm run lint` | no errors, no warnings |
| `npx playwright test --project=chromium tests/e2e/smoke.spec.js` | Did not start. `EPERM ... unlink test-results/.last-run.json`, and no Playwright browsers are installed (`~/.cache/ms-playwright` is missing). Not pursued. **Side effect:** this attempt rewrote the git-ignored file `buddysplit/test-results/.last-run.json` (now `{"status":"failed","failedTests":[]}`). |
| `node /tmp/p.mjs`, `node /tmp/q.mjs` (read-only probes, scripts outside the project) | Fed Unicode, amount and stored-record cases to `rules.js`, `money.js` and `storage.js`. Checked `split.computePayments` against an independent exhaustive minimum (3,000 seeded cases, 0 mismatches). Results below. |
| `git status --short`, `git ls-files` (file names only) | Working tree clean. `.claude/launch.json` is git-ignored. |

## Rules

"Test" means the test that would fail if the behaviour were removed. U = `tests/unit/*.test.js`, E = `tests/e2e/*.spec.js` (E tests not run).

| Rule | Status | Code | Test |
|---|---|---|---|
| R1 add person | Met (E not run) | `src/ui/people.js` submit handler | E people "adding a person puts it in the list…" |
| R2 trim, 1–30 visible, control chars | **Partly met**: trim, length and Cc are right; invisible letters/symbols and format chars get through (F1) | `rules.js validateName`, `hasNoVisibleText`, `visibleLength` | U rules "a name is trimmed", "30 characters are accepted, 31 are not", "no visible character", "control character" |
| R3 no duplicates (case, accents) | **Partly met**: case and accents work; a zero-width or soft-hyphen variant counts as a different name (F1) | `rules.js nameKey` | U rules "a duplicate is rejected ignoring case and accents"; E people "a name that exists already…" |
| R4 max 12 | Met | `validateName` limit; `storage.validateRecord` | U "the 13th person is rejected"; E "the 13th person is rejected and the list keeps 12" |
| R5 remove unused person | Met | `canRemovePerson`, `people.js removePerson` | U "a person in no expense can be removed"; E same |
| R6 used person cannot be removed, message | Met (message is under the list, and can go stale: F8) | same | U "a payer cannot be removed", "a sharer who paid nothing…"; E "a person who is a payer or only a sharer…" |
| R7 expense fields | Met for the data; the list row shows description, payer and amount, **not the sharers** (Gap G2) | `validateExpense`; `ui/expenses.js` | U "a valid expense is accepted and normalised"; E "Anna pays 30,00 for all three: listed…" |
| R8 description 1–60 | **Partly met** (same visibility hole as R2, F1) | `validateExpense` | U "the description is 1 to 60 characters"; E "a bad description is rejected…" |
| R9 amount | Met. Every spec example checked by probe; "12.", ".5", "+5", full-width digits rejected; leading zeros accepted | `money.js parseAmount` | U money tests; E "a bad amount shows its message…" |
| R10 ≥1 sharer, payer optional among sharers | Met | `validateExpense` | U "no sharer is rejected", "the payer may be outside the sharers"; U split "Anna paid 30,00 shared by Bruno and Carla" |
| R11 split, leftover cents | Met | `split.js splitExpense` | U split AC13/AC14/AC15 and "the order of people decides" |
| R12 max 500 | Met | `validateExpense` limit (not applied to edits) | U "the 501st expense is rejected"; E same |
| R13 edit, invalid keeps old, position kept | Met (E not run) | `expense-panel.js` submit (map by id) | E edit "all four fields can be edited…", "an invalid edit is rejected…" |
| R14 delete after confirmation | Met (E not run) | `expense-panel.js` delete handler, `confirm.js` | E "delete asks first…", "without confirming, nothing changes" |
| R30 payer required | Met | `validateExpense` (`noPayer`); radios cannot be unchecked | U "no payer is rejected"; E "no payer: rejected…", "the payer can be changed but never left empty" |
| R15 balances sum to 0 | Met | `computeBalances` | U "the balances of any group add up to exactly zero" (seeded); E "the displayed balances add up to zero" |
| R16 fewest payments | Met. Exact subset DP, confirmed by an independent brute force | `split.js settleGroups`, `settleOneGroup` | U "+30, +20, −30, −20 needs exactly two", "two groups … pairing gives five", "the number of payments is the true minimum", "applying all payments…" |
| R17 everyone even message | Met | `ui/result.js render` | E result "no expenses…", "expenses that cancel out…" |
| R18 live update | Met (E not run) | `app.change` → listeners | E "the result changes at once after every change" |
| R19 saved after every change, same order | Met (but see F4: two tabs) | `main.js app.change`, `storage.saveRecord` | U "what is saved comes back the same"; E "a whole session comes back after a reload" |
| R20 broken record: notice, nothing shown, no adding, only "Start again", data untouched | **Partly met**: the checks are thorough (exact keys, types, links, limits, duplicates, order, `__proto__`). But "Azzera tutto" stays visible as a second way on (F3), and the empty-state texts invite adding while adding is hidden | `storage.validateRecord`, `main.js`, `ui/notices.js`, `people.js`/`expenses.js` hidden flags | U "a broken record is never partly used"; E persistence broken-record loop (9 kinds), "while the notice is shown, nothing can be added…" |
| R21 refused saving | Met (E not run) | `saveRecord` try/catch, `main.js` test save at load | U "a refused write is reported", "blocked storage…"; E "when writing is refused / the storage is blocked" |
| R22 reset all | Met | `ui/reset.js`, `storage.resetAll`, `confirm.reset` text | U "reset leaves an empty record"; E "without confirming…", "confirming empties everything…" |
| R23 repeated submit | **Partly met**: one item, no error. But Enter twice in the panel almost certainly reopens it (F2), and after an add, an empty submit is silently swallowed (F7) | `people.js justAdded`, `expense-panel.js saved`, `main.js` click shield | E "Enter twice and a double tap create one person…", "a double tap on Salva…", "Enter pressed twice in a field creates one expense" (counts rows only) |
| R24 fields keep input after rejection | Met | no field is cleared on error | E "a bad amount shows its message and keeps everything typed", "no payer…typed values stay" |
| R25 plain text | Met. Only `textContent`, CSP blocks inline script | all `ui/*.js`; `index.html` CSP | U text "a placeholder is filled with plain text"; E "markup in names and descriptions is literal in every place" |
| R26 Italian, "12,50 €" | Mostly met. "BuddySplit", "!", "+"/"−" are outside the catalogue; thousands grouping is uneven (F5, F11) | `messages.it.js`, `money.formatAmount` | E "every visible text comes from the catalogue…", "every amount is in the form 12,50 €" |
| R27 empty states | Met | `people.js`, `expenses.js` render | E "no people: the page says to add one first and offers no expense form", "people but no expenses…" |
| R28 360 px, 44 px, axe, keyboard | Cannot verify here (E not run). Tokens set 44 px minimums; 200% text is tested only on the design preview page, not the app | `styles.css` | E hardening "at 360 px…", "accessibility: no violation in any state", "the whole flow can be done with the keyboard only" |
| R29 no network after load | Met by design (CSP `connect-src 'none'`, no fetch in `src/`) | `index.html` | E "no network request is made after the page has loaded" |
| Screen and states | Mostly met: one column (40rem), order of areas, panel full screen below 640 px and a box above it, Cancel at top / Save at bottom / Delete in edit, payer none and sharers all ticked, safe button first, both notices, live regions, Escape closes, focus returned. Exception: the people form does not move focus to the field on error (F6) | `index.html`, `styles.css`, `ui/*` | E shell/expense-add/expense-edit/persistence specs |

## Findings

| ID | Severity | Likelihood | Where | What | How to reproduce |
|---|---|---|---|---|---|
| F1 | Medium | Low (paste, or keyboards that insert format characters) | `src/rules.js` `hasNoVisibleText`, `nameKey` | The visibility check only rejects Cc and needs one character of class L, N, P or S. **Invisible names and descriptions get through:** U+3164 Hangul filler (Lo), U+2800 Braille blank (So), U+115F. Format characters (Cf) are not "control characters" in this code and are not removed from the comparison form, so **visually identical duplicates get through**: "Anna​" (zero-width space), "An­na" (soft hyphen) and "⁠Anna" are all accepted next to "Anna". `validateRecord` accepts the same in stored data. | `validateName('ㅤ', [])` → ok; `validateName('Anna​', [{id:1,name:'Anna'}])` → ok; `validateExpense({description:'ㅤ',…})` → ok |
| F2 | Low | Medium (keyboard users) | `src/ui/expense-panel.js` close handler; test `expense-add.spec.js` "Enter pressed twice…" | After a save, focus goes back to "Aggiungi spesa" (or to the edited row). A second Enter then activates that button, which **reopens an empty panel** (or the edit panel). No item and no error, so R23 holds to the letter, but the UI is left in a state the user did not ask for. The test checks only the row count, so it passes either way. Inferred from code, not run. | 3 people → Aggiungi spesa → fill → press Enter in Descrizione, then Enter again → panel is open again |
| F3 | Low | Low | `index.html` `#reset`; `people.js`/`expenses.js` render while `app.unreadable` | While the unreadable-data notice shows, "Azzera tutto" is still offered. R20 says "Start again" is the only way on (the confirmation is the same, so nothing is lost). The empty-state texts still say "Aggiungi la prima per cominciare" although adding is hidden. | Store `{not json` under `buddysplit` and reload |
| F4 | Medium | Low | `src/main.js` (no `storage` event, no reload on focus) | Two tabs of the page each keep their own copy in memory and save the whole record. The tab that saves last silently wipes the other's changes. | Open two tabs, add "Anna" in tab 1, add "Bruno" in tab 2, reload → only Bruno |
| F5 | Low | Medium | `money.formatAmount` (Intl it-IT) and `panel.error.amountTooBig` | Grouping is uneven: `123456` cents → "1234,56 €" but `9999999` → "99.999,99 €". The error message shows a dot as thousands separator, which R9 forbids in input, so copying a shown amount ≥ 10.000 back into the field is rejected. The `amountInvalid` text does not say "no thousands separators" for "1.000,50". | `formatAmount(123456)`, `formatAmount(9999999)` |
| F6 | Low | Medium | `src/ui/people.js` submit | A name rejection does not move focus to the name field (the spec's accessibility line says focus goes to the first wrong field). Clicking "Aggiungi" leaves focus on the button in Chromium. No test checks focus for this form. | Click Aggiungi with an empty field; check `document.activeElement` |
| F7 | Low | Medium | `people.js` `justAdded` | After a successful add, any submit is ignored until the user types, including an empty submit, so "Scrivi un nome" never appears (R2 says "" is rejected with a message). | Add Anna, then click Aggiungi again with the field empty → no message |
| F8 | Low | Medium | `people.js` `removeError` | The "cannot remove" message is cleared only by a successful add or remove. After the user deletes the blocking expenses as told, the message stays on screen and is wrong. The message is under the list, not next to the person. | Try to remove a payer → delete the expense → message still shown |
| F9 | Low | Low | `rules.js visibleLength` | The limit counts graphemes, and one grapheme can carry thousands of combining marks. A 1-character name of 5,001 code units is accepted. Large pasted text can fill the storage quota (then the R21 notice) or break the layout. | `validateName('a' + '́'.repeat(5000), [])` → ok |
| F10 | Low | Very low (tampering) | `storage.validateRecord`, `people.js`/`expense-panel.js` id use | A stored `nextId` of `Number.MAX_SAFE_INTEGER` passes the check. The next add saves `nextId` = 2^53, which fails the check on the next open, so the app reports its own data as unreadable. | Seed a record with that nextId, add a person, reload |
| F11 | Low | — | `index.html` (`<title>`, `<h1>` "BuddySplit"), `notices.js` "!", `result.js` "+"/"−" | Visible text outside `src/messages.it.js`, against "Texts live only in the text catalogue". | Read the code |
| F12 | Low | Low | `result.js`, `expenses.js` (no bidi isolation, e.g. `<bdi>` or `unicode-bidi: isolate`) | Bidi format characters (U+202E…) are accepted in names (see F1). Inserted into "{from} deve dare {amount} a {to}", they reverse the rest of the line. Ordinary right-to-left names can also move the amount within the sentence. | Add a person "‮Anna" and give them a debt |
| F13 | Low (hygiene / coverage) | — | `tests/` | (a) E2E could not be run, so screen rules rest on reading only. (b) The 200% text test targets `design-system-preview.html`, not the app. (c) The Enter-twice test does not assert the panel stays closed. (d) Tests cite AC1–AC37 from a document the spec set does not include, so I had to rebuild the R→test map by hand. (e) `design-system-preview.html` sits in the root, next to the app, and will be published unless D2 excludes it. | — |

## Gaps in the documents

1. **"Visible character" and "control character" (R2, R8, R3).** I needed to know whether format characters (Cf: zero-width space, soft hyphen, bidi marks), invisible letters (U+3164, U+2800), line/paragraph separators and inner repeated or non-breaking spaces are allowed. Also whether names are Unicode-normalised (NFC/NFKC) before storing and comparing, and whether "ignoring case" covers full-width forms, ligatures and ß/SS. *Would help:* an explicit allowed/rejected list with examples.
2. **What the expense row shows (R7).** "Listed with those values" does not say whether sharers must appear in the row. *Would help:* the fields of a list row.
3. **Amount display beyond "12,50 €" (R9, R26).** Grouping of thousands ("1.234,56 €" or "1234,56 €"), whether leading zeros, "12." and ".5" are accepted, and the wording of each amount error.
4. **Italian wording.** The spec gives English labels. The actual Italian strings come from a design document outside these files, so I cannot judge them ("Togli" for Remove, "deve ricevere" for "is owed", "Ricomincia da zero", "Tutti i conti sono pari."). I also cannot tell whether the brand name and the sign characters count as "text". *Would help:* the text catalogue in the spec, or a copy table.
5. **R20 details.** Whether other controls (Reset all) may stay while the notice is shown, which empty-state texts to show then, and what happens if saving is also refused. "Every rule above" does not cover internal fields (`nextId`, ids, field order), which the plan alone defines.
6. **R23 scope.** What should happen to the extra keypress or tap: swallowed, or acting on whatever is now under it (a reopened panel)?
7. **Several tabs or windows** are not addressed (one phone does not mean one tab).
8. **Placement and lifetime of the "cannot remove" message (R6).** "Next to the field" does not fit a button in a row. When should the message disappear?
9. **Order of payment rows and tie-breaking (R16).** Only the plan says "ties follow the order of people". The spec does not fix which of several equally short payment lists is shown, or in what order.
10. **Accessibility measures.** The pass threshold and states for the "automated accessibility check" (R28), what "text can grow to 200%" means (browser zoom or root font size), and whether focus-on-error applies to the people form.
11. **Traceability.** Tests cite AC numbers, but the spec only has R numbers. *Would help:* an R→AC table, or tests named by R number.
12. **Speed.** "Usable in under 3 s" is in the profile and plan but not in the spec, so it has no acceptance example.

## Needs a human

- Run `npm run check` (end to end in Chromium and WebKit, axe, keyboard flow, speed) on a machine with browsers installed. Confirm F2 (Enter twice reopens the panel) while there.
- Try it on a real phone at 360 px, and do a short screen-reader pass. Both are listed in the plan as manual.
- Decide the policy on invisible and format characters (F1, F12) and on several tabs (F4).
- Review the Italian wording against intent, and decide whether "BuddySplit", "!" and the signs may live outside the catalogue (F11).
- Decide the thousands grouping for displayed amounts (F5).
- `buddysplit/test-results/.last-run.json` was overwritten by my failed e2e attempt. It is git-ignored and harmless, but a human may want to know.
