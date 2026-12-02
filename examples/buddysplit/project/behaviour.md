# What the product does today

> Owned by this project. One line per requirement in force, ID first (`001-R3`), grouped by area; the details are in the spec the ID names.
> Updated when a feature or fix is closed (`verify`, "Closing the feature"; `fix`). Withdrawn requirements disappear. Keep each line short: this page is read instead of every old spec.

## People
- 001-R1 Add a person by name.
- 001-R2 Name 1-30 visible characters after trimming; otherwise rejected with a message.
- 001-R3 No duplicate names (case and accents ignored).
- 001-R4 At most 12 people.
- 001-R5 A person in no expense can be removed.
- 001-R6 A person in any expense cannot be removed; the app says why.

## Expenses
- 001-R7 Record an expense: description, amount in euro, one payer, one or more sharers.
- 001-R8 Description 1-60 visible characters after trimming.
- 001-R9 Amount > 0 and at most 99.999,99 €, max two decimals, comma or dot.
- 001-R10 At least one sharer; the payer may or may not share.
- 001-R11 Equal split in cents; leftover cents one each to the first sharers in the order of people.
- 001-R12 At most 500 expenses.
- 001-R13 Edit every field of an expense, same rules.
- 001-R14 Delete an expense after confirmation.
- 001-R30 Exactly one payer from the group; missing payer rejected with a message.

## Result
- 001-R15 Each person's balance is shown; balances add up to zero.
- 001-R16 Payment list settling everything with the fewest payments.
- 001-R17 When all are even, a message replaces the payment list.
- 001-R18 Balances and payments update at once after every change.

## Saving and reset
- 001-R19 People and expenses saved in the browser after every change, back on reopening.
- 001-R20 Saved data validated on opening; if broken, none is used, the app says so and offers to start empty.
- 001-R21 If saving is not allowed, the app says so and keeps working until closed.
- 001-R22 "Azzera tutto" deletes everything after a confirmation that it cannot be recovered.

## Whole page
- 001-R23 A quick repeated submit creates the item once.
- 001-R24 After a rejected input, what was typed is kept.
- 001-R25 Names and descriptions shown as plain text; messages never repeat input.
- 001-R26 Italian text; amounts in the form "12,50 €".
- 001-R27 Empty states for no people and no expenses, saying what to do next.
- 001-R28 Usable at 360 px; accessibility and design rules of the profile.
- 001-R29 No data leaves the device.
