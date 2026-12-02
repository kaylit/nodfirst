# Roadmap

## Features
1. Split expenses – one screen: people, equal-split expenses, balances and minimal payments, data kept in the browser – depends on: none – closed 2026-12-02 (findings accepted: F3, F4, F5)

The whole first version fits one screen and a few rules, so it is one feature. Splitting it would add a full round of approvals per part.

## Follow-ups
- Remove `version` and `description` from `package.json`, or name them in a plan (F3) – from verification 001
- Reject blank-looking names (U+2800, U+3164) and ignore invisible format characters when comparing names (F4) – from verification 001
- Empty-state texts while the unreadable-data notice is shown (F5) – from verification 001
- Manual checks M1-M6 on real phones (iPhone, Android, themes, screen reader, timing, large text) – from verification 001

## Open decisions
- D1 – test tools – in the plan of feature 1 (profile, Section 11)
- D2 – where the page is published – before the first release (profile, Section 11)
- D3 – rounding of cents – in the spec of feature 1 (profile, Section 11)
