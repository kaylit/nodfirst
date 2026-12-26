# What changed in each version

Read by `/nf-start update` after the human replaces `nodfirst/`. Newest first. For each version: the files to replace, profile changes, and what affects a feature in progress. The full history is `CHANGELOG.md` in the NodFirst repository.

## 0.16.1
- **Replace:** `nodfirst/`. No change to the NodFirst block of `AGENTS.md`, to the command files, to `project/` or to the profile.
- **Safety check:** if the last `project/safety.md` is partial, or the product has visitors without an account or live connections, suggest running `/nf-safe` again.
- **Work in progress:** goes on as it is.

## 0.16.0
- **Replace:** `nodfirst/`. No change to the NodFirst block of `AGENTS.md` or to the command files.
- **New:** `playbooks/duties.md`, the legal duties of the product, before real people use it. `/nf-safe` suggests it.
- **Profile:** if real people use the product, or are about to, propose the line `- [ ] Legal duties (`duties.md`)` under "Before real people use it". Duties already written there stay until the first check, then move to `project/duties.md`. A prototype: nothing.
- **Design:** since 0.15.0 the kit does not read `project/design-system.md` or the design pages in `specs/`. If they exist, propose a line in the human's own part of `AGENTS.md`: "Before changing a screen, read project/design-system.md".
- **Work in progress:** goes on as it is.

## 0.15.1
- **Replace:** `nodfirst/`. No change to the NodFirst block of `AGENTS.md`, to the command files, to `project/` or to the profile. The commit checks need no new installation.
- **Commit checks stop more:** a sensitive change whose test was deleted; `*.rules`, `schema.sql` and names with `admin` without a test; a `project/behaviour.md` changed only in spaces or empty lines. The tests also run when only a lock file changes, and a file staged only in part is stopped, unless the message ends with `Partial: <why>`. Tell the human.
- **Work in progress:** goes on as it is.

## 0.15.0
**NodFirst is much smaller.** It no longer leads the building (lanes, specs, plans, reviews): build with your tool. It keeps the agreement, the delicate parts and the description of the product. Nothing in `project/` or `specs/` is deleted.
- **Replace:** `nodfirst/`, the NodFirst block of `AGENTS.md`, and the command files. Four commands remain: `nf`, `nf-start`, `nf-docs` (new), `nf-safe`. **Remove** the others (list: `nodfirst/adapters/README.md`). In Claude Code, the rule that asks before `project/approvals.md` changes may be removed from `.claude/settings.json`.
- **New file:** `project/decisions.md`. Records already in `docs/decisions/` stay there: name them in it, one line each.
- **Profile:** it is now read before every change, so a long one costs at every piece of work. Offer to write it again on the new one-page form (`https://raw.githubusercontent.com/kaylit/nodfirst/v0.15.0/kit/project/profile.md`), keeping every fact that is still true; Git keeps the old one. Until then the old one works.
- **No longer used:** `project/approvals.md`, `business.md`, `roadmap.md`, `lessons.md`. Keep them as history. With the human's yes, carry over what is still open: features and follow-ups to "Next", duties and risks to "Before real people use it", lessons that are still rules to the human's own part of `AGENTS.md` (outside the block).
- **`project/behaviour.md`** stays, with its IDs. After a line, a new note says how it is known; add it when a line is touched, not all at once.
- **Commit checks** (same script, no new installation): a commit that changes code must also change `project/behaviour.md`, or end with `Behaviour: unchanged`; a file that looks sensitive needs a test in the same commit, or `Safety: <why>`; the tests run at every commit that changes code, **the human's own included** (before, only those with a `NodFirst:` line). Tell the human. Approvals are no longer checked, and the `NodFirst:` line is no longer needed.
- **Work in progress:** a page or a spec already approved stays agreed. Build its open steps as they are written, then: with something delicate, `/nf-safe` in a new chat; otherwise the human tries it. Its lines go to `behaviour.md`, and the page is history. A large feature halfway through a plan may also be finished first with the old version.
- **Rule numbers and modules** named in old documents (`C5`, `W3`) are in version 0.14.1 of the kit.

## 0.14.1
- **Replace:** `nodfirst/` and the NodFirst block of `AGENTS.md`. No change to the command files, to `project/` or to the profile.
- **Short set-up:** it asks how the product will be used before deciding, and the summary says what it will not do. A project set up with 0.14.0: check once that what was settled about who sees what is what the human meant.
- **Sketch:** only when asked for; it now ends with one question that closes it. A sketch already tried and left on its branch: offer to close it.
- **`/nf-safe`:** using the product as intended no longer counts as an attempt.

## 0.14.0
- **Replace:** `nodfirst/`, the NodFirst block of `AGENTS.md`, and the command files `nf-safe` and `nf-start` of every tool (their text changed).
- **Profile, Section 0:** propose the line `Set-up done: full` (`short (prototype)` if the product has only invented data, runs only on the human's computer, and its research is postponed).
- **One piece of work, one chat** (`AGENTS.md`): after the set-up, a page or a check, give the words for a new chat instead of starting the next piece.
- **Closing a page** takes one question (`small.md`, section 3). With a sensitive area, the chat of `/nf-safe` closes it.
- **`/nf-safe`:** the agent makes its own attempts on a running copy; if it only read the code, it says so and the check stays open. For one page there is no `project/safety.md`; one already written stays. If an earlier report shows that nothing was tried, say it once and offer to run the check again.
- **Work in progress:** a page goes on as it is; its closing follows the new section 3.

## 0.13.0
- **Replace:** `nodfirst/`, the NodFirst block of `AGENTS.md`, and the command files of every tool. **Remove** the command `nf-steps`; `nf-safe` is new.
- **Three lanes** (`AGENTS.md`): Quick, one page, Full. The agent chooses, says why in one line and goes on. Quick changes have no document and no approval line.
- **Profile, Section 2:** propose the line `Automatic checks`, and offer to turn them on: `sh nodfirst/tools/check.sh install <repository> "<test command>"` in each repository that holds code or NodFirst files. The test command must be one that passes today. A repository with commit checks of its own (husky and others): they are not touched; show the human the line to add.
- **`project/behaviour.md` is now the one document kept true.** Compare it once with the closed specs in force: where a line is too short to be read instead of its spec, propose a fuller one. Closed specs are no longer updated. Replace the note at the top of the file with the one of the new skeleton.
- **Work in progress.** A page approved with 0.12.0 goes on as it is (`[?]` counts as `[x]`). A large feature with `tasks.md` keeps it: its steps are there; `analysis.md` is no longer needed. A light spec: `fix.md`, last lines.
- **`/nf-safe`:** offer it once, for a product already in use, on a copy with invented data.

## 0.12.0
- **Replace:** `nodfirst/`, the NodFirst block of `AGENTS.md`, and the command files of every tool (their descriptions changed).
- **Small size, rewritten** (`playbooks/small.md`, `templates/feature-template.md`): one page, one approval for what, how and steps, all steps built in one run in every profile. It may now touch a product in use, sign-in or personal data: such **sensitive areas** (constitution, Section 1) add automated tests and an independent `verify` limited to them. With none, `verify` runs only if the human asks (C14).
- **Work in progress.** A standard feature goes on as it began: same files, same branch, no change of size. A small feature with a two-part `feature.md`: `small`, last section. Commits already named `T<n> done` stay as they are and are still recognised.
- **Profile, Section 2.** Read how each repository names branches, commit messages, merges and version tags, and propose the line `Git habits`, in every profile; `Branches and review (Team)` becomes `Review (Team)` and keeps what it says about review.
- **Profile, Section 5, Baseline.** Propose adding the count of any gate that fails today (run it only if the human agrees). From now on that gate asks for no new problem.
- **Tests and data (C5).** If existing tests write to a database, say in one line whether they refuse to start on one that is not for tests, without reading secrets, and propose a follow-up if they do not.
- **Commits** say what changed; the last line is `NodFirst: T6, feature 001`. One branch per feature, fix or sketch, from the next one on.
- **Closing** offers merge and version tag, adds the feature to the roadmap if missing, and names the open decisions that are due; *At release* lines are gone through when the product goes online. Lines still open in features already closed: mention them once.
- **Sign of success** in `project/business.md` is the product's. If a closed feature replaced it with its own, propose to correct it.

## 0.11.2
- **Replace:** `nodfirst/`, the NodFirst block of `AGENTS.md`, and **in Grok Build (formerly Cursor) the command files** in `.cursor/commands/`. The command files of the other tools did not change; nothing changes in `project/`.
- **Grok Build:** ask every question as text with numbered options, this update included; never with `AskQuestion`, whose window can hide the text written before it.
- **`AGENTS.md`, "Show what you ask about"** (was "Show the file"): a change not yet in a file is written in the chat, exact text and reason, before asking to accept it.
- **Work in progress:** a change request waiting for an answer is shown again in full before asking. In Grok Build, offer once to show the changes accepted earlier, which the human may not have seen.

## 0.11.1
- **Replace:** `nodfirst/` and the NodFirst block of `AGENTS.md` (the new rule is there). No change to the command files, to `project/` or to the profile.
- **`AGENTS.md`, "Show the file":** before asking the human to approve, accept or decide something about files, link each one in the chat; open it too if the tool can show it beside the chat. "Git follows the profile" is now only in the constitution (Section 4).
- **Templates:** a new sketch carries a warning in its box (not online, no real people's data). Sketches already written do not change; when one is next shown, say the warning once.
- **Cursor** was renamed Grok Build on 30 November 2026: same command files, same folder (`.cursor/commands/`).
- **Work in progress:** nothing to redo; the rule applies from the next question.

## 0.11.0
- **Replace:** `nodfirst/`, and in `AGENTS.md` the NodFirst part, which now stands between `<!-- BEGIN:nodfirst -->` and `<!-- END:nodfirst -->` (from now on only that block is replaced; everything outside it belongs to others). An `AGENTS.md` from before has no such lines: its NodFirst part goes from its title to the list "Where things live". `INSTALL.md` in the NodFirst repository does both steps.
- **New project file `project/approvals.md`.** If it is missing, create it with a title, two lines saying that a document is approved only when it has a line here, that the agent adds lines only after the human's yes and never changes or removes them, and that approvals given before 0.11.0 stay in their documents; then the table `| Date | What | Decision | By | Note |`. **Do not copy old approvals into it and do not ask for them again.** Team: add `project/approvals.md merge=union` to `.gitattributes`.
- **Claude Code:** merge the rules of `nodfirst/adapters/claude/settings.json` into `.claude/settings.json` (`adapters/README.md`).
- **Work in progress:** documents already approved keep their header and stay approved; tasks already `[x]` are accepted. New tasks go through `[?]` (built, waiting for the human's yes). In a verification written before, the list "open now" is what is now called *Try it yourself*.
- **Constitution:** C2 (the approvals record), C14 (the human tries the product), Section 4.
- **`verify`:** *Try it yourself* replaces "open now"; answers update the verdict without a new run. **Closing** moved to `playbooks/close.md`, **`specify` Modes B, C and D** to `playbooks/specify-modes.md`; same rules, same commands. **`implement`** skips the modules' checklists, open decisions and sources.
- **Templates:** no approval section at the end or in the header; `Status` stays.

## 0.10.3
- **Replace:** `nodfirst/` and `AGENTS.md` (keep blocks other tools added). No change to the command files.
- **`AGENTS.md`, "Reading and running":** a file over about 350 lines that the agent will not edit and the playbook does not require in full (code, data, logs; never the spec, design, plan or tasks) is searched and read in parts (or read by the tool's helper agent, which returns `file:line` and a short note); no re-reading of unchanged files; tests, builds and installs run with quiet options (counts of passed, failed and skipped tests, failures, security warnings), the full output in a temporary file outside the project, deleted afterwards. `implement` (quality gates) and `adopt` (mapping the project) point to it.
- **Profile, Section 5 (optional):** add the quiet options to the single quality command, so only the summary, failures and security warnings reach the chat.
- **Playbooks:** "Context to read" headings no longer repeat "do not ask the human to attach it" (now once in `AGENTS.md`).

## 0.10.2
- **Replace:** `nodfirst/`. No change to `AGENTS.md`, the command files or the profile skeleton.
- **`implement` (sketch):** a step only the human can do stays `[!]` with its checklist; the human's report closes it and becomes "Result"; a choice the profile left as DECIDE and a sketch settles is recorded there as `provisional (sketch NNN)`. **`next`:** asks how the trial went when a sketch step is `[!]` or "Result" is empty. **`init`:** a short profile when the first aim is a sketch.
- **Module `automation` (0.2):** partly proven (AU7 with n8n, once).

## 0.10.1
- **Replace:** `nodfirst/`. No change to `AGENTS.md` or the command files.
- **Profile:** the line "Proving ground for the kit" is no longer used; it may be deleted. Section 9 (feedback loop) is filled only if the human asks for it.
- **`init`:** no longer asks whether the project is used to give feedback on NodFirst.

## 0.10.0
- **Replace:** `nodfirst/` and `AGENTS.md` (keep blocks other tools added). Then run `init` in update mode: it copies the new command files and removes the old ones.
- **Commands renamed** (playbook files unchanged): `nodfirst-next` → `nf`, `nodfirst-init` → `nf-start`, `nodfirst-adopt` → `nf-adopt`, `nodfirst-specify` → `nf-idea`, `nodfirst-clarify` → `nf-clarify`, `nodfirst-design-system` → `nf-style`, `nodfirst-design` → `nf-screens`, `nodfirst-plan` → `nf-plan`, `nodfirst-tasks` → `nf-steps`, `nodfirst-analyze` → `nf-check`, `nodfirst-implement` → `nf-build`, `nodfirst-verify` → `nf-review`, `nodfirst-fix` → `nf-fix`.
- **Old command files** (`nodfirst-*` in `.claude/skills/`, `.agents/skills/`, `.cursor/commands/`, `.github/prompts/`): removed by the update; if deletion is not allowed, the agent lists them and the human deletes them. Mentions of old command names in existing specs or notes need no change.
- **Profile and project files:** no change.

## 0.9.2
- **Replace:** `nodfirst/`. No change to `AGENTS.md`, the command files or the profile.
- **`specify` (0.7):** for an adopted product, reads the code and tests of what the idea changes, describes today's behaviour with evidence for confirmation, and proposes adding behaviour missing from spec 000 (Mode B on 000) before going on. **`fix` (0.7):** reads the code and tests first, with the same rule. **`init`:** Follow-ups as `- <what> – from <source>`.

## 0.9.1
- **Replace:** `nodfirst/`. `AGENTS.md` and the command files are unchanged.
- **Profile:** new lines "Repositories" and "Where commits go" (Section 2) and "Baseline" (Section 5). Adopted projects with several Git repositories: add the first two (for example "code in the repository of the app a task changes; NodFirst files in the NodFirst repository"); `init update` proposes them only in that case.
- **`adopt` (0.5):** asks where commits go when it finds several repositories; offers to run the tests once and records `Baseline: unknown` if declined; business research now by default for a product in use with payments or personal data, and a postponement names what stays unchecked as the first follow-up; the risk list is saved as roadmap Follow-ups, missing test runners or single quality command first; the adoption commit creates and holds `specs/.gitkeep` and `docs/decisions/.gitkeep`; the next step is offered as a choice.
- **Constitution, Section 4:** several repositories: one commit per repository touched, same message; kit and NodFirst files only in the NodFirst repository; Team: branch and pull request in each repository touched.
- **`implement`, `fix`, `verify`, `next`:** commits per repository as above; `implement` fills an unknown Baseline with its first test run; `next` counts drift per repository from the last close, fix or adoption commit, suggests Follow-ups marked `(first)` first, and warns about postponed research for a product in use.
- **Playbooks:** shorter version lines (history is in `CHANGELOG.md`).

## 0.9.0
- **Replace:** `nodfirst/` and `AGENTS.md` (keep any block another tool added to `AGENTS.md`); then `/nodfirst-init update` re-copies the command files, which now name each tool's question tool.
- **Profile and project files:** no change.
- **Three sizes** (constitution, Section 1): `specify` proposes small (`feature.md`, two parts, two approvals, word limits), standard (as before) or sketch (`sketch.md`, one approval, no `analyze` or `verify`, labelled "prototype, not verified"; grown into a feature with `specify` Mode D). New templates `feature-template.md`, `sketch-template.md`.
- **Fewer rounds:** `analyze` runs every check to the end; fixes it proposed, once accepted, are re-checked on their own and reset no approval; Low findings never block; a development tool raised within the plan's version rule to pass a gate needs no new approval (constitution, Section 4). Change requests say what they remove.
- **Building:** `implement` reads only what the task cites; browser or device tests on one configuration per task, all at the end of each phase; free port before starting test servers, a time limit on every run, servers stopped and temporary files deleted before the commit. Tasks say "Test first: yes / with the code" and a weight (C5). Tests carry criterion IDs, checked by the quality command (C4).
- **Messages:** questions use the tool's question tool, otherwise a block at the end of the message; the next step is offered as a choice; a new chat is offered after about five tasks. `init` asks the sign of success with examples; in Guided the unproven-module notice is one line in the summary.
- **Data and solutions:** personal data in the human's material (C6); well-known solutions for solved problems (C8).
- **`verify`:** "Needs a human" split into open now and at release; verdict `verified; release checks deferred`.
- **In progress:** a feature already specified keeps its size (standard) and its documents; an existing `tasks.md` without "Test first" and "Weight" keeps working (the default is test first for logic, with the code otherwise). The criteria-ID check is added by the set-up task of the next feature; for a feature in progress, add it only if the human asks.

## 0.8.1
- **Replace:** `nodfirst/`.
- **Profile and project files:** no change. Only the manual changed (new structure, same rules); `init` points to its new page names.

## 0.8.0
- **Replace:** `nodfirst/` and `AGENTS.md` (keep any block another tool added to `AGENTS.md`).
- **Profile:** `init update` proposes a new row in Section 4, **Chosen stack (optional)**; leave it empty if the plan should research the options.
- **Questions and approvals:** offered as 2-4 choices, the recommended one first; as buttons where the tool can show them, otherwise numbered. The number of questions does not change. Choosing "Approve" records the profile's approver and today's date when none is given (C2).
- **Stack:** a stack the human chose (also a house stack) is decided: the plan does not offer alternatives and raises only conflicts. Without one, the plan researches options against the goal, `project/business.md` and who will maintain the product.
- **New modules (not yet proven):** `ai` (generative models and agents; evaluation sets count as tests, C5), `automation` (workflows, webhooks, automation tools; delivers the file the tool imports, with a setup guide and test cases; the tool's current documentation for the version the human runs is checked every time the file is written), `data` (imports, transformations, reports). A project that needs one adds it with `/nodfirst-init`, choosing to amend the profile; the human confirms.
- **Current facts (C3):** versions, standards, laws, prices, service limits and file formats are looked up with a web search or official documentation when used, in any phase and with any module, with source and date; module rules are a starting checklist checked against current sources in the plan.
- **`implement`:** a file another tool will read (import file, configuration schema, manifest) follows that tool's current documentation for the version in use, checked when the file is written.
- **Clarified:** `init` asks the goal before the working profile and does the business research after the questions on languages and regions; `init update` also refreshes research older than 12 months; `adopt` no longer asks the goal twice; the plan reads a chosen stack before presenting options.
- **In progress:** approved plans stay as they are.

## 0.7.0
- **Replace:** `nodfirst/` and `AGENTS.md` (keep any block another tool added to `AGENTS.md`).
- **New project file `project/business.md`:** goal, people involved, legal and business risks found by a web search, running costs, maintenance, how data leaves. `init update` drafts it from the profile and a search, and writes it when the human approves. `specify` and `verify` read it.
- **`init`:** asks the goal first; no fixed number of questions (only what has no safe default; the rest is a list of defaults with reasons, approved at once); the language of documents is always shown; a declined module's lost checks move into `business.md`. The business research can be postponed (prototype, well-known business): `business.md` then holds the goal and the postponement, and `next` reminds before personal data, payments or a release.
- **In progress:** a feature already specified keeps its spec; the next `specify` checks the business items it touches.

## 0.6.0
- **Replace:** `nodfirst/`.
- **Profile and project files:** no change. The profile skeleton asks for one or two lines per item; your profile stays as it is.
- **Plan:** the test strategy groups criteria by level (unit, integration, end to end, manual), cited by ID; a criterion is listed on its own only when its test needs more than its example. The constitution check lists only exceptions and feature-specific notes. The security table cites the spec's points by ID. Interfaces list only what other code or people call.
- **Tasks:** the default tests and "done when" are written once in the file's header; a task writes them only to add something.
- **Design:** the copy table becomes **Messages**: each text by key and what it must say; the exact wording lives in the product's text catalogue, and the approval box shows it when it changes. Every blocking notice says what the rest of the screen shows meanwhile.
- **In progress:** documents already approved stay as they are; the next plan, tasks or design file uses the new shape.

## 0.5.0
- **Replace:** `nodfirst/` and `AGENTS.md` (keep any block another tool added to `AGENTS.md`).
- **Profile and project files:** no change.
- **`analyze` is required** before the first task of a full-track feature: `implement` stops and suggests it if `analysis.md` is missing or older than the last change to spec, plan or tasks. A feature already being implemented without one: run `/nodfirst-analyze` before the next task, or continue and say so at `verify`.
- **Say each thing once:** the plan's test strategy and the tasks cite criteria by ID and add only the level and the failing input; a full decision record only for choices with real alternatives, a cost, an account or a lasting effect. Documents already approved stay as they are.
- **Language:** everything the human sees is in the human's language, including progress lines; quotes from documents in another language are translated.
- **Guided boxes:** technical choices said by their effect, never by tool name.
- **Tasks:** the size check is a signal, not a target. **`verify`:** each finding says who could meet it and how likely; with only Medium and Low left, it says closing is a reasonable choice. **Fixes of input checks** cover the class of inputs. **`specify`:** rules on text say what counts as a character. **`design`:** what the screen shows during a blocking notice.

## 0.4.0
- **Replace:** `nodfirst/` and `AGENTS.md` (keep any block another tool added to `AGENTS.md`).
- **Profile:** no change. The new default language of specs (English) applies to new projects only; yours keeps the language its profile names.
- **Roadmap:** `init update` adds an empty **Follow-ups** list to `project/roadmap.md` and proposes moving there any numbered line that is a follow-up of a verification rather than a feature (the human approves).
- **Reports:** at most five lines in the conversation in every profile; details in the commit or the file, and on request.
- **Guided profile:** one task at a time even when the human asks for more (the agent offers the Solo profile instead); the approval box holds only what the human can judge.
- **Change requests:** an approved spec, design, plan or tasks file is never edited first, even when the human changes their mind: the agent proposes the change and its impact and edits after the human accepts.
- **`verify`:** severity by what a finding means for users (a wrong message after a successful action is Medium, not High); closing with tasks still open lists them as follow-ups and writes in `behaviour.md` only what was built.
- **`tasks`:** criteria of the same screen or rule go together; above 12 tasks for one screen (20 for any feature) the agent merges or says why; the set-up task lists tool defaults that weaken a gate and ignores operating-system files. **`plan`** proposes the lightest stack first. Documents already approved stay as they are.

## 0.3.0
- **Replace:** `nodfirst/`.
- **Profile:** no change.
- **New project file `project/behaviour.md`** (what the product does today, one line per requirement in force, ID first, grouped by area). `init update` creates it: draft it from the specs of the features and fixes already closed, show it, and write it when the human approves. From now on it is updated at every closing, and `specify` reads it instead of skimming every old spec.
- **"What you are approving":** every spec, design, plan and tasks file proposed for approval starts with this box (at most five lines, everyday words). Documents already approved stay as they are.
- **`tasks.md`:** no traceability table in the file (the check is shown in the report; `analyze` keeps the matrix) and at most one note line per done task (details in the commit). A feature in progress may keep its existing table and notes.
- **`implement`** reads `design.md` for tasks that touch screens or user-facing text. **`specify`** suggests `/nodfirst-fix` when the idea changes one existing behaviour. **`verify`** tries a few inputs meant to break each security item. **`next`** warns about commits since the last closing that are not a task or a fix (drift).
- **Tools:** a component that a dependency already pinned in the plan installs with its own command (for example the browsers of an end-to-end test tool) may be installed by the agent, which says so in the report. Anything else missing still stops the work.
- **`init update`:** replaces `AGENTS.md` and `CLAUDE.md` only when this file says so, and keeps blocks other tools added to them.

## 0.2.1
- **Replace:** `nodfirst/`.
- **Profile:** no change.
- **Light track:** a fix stays the active feature until it is finished. It is finished when the human accepts the implementation report, or, for a security-relevant fix, when the human closes it after `verify` (`/nodfirst-verify close`). Light fixes have no roadmap line.
- **`verify` on a light fix:** checks the light spec, the specs it changes and the commits of the fix; there is no `tasks.md`.
- **`init update`:** reads this file instead of asking for release notes.
- **In progress:** a light fix already implemented and accepted under 0.2.0 is finished; nothing to redo.

## 0.2.0
- **Replace:** `nodfirst/` and `AGENTS.md`.
- **Profile:** no change.
- **`verify`:** after a verification the human fixes or closes the feature (`/nodfirst-verify close`), naming every Critical or High finding left and every open Needs-a-human check, with a reason and a follow-up; the verdict never changes. Checks the agent cannot do from its environment go to "Needs a human", never findings or passes. Exact rules for `verified`, `partly verified` and `not verified`; a re-run accounts for every previous finding.
- **Lessons:** the agent proposes entries for `project/lessons.md` when corrected, and up to three when a feature is closed.
- **In progress:** a feature already verified under 0.1.0 is not finished until the human closes it; `next` will say so.
