# Playbook: Set-up (new project)

**Version:** 0.13 (the short set-up of 0.12 used once: it asked nothing and built something other than what was meant; this version answers that, not yet proven)
**Purpose:** understand the goal, find what the human takes for granted, choose how to work, write the project files. With existing code use `adopt`.
**Prompt:** `/nf-start` and a few lines about the project. After a kit update: `/nf-start update`. To finish a short set-up: `/nf-start complete`.
**Output:** `project/profile.md`, `business.md`, `roadmap.md`, `approvals.md`, `behaviour.md`, `lessons.md`; `specs/`, `docs/decisions/`; the commands of the human's tool.

## Context to read
**A prototype** with invented data, only on the human's computer: go to "Short set-up" and read only what it names. **Otherwise:** `nodfirst/constitution.md`, `nodfirst/VERSION`, `project/profile.md`, `nodfirst/modules/README.md`, later the modules that apply and `nodfirst/adapters/README.md`; the list of files in the folder. For an update, the last section and `nodfirst/CHANGES.md`.

## Short set-up (a prototype)
**When:** the human says it is a prototype or a trial, with invented data, only on their computer. Say in one line that you take it. A real product, or a doubt: the full set-up, below. Application code already in the folder: `/nf-adopt`.
**Read only** this section, `project/profile.md`, `project/business.md` and the file names in `nodfirst/modules/`. Not the constitution, the modules, or other playbooks. No web search: the first page does it for what it uses.
1. **One message:** what you understood in two sentences. First **how it will be used:** who does what, what the others see afterwards, whether it must be the same on other people's devices or only here. Ask what their words do not say: never settle these alone, a short request seldom says them. Then only what is missing among: the goal, whether they write code (no: Guided; yes, alone: Solo), what stays out, the technology if they want one. Each with your proposal. All of it already said: ask nothing.
2. **Write the files in one command:** `profile.md` with Sections 0 (`Set-up done: short (prototype)`), 1, 2, 4 and 5 filled in one line per item; under every other heading `N/A – prototype`; nothing left between `<` and `>`; Git and automatic checks proposed as on; module names taken from the file names. `business.md`: the goal, and `Research postponed by <name> on <date>`. `roadmap.md`: one or two features, one line each saying what the feature does, without "try" or "trial".
3. **Stop for one yes,** in at most ten lines: what will be built first; **the technology, by name and by what it means for them** (chosen by them, or your proposal: the simplest that runs on this machine); **what it will not do** that their goal may expect, as something they can picture ("a friend will not see what another has reserved"); what is postponed; that the rules for this kind of project are not fully proven (all modules but `library`); that the commands arrive after the yes.
4. Then steps 8, 9 and 10 below.

**`/nf-start complete`:** steps 3 to 7 below for what was left out, then `Set-up done: full`.

## Full set-up: instructions for the agent
Speak in everyday words until the working profile is chosen. No specs, code or scaffolding here, and no choice of technology in the human's place.

1. **Look first.** Application code present: recommend `/nf-adopt`. A profile already filled in: ask whether to continue or amend. Files left from another project: ask once whether to keep or remove them. Otherwise say nothing about it.
2. **First message: the goal.** Restate what you understood in 2-3 sentences, then ask together, each with a proposed answer: what problem, for whom; in a month, what would tell you it was worth it (2-3 examples, or "decide later"); do you write code yourself? The last answer chooses the profile: **Guided** (no), **Solo** (yes, alone), **Team** (several people; ask who approves). Say which, and that it can change.
3. **Look up what is taken for granted.** From the goal, the kind of business, the country and the data of others involved, search the web for current legal duties, risks and good practice of that kind of product. For a prototype with invented data this can wait: say once what stays unchecked, and write `Research postponed by <name> on <date>`. Never write that the research was done if it was not.
4. **Second message: the choices.** Two short lists.
   - **I need you to decide** (only what changes the product and has no safe default; Guided at most three per message): first version and what stays out, accounts and personal data, costs, who keeps it running, a technology already wanted.
   - **I would do this** (defaults with a one-line reason, approved at once or corrected): platforms and modules; languages of the product, and of the documents (default: English; the boxes to approve stay in the human's language); Git, explained in two sentences to a Guided human, with one branch per feature and the project's own habits if there is a history; the automatic checks; the test policy and accessibility from the modules; the findings of step 3. Legal points where a mistake costs money or rights: "confirm with an expert".
   A module not fully proven is named once, with what that means. A module the human declines: say which checks are lost and keep those points in `business.md`. No module fits: say what you cannot check. Files with data of real people: better changed before sharing them (C6).
5. **Check the machine:** Git and the runtimes already decided, by running their version command. Something missing: plain steps to install it, or go on without if it is not needed yet.
6. **Write the files** as drafts, from their skeletons:
   - `profile.md`: every line filled, or `N/A – reason`; nothing left between `<` and `>`; what is undecided says DECIDE and is in Section 11 with *when*; commands TBD; gates from the modules, checkable; the kit version in the header.
   - `business.md`: at most one page, each risk with its consequence in everyday words, source and date; or the postponement line.
   - `roadmap.md`, a file of its own with three parts: **Features** (`1. <name> – one line – depends on: …`; a first version that fits one screen is one feature), **Follow-ups**, **Open decisions**.
   - `approvals.md`, `behaviour.md` and `lessons.md` stay as they are.
7. **Show a summary and stop for approval** (C2), at most ten lines: first what the human may have taken for granted; then what will be built first, any technology you proposed (by name and by what it means for them), how you will work, what is still open; last, that the short commands arrive after the yes.
8. **After the yes,** in as few commands as you can: the line in `approvals.md` (`set-up (profile, business page)`) and each `Status`; the commands of the human's tool (`nodfirst/adapters/README.md`; ask which tool only if you cannot tell; some tools ask the human's permission to write in hidden folders such as `.agents` or `.git`: say first that it is normal and why). With Git: `git init` if needed; the automatic checks, `sh nodfirst/tools/check.sh install <repository> "<test command>"` for each repository (the test command later, when it exists: the set-up step of the first feature adds it with the same command). In Team, `project/approvals.md merge=union` in `.gitattributes`.
9. **Prove it:** run `sh nodfirst/tools/check.sh setup` and fix what it finds (no `sh` on the machine: check by hand that every file named above is there and filled in). Then one commit with the kit, the commands and `project/`: `nodfirst: project set up`.
10. **Stop: the set-up ends here.** Say that the project is ready, and give the words to paste **in a new chat** for the first feature (`/nf-idea <its line in the roadmap>`; in Codex `$nf-idea`, typed by hand: it runs even if no list appears): this chat is long, and would be processed again at every step of the building.

## After a kit update (`/nf-start update`)
`nodfirst/` and the NodFirst block of `AGENTS.md` have already been replaced (`INSTALL.md`, or by hand).
1. Read `nodfirst/CHANGES.md` from the version in the profile header to the new one. In at most eight lines: what changes for the human, what it asks to add to the project's files, what happens to work in progress.
2. If `business.md` is missing, postponed or older than 12 months: offer to refresh it (not for a prototype still on a short set-up).
3. **Stop for one yes.** Then: add to the profile what `CHANGES.md` names, never removing or rewriting the human's content; copy the commands again, only files named `nf` or `nf-*`, and remove those the new kit no longer has, and old `nodfirst-*` ones; do the moves it describes; write the new version in the profile header; run `sh nodfirst/tools/check.sh setup`; commit.
Existing specs, plans and code do not change.
