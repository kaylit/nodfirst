# Example: BuddySplit (a whole product, Guided profile)

**A trial run, complete.** The documents of a small web page built with NodFirst 0.4.0 from `init` to closing, in the **Guided** profile: the maintainer played a person who does not write code, answered in Italian, and approved from the "What you are approving" boxes. They are copied as they were when the feature closed. The code (plain HTML, CSS and JavaScript, about 1,500 lines, plus tests) is not included; the documents name its files as they were.

## The product
BuddySplit splits shared expenses between flatmates: enter the names, record who paid what and between whom it is shared, and see who owes whom with the fewest payments. No accounts, no server: the data stays in the browser of the phone or computer.

| | |
|---|---|
| Kit | NodFirst 0.4.0, unchanged |
| Working profile | Guided, Git checkpoints by the agent |
| Language | conversation and approval boxes in Italian, documents in English (the 0.4.0 default) |
| Module | `web` |
| Coding tool | Claude Code; implementation and verification in separate chats, verification by another model (C14) |
| Stack (chosen in the plan) | plain HTML, CSS and ES modules, no framework and no build; Node's test runner, Playwright (Chromium, WebKit), axe-core, ESLint |
| Size | 1 feature, 30 requirements, 37 criteria, 12 tasks plus 2 after verification, 202 unit tests and 209 end-to-end tests |
| Documents | 821 lines of Markdown for about 1,460 lines of product code (tests not counted) |
| Duration | 1 h 23 min from `init` to closing (2 December 2026), 27 commits |

## What to read, in order
| File | Look at |
|---|---|
| [`project/roadmap.md`](project/roadmap.md) | One feature for the whole first version, and why; the **Follow-ups** left at closing |
| [`spec.md`](specs/001-split-expenses/spec.md) | The Italian box at the top; R30 and the change log: a gap found during design, added through a change request |
| [`design.md`](specs/001-split-expenses/design.md) | One screen, its states and every text, including the announcements for screen readers added by a second change request |
| [`plan.md`](specs/001-split-expenses/plan.md) | The lightest stack first (option A, no framework); versions under seven days old skipped on purpose |
| [`tasks.md`](specs/001-split-expenses/tasks.md) | Twelve tasks for the whole product; tool defaults listed for the human; T13 and T14 added after the first verification |
| [`verification.md`](specs/001-split-expenses/verification.md) | Two runs: the second lists every earlier finding as closed or still open; the closure with F3–F5 accepted |
| [`manual-checks.md`](specs/001-split-expenses/manual-checks.md) | The checks only a person can do (phones, screen reader, timing), with the results |
| [`project/behaviour.md`](project/behaviour.md) | What the product does today: the 30 requirements on one page |
| [`project/lessons.md`](project/lessons.md) | Three lessons proposed by the agent at closing |

## How it went (from the commits)
| Time (CET) | Step |
|---|---|
| 00:44 | `init`: profile approved (Guided, one feature, module `web`) |
| 00:51 – 00:55 | spec and design approved; design found that nothing said an expense needs a payer: change request, R30 added, both approved again |
| 00:59 – 01:04 | plan and tasks approved |
| 01:07 – 01:23 | T1–T7, one commit per accepted task; T6 asked the human to look at colours and sizes |
| 01:24 | Asked to "go on until T12 without stopping", the agent refused: one task at a time in Guided |
| 01:25 | Second change request: the screen-reader announcements were missing from the design; design and tasks approved again |
| 01:32 – 01:48 | T8–T12 |
| 01:53 | `verify` run 1, new chat, another model: **partly verified**, no serious problem; F1 (unreadable saved data overwritten by the first add) and F2 (a name of invisible characters accepted) |
| 01:55 – 02:00 | T13 and T14 fix F1 and F2 |
| 02:02 | `verify` run 2: F1 and F2 closed, F3 still open, F4 and F5 new and narrow |
| 02:06 | Closed by the human with F3–F5 accepted, two manual checks done (keyboard, private window) and six accepted |

## What this run taught the kit
Compared with the first Guided trial on 0.3.0 (same product, stopped at task 16 of 26 for the list of names alone), 0.4.0 produced one feature instead of three, a plain stack instead of a framework, twelve tasks for the whole product, five-line reports, and held the rules it had broken before. It also showed what 0.5.0 fixes: the task-size check read as a target, technical words in some approval boxes, English progress lines in an Italian conversation, `analyze` skipped without a word, a fix that covered the example instead of the class of input (F2, then F4), and no help to decide when to stop verifying. Details: `maintainers/trials/` and `maintainers/lessons-origin.md` in the NodFirst repository.
