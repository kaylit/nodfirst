# Trial: BuddySplit documents in a light size

> A test, not a kit change. The same BuddySplit feature, written again in the light size proposed in `ROADMAP.md` ("Small-project profile"), to see what it saves and what it loses.

## Words
| Document | Original (`examples/buddysplit/`) | Light | Change |
|---|---:|---:|---:|
| spec + design | 3,266 + 2,290 | 1,358 | −76% |
| plan | 3,832 | 635 | −83% |
| tasks | 2,884 | 484 | −83% |
| profile | 1,108 | 314 | −72% |
| **Total** | **13,380** | **2,791** | **−79%** |

Not rewritten: `verification.md` (it is the output of the test below), `behaviour.md`, `design-system.md`, `lessons.md`, `roadmap.md`, `manual-checks.md`.

## What changed
- **One series of IDs.** Each rule carries its own example, which is its acceptance test; R-numbers are kept so they match the original (R*n* here = R*n* plus its criteria there). The edge-case list is gone: the examples hold it.
- **No design file.** Its screens, states and accessibility are a section of the spec; the copy table is gone, since `src/messages.it.js` is the source.
- **Plan: only decisions with a real alternative,** one line per test level instead of one row per criterion; no constitution table, interface table or security table (their content is in the rules).
- **Tasks: title, rules covered, one note.** No test list or "done when" per task (the header says it once).
- **Kept:** the boxes, traceability by ID, the human checks, the defaults that could weaken a check.

## What may be lost
- **Exact texts.** Without the copy table, nothing written says what each message reads, so a verifier cannot catch a wrong wording, only a missing one.
- **"Fails if" per criterion.** The examples say what must pass, not always what would break the test.
- **The design phase as a separate look.** It found a real gap (no payer chosen, now R30). Here the spec's "every area has its empty, error and limit state" line is the only guard.

## The test (next step)
An independent agent, which has not seen the original documents, verifies the current BuddySplit code (`buddysplit-v2`) with only these four files. Run 2 on the original documents found: every requirement met; F3 (Low, package metadata), F4 (Medium, blank-looking or look-alike names from rare pasted characters), F5 (Low, empty-state text while the unreadable notice is shown).
- **Light size holds** if it finds F4 and F5 and reports no false finding caused by a missing detail.
- **It fails** if it misses F4 or F5, or if gaps in these files make it guess. Each miss names the part that must not be cut.

## Result (2026-12-02)
An independent agent verified the code with only the four light files: **partly verified**, no Critical or High, two Medium, eleven Low, twelve gaps listed (`verification.md`).
- **Found:** the original run's F4 (invisible and look-alike names), as its F1.
- **Missed:** the original F5 (empty-state text under the unreadable notice); it found a neighbouring defect in the same state instead (its F3, "Reset all" still offered). The original F3 (package metadata, Low) was also missed.
- **New, not found on the original documents:** two tabs overwrite each other (Medium); Enter twice reopens the panel; focus and stale-message issues; a tampered `nextId`; right-to-left characters in names.
- **Caused by the light files:** no intended wording (gap 4); tests cite AC numbers the light spec does not have (gap 11, F13); R20 written more strictly than the original, which turned "Reset all" under the notice into a finding (F3, possibly false).
- **Not a clean comparison:** end-to-end tests could not run here (no test browsers), and this agent was asked to hunt harder than the original run, so the higher number of findings says more about the prompt than about the documents.

**Reading:** the light size kept what matters for judging behaviour; the Medium defect was still found. Three things must not be cut: the list of user-facing messages (short, meaning only), the per-state detail of blocking notices, and one ID series shared by spec and tests.
