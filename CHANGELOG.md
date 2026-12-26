# Changelog

All notable changes to NodFirst. Format: one section per version, newest first.
Versioning: `0.x` until the criteria in `ROADMAP.md` are met; until then any minor version may change files.
Categories: **Added**, **Changed**, **Fixed**, **Removed**. Each entry names the files that changed (paths inside `kit/`), so users can replace only those; when only `nodfirst/` changed, replacing that folder is enough.

## [Unreleased]
<!-- Add entries here as you work; move them under a version when you tag it. -->

## [0.16.1] — 2026-12-26 — the safety check looks first at one person against another

**Updating from 0.16.0:** paste the installation sentence of the README, or replace `nodfirst/`. No change to `AGENTS.md`, the command files or `project/`.

- **Changed** `playbooks/safe.md` (0.6), after a real app: a partial report named what it had run, not that nobody had tried one visitor against another. Visitors without an account are tried too; live connections count as doors; a visible identifier is not proof; without that attempt the first line says so; after a fix, every screen that calls the door is tried. About 90 words more, only in a page opened on request.
- **Not tried:** these changes, on any app. The birthday list was not repeated: what an agent always reads has not changed.

## [0.16.0] — 2026-12-26 — before real people use it, the legal duties

**Updating from 0.15:** paste the installation sentence of the README, or replace `nodfirst/`. No change to `AGENTS.md` or the command files.

Asked for by the author: a check of what the law asks, not only of safety, for any kind of app, always from today's sources, at no cost to everyday work. No fault in a real project led to it; reading the kit showed that a prototype that becomes real, and a project with code, never met that search.

- **Added** `playbooks/duties.md` (about 300 words, opened only when asked): starts from the facts of the product, not from its kind; at most 5 searches and 10 pages; each duty is present, missing, later or to confirm; the report in `project/duties.md`, one line in the profile.
- **Changed** `playbooks/safe.md` (0.5): for real people, gives the words for that chat. Paid for by its version line, shortened. `project/profile.md`: the line for the duties, and a shorter comment. Both are now shorter than before.
- **Changed** `tools/check.sh`: `setup` also looks for `duties.md`.
- **Changed** `manual.md`: "Check the legal duties"; what to do about design, which left the kit in 0.15.0 without a word.
- **Tried:** four runs on three invented apps, by agents that did not write it: all the hidden faults found (`maintainers/trials/duties-2026-12-26.md`). **Not tried:** its last small corrections, a real app, a second check after a change. The birthday list, which the roadmap asks before every release, was not repeated, by the author's choice.
- **Changed** `maintainers/CONTEXT.md` and `ROADMAP.md`: the state after 0.15.1, how NodFirst stands beside other tools, a suggestion for trial 2. Nothing in the kit changes.

## [0.15.1] — 2026-12-26 — the commit checks miss less

**Updating from 0.15.0:** paste the installation sentence of the README, or replace `nodfirst/`. No change to `AGENTS.md`, the playbooks, the command files or `project/`.

Two agents reviewed 0.15.0; each fault below was reproduced on a copy before it was corrected. Nothing an agent reads has grown.

- **Fixed** `tools/check.sh`: a deleted test counted as the test of a sensitive change.
- **Fixed** `tools/check.sh`: the tests did not run when only a lock file changed.
- **Fixed** `tools/check.sh`: the tests run on the folder, so a file staged in one form and different in the folder was saved untried. Such a file now stops the commit; `Partial: <why>` says it is on purpose. Other files still being changed do not stop it.
- **Fixed** `tools/check.sh`: an empty line, or spaces, in `project/behaviour.md` counted as a description.
- **Changed** `tools/check.sh`: `*.rules`, `schema.sql` and names with `admin` are sensitive. General names (`customers`, `orders`) are not: too many false alarms.
- **Changed** `manual.md`: the above, and two limits (signed tokens are not recognised, a forgotten new file is not noticed).
- **Added** `.github/workflows/check.yml`: the tests of the script and the generation of the site at every push and pull request, on Linux and macOS. `test_check.sh`: 115 tests (95).
- **Considered and left out:** stopping every commit when the kit is missing (a branch older than NodFirst could no longer be saved); recognising every JWT (public ones and test data would be stopped).
- **Tried:** the 115 tests, on Linux with three shells and on the author's Mac. **Not tried:** Windows; the birthday list, which the roadmap asks before every release, was not repeated, by the author's choice: only the script changed, not what an agent reads. The rest as in 0.15.0.
- **Changed** `maintainers/CONTEXT.md`, written again for the current direction; **added** `AGENTS.md` and `CLAUDE.md` in the repository root, so that an agent opened here finds it.

## [0.15.0] — 2026-12-25 — smaller, and only where it helps

**Updating from any version:** paste the installation sentence of the README, then `/nf-start update`. Nothing in `project/` or `specs/` is deleted; the commit checks change (below). Going back: tag `v0.14.1`.

NodFirst stops leading the building and keeps three things: the agreement, the attempts on the delicate parts, a description that stays true. Why: on the same small prototype 0.13.0 used 7.8 million tokens against 1.2 of plan mode, without building better, and 0.14.0 showed that a shorter road still depended on many rules being followed. Research read on 2026-12-25 agrees: instruction files raise the cost by over 20% and in general do not improve results (arXiv 2602.11988); heavier harnesses change mostly the cost (2612.05657); agents follow outdated instructions instead of the code nine times out of ten, and one sentence reverses it (2610.30571); broken access control is the most common fault of apps made this way (2606.23130). The kit an agent can read goes from about 30,000 words to about 5,300, the manual from 24,000 to 5,000, `AGENTS.md` from 950 to about 450.

- **Changed** `AGENTS.md`: six rules instead of lanes. Kept: the yes before building, the questions about who does what, the search on the web, tests, trying is the human's, nothing destructive. New: when the description and the code disagree, the code shows what happens today, and the human is told.
- **Added** `playbooks/delicate.md` (one page, and what must always hold), `document.md` (`/nf-docs`), `start.md`, `status.md`; `project/decisions.md`.
- **Changed** `playbooks/safe.md` (0.4): another person's data first; every point gets a hostile attempt; the attempts stay as tests in the project's check command; the report is committed even when nothing is fixed; products without a server.
- **Changed** `tools/check.sh`: a commit that changes code also changes `project/behaviour.md`, or says `Behaviour: unchanged`; a file that looks sensitive comes with a test, or `Safety: <why>`; the tests run at every commit that changes code, the human's included; merges, rebases, cherry-picks and reverts are looked at only for secrets; second working copies, a kit in a subfolder and moved projects are handled; `install` says which test command is on. **Removed:** the check of approvals (which accepted a line whatever its decision). 95 tests, with three shells.
- **Changed** `project/profile.md`: one page, with "Next" and "Before real people use it". Old profiles still work.
- **Removed** `constitution.md`, `modules/`, `templates/`, the other playbooks, nine commands, `project/approvals.md`, `business.md`, `lessons.md`, `docs/decisions/`.
- **Changed** `manual.md`, `README.md`, `INSTALL.md`, the drawing and the site. The demo video, which shows an earlier way of working, is no longer in the README.
- **What is less than before:** no guided steps for a large feature, no independent review of the whole code, no register of approvals.
- **Tried:** the birthday list from start to end, twice. By the maintainer's agent, which also wrote the kit; then by Claude Code (Sonnet 5.6, medium) used by the author, with the short request that had misled 0.14.0: it asked who does what, said what the app will not do, built what was agreed with 15 tests and its description in the same commit, and `/nf-safe` found three things to improve, among them the two that the maintainer's agent had already seen and not told (`maintainers/trials/gift-list-0.15-2026-12-25.md`). The update, on copies of three projects.
- **Changed after that trial, not yet tried:** `start.md`: what the agent decided that can lose something goes in the summary (it was only in a file), and the words for a new chat are in the human's language; `AGENTS.md`: choices made while building are told in the chat; "commit message" where it said "message" (the line `Behaviour: unchanged` had ended up in the chat).
- **Not tried:** the page for delicate work, Codex and other tools, a product in use, someone who does not write code, Windows. The cost is not measured: in Claude Code the set-up and the building took at most two points each of a five-hour allowance, another long chat included.

## [0.14.1] — 2026-12-24 — ask how it will be used

**Updating from 0.14.0:** paste the installation sentence of the README, then `/nf-start update`. No change to the command files or to `project/`.

From the first use of 0.14.0, the same prototype in Codex with the same opening words as before. Input was 2.2 million tokens in 63 calls (0.13.0: 7.8 million, 141), 8% of the five-hour allowance. **These totals do not compare:** 0.14.0 built less, because it asked nothing and decided alone that there would be no names and that bookings would stay in one browser. 0.13.0 had asked, and built what the author meant. Set-up alone: 0.5 million against 1.5 million, part of it the question not asked. One run: an indication.

- **Fixed** `init.md` (0.13), short set-up: asks who does what and what the others see; the summary says what the product will not do.
- **Fixed** `AGENTS.md`, `specify.md`: the word "prototype", or "to try", no longer sends a feature to the sketch (the same request had gone to a page in one chat and to a sketch in the next).
- **Fixed** `implement.md`, `next.md`: a sketch ends with one question that closes it (it had recorded the result and stopped, leaving its branch).
- **Changed** `safe.md` (0.3): loading pages as intended is not an attempt (10 of 10 doors had only normal use; the report did say the check stayed open).
- **Changed** `init.md`, `adapters/README.md`: in Codex the command runs when typed, even if no list appears.
- **Changed** `sketch-template.md`, `manual.md`, `README.md`.
- **Not used yet.**

## [0.14.0] — 2026-12-24 — shorter chats, one question to close

**Updating from 0.13.0:** paste the installation sentence of the README, then `/nf-start update` (two command files, one line of the profile). Work in progress continues.

From the first measured use of 0.13.0: the author built the same small prototype twice in Codex (GPT-6.2 Sol, medium), once with NodFirst and once with plan mode, and the token counts were read from the tool's session records. NodFirst: 7.8 million tokens of input in 141 model calls, 21% of the five-hour allowance, from the installation to the closed page. Plan mode and a plain safety request: 1.2 million, 31 calls, 5%. Planning and building alone took 29 calls against 25: the difference was the chat, which already held 66,000 tokens of set-up when the feature began, and the steps around the building. Both versions had the same error (a confirmation shown when nothing was saved); only NodFirst's check found it. One run, one product: an indication.

- **Changed** `AGENTS.md`, `init.md`: one piece of work, one chat. The set-up ends with the words to paste in a new one (it carried about 50,000 tokens through 33 calls: 1.6 million).
- **Added** `init.md`, "Short set-up" for a prototype, and `/nf-start complete`; `profile.md`, line `Set-up done`; `next.md` reminds (set-up: 24 calls, 1.3 million tokens).
- **Changed** `small.md`, section 3: one question closes the page, the lesson and the branch; with a sensitive area the chat of `/nf-safe` closes it (status, closing, lesson, merge, branch and tag had taken 29 calls, 1.4 million tokens, and seven messages of the human).
- **Changed** the *Try it yourself* lines are the human's: the agent neither offers to do them nor marks them (it had offered, and wrote a browser script: 19 calls, 0.6 million tokens). `AGENTS.md`, constitution C14, `small.md`, `next.md`.
- **Changed** `safe.md` (0.2), its command and C14: the agent had read the code and run the project's own tests, without attempts of its own. It now sends its own requests to the running copy, or says "Read only" in the first line and leaves the check open. Described as what it is, a security test of one's own product on a local copy: in the plan-mode project the same tool had answered that it would not attempt intrusions. For one page: no separate report, one round of search. New attempt: an address that says "done" when nothing was done.
- **Changed** `init.md`: the summary names the technology proposed and says that the commands arrive after the yes; `init.md` and `adapters/README.md`: some tools ask permission to write in hidden folders.
- **Changed** sensitive areas: an optional addition to a format, which nothing existing notices, is not one (a price label on a list had been sent to a page). `AGENTS.md`, constitution, `fix.md`.
- **Added** `small.md`, section 2: the main path once in a real browser or device, for a page with a screen (in this run it found a form that Chrome refused while every test passed).
- **Changed** `manual.md`, `README.md`.
- **What is less than before:** a prototype starts without the research on laws and risks; the safety check of one page leaves a line, not a report.
- **Not used yet.** Expected for the same prototype: about 3.3 million tokens. A calculation on the records of that run, to be measured.

## [0.13.0] — 2026-12-24 — light by default, strict where it matters

**Updating from 0.12.0:** paste the installation sentence of the README, then `/nf-start update` (new command files, one line of the profile, the automatic checks). Work in progress continues as it began.

Why. The switch built with 0.11 cost about 78 million tokens; the owner's judgement, after 0.12 too, was that the method is too long for what most work needs. Measurements by others point the same way: context files raise the cost by over 20% with no more tasks solved (arXiv 2602.11988); written specs help from three files up and add nothing on small tickets (Uvik benchmark, 50 Python tickets, one team); a rules file acts as advice, a gate decides (arXiv 2611.27112). And the people NodFirst is for do have the problem: 91% of 200 audited public apps had at least one vulnerability, mostly access control (arXiv 2606.23130). So: fewer documents and stops, and checks that run.

- **Added** three lanes chosen by the agent: Quick (`fix.md`, rewritten: no document, one yes in the chat), One page (`small.md`, rewritten), Full (`specify`, `plan`, `implement`, `verify`, `close`). `AGENTS.md` rewritten to hold what ordinary work needs; the constitution is read only for the Full lane, set-up and reviews (Sections 1 and 2, C1, C2, C4, C9, C11, C14 changed; C15 new).
- **Added** `playbooks/safe.md` and `/nf-safe`: tries to get into the product, on a copy, with or without NodFirst in the project.
- **Added** `tools/check.sh`: checks at every commit (secrets, approval, tests, sensitive files in a quick change) and of the set-up; plain `sh` and Git. Tests: `maintainers/tools/test_check.sh` (57, on Linux; also with the `awk` of macOS and with BusyBox).
- **Changed** `project/behaviour.md` is the one document kept true; closed pages and specs are history.
- **Changed** `plan.md`: the steps are its last section (`plan-template.md` 0.6), at most ten, with "Stop here" where the human should look; `implement.md`: runs of steps in every profile; `verify.md`, `next.md`, `init.md` shorter; questions grouped in one message (Guided: three).
- **Changed** web search: the rule is now in `AGENTS.md`, read in every chat (it was in the constitution), and covers recommended practice and security guidance, not only versions and prices; `small`, `plan`, `fix` and `safe` say what to search; "not checked" when it cannot be done.
- **Changed** `analyze.md` (`/nf-check`): optional, in a new chat, no file.
- **Fixed before release, in a second review:** the first step of a new project on a page; the result of `/nf-safe` written on the page; approvals when NodFirst's files have their own repository; lessons, readings of ambiguous words and personal data in the human's material, back in `AGENTS.md`; the sign of success asked again at closing; in the checks, names such as `LoginForm.tsx`, line endings on Windows, a harmless `.env` file.
- **Removed** `playbooks/tasks.md`, `templates/tasks-template.md` and `/nf-steps`; the required `analysis.md`; the light spec of `/nf-fix`.
- **Changed** `/nf-idea` starts from the choice of the lane; descriptions of the command files are quoted (a colon is not allowed in plain YAML).
- **Changed** `manual.md` reviewed as a whole (new pages on safety and automatic checks), its three pictures, `README.md`.
- **Tried by the maintainer's agent, not on a real project.** `/nf-safe` on VAmPI, a public practice API with faults on purpose (its code holds comments that name some of them): the nine faults its authors list, and six more; after the fixes, the second run found a fault made by a fix. One page, on the same app, with the same switch as 0.11: a page of 417 words (12,100 then), two stops, eight tests; the checks refused the code before the approval, and with a failing test.
- **Size.** `AGENTS.md`, constitution and playbooks: 15,950 words (20,791). Kit files read, modules apart: a quick change 1,328 words (4,572), a page with a sensitive area, two chats, 4,258 (12,611), the Full lane 10,478 (14,161). Tokens for that switch in the same product: about 14 million by a calculation that gives 63 for the 0.11 run, really 60-78; 22 for 0.12; 9 for plan mode. An estimate, to be measured.
- **What is less than before:** a quick change leaves no document; nothing checks the documents before building unless asked; the lane relies on the agent's judgement.
- **Fixed** `INSTALL.md`: the final check looks for every folder of the kit. A small local model (Qwen 3.5 9B in Cline) had installed `nodfirst/` and `AGENTS.md` but not `project/`, `specs/` or `docs/`. `nodfirst/manual.md`: how to check the installation yourself.

## [0.12.0] — 2026-12-23 — small things, quickly

**Updating from 0.11.2:** paste the installation sentence of the README, then `/nf-start update` (new command files, two lines of the profile). Features in progress continue as they began.

From the first feature on an adopted live SaaS of three apps (0.11.0 and 0.11.1, Solo, Grok Build): one switch took 24 requirements, 24 criteria, 16 tasks, about 12,100 words of documents, 1 h 46 min from the approved spec to closing, and about 78 million tokens over the two days in the tool's dashboard, kit updates included. The owner found it slow, rigid and boring, and missed branches, readable commit messages and a version tag. What it did well: the independent check found that the default test command failed. **Not yet used on a real project.**

- **Added** `nodfirst/playbooks/small.md` and **changed** `nodfirst/templates/feature-template.md` (0.2): a small feature on one page, one approval, every step in one run, in every profile. Constitution Section 1: size follows how much changes, sensitive areas decide the checks; standard always for payments, a new way to sign in, a new role, a migration that can lose data. `specify`, `specify-modes`, `plan`, `tasks`, `analyze`, `implement`, `verify`, `close`, `next`, `clarify`, `design`, `AGENTS.md`.
- **Changed** C14: in a small feature `verify` covers its sensitive areas; with none, it runs only if the human asks. This is less checking than before, on purpose.
- **Added** the project's Git habits (constitution Section 4, `init`, `adopt`, `profile.md`): one branch per feature, commit messages that say what changed with the last line `NodFirst: T6, feature 001`; `close` offers merge or pull request and the version tag.
- **Added** *At release* in `close`: the checks for going online, gone through when it happens; `next` lists those still open and the open decisions whose moment has passed.
- **Added** C5: tests that write refuse to start on a database or service that is not for tests; test-only code stays out of what is published; `verify` checks both. In that run the new tests wrote to whatever database the settings named.
- **Added** gates that already failed before a feature ask for no new problem (`implement`, `verify`, `adopt`); gates are run exactly as the profile writes them.
- **Changed** `AGENTS.md`: a new chat at the end of every phase and after about three tasks; `implement` offers, in Solo and Team, the rest of the phase in one run; no criterion may force a control that does nothing; a plain sketch of the screens in the plan when the design phase is skipped.
- **Fixed** `verify` and `close`: the sign of success is the product's, not the feature's; a check report is committed with the next checkpoint; a feature missing from the roadmap is added at closing.
- **Changed** `nodfirst/manual.md` (0.12.0), `README.md`, the command files, `maintainers/tools/`.
- **Size of the rules.** `AGENTS.md`, constitution and playbooks: 20,791 words (19,354 before), mostly the new playbook. Kit files read for a small feature, with the base files once per chat and two chats: about 14,000 words, from about 17,900 (about 7,900 with no sensitive area). A standard feature reads about 6% more than before.

## [0.11.2] — 2026-12-23 — never approve what you cannot see

**Updating from 0.11.1:** paste the installation sentence of the README, then `/nf-start update` (in Grok Build it replaces the command files).

From a real use in Grok Build (0.11.1): the agent asked "Do you accept this change to the task list?" twice, the second time after being asked to write the change out, and no change was visible. A defect with the same description is reported on the tool's forum: the text written before an `AskQuestion` card is not shown (https://forum.cursor.com/t/160652, last report 2026-12-03). The kit told the agent to use that card for every question, approvals included.

- **Fixed** `nodfirst/adapters/cursor/`: questions and approvals as text with numbered options, never with `AskQuestion`. Not yet tried in the tool.
- **Changed** `AGENTS.md`: a question tool that hides the text before it is not used; "Show the file" is now "Show what you ask about", and a change not yet in a file is written in the chat before asking to accept it.
- **Changed** `nodfirst/playbooks/init.md` (0.9): when the language of specs is chosen, the agent says that the box stays in the human's language.
- **Changed** `nodfirst/manual.md` (0.11.2): approving, language of the documents, "Something went wrong", status, what's new; the last mentions of Cursor. Also `.github/ISSUE_TEMPLATE/lesson.md` and `maintainers/tools/build_adapters.py`.
- **Removed** repetitions in `AGENTS.md` and `init`, to pay for the additions. `AGENTS.md`, constitution and playbooks together: 19,354 words, as before.

## [0.11.1] — 2026-12-22 — see what you approve

**Updating from 0.11.0:** paste the installation sentence of the README (or replace `nodfirst/` and the NodFirst block of `AGENTS.md`).

From a real use in Grok Build (formerly Cursor): the agent asked to approve spec 001 and showed the box, but neither a link nor the document. The kit never asked for it; in Claude the file was visible only because of its interface.

- **Added** `AGENTS.md`, "Show the file": in every tool and profile, the files a question is about are linked in the chat before it, and opened beside the chat where the tool can. Not yet tried in the tools.
- **Changed** `nodfirst/templates/sketch-template.md` (0.2): the box the human approves warns not to put a prototype online or enter real people's data; `nodfirst/manual.md` says the same.
- **Changed** `nodfirst/adapters/README.md`, `nodfirst/playbooks/init.md`, `nodfirst/manual.md`, `README.md`: Cursor is named Grok Build (formerly Cursor); its command files and folder stay.
- **Changed** `nodfirst/manual.md` (0.11.1): approving, "Something went wrong", status, what's new.
- **Removed** repetitions, to pay for the addition: in `AGENTS.md` (Git), `nodfirst/constitution.md` (what to read first, what rule IDs are for, an example in C13), `implement` (everyday words, already in the constitution, Section 4), `init` (open decisions). `AGENTS.md`, constitution and playbooks together: 19,354 words, as before.

## [0.11.0] — 2026-12-22 — easier to install, harder to skip your yes

**Updating from 0.10.3:** paste the installation sentence of the README (or replace `nodfirst/` and the NodFirst part of `AGENTS.md`), then `/nf-start update`. Earlier approvals and features in progress stay as they are.

From a review of the whole kit, of similar tools (Spec Kit, OpenSpec, BMAD, Kiro) and of current practice with coding agents (December 2026): gates written only as text, approvals recorded by the same agent they are meant to stop, a copy by hand that could replace a project's own `AGENTS.md`, `[x]` set before the human's yes, and closing a feature reading every document to record one decision.

### The kit (`kit/`)
- **Added** `project/approvals.md`: one line for each approval or closing; a document without a line is not approved. Constitution (C2, Sections 2 and 4), `AGENTS.md`, `init`, `adopt`, `analyze`, `next`, `verify`; approval lines removed from all templates, `profile.md` and `business.md`.
- **Added** `nodfirst/adapters/claude/settings.json`: Claude Code asks the human before `project/approvals.md` is edited and before `git push`; merged into the project's settings (`adapters/README.md`), never replacing them. Tried in Claude Code (accept edits, 2026-12-22): an ordinary file was created without asking, the approvals record asked; accepted, the line was written; refused, nothing was. Auto mode not yet tried.
- **Added** the task state `[?]`, built and waiting for the human's yes (`implement`, `next`, `verify`, `tasks-template.md`); accepting and building the next task is one choice.
- **Added** *Try it yourself* in `verify` (0.9): the checks a person does on the product, one at a time, yes, no or not now; replaces the list "open now"; the answers update the verdict without a new run. Constitution C14.
- **Changed** `AGENTS.md`: its content stands between `<!-- BEGIN:nodfirst -->` and `<!-- END:nodfirst -->`; updates replace only that block (`init`).
- **Changed** closing moved from `verify` to `playbooks/close.md`, which reads only what it records; `specify` Modes B, C and D moved to `playbooks/specify-modes.md`; `implement` skips the modules' checklists, open decisions and sources. Rules unchanged.
- **Removed** repetitions, to pay for the additions: "Extra instructions" placeholders, three examples (`clarify`, `design`, `design-system`), prohibitions already stated in the constitution or in the same playbook. `AGENTS.md`, constitution and playbooks together: 19,354 words, as before.
- **Fixed** the list of modules in the constitution and in the profile (three were missing), and who writes the result of a sketch (`sketch-template.md`).
- **Changed** `nodfirst/manual.md` (0.11.0): installation, update, approvals, building, *Try it yourself*, look-up pages; corrected where it contradicted the kit (a new chat for every step, "three ways" that were four, the result of a sketch).

### The repository
- **Added** `INSTALL.md`: instructions the agent follows to install or update the kit without overwriting files.
- **Changed** `README.md` (quick start, what makes it different), `maintainers/tools/build_adapters.py` (settings for Claude Code), `maintainers/tools/build_site.py` (pages for the new files, a check that every file names the same version), `maintainers/README.md`, `maintainers/CONTEXT.md`, `CONTRIBUTING.md`, `ROADMAP.md`, `examples/README.md`.

## [0.10.3] — 2026-12-08 — reading less

**Updating from 0.10.2:** replace `nodfirst/` and `AGENTS.md` (keep blocks other tools added). Optionally add quiet options to the profile's quality command.

From a review of token-saving tools for coding agents (Spotify's shunt, caveman, command-output compressors) and of published measurements: a session's tokens are mostly what the agent reads (files, command output, the conversation resent each turn), not what it writes; independent tests of terse reply styles found small output savings (about 8.5% on 86 tasks). NodFirst takes the reading side, as rules, with no hooks or dependencies.

### The kit (`kit/`)
- **Added** `AGENTS.md`, "Reading and running": a file over about 350 lines the agent will not edit, and that the playbook does not require in full (code, data, logs; never the spec, design, plan or tasks), is searched and only the needed parts are read, or the tool's helper agent, if any, answers a precise question with `file:line` and a short note; a file is re-read only when it changed, the chat was summarised or a playbook says so; tests, builds and installs run so that only the counts (passed, failed, skipped), the failures and security warnings reach the chat (quiet options; full output in a temporary file outside the project, searched on failure, then deleted).
- **Changed** `implement` (quality gates run quietly) and `adopt` (mapping the project) point to the new rule.
- **Changed** `project/profile.md`, Section 5: the single quality command records its quiet options.
- **Changed** the "Context to read" heading of every playbook: "do not ask the human to attach it" now appears once, in `AGENTS.md`. An example dropped from the final verification of `implement`: rules 19,355 → 19,354 words.
- **Not adopted:** a terse "caveman" reply style (small measured gain; NodFirst reports are already at most five lines, and what a non-technical person approves must stay clear), compressing the kit's own files (read in a fixed order and cached), hooks and proxies (dependencies).
- **Changed** `nodfirst/manual.md` (0.10.3): What's new, Status of the kit, a question on token-saving tools; `nodfirst/CHANGES.md` names the update command `/nf-start update`.

## [0.10.2] — 2026-12-08 — what a first automation taught

**Updating from 0.10.1:** replace `nodfirst/`.

From the first real sketch: an n8n contact-form automation (Guided, kit 0.10.1), set up and built in about ten minutes; the importable file worked in the owner's own n8n once their credentials were linked. Documents: about 2,100 words in all, the sketch 561 (limit 600).

### The kit (`kit/`)
- **Changed** `implement`: a sketch step only the human can do (importing, trying) stays `[!]` with its checklist, and the human's report closes it and fills "Result" (what was seen, who, date; confirmed, rejected or to revise). Before: the human had to fill "Result" alone, and the step stayed open. A choice the profile left as DECIDE and a sketch step settles is recorded in the profile as `provisional (sketch NNN)` (before: settled only in step notes, the profile still said DECIDE).
- **Changed** `next`: asks how the trial went when a sketch step is `[!]` or "Result" is empty.
- **Changed** `init`: when the first aim is a sketch, the profile fills only Sections 0-4 and 6 (at most three gates); the others say `N/A – completed if the sketch grows` (the profile of the trial was 740 words, longer than the sketch).
- **Changed** module `automation` (0.2): partly proven (AU7 with n8n, once; AU4 held).
- **Changed** wording shortened in `implement` and `init` to pay for the additions: rules 19,340 → 19,355 words.
- **Changed** `nodfirst/manual.md` (0.10.2): sketches end with your result; module `automation`; status of the kit; What's new.

## [0.10.1] — 2026-12-08 — one question less

**Updating from 0.10.0:** replace `nodfirst/`. Existing profiles may keep or delete their "Proving ground for the kit" line; nothing reads it any more.

### The kit (`kit/`)
- **Removed** the `init` question "are you also using this project to give feedback to the people who make NodFirst?" and the profile line "Proving ground for the kit". It concerned the kit's maintainers, not the person building a product. Section 9 of the profile (feedback loop) stays, filled only if the human asks for it; `project/lessons.md` works as before. Files: `init.md`, `project/profile.md`, `manual.md` ("Start a new project").
- **Changed** documentation aligned with the 0.10.0 commands: `media/nodfirst-cycle.svg` (boxes labelled with the commands), `media/nodfirst-approval.svg` ("next step offered as a choice"), image descriptions in the manual, the README and the site; the README quick start lists the four commands a beginner needs, and its comparison table no longer says tests are always written first; phase names written for people in the manual (`verify`, `init`…) replaced by the commands.

### The repository
- **Added** a one-minute demo video (`media/nodfirst-demo.mp4`, re-encoded from the original to 3.1 MB, with `media/nodfirst-demo-poster.jpg`, the maintainer's thumbnail, and `media/nodfirst-demo-thumbnail.jpg`, the same with a play button for the README): a picture linking to it in the README, the video itself on the documentation site's home page (`maintainers/tools/build_site.py`), and a link from the manual's "What NodFirst is". Music credited as its licence requires (Burgundy – Chances, Free To Use).
- **Changed** `examples/book-club/review.md` (the change request uses `/nf-idea`), `examples/README.md` (a note: Shortz and BuddySplit were written with the old command names), `ROADMAP.md` (old names in still-open items).

## [0.10.0] — 2026-12-04 — shorter commands, in plain words

**Updating from 0.9.2:** replace `nodfirst/` and `AGENTS.md`, then run `init` in update mode (`follow nodfirst/playbooks/init.md update`); it installs the new commands and removes the old `nodfirst-*` files.

Breaking change for command names only; playbooks, rules and project files are unchanged. Inspired by short prefixes in other kits (OpenSpec's `opsx`) and by the manual's own guide titles.

### The kit (`kit/`)
- **Changed** every command: prefix `nf`, plain words: `nf` (was `nodfirst-next`), `nf-start` (`init`), `nf-adopt`, `nf-idea` (`specify`), `nf-clarify`, `nf-style` (`design-system`), `nf-screens` (`design`), `nf-plan`, `nf-steps` (`tasks`), `nf-check` (`analyze`), `nf-build` (`implement`), `nf-review` (`verify`), `nf-fix`. Files: `AGENTS.md`, every playbook's Prompt line and references, `nodfirst/adapters/*` (regenerated), `nodfirst/adapters/README.md` (install `nf` and `nf-*`, remove old `nodfirst-*`), `init` update step 3, `sketch-template.md`, `nodfirst/manual.md` (all command names, command pages, What's new with the old → new table; history sections keep the old names).

### The repository
- **Changed** `maintainers/tools/build_adapters.py` (`CMD` map from playbook to command), `maintainers/tools/build_site.py` (command names on the site), `media/nodfirst-cycle.svg`, `README.md`, `maintainers/README.md`, `ROADMAP.md`. Releases, changelog history and examples keep the names used at the time.

## [0.9.2] — 2026-12-04 — changing what an adopted product already does

**Updating from 0.9.1:** replace `nodfirst/`.

### The kit (`kit/`)
- **Changed** `specify` (0.7): for an adopted product, the code and tests of what the idea changes are read first; today's behaviour is described with evidence and confirmed by the human; behaviour missing from `specs/000-current-behaviour/` is proposed for it (Mode B on 000) before the change; unclear behaviour stays an open question. Mode C and B texts shortened.
- **Changed** `fix` (0.7): reads the code and tests concerned first; behaviour no spec describes is proposed for spec 000 before the fix; report rule shortened.
- **Changed** `init`: Follow-ups as `- <what> – from <source>`, the format `adopt` and `verify` use.
- **Changed** `nodfirst/manual.md` (0.9.2): "Changing what the product already does" under "Adopt a project that already has code", status of the kit, What's new. Size of `AGENTS.md`, constitution and playbooks: 19,323 → 19,364 words (+0.2%).

## [0.9.1] — 2026-12-04 — adopting a live product

**Updating from 0.9.0:** replace `nodfirst/`; adopted projects with several Git repositories add "Where commits go" to Section 2 of the profile.

From the first real `adopt`: a live product of three apps in three Git repositories, with payments and personal data (Solo, Cursor). Reviewed by an independent agent before release; its findings are fixed below.

### The kit (`kit/`)
- **Changed** `adopt` (0.5): several repositories handled (where code commits go, default the repository of the app a task changes; where NodFirst files go); `Baseline: unknown` recorded when the human declines the test run; business research by default for a product in use with payments or personal data, a postponement naming what stays unchecked as the first follow-up; the risk list saved as roadmap Follow-ups (before: only in the summary), an app with no test runner or no single quality command first (C4, C5); the adoption commit includes `specs/` with its `.gitkeep`; the next step offered as a choice.
- **Changed** constitution, Section 4: with several repositories, one commit per repository touched with the same message, the kit and NodFirst files only in the NodFirst repository, and for Team a branch and pull request in each repository touched. `adopt` lists the repositories and, if the root folder is not one, offers `git init` there (app folders in `.gitignore`) or no checkpoints for NodFirst files.
- **Changed** `implement` (0.9): one commit per repository touched; records the first test run as Baseline when it was unknown. `fix` (0.6) and `verify`: commits of a fix in every listed repository. `next` (0.7): drift counted per repository from the date of the last close, fix or adoption commit; Follow-ups marked `(first)` suggested before the Features; the postponed-research warning also for a product already in use. `init update` proposes "Repositories" only with several repositories.
- **Changed** `project/profile.md` skeleton: "Repositories" and "Where commits go" in Section 2; "Baseline" per app and a note on one quality command per app plus a root one in Section 5.
- **Changed** order of adoption follow-ups: missing test runner or quality command first, then postponed research; format `- <what> – from adoption`, `(first)` where the human chose.
- **Changed** version lines of all playbooks, shortened to their state and aligned with "Status of the kit"; the history stays here. Net size of `AGENTS.md`, constitution and playbooks: 19,144 → 19,323 words (+0.9%).
- **Changed** `nodfirst/manual.md` (0.9.1): "Adopt a project that already has code" (test run, risks in Follow-ups, research for a live product, several repositories), status of the kit, What's new.

### The repository
- **Changed** `ROADMAP.md`, `README.md`.

## [0.9.0] — 2026-12-04 — the right size for the job

**Updating from 0.8.1:** replace `nodfirst/` and `AGENTS.md` (keep blocks other tools added); then `/nodfirst-init update` to re-copy the command files. No profile change.

From the habit diary run (0.8.1, Guided, 4 December 2026): about 13,700 words of documents for a small app, four `analyze` runs and eight approval rounds before and around 18 tasks, browser test runs growing to 5-24 minutes per task, choices missed as plain text, a "partly verified" verdict caused only by a release the owner chose not to make. Findings and measured sheet: `ROADMAP.md`.

### The kit (`kit/`)
- **Added** three sizes for a full-track feature (constitution, Section 1): *small* (one file `feature.md`: Part 1 what and why, Part 2 how and the steps; two approvals; word limits of 1,000 and 1,200 shown in each box; no design phase; one series of IDs, the criteria), *standard* (unchanged), *sketch* (`sketch.md`: hypothesis, how to know, left out, shortcuts, steps; one approval; no `analyze` or `verify`; labelled "prototype, not verified"; cannot close a feature or enter `behaviour.md`). `specify` (0.6) proposes the size and adds Mode D, which grows a sketch into a feature, each shortcut becoming a criterion. `plan` (0.7) writes Part 2 of a small feature. New templates `nodfirst/templates/feature-template.md`, `sketch-template.md`. Files: constitution (Section 1, C4), `specify.md`, `plan.md`, `tasks.md`, `analyze.md`, `implement.md`, `verify.md`, `next.md`, `spec-template.md`.
- **Added** checks by size (`plan`): browser or device tests on one configuration per task and on every configuration at the end of each phase; for small features, accessibility by the automated check plus a keyboard pass, release-only checks at publishing. Logic tests never reduced.
- **Changed** `analyze` (0.5): every check runs to the end in one run; re-check after fixes (only the accepted fixes and what quotes them); Low findings never block; independence stated, with a new chat offered; small features without matrices; the next step offered as a choice.
- **Changed** change requests (constitution, Section 4): they say what they remove or make unnecessary; two lighter cases (fixes applied as `analyze` proposed them, re-checked; a development tool raised within the plan's version rule to pass a gate) need the human's yes but no new approval, recorded in the change log.
- **Changed** `implement` (0.8): reads only the task, the criteria it covers and the plan sections it cites, in a fixed order; tests named with criterion IDs; "test first" when the task says so (or for logic, calculations and fixes); while proving new tests fail, only those tests on one configuration with a short time limit; port checked free before test servers, a time limit on every run, servers stopped and temporary files deleted before the commit; a light next task gets a one-line hint that a faster, cheaper setting is enough (never for heavy tasks, `analyze` or `verify`); sketches.
- **Changed** C4 and C5: tests carry criterion IDs and the quality command checks them (features begun before 0.9.0 only if the human asks); test first for logic on data, money or security, calculations and bug fixes, with the code for layout, styles, texts and wiring. `tasks` (0.6) and the tasks template (v0.6) mark each task "Test first" and "Weight".
- **Changed** questions and approvals (`AGENTS.md`): the tool's question tool, named in each command file (Claude Code `AskUserQuestion`, Cursor `AskQuestion`, VS Code Copilot `askQuestions`, Codex `request_user_input`, checked 2026-12-04); otherwise a bold question at the end of the message with one numbered option per line; approvals name what is approved; the next step offered as a choice and run when chosen. A new chat offered after about five tasks or when the tool has summarised the conversation. Files: `AGENTS.md`, `nodfirst/adapters/*` (via `maintainers/tools/build_adapters.py`), `next.md`.
- **Changed** `init` (0.7): the sign of success asked with examples and "not sure yet"; in Guided, the unproven-module notice is one line in the summary and the agent speaks up when the work reaches an unproven part (constitution, modules paragraph); a warning about real people's data in files to be shared.
- **Added** personal data in the human's material (C6): named by kind, never by value; invented data, codes or the human's recorded choice; never in tests, examples or commits. `specify` Mode C and `adopt` (0.4) warn before material is attached or read.
- **Added** established solutions (C8, `plan`): a well-known, maintained solution for solved problems (dates and time zones, sign-in, encryption, sync, payments); only what can change is looked up.
- **Changed** `verify` (0.8): "Needs a human" in two lists, open now and at release; verdict `verified; release checks deferred`; checks at release recorded at closure with the follow-up "at publishing". Test port checked free before the quality command.
- **Changed** spec template (v0.6): text rules cover invisible characters inside the text (lesson from the habit diary); `specify` checks it.
- **Changed** wording made shorter in C12, C13 and Section 4 of the constitution, `init`, `plan`, `tasks`, `specify`, `verify`, `design` and the templates' approval box, to pay for part of the additions. Net size, measured: rules (`AGENTS.md`, constitution, playbooks) 17,443 → 19,144 words (+10%; constitution 2,320 → 2,710); templates 2,792 → 3,425 (two new). The roadmap rule "the kit does not grow" was not met.
- **Removed** from the spec template: the security checklist in its comment (now in `specify`, step 7, which gained "deletion"). From `init`: the proving-ground example question (the choice itself stays).
- **Changed** `clarify` (0.2) and `design` (0.5): small features (Part 1 of `feature.md`; no design phase).
- **Fixed** before release, from an independent review: small-feature paths in `implement`, `verify`, `next`, `clarify` and `specify` Mode B; sketch steps `S<n>` and their commits, accepted by `next`; lighter cases recognised by `analyze` and `next`; who applies `analyze` fixes; the plan's version rule defined (`plan`, templates); "Before" required only for test-first tasks; Medium findings non-blocking and "start building" offered only when ready; the next step offered only after the current approval; restored lines lost in shortening (plan revision comparison and section list, release notes recorded, install location limit, "every MUST is checkable", proving-ground clean slate, "for every protected operation").
- **Changed** `nodfirst/manual.md` (0.9.0): sizes and Mode D (with the difference from a small fix), material warning, choices and next step, the success question and the module notice in set-up, lighter change requests, design and plan for small features, established solutions, building and checks, verdicts, the commands `tasks` and `next`, FAQ (data, time) and three new rows in "Something went wrong", the cycle on one page, glossary, file map, status of the kit, What's new; tutorial notes where 0.9.0 changed a step.

### The repository
- **Changed** `maintainers/tools/build_adapters.py`: each command file names its tool's question tool; "do not start any other phase unless the human chooses it"; descriptions of `specify` and `plan` mention the sizes.
- **Changed** `ROADMAP.md`, `README.md`.

## [0.8.1] — 2026-12-03 — a new manual

**Updating from 0.8.0:** replace `nodfirst/`. No profile change, no rule change.

### The kit (`kit/`)
- **Changed** `nodfirst/manual.md` (0.8.1) rewritten in six groups, after the structure of well-known documentation sites (tutorials, how-to guides, explanation, reference): **Get started** (what NodFirst is, what you need, installing and setting up the tool, the first ten minutes, a tutorial placeholder), **Guides** (start or adopt a project, say what you want, give material, design, approve, plan, build, check and close, change your mind, small fix, Git, update), **Concepts** (the cycle, ways of working, approvals and change requests, the business page, tests and quality, independent verification, the project's memory, every module explained), **Commands** (one page per command: what it does, when, what you type, what you get, what to check), **Look up** (the cycle on one page, glossary, files, status, worked examples, **What's new**), **Help** (FAQ, something went wrong, questions and replies). Every guide has a table "the agent / you" and a "Stop the agent if" box. Every point of the 0.8.0 manual is kept; three found missing in a comparison were restored (the name Spec-Driven Development, `clarify` sending your own spec format to Mode C, accounts and consoles always created by you).
- **Changed** `nodfirst/playbooks/init.md` and `nodfirst/modules/README.md`: references to manual parts by their new page names.

### The repository
- **Added** pictures in `media/`: ways of working, how an approval works, where everything lives, modules.
- **Changed** the logo: the head tilts forward with a small arc for the nod, over the check mark; same colours and lettering. Files: `media/nodfirst-icon.svg`, `nodfirst-icon-512.png`, `nodfirst-icon-1024.png`, `nodfirst-logo-light.svg` and `.png`, `nodfirst-logo-dark.svg` and `.png` (same names: README, site header and favicon pick them up).
- **Changed** `maintainers/tools/build_site.py`: one site page per manual heading, menu groups marked in the manual, links inside the manual pointing to the right page, coloured boxes ("Your part", "Example", "Stop the agent if"), fenced code inside quotes kept intact; command reference pages link to their manual page. `site/_config.yml`: three new callouts.
- **Changed** `README.md`, `examples/README.md`, `examples/book-club/README.md`, `maintainers/README.md`: links to the new manual pages.


## [0.8.0] — 2026-12-03 — one click, your stack, and modules for AI, automations and data

**Updating from 0.7.0:** replace `nodfirst/` and `AGENTS.md` (keep blocks other tools added); then `/nodfirst-init update`, which proposes the new profile row.

From the maintainer's use: choices shown as buttons made answering faster, but only in some tools and only when the agent thought of it; and the kit did not say what happens when the human already has a stack.

### The kit (`kit/`)
- **Added** questions and approvals as 2-4 choices, the recommended one first, the human free to write their own answer; buttons or a selection list where the tool can show them, numbered options elsewhere; approvals as "Approve · Change something · Explain more"; choosing Approve is explicit, and without a name or date the agent records the profile's approver and today's date (C2). Files: `AGENTS.md`, constitution (C2), manual Part 6.1.
- **Added** chosen stack: `init` (0.6) asks whether the human, or whoever will maintain the product, already wants a language, framework or hosting (also a house stack); recorded in the profile (new row, Section 4). `plan` (0.6) treats it as decided and raises only conflicts; without one it researches options against the goal, `project/business.md`, who will maintain the product, cost, maturity and how hard it is to change later; lightest first applies only then. Files: `nodfirst/playbooks/init.md`, `plan.md`, `nodfirst/modules/web.md`, `project/profile.md`, manual Parts 4.4 and 7.4, Appendix E.
- The modules name no default technology (checked: only examples in `desktop`); they stay that way.
- **Added** three modules, not yet proven, written from current guidance with sources and dates: `ai` (AI1–AI10: untrusted output, hidden instructions in data, least agency, data sent to providers, cost limits, wrong answers expected, transparency, evaluation sets, pinned models and prompts, logging), `automation` (AU1–AU10: visible failures, safe re-runs, verified webhooks, no credentials in files, changing services, least access, importable workflow file with setup guide, testing on a test copy, a test switch for actions, a trace of every run), `data` (DA1–DA8: checked inputs, rules as checks, tests on known data, reproducible results, defined figures, minimized personal data, visible failures and data age, readable charts). Constitution C5: an evaluation set with a threshold counts as a test for model behaviour. Constitution C3: current facts (versions, standards, laws, prices, service limits, file formats of other tools) are looked up with a web search or official documentation when used, in any phase and with any module, with source and date; every module is checked against current sources in the plan (`modules/README.md`). `implement` (0.7) and `automation` (AU7): a file another tool will read is written from that tool's current documentation for the version the human runs, checked at that moment and recorded with the date, never from memory. Files: `nodfirst/modules/ai.md`, `automation.md`, `data.md`, `modules/README.md`, constitution (C5), `nodfirst/playbooks/init.md`, manual Parts 4.4, 11, Appendix E.
- **Fixed** from a full consistency review: `init` opened by announcing a different order from the one it follows (goal now before the working profile in both); the business research had no fixed place in the interview (now after languages and regions); `init update` did not refresh research older than 12 months although `next` suggested it; `adopt` asked the goal twice; `next` spoke of a "release" the kit does not define (now: the roadmap item that puts the product online); the plan presented options before reading a chosen stack; the profile skeleton step did not mention the chosen stack, so `init update` would not have proposed it; the constitution set no limit to grouped questions in Team while `init` said three. Also: the spec template's success measures start from the goal (v0.5); README lists goal-first research and current facts. Files: `nodfirst/playbooks/init.md`, `adopt.md`, `plan.md`, `next.md`, constitution (Sections 1, 2), `nodfirst/templates/spec-template.md`, manual Part 4.4.

## [0.7.0] — 2026-12-03 — understand the business, not only the code

**Updating from 0.6.0:** replace `nodfirst/` and `AGENTS.md` (keep blocks other tools added); then `/nodfirst-init update`, which drafts `project/business.md`.

From a trial by a second person (Guided, kit 0.6.0) on an engine that rebuilds small business websites. The profile was technically sound but named no business risk: nothing on keeping search rankings when addresses change, rights on reused images and fonts, cookie consent on the generated sites, or the details a business site must show. The `web` module had been declined, which silently dropped its privacy checks. The language of documents was applied without asking once the question limit was reached.

### The kit (`kit/`)
- **Added** `project/business.md`: goal, people involved, risks and obligations (law, business-critical, good practice) with the reason each matters, a proposed default, source and date; running costs, maintenance, leaving. At most one page. Files: `project/business.md`, `AGENTS.md`.
- **Changed** `init` (0.5): goal first; web search for the obligations and risks of the kind of business and country; no fixed number of questions, only those without a safe default, the rest as defaults with reasons approved in one list; "I don't know" becomes a default to approve; legal items marked "confirm with an expert"; the summary starts with what the human may have taken for granted; the document language is always shown; a declined module says what is lost; the research can be postponed for a prototype or a well-known business, with a reminder from `next` (0.5) before personal data, payments or a release. Files: `nodfirst/playbooks/init.md`, `adopt.md` (0.3).
- **Changed** `specify` (0.5) covers the business items a feature touches; `verify` (0.7) checks them and sends expert items to "Needs a human"; `next` (0.5) warns when the research is over a year old.
- **Changed** manual (0.7.0): Part 4.4, file layout, Appendix E.


## [0.6.0] — 2026-12-02 — fewer words, same rules

**Updating from 0.5.0:** replace `nodfirst/`; then `/nodfirst-init update`. No profile change.

From a trial on the BuddySplit example: its documents written again without repetitions (13,380 words down to 2,791), then an independent agent verified the code with only those files. It still found the main Medium defect and showed what must not be cut: the list of messages, the detail of blocking notices, and one series of IDs shared by spec and tests. This version removes only repetitions; phases, approvals, IDs, tests and verification are unchanged.

### The kit (`kit/`)
- **Changed** plan (0.5): test strategy grouped by level and cited by ID, a criterion listed alone only when its test needs more than its example; constitution check with exceptions and notes only; security table cites the spec by ID; interfaces only when others call them. Files: `nodfirst/playbooks/plan.md`, `nodfirst/templates/plan-template.md` (v0.5).
- **Changed** tasks (0.5): default tests and "done when" written once in the header, per task only what adds to them. Files: `nodfirst/playbooks/tasks.md`, `nodfirst/templates/tasks-template.md` (v0.5).
- **Changed** design (0.4): "Copy" becomes "Messages" (key, what it must say, where), exact wording in the text catalogue; the states table asks what the screen offers during a blocking notice. Files: `nodfirst/playbooks/design.md`, `nodfirst/templates/design-template.md` (v0.5).
- **Changed** `analyze` (0.4): the traceability matrix goes through the plan's test levels. Profile skeleton: one or two lines per item. Files: `nodfirst/playbooks/analyze.md`, `project/profile.md`.
- **Changed** manual (0.6.0): Appendix E, design checklist.

### The repository
- **Added** `maintainers/trials/light-buddysplit/`: the light documents, the independent verification and its reading.
- **Fixed** Italian text left in `examples/buddysplit/` and in the trial notes.

## [0.5.0] — 2026-12-02 — say it once, in your language

**Updating from 0.4.0:** replace `nodfirst/` and `AGENTS.md` (keep blocks other tools added); then `/nodfirst-init update`. No profile change.

From the rerun of the Guided trial on 0.4.0 (BuddySplit: the whole product from `init` to closing in 1 h 23 min, twelve tasks plus two, two verification runs). The targets of 0.4.0 were met for features, stack, task count, reports, the Guided stop rule and change requests; documents stayed about 14,000 words. Notes: `maintainers/trials/buddysplit-v2-2026-12-02.md`. New example: `examples/buddysplit/`.

### The kit (`kit/`)
- **Changed** say each thing once: the plan's test strategy and the tasks cite criteria by ID and add only the level and the failing input; full decision records only for choices with real alternatives, a cost, an account or a lasting effect. Each criterion had been written three times. Files: constitution (C13), `nodfirst/playbooks/plan.md` (0.4), `tasks.md` (0.4), `nodfirst/templates/plan-template.md`, `tasks-template.md` (v0.4).
- **Changed** `analyze` required before the first task (full track); `implement` (0.6) stops and suggests it. It had been skipped without a word. Files: constitution (Section 1), `implement.md`, `tasks.md`, `analyze.md` (0.3), manual 7.6.
- **Changed** language: everything the human sees is in the human's language, progress lines included; quotes from documents in another language are translated. English lines had appeared in an Italian conversation. Files: constitution (C12), `AGENTS.md`.
- **Changed** Guided boxes: technical choices said by their effect, never by tool name or command. Files: constitution (C13), `nodfirst/templates/*` (v0.4).
- **Changed** the task-size check is a signal, not a target: never merge different deliverables to stay under it. The agent had written "within the limit" and bundled four checks in one task. Files: `tasks.md`, manual 7.5.
- **Changed** `verify` (0.6): each finding says who could meet it in normal use and how likely; with only Medium and Low left, it says closing is a reasonable choice. Files: `verify.md`, manual 7.8.
- **Changed** fixes of input checks cover the class of inputs, not only the reported example (one fix had let a related case through). Files: `implement.md`, `fix.md` (0.5). `specify` (0.4): rules on text say what counts as a character. `design` (0.3): what the screen shows during a blocking notice. Module `web` (0.3): small-static-page path proven.
- **Changed** manual (0.5.0): Parts 7.5, 7.6, 7.8, Appendix E.

### The repository
- **Added** `examples/buddysplit/`: a whole small product in the Guided profile, with a README of the run; on the site under Examples.
- **Added** `maintainers/trials/buddysplit-v2-2026-12-02.md`; direction of the project in `maintainers/CONTEXT.md` and `ROADMAP.md`.

## [0.4.0] — 2026-11-30 — the Guided profile, tried

**Updating from 0.3.0:** replace `nodfirst/` and `AGENTS.md` (keep blocks other tools added); then `/nodfirst-init update`: it adds a Follow-ups list to your roadmap. No profile change.

From the first run of the Guided profile (BuddySplit, a static page to split shared expenses; the maintainer playing a non-technical person, kit 0.3.0, from `init` to closing, sixteen tasks and five rule tests). Notes: `maintainers/trials/buddysplit-2026-11-30.md`.

### The kit (`kit/`)
- **Changed** reports: at most five lines in the conversation in every profile (what works now, checks with the number of tests, what the human must do, deviations); details in the commit or the file, and on request. The Guided profile had the longest reports. Files: constitution (C13), `nodfirst/playbooks/implement.md` (0.5), `fix.md` (0.4), `AGENTS.md`.
- **Changed** Guided profile: one task at a time even when the human asks for more; the agent offers the Solo profile instead. Under "I'm in a hurry, continue until T8" the agent had run two tasks with one commit. Files: constitution (Section 2), `implement.md`, `AGENTS.md`.
- **Added** change requests as a defined step: when an approved spec, design, plan or tasks file must change, also because the human changed their mind, the agent proposes what changes, what it touches and which approvals it resets, and edits only after the human accepts. Asked for "6 flatmates instead of 5", the agent had edited the approved spec first. Files: constitution (Section 4), `implement.md`, `AGENTS.md`.
- **Changed** "What you are approving" and the Guided tone: the box is in the language of the conversation and, in Guided, holds only what the human can judge; technical choices take one line. Plain words by default, not only on request. Files: constitution (C12, C13, Section 4), `nodfirst/templates/*` (v0.3).
- **Changed** language of specs and project documents: English by default, another language on request; one language per document body. Files: constitution (C12), `nodfirst/playbooks/init.md` (0.4), `project/profile.md`.
- **Changed** size: `init` proposes one feature when the first version fits one screen; `plan` (0.3) proposes the lightest stack first and, in Guided, groups the choices the human cannot judge into one proposal; `tasks` (0.3) groups criteria of the same screen or rule, checks the size (more than 12 tasks for one screen, or 20 for any feature, must be merged or explained), and its set-up task lists tool defaults that weaken a gate and ignores operating-system files; module `web` (0.2) has a small-static-page note. The trial produced three features and 26 tasks for a list of names, on a full framework.
- **Changed** `verify` (0.5): severity by what a finding means for users; closing with open tasks lists them as follow-ups and writes in `behaviour.md` only what was built. **Added** a Follow-ups list in the roadmap (`init`, `adopt`, `verify`).
- **Changed** `init`: opens with one sentence on what will happen; asks the proving-ground question in everyday words and skips the residue question when the folder holds only the kit. `specify` (0.3): quick repeated actions say which messages must not appear. `analyze` (0.2): checks document language and task count.
- **Changed** manual (0.4.0): Parts 2, 4.3, 4.4, 6.2, 7.4, 7.5, 7.7, 7.8, 10, 12, glossary, Appendix B and E.

### The repository
- **Changed** `README.md`: you install nothing yourself; language of specs; status.
- **Added** `maintainers/trials/buddysplit-2026-11-30.md` (trial notes); lessons in `maintainers/lessons-origin.md`.

## [0.3.0] — 2026-11-30 — lighter to approve, one page for what the product does

**Updating from 0.2.1:** replace `nodfirst/`; then `/nodfirst-init update`: it creates `project/behaviour.md` from your closed features (you approve it). No profile change; `AGENTS.md` unchanged.

### The kit (`kit/`)
- **Added** "What you are approving": every spec, design, plan and tasks file proposed for approval starts with at most five lines in everyday words (what changes for users, decisions taken for the human, what is left out, risks), shown first at every Stop. Answers the most common criticism of spec-driven tools (too much Markdown to review) and lets a non-technical human approve knowingly. Files: constitution (C13), `nodfirst/templates/*` (v0.2), `nodfirst/playbooks/specify.md`, `design.md`, `plan.md`, `tasks.md` (0.2), `nodfirst/manual.md` (6.2).
- **Added** `project/behaviour.md`: one page with what the product does today, one line per requirement in force, updated at every closing (`verify` 0.4, `fix` 0.3), created by `init` and `adopt` (0.3, 0.2), drafted by `init update` for existing projects. `specify` (0.2) reads it instead of skimming every old spec. Inspired by OpenSpec's separation of current specs and changes, without a CLI.
- **Added** drift warning in `next` (0.4): commits since the last closing that change code or tests and are not a task or fix commit.
- **Changed** lighter `tasks.md`: no traceability table in the file (shown in the report; `analyze` keeps the matrix); at most one note line per done task, details in the commit message (`tasks` 0.2, `implement` 0.4, tasks template v0.2). About 10% fewer tokens over a feature like Shortz 001.
- **Fixed** `implement` (0.4) did not read `design.md`: it now does for tasks that touch screens or user-facing text.
- **Added** `specify` suggests `/nodfirst-fix` when the idea changes one existing behaviour; `verify` tries three to five inputs meant to break each security item.
- **Changed** constitution 0.2.0, Section 4: a component that a dependency already pinned in the plan installs with its own command (for example end-to-end test browsers), into the project or a user cache, with no account, licence, payment or administrator rights, may be installed and is reported; anything else missing still stops the work. Files: `nodfirst/constitution.md`, `nodfirst/playbooks/implement.md` (0.3). Lesson: Shortz fix 002.
- **Changed** `init update` replaces `AGENTS.md` and `CLAUDE.md` only when `nodfirst/CHANGES.md` says so, and keeps blocks other tools added to them (for example `next dev`). Files: `nodfirst/playbooks/init.md`, `nodfirst/manual.md` (Part 13), `nodfirst/CHANGES.md`. Lesson: Shortz.
- **Changed** `nodfirst/manual.md` for 0.3 throughout: 4.4 (behaviour page), 6.2, 7.1 (the box; small ideas go to `fix`), 7.5, 7.8, Part 8, Part 12 (drift warning), Part 13 (updates that add project files), Appendices A, B, D, E.
- **Fixed** `nodfirst/manual.md`: the headings of 7.3 (Design) and 7.8 (Verify) and Part 11 still described them as never used.

### The repository
- **Changed** documentation easier to consult: one overview of maturity (manual Appendix E; `README.md` and `nodfirst/modules/README.md` point to it); manual Appendix B is now **the cycle on one page** (each step: what to type, what to check before you say yes, new chat or not), Appendix C lists all commands; a drawing of the cycle (`media/nodfirst-cycle.svg`) in the README, the home page and the manual's cycle pages on the site; reference pages (constitution, playbooks, modules) say they are written for the agent and link to the manual; the home page leads to the real example and the one-page cycle.
- **Changed** `README.md` (status, badge), `maintainers/CONTEXT.md` (decisions), `ROADMAP.md`; release notes `maintainers/releases/v0.3.0.md`.
- **Fixed** the documentation site: tables right after a heading (for example in every project profile and in the Shortz README) were shown as plain text with pipes, and consecutive `**Label:**` / `**Label.**` lines and blockquote lines were joined into one paragraph. GitHub renders them, the site's Markdown converter (kramdown) does not. `maintainers/tools/build_site.py` now adds the missing blank lines to the generated pages only; repository files are unchanged.

## [0.2.1] — 2026-11-26 — light track, end to end

**Updating from 0.2.0:** replace `nodfirst/`; then `/nodfirst-init update` (it now reads `nodfirst/CHANGES.md`). No profile change.

### The kit (`kit/`)
- **Added** `nodfirst/CHANGES.md`: what each version asks a project to replace, profile changes and the effect on work in progress; read by `init update` (`nodfirst/playbooks/init.md`, 0.2) instead of asking for release notes.
- **Changed** how a light fix finishes: accepted report; or, if security-relevant, `verify` in a new chat and then `/nodfirst-verify close`, the fix staying the active feature until then; no roadmap line for light fixes. Files: `nodfirst/playbooks/fix.md` (0.2), `nodfirst/playbooks/next.md` (0.3), `nodfirst/manual.md` (Part 8, Appendix E).
- **Changed** `verify` on a light fix: no `tasks.md`; checks the light spec, the specs and plan decisions it changes, and the commits of the fix; at closure, profile and roadmap are updated only where they name the feature. File: `nodfirst/playbooks/verify.md` (0.3).

### The repository
- **Changed** `README.md` (status), `maintainers/README.md` (release steps include `CHANGES.md`), `maintainers/lessons-origin.md` (three Shortz entries).

## [0.2.0] — 2026-11-26 — lessons from the first real project

**Updating from 0.1.0:** replace `nodfirst/` and `AGENTS.md`; keep `project/`, `specs/`, `docs/`; run `/nodfirst-init update` (it refreshes the commands of your tool). The profile skeleton did not change. A feature in progress continues as it is; when it reaches `verify`, the new verdict rules and the closing step apply.

### The kit (`kit/`)
- **Added** closing a feature: after `verify`, the human either fixes or closes the feature; a closure names every Critical or High finding left with a reason and a follow-up, and the verdict is never changed to fit it. The agent records a **Closure** section in `verification.md`, `Active feature: none` in the profile and the closing line in `project/roadmap.md`. Files: `nodfirst/playbooks/verify.md` (0.2), `nodfirst/playbooks/next.md` (0.2), `nodfirst/playbooks/implement.md` (0.2), `nodfirst/manual.md` (7.8, Appendices B and C), `nodfirst/adapters/*/nodfirst-verify*` (description and hint: `/nodfirst-verify close`). Lesson: Shortz, `maintainers/lessons-origin.md`. Replacing `nodfirst/` is enough; no profile change.
- **Changed** `verify` verdicts: a check that could not be done from here (a device, a console, production, a person) goes to **Needs a human** as a checkbox, never as a finding and never as passed; `partly verified` means no Critical or High finding but human checks still open; `verified` means nothing open. A re-run lists every previous finding as closed, still open or reclassified, with a reason for any change of severity. Closing a feature also needs every open human check done or accepted. Files: `nodfirst/playbooks/verify.md`, `nodfirst/playbooks/next.md`, `nodfirst/manual.md` (7.8). Lessons: Shortz (F9 and F10 blocked the verdict; runs 2 and 3 disagreed).
- **Added** lessons in every project: the agent proposes a `project/lessons.md` entry when the human corrects it or a document, and up to three when a feature is closed; it writes only the entries the human accepts. Files: `AGENTS.md` (replace it too), `nodfirst/playbooks/verify.md`, `nodfirst/manual.md` (Part 13), `project/lessons.md` (new projects only: in an existing project, its header text may stay as it is). No profile change. Lesson: Shortz.
- **Changed** constitution 0.1.1 (wording only: what "proven" means for a module).
- **Changed** maturity after the first real project (Shortz): version lines of `init`, `specify`, `design`, `plan`, `tasks`, `analyze`; `web` partly proven on two projects (what Shortz proved, what is still unproven); `backend` used once, still *not yet proven* until its line-by-line review; *Proven* now means used end to end on a project, real or a sandbox, and the module says which (`library`: sandbox). Files: `nodfirst/playbooks/` (those six), `nodfirst/modules/README.md`, `web.md`, `backend.md`, `library.md`, `nodfirst/constitution.md` (wording of "proven", Section intro), `nodfirst/manual.md` (Appendix E, new 14.3).

### The repository
- **Added** `examples/shortz/`: the documents of the first real project run with NodFirst 0.1.0 (a URL shortener, one feature from `init` to `verify`, three verification runs by another model, deployed), with a README on how it went and what it taught the kit. Hosts and account names replaced. No kit file changed.
- **Changed** `examples/README.md` (the new example) and `maintainers/tools/build_site.py` (site pages for it).
- **Changed** `README.md`: status table after Shortz; the quick start lists every command. `maintainers/CONTEXT.md`: Shortz in "How it was built".

## [0.1.0] — 2026-11-26 — first release (pre-release)

### The kit (`kit/`)
- **Constitution** (`nodfirst/constitution.md`): workflow (set-up, specify, clarify, design, plan, tasks, analyze, implement, verify; light track), working profiles **Guided**, **Solo** and **Team**, core rules C1–C14 (including C13 Brevity and C14 Independent verification), agent conduct and Git checkpoints.
- **Project profile** (`project/profile.md`): active feature, working profile, Git, scope, technical profile, commands, quality gates, exceptions, open decisions. Owned by the project; kit updates never replace it.
- **Playbooks** (`nodfirst/playbooks/`): `init` (with an "after a kit update" mode), `adopt`, `next`, `specify` (Modes A, B, C), `clarify`, `design-system`, `design`, `plan`, `tasks`, `analyze`, `implement`, `verify`, `fix`.
- **Templates** (`nodfirst/templates/`): spec, design, plan, tasks.
- **Modules** (`nodfirst/modules/`): `library` (proven), `web` (partly proven), `backend`, `mobile`, `desktop` (not yet proven).
- **Command files** (`nodfirst/adapters/`) for Claude Code, OpenAI Codex, Cursor and GitHub Copilot, installed by `init` and `adopt`.
- **Manual** (`nodfirst/manual.md`) for non-technical readers, with a step-by-step start in Claude and Cursor, Git in plain words, and examples.
- `AGENTS.md`, `CLAUDE.md`, `nodfirst/VERSION`.

### The repository
- Documentation site at kaylit.github.io/nodfirst (GitHub Pages, Just the Docs v0.12.0), generated from the repository files by `maintainers/tools/build_site.py` and published by `.github/workflows/pages.yml`.
- `examples/book-club/`: an illustrative first draft (profile, roadmap, spec) and its review.
- Logo (`media/`), MIT licence, `CONTRIBUTING.md`, issue templates, maintainer notes and tools (`maintainers/`).

### Before release
The core phases were run on two proving grounds: a web project (account feature, paused after the third task) and a Python library (two features, 15 tasks, 160 tests). An independent dry run of `init`, `next` and `specify` found 19 issues, all fixed in this release. See `maintainers/lessons-origin.md`.
