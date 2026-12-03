# NodFirst roadmap

Update this file whenever a step is done or a new one appears; record finished work in `CHANGELOG.md`.
Status: `[ ]` to do · `[~]` in progress · `[x]` done.

## Toward 1.0 (criteria)
- [ ] Used end to end on at least one real web project and one real library, with lessons applied.
- [ ] A non-technical person follows the manual alone in the Guided profile and completes `init` and one feature up to `verify`.
- [ ] A team uses the Team profile on one feature, with approvals by role and a pull request.
- [ ] All playbooks and modules marked "not yet proven" have been used once, or are removed.

## Direction (decided 2026-12-02; reasons in `maintainers/CONTEXT.md`)
Validate first, then build, in this order:
- [~] **Validate:** rerun BuddySplit with 0.4.0 (does size follow the product?) *— done 2026-12-02: yes for features, stack and tasks; documents still about 14,000 words; fixes in 0.5.0* — and one real non-technical person on an idea of their own, trying the guided acceptance check by hand. Build the moves below only if they confirm the direction.
- [ ] **1. Guided acceptance check ("Try it yourself").** At the end of `verify`, turn the acceptance criteria into plain steps the human runs on the real product ("open the page, type Anna twice, you should see…"), marked yes or no; a "no" becomes a fix. Grows from today's "Needs a human"; becomes the central moment of a feature.
- [ ] **2. Fewer documents, more questions.** The spec becomes the record of the interview; the box is the only part the human must read. Measure and publish lines of Markdown per line of code.
- [ ] **3. Proportion by default.** One question at the start of each request routes to `fix`, a short cycle or the full cycle; approvals stay where the human can judge (what, costs and data, result). Answers the remarks heard so far: a minimal feature split into too many tasks; time spent managing approvals.
- [ ] **4. Life after v1.** A plain-language phase to put the product online and keep it running: accounts and who owns them, monthly cost, where the data is and how to restore it, what to do when it breaks, how to update. `behaviour.md` is the start of the product's handbook.
- [ ] **5. Measured honesty.** For each version, a public sheet per real run: time, approvals, lines of documents and code, defects found by `verify` that tests missed.

## Next
- [ ] **Tutorial: a habit diary.** Written from a real run by the maintainer with his own tool (Guided, kit 0.8.x): every question, document and approval, and the notes on where he stopped to think; replaces the placeholder page in the manual.
- [ ] **Validate 0.7.0 and 0.8.0:** run `init` again on the website-engine idea and compare with the 0.6.0 profile: are SEO redirects, image rights, cookies and business details named, and how many questions were asked?
- [~] **Small-project size.** *Measured 2026-12-02 (`maintainers/trials/light-buddysplit/`): 13,380 words down to 2,791; an independent verify on the light files still found the main Medium defect. Repetitions removed in 0.6.0.* Still to decide, after a real run: one ID series for requirements and criteria (tests must use the same IDs), and the design phase folded into the spec for one-screen features (it found a real gap on BuddySplit). Also measure what a non-technical reader opens.
- [~] **Turn the Shortz lessons into kit changes,** one at a time (`examples/shortz/README.md`, "What this run taught the kit"); record them in `maintainers/lessons-origin.md`. *Lessons 1–4 in 0.2.0 (3 partly); the `AGENTS.md` part of 5 in [Unreleased]; the rest of 5 (narrow skeletons) and 6 (fix skipped) wait for a second project.*
- [~] **First real project with NodFirst 0.1:** run `init` to `verify`; check the working profile, Git checkpoints and command files in at least two tools. *Done once (Shortz, Solo, Cursor; `examples/shortz/`); a second tool still to try.*
- [~] **Manual test with a non-technical reader:** record where they get stuck; fix the manual. *Simulated once by the maintainer (BuddySplit, 0.4.0); a real non-technical person still to do.*
- [x] **Rerun BuddySplit with 0.4.0** as a short example for `examples/`: one feature, English specs, light stack; compare with the targets in `maintainers/trials/buddysplit-2026-11-30.md`.
- [ ] **Try `adopt`** on an existing code base.
- [~] **Try `verify` with a different model** from the one that implemented; compare its findings with a human review. *Three runs on Shortz (Grok 4.7 High after Cursor Auto); human review comparison still to do.*
- [ ] **Try `clarify`, `design`, `design-system` and `specify` Mode C** on a real feature, with images and a design-tool file. *`design` used on Shortz.*
- [~] **First `mobile`, `desktop` or `backend` project:** review the module line by line; change its state. *`backend` used on Shortz; line-by-line review still to do.*

## Backlog
- [ ] **One command, `/nf` (proposed 2026-12-03, not decided).** Typing `/nf` reads the state (as `next` does) and offers the next step as choices; words after it route to the right phase (`/nf add payments` → `specify`, `/nf the total is wrong` → `fix`). Short per-phase names (`/nf-plan`) for direct use; `/nodfirst-…` kept for one version. Touches the adapter builder, manual, README, site and examples; check for clashes with other tools' commands; Codex uses `$nf`.
- [ ] **Sketch mode (proposed 2026-12-02, not decided).** A quick way to try an idea: one approval box instead of separate phases (no design, no analyze, a short plan). Three rules stay: tests still cover logic that touches money, data or security (C5, C6); everything made in Sketch is labelled "not verified", cannot close a feature and does not enter `behaviour.md`; turning a sketch into a real feature requires `verify`. No mode skips tests entirely: that stays an exception in the profile (Section 10), approved by the human with its reason. In Sketch, the business research of `init` is postponed by default. Decide after a real run of 0.6.0: only if slowness, not verbosity, is still the main complaint.
- [ ] Reading less of spec and plan in `implement` (only the parts a task cites): set aside in 0.3 (small savings, risk of missed rules); reconsider with real usage numbers from a coding tool.
- [ ] Enforcement hooks for coding tools (optional snippets that block edits before approval): write only after a real project shows a skipped gate.
- [ ] Optional document checker (stdlib-only script, or CI action): IDs, traceability, leftover `TBD` or `[NEEDS CLARIFICATION]` in approved files, statuses. Decided for 0.1: Markdown only; re-evaluate after real use.
- [ ] Command files for more tools (Gemini CLI, Windsurf, others) once their formats are checked.
- [ ] Module for features built on AI models (prompts, models, evaluation, safety). Write only after a real project needs it.
- [ ] Optional light mode of `init` for tiny projects (fewer questions).
- [ ] Open items from the origin web project: browser coverage in end-to-end tests (Firefox); database-backed tests need a proxy container with a pinned image tag.
- [ ] Manual in other languages (decision so far: English only).

## Done
- [x] 0.8.1: the manual rewritten in six groups (Get started, Guides, Concepts, Commands, Look up, Help), one page per command, FAQ, What's new, four new pictures, new logo.
- [x] 0.8.0: questions and approvals as choices (buttons where the tool has them, numbers elsewhere); chosen stack in the profile, research otherwise; new modules `ai`, `automation`, `data` (not yet proven).
- [x] 0.7.0: goal first and business research in `init` (`project/business.md`), no fixed number of questions, document language always shown.
- [x] 0.6.0: fewer words, same rules: grouped test strategy, exceptions-only constitution check, default tests written once in tasks, messages by meaning in `design`.
- [x] 0.5.0: from the BuddySplit rerun: say each thing once in plan and tasks, `analyze` required, everything in the human's language, Guided boxes by effect, task size as a signal, likelihood and when-to-close in `verify`, class-of-input fixes; BuddySplit example.
- [x] 0.4.0: from the first Guided trial: five-line reports, Guided stop rule, change requests before edits, plain-word boxes in the conversation language, English specs by default, lightest stack and grouped tasks, severity by impact, closing with open tasks, Follow-ups.
- [x] 0.3.0: "What you are approving" box, `project/behaviour.md`, drift warning in `next`, lighter `tasks.md`, `design.md` in `implement`; tool and `AGENTS.md` decisions from Shortz.
- [x] 0.2.1: light track end to end (how a fix finishes, `verify` on a light fix), `CHANGES.md` for `init update`; first real use of `fix`, `init update` and closing.
- [x] 0.2.0: lessons from Shortz (closing a feature, Needs-a-human checks and exact verdicts, re-run rule, lessons in every project), maturity states updated, real example.
- [x] `examples/`: a small **real** feature (spec, plan, tasks, analysis, verification) with "why it is done this way" notes, taken from a real run: `examples/shortz/`.
- [x] Flow proven on a web project (partly) and on a library (fully), before the first release.
- [x] Modules `web`, `library`, `backend`, `mobile`, `desktop` written.
- [x] Manual for non-technical readers.
- [x] Documentation site (GitHub Pages), generated from the repository files.
- [x] 0.1.0: name, licence, kit/project separation, working profiles, `adopt`, `next`, `verify`, `fix`, command files.
