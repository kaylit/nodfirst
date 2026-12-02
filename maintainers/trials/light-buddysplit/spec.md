# Spec 001: Split expenses

- **Status:** Approved · **Size:** light (one screen; no accounts, server or payments) · 2026-12-02

## What you are approving
- One screen: add the housemates, record expenses (what, how much, who paid, who shares it equally) and see at once who owes whom, with the fewest possible payments.
- You can edit or delete an expense; a person who appears in an expense cannot be removed; "Reset all" deletes everything after a confirmation.
- Decisions taken for you: leftover cents go one each to the first people of the expense; at most 12 people, 500 expenses and 99,999.99 € per expense; deleting an expense also asks for confirmation.
- Not in this version: unequal splits, other currencies, sharing between phones, export, offline use. Data stays on this phone, in this browser.

## Goal
Flatmates record who paid what and see each person's balance and the fewest payments that settle everyone. One group, one phone, no account, no server.

**Terms.** A *balance* is what a person paid minus their shares, in cents; positive means the person is owed money. The *order of people* is the order of adding; edits never change it.

## Rules
Each rule is testable as written; its example is its acceptance test. Every rejection shows a message next to the field that says what to correct, never repeats the input, and keeps what the user typed.

**People**
- **R1** Add a person by name. *E.g.* empty group, add "Anna" → "Anna" is listed.
- **R2** A name is trimmed and has 1–30 visible characters; a text with no visible character counts as empty; control characters are rejected. *E.g.* "  Anna  " → "Anna"; "" and "   " rejected; 30 accented letters accepted, 31 rejected.
- **R3** No two names alike, ignoring case and accents. *E.g.* with "Anna": "anna", "ANNA", "Ánna" rejected.
- **R4** At most 12 people. *E.g.* the 13th is rejected and the list stays at 12.
- **R5** A person in no expense can be removed; the others' balances do not change.
- **R6** A person who pays or shares any expense cannot be removed; the message says to change or delete those expenses first. *E.g.* payer only, sharer only: both stay.

**Expenses**
- **R7** An expense has a description, an amount in euro, one payer and one or more sharers, all from the group. *E.g.* Anna, Bruno, Carla; "Groceries" 30,00 paid by Anna, shared by all → listed with those values.
- **R8** A description is trimmed and has 1–60 visible characters (same visibility rule as R2). *E.g.* "" and "   " rejected; 60 accepted, 61 rejected.
- **R9** An amount is above 0 and at most 99,999.99, with at most two decimals, comma or dot; no thousands separators. *E.g.* "12,5", "12.50", "12" → 12,50 / 12,50 / 12,00; "0", "-5", "abc", "", "12,505", "100000", "1.000,50" rejected; "99999,99" accepted.
- **R10** At least one sharer; the payer may or may not share. *E.g.* Anna pays 30,00 shared by Bruno and Carla → +30,00, −15,00, −15,00.
- **R11** Equal split in whole cents; leftover cents go one each to the first sharers in the order of people. *E.g.* 10,00 among Anna, Bruno, Carla → 3,34 / 3,33 / 3,33; 0,01 among three → 0,01 / 0,00 / 0,00; 10,01 between Bruno and Carla → 5,01 / 5,00.
- **R12** At most 500 expenses. *E.g.* the 501st is rejected and the list stays at 500.
- **R13** Every field of an expense can be edited under the same rules; an invalid edit keeps the old values; the list position stays.
- **R14** An expense is deleted only after confirmation; without it nothing changes.
- **R30** The payer must be chosen. *E.g.* saving with no payer is rejected with "choose who paid", nothing is added and typed values stay; in an edit the payer can be changed but not cleared.

**Result**
- **R15** Each balance is shown; for any set of expenses they add up to exactly 0,00.
- **R16** A list of payments settles everyone with the fewest payments possible, none of 0,00 or less. *E.g.* Anna paid 30,00 shared by all three → Bruno pays Anna 10,00, Carla pays Anna 10,00; balances +30, +20, −30, −20 → exactly 2 payments, not 3; random sets of 12 people → every balance is 0,00 once all payments are made.
- **R17** When all balances are zero (also with no expenses), a message says everyone is even, in place of the list.
- **R18** Balances and payments change at once after every change to people or expenses, with no reload or extra action.

**Saved data**
- **R19** Data is saved in the browser after every change; reopening shows the same people and expenses, in the same order, with the same values.
- **R20** On opening, the saved record is checked against every rule above. If anything fails (unreadable, unknown version, unknown payer, 13 people…), nothing of it is shown, a notice says so, and adding is not offered; the only way on is "Start again" with confirmation. Until then the saved data stays untouched, also after reload.
- **R21** If the browser refuses saving, a notice says so and the page keeps working until it is closed.
- **R22** "Reset all" deletes all people and expenses after a confirmation that says the data cannot be recovered; the page stays empty after reload; without confirmation nothing changes.

**Everywhere**
- **R23** A repeated submit (double tap, Enter twice) creates one item and shows no error.
- **R24** After a rejection, every field keeps what the user typed. *E.g.* amount "abc" with the other fields filled.
- **R25** Names and descriptions are shown as plain text. *E.g.* `<b>x</b>` and `<img src=x onerror=alert(1)>` appear literally, nothing runs, no message repeats them.
- **R26** Every visible text is Italian; amounts read "12,50 €".
- **R27** Empty states say what to do next: no people → add the first person, and no expense button; people but no expenses → record the first expense.
- **R28** At 360 px: no horizontal scrolling, controls at least 44×44 px, no violation in the automated accessibility check, the whole flow works with the keyboard alone.
- **R29** No network request after the page has loaded.

## Screen and states
- **Main page,** one column (at most about 640 px wide on large screens), top to bottom: notices; **People** (name field and "Add", one row per person with "Remove", "n of 12"); **Expenses** ("Add expense", rows newest first, each row opens the panel, "n of 500"); **Result** (one row per person: "is owed", "owes" or "is even", in words and with a sign, never by colour alone; then "To settle up": "Bruno owes 10,00 € to Anna"); **Reset all** at the bottom, secondary style.
- **Expense panel,** full screen on a phone, centred box on large screens: "Cancel" at the top, "Save" at the bottom; description, amount, "Paid by" (none chosen at first), "Shared by" (all ticked in a new expense); in an edit also "Delete expense".
- **Confirmations** (delete, reset, start again): a small box; the safe button comes first.
- **Every area has its empty, error and limit state** (R4, R12, R17, R27) **and both notices can appear** (R20, R21); none has a loading or offline state.
- **Accessibility:** visible labels; repeated buttons include the person's or expense's name; errors linked to their field and announced, focus on the first wrong field; a short announcement after add, remove, save and delete; the result is a polite live region; panel and dialogs keep focus inside, give it back, close with Escape; WCAG 2.2 AA contrast; text can grow to 200%; motion off when the phone asks for less.
- **Texts** live only in the text catalogue `src/messages.it.js`; when a phase adds or changes a text, its box shows it.

## Out of scope
Unequal splits; other currencies; several groups; sharing, sync or accounts; export, import or printing; marking payments as made; dates, categories, notes, undo; installing as an app; other languages.

**Accepted risks:** whoever holds the phone sees and changes the data; clearing the browser or changing phone loses it.
