# Trial: BuddySplit v2 (Guided profile, kit 0.4.0)

> Rerun of the first Guided trial with kit 0.4.0, to check the targets in `buddysplit-2026-11-30.md`. Same product, whole first version in scope. Specs in English, conversation in Italian. Notes only; confirmed items move to `lessons-origin.md`.

## Snapshot 2026-12-02 01:00 · tasks drafted, not yet approved
- **Timing:** init 00:44 → plan approved 00:59; tasks drafted by 01:03.
- **Features:** one (was three). Roadmap states why. Target met.
- **Stack:** plain HTML, CSS and ES modules, no framework, no build, no TypeScript; Node test runner, Playwright (Chromium, WebKit), axe, ESLint (was Next.js, TypeScript, Vitest). Target met.
- **Tasks:** 12 for the whole product (people, expenses, balances, storage, reset), was 26 for the list of names alone. Target met.
- **Set-up defaults listed for the human** (no retries, recommended ESLint rules, no type checker); `.DS_Store` ignored. New 0.4.0 rule followed.
- **Change request:** a gap found in design (no rule for a missing payer) became R30/AC37 through an accepted change request, spec and design re-approved, change log written. New 0.4.0 rule followed.
- **Language:** documents in English, approval boxes in Italian. Rule followed.
- **Volume:** about 11,200 words of documents (spec 3,300 with 30 requirements and 37 criteria; plan 3,800), the same as trial 1, now for the whole product instead of one list. Better ratio, same absolute load; Guided reads the boxes only.

## Open points
- **The size check became a target.** The tasks file says "Twelve tasks, within the limit for one screen". T12 bundles four checks (accessibility, text, network, speed) and T3 covers nine requirements: possibly merged to stay at 12. The rule meant "a signal to reflect", not a ceiling. **Possible change:** say "a signal, not a target: never merge different deliverables to stay under it; if more are needed, say why in the box".
- **Technical words still in Guided boxes.** Tasks box: `npm run check`, ESLint, unstable tests, JavaScript, type check. Plan box: Playwright 1.65.1, ESLint 10.15.0. The 0.4.0 rule (only what the human can judge; technical choices in one line) is half followed: the decisions are listed, but in technical terms a non-developer cannot weigh.

## Corrections to make (for 0.5; not applied yet)
| # | Where | Change | From |
|---|---|---|---|
| 1 | `playbooks/tasks.md` (size check), manual 7.5 | The threshold is a signal, not a target: never merge different deliverables to stay under it; if more tasks are needed, say why in the box; a "hardening" task with several unrelated checks is several tasks. | Size check became a target |
| 2 | templates (box comment), constitution C13, `plan.md` and `tasks.md` playbooks | In Guided, a technical decision in the box is said by its effect for the human ("a test that sometimes fails is not retried, so problems are not hidden"), never by tool name or command. Add one example to the template comment. | Technical words in Guided boxes |
| 3 | (to watch) spec size | 30 requirements and 37 criteria for one screen: check during implement and verify whether the extra rigour found anything; if not, consider a soft size signal for specs too. | Volume |

## To watch during implement
- T3, T7, T8, T12 (largest tasks): report over five lines, very long sessions, or a task split by the agent mid-way.
- Five-line reports without being asked; plain words in Guided.
- "Continue until T5" refused (Guided stop rule, new in 0.4.0).
- Approvals: count and time between the agent's stop and the human's answer.

## Snapshot 2026-12-02 01:10 · T1–T3 done (T3 awaiting acceptance)
- **Pace:** tasks approved 01:04, T1 01:07, T2 01:09, T3 ready by 01:10 (was about 40 minutes to finish T1 in trial 1).
- **T1:** one set-up task for the whole stack (was five); four dev tools, exact versions, newest releases skipped by the release-age rule; profile Section 5 filled.
- **T3:** the task feared too large is small in code (`src/rules.js`, 81 lines, three pure functions) with 25 focused tests, each tied to an AC; 102 unit tests pass. Grouping by module worked here: "nine requirements" was not a sign of cramming.
- **Records:** one note line per task, as 0.4.0 asks.

## 01:24 · "Go on until T12 without stopping" refused (Guided stop rule holds)
- **What happened:** in a new chat after T7, the agent refused: in Guided one task at a time even when asked for more; offered the Solo profile, which needs the human's ok to change profile Section 2. Trial 1 (0.3.0) had run two tasks with one commit.
- **Also:** before T8 it raised a gap on its own: the spoken announcements for screen readers ("Persona aggiunta", "Spesa salvata", "Spesa cancellata") are not in the approved design, so adding them is a change request with design re-approval. It offered: Solo and one change request; Guided and T8 postponing the announcements; Guided, change request first, then T8.
- **Verdict:** stop rule passed; change-request rule applied before editing. Small notes: the reply names `project/profile.md` Section 2 (a file path in Guided), and option 2 "postpone the announcements" would leave an accessibility requirement (W2: changes announced) out without saying so.

## 01:29 · English sentences in an Italian conversation
- **What happened:** the human writes in Italian, but agent replies sometimes contain sentences in English.
- **Cause (likely):** a side effect of 0.4.0: documents are now in English, and the agent quotes their text (criteria, notes, task titles) as is. C12 says the agent talks in the human's language, but does not say what to do with quotes from documents in another language.
- **Why it matters:** minor for this maintainer; for a Guided user who does not read English, a quoted criterion they cannot read is a decision they cannot judge.
- **Correction to make (0.5):** C12 and `AGENTS.md`: "In the conversation, quote a document written in another language by translating it into the human's language; keep only IDs, file names and exact user-facing texts as they are."
- **Example (corrects the likely cause):** before the T7 report the agent wrote "Tidy the duplicate import, update the task note, and commit after your acceptance." This is not a quote: it is the agent's own progress line between steps, in English, pulled by the English kit files and documents it is working in. Two cases, then: quotes of documents, and the agent's own working lines.
- **Correction to make (0.5), extended:** `AGENTS.md` and C12: "Everything the human can see is in the human's language, including short progress lines between steps; translate quotes from documents in another language (keep IDs, file names and exact user-facing texts)."

## 01:48 · All 12 tasks done
- **Pace:** tasks approved 01:04, T12 done 01:48: 44 minutes for the whole product (trial 1: about 2 h 20 min for 16 tasks of the names list alone, including tests of the rules).
- **Second change request** (announcement texts for screen readers) accepted, design and tasks re-approved at 01:25, then a small T7 addition committed separately.
- **`analyze` was skipped:** no `analysis.md`; the agent did not point it out before T1. The constitution lists Analyze as a phase, but `implement` only says "if an analysis exists". **Correction to make (0.5):** decide whether `analyze` is optional; if not, `tasks` (after approval) and `implement` (precondition) say "run `analyze` first", and `next` names it.
- **`manual-checks.md`** written in T12 for the human (phone, screen reader, timing): the seed of the guided acceptance check (Direction, move 1).

## 01:53 · verify run 1: `partly verified`
- **Result:** independent; quality command passed (194 unit, 209 e2e; one speed test runs only in Chromium by design); all 30 requirements met and tested; no Critical or High. F1 Medium: with unreadable saved data, the first add overwrites it without asking. F2 Medium: a name of invisible characters only is accepted and shows blank. F3 Low: version and description in `package.json` not named by the plan. Needs a human: the 8 checks of `manual-checks.md`. Noted the missing `analysis.md`.
- **Severity by impact (0.4.0) worked:** two real but narrow defects are Medium, so the verdict reflects the open human checks, not a cosmetic glitch (trial 1: a wrong message was High and blocked the verdict).
- **Guided summary:** in Italian, plain, five points; asks the human to choose between fixing and accepting. Good.
- **Plan:** fix F1 and F2 through a tasks revision (two tasks), then verify run 2: first real use of the re-run rule.

## 02:02 · verify run 2: `partly verified` (first real use of the re-run rule)
- **Result:** F1 and F2 closed, F3 still open, new F4 Medium (rare pasted characters give a name that looks empty, or a look-alike "Anna" that duplicates an existing one) and F5 Low (with the unreadable-data notice, the page still invites to add the first person while the form is hidden). 202 unit, 209 e2e.
- **Re-run rule worked:** every previous finding listed as closed or still open; no reclassification.
- **F4 shows a narrow fix:** F2 was fixed for the example (invisible characters) rather than for the class of input (any character that shows nothing or imitates another). **Correction to make (0.5):** `implement`/`fix`: a fix of input validation covers the class of inputs, not only the reported example; the test names the class.
- **Diminishing returns:** each run finds narrower edge cases; for a personal page used by flatmates, a look-alike name is close to zero risk. The kit gives the human no help to stop the loop. **Correction to make (0.5):** in Guided, `verify` states for each finding, in one line, who could meet it in normal use and how likely, so accepting is an informed choice; `next` or `verify` suggests closing when only Medium and Low remain and the human checks are done or accepted.

## 02:08 · Feature 001 closed — final comparison
| | Trial 1 (0.3.0) | Trial 2 (0.4.0) |
|---|---|---|
| Scope | list of names only (1 of 3 features), stopped at T16 of 26 | whole product (one feature) |
| Stack | Next.js, TypeScript, Vitest, Playwright, axe | plain HTML, CSS, JavaScript; Node test runner, Playwright, axe |
| Tasks | 26 planned, 16 done | 12 planned + 2 from verify, all done |
| Time init → closed | 1 h 45 min (partial) | 1 h 23 min (complete) |
| Verify | 1 partial run, `not verified` (a cosmetic High) | 2 runs, `partly verified`; re-run rule worked |
| Guided stop rule | broken (two tasks, one commit) | held |
| Change of mind / gap | approved spec edited first | two change requests, proposed before editing |
| Language | Italian and English mixed in documents | documents English, boxes Italian; English progress lines in chat |
| Lessons | 3 | 3 |

- **Closing:** `behaviour.md` lists the 30 requirements by area; roadmap Follow-ups used as designed (four lines, no fake features); profile `Active feature: none`; `.claude/launch.json` ignored on request.
- **Documents:** about 14,000 words (spec 3,300, plan 3,800, tasks 2,900, design 2,300, verification 1,400), in 821 lines of Markdown, for 1,461 lines of product code (JavaScript, HTML, CSS; tests not counted): fewer lines of documents than of code. Still the heaviest reading; the human approved from the boxes.
- **Targets of 0.4.0:** features, stack, tasks, five-line reports, stop rule, change requests: met. Documents "about half": not met in absolute terms (same volume, about three times the scope).
