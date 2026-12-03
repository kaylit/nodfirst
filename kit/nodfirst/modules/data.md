# Module: Data and reports

> **⚠ NOT YET PROVEN.** This module has never been used on a real project. Its rules come from current guidance (sources at the end, verified on 2026-12-03). `init` asks the human to confirm before using it, and the first project that uses it reviews every rule.

**Version:** 0.1
**Scope:** projects whose main result is data: imports, cleaning, transformations, spreadsheets, reports, dashboards, scheduled extracts. Not the training of models. A report shown in a browser also activates `web`; a scheduled run that connects services, `automation`.
**State:** not yet proven.

## Rules (in addition to the constitution)

- **DA1 – Every input is described and checked.** Each source has an expected shape: columns, types, units, formats, character encoding, date format and time zone, decimal separator. It is checked before use; a broken input stops the run with a readable message and never produces a silently wrong result.
- **DA2 – Business rules on data are checks.** Unique identifiers, required fields, ranges, totals that must match: each is a check that runs every time, not a note.
- **DA3 – Transformations are tested on small known data.** Fixed input sets with expected outputs, including empty input, duplicates, missing values, extreme values and mixed formats.
- **DA4 – Results can be reproduced.** The same inputs give the same outputs; running again does not duplicate rows. Each result records the version of the code and the inputs it came from. No hand edit between steps unless it is recorded.
- **DA5 – Every number has a definition.** Each figure in a report has a written definition in the spec (formula, filters, period, time zone, rounding), and totals reconcile with the source.
- **DA6 – Personal data is minimized (C6).** Only the fields needed; reports aggregate or pseudonymize where they can. Who may see which report, how it is shared (beware of open links), how long data is kept: in the spec and in `project/business.md`.
- **DA7 – Failures and age are visible.** A failed scheduled run tells a named person; every report shows the date of its data.
- **DA8 – Readable by everyone (C7).** Charts have a text or table alternative, colour is never the only meaning, and labels say units.

## Typical quality gates (copy into `project/profile.md`, Section 6)
1. Tests of the transformations on fixed data, 2. input and business-rule checks pass on the real sources, 3. a second run gives the same result, 4. totals reconcile with the source, 5. the gates of the other active modules.

## Checklists

**Specify.** Each source and its shape (DA1); each figure and its definition (DA5); who reads what and how it is shared (DA6); how fresh the data must be; what happens when a source is late or broken.

**Plan.** Research now, with sources and dates: the lightest tool that fits (a spreadsheet, a script, a database, a reporting tool), its cost and limits, and how data leaves it. Where checks run and how the fixed test data is built.

**Tasks.** Order: input checks and fixed test data first, then each transformation with its tests, then the report and its definitions, then a full run compared with the source.

## Typical open decisions
Tools and where data is stored, how often it runs, who sees which report, retention.

## Sources (verified on 2026-12-03; check for newer versions in the plan)
Data-quality practice: validate schemas, encode business rules as checks, test transformations with fixtures, make steps idempotent; bad data is silent unless checked.

## Proven and not yet proven
- **Not yet proven:** every rule above.
