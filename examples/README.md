# Examples

> **Made with versions up to 0.9,** when NodFirst led the whole work with specs, plans and reviews. Version 0.15 no longer writes most of these documents. They stay as a record of real runs; what the kit writes today is in the manual, "Keep the description true".

| Example | What it shows | Real or illustrative |
|---|---|---|
| [`shortz/`](shortz/) | A whole feature of a deployed web app, from `init` to `verify` (three runs, another model), with the findings the human accepted and what the run taught the kit | **Real** |
| [`buddysplit/`](buddysplit/) | A whole small product in the Guided profile, from `init` to closing in under an hour and a half: one feature, twelve tasks, two change requests, two verification runs | **Trial** (the maintainer playing a non-technical person) |
| [`book-club/`](book-club/) | The files an agent drafts in a Guided project (profile, roadmap, first spec), and the review a careful reader does before approving | **Illustrative** |

The documents of Shortz and BuddySplit were written before 0.10.0, so they mention the old command names (`/nodfirst-verify` became `/nf-review`, removed in 0.15.0). All the examples come from before 0.11.0: their approvals are inside each document, not in `project/approvals.md`.

More examples will come from real projects (see `ROADMAP.md`). If you used NodFirst and can share a feature's documents, open an issue.
