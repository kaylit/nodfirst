# Playbook: Init (new project)

**Version:** 0.7 (proven on two projects, used on three more; 0.7 changes not yet proven)
**Purpose:** set up NodFirst in a project: write the project profile, choose how the human wants to work, install the commands for the human's coding tool, and create the supporting files. For a project that already has code, use `adopt` instead.
**Prompt:** `/nf-start` (or mention `nodfirst/playbooks/init.md`) followed by a few lines about the project. After a kit update: `/nf-start update`.
**Output:** `project/profile.md` filled in, `project/approvals.md`, `project/business.md`, `project/roadmap.md`, `project/lessons.md`, `project/behaviour.md`, folders `specs/` and `docs/decisions/`, and the command files for the human's tool.

## Context to read
`AGENTS.md`, `nodfirst/constitution.md`, `nodfirst/VERSION`, `nodfirst/CHANGES.md` (for an update), `project/profile.md`, `nodfirst/modules/README.md` and the modules it lists, `nodfirst/adapters/README.md`, and the list of files in the repository.

## What this playbook does not do
- It does not change the constitution. If a rule does not fit, record an **exception** in the profile (Section 10) with the reason and ask for explicit approval.
- It does not choose technology for the human. It proposes options with pros and cons; the human decides. Undecided choices go to "Open decisions".
- It does not write feature specs, code or scaffolding. Scaffolding is a task inside the first feature's plan.

## Instructions for the agent

Follow `nodfirst/constitution.md`, especially C2, C3 and C13. Until the working profile is chosen (step 3), speak as in the **Guided** profile: everyday words, one question at a time. **Open with one sentence** that says what will happen: a quick look at the folder, then the goal, then how the human wants to work, then questions about the project and its business, then a summary to approve.

1. **Check preconditions.**
   - `nodfirst/constitution.md` exists. If not, stop and tell the human to copy the kit (manual, "Install the kit and set up your tool").
   - **Existing code.** If the repository already contains application code (not only the kit), say so and recommend `adopt` instead. Continue only if the human confirms this is a new project.
   - If `project/profile.md` already has project content, ask whether to continue, replace or amend. Never overwrite silently.
   - **Residue audit (mandatory).** List every file that is neither the kit nor made by the human for this project (for example lessons, notes, specs or decision records of another project) and ask, per group, whether to keep, reset or delete; delete nothing without the answer. If the folder holds only the kit as shipped, say nothing.
2. **Ask for the goal first:** "What problem do you want to solve, and for whom?" Then the sign of success, made concrete: "In a month, what would tell you it was worth it?", with 2-3 examples fitted to the goal and the option "not sure yet, decide later" (recorded in `project/business.md` as "Sign of success: to decide"; `verify` asks again). Then **restate the project** in 3-4 sentences with your assumptions and wait for correction. The goal drives every later question and is always asked. Then offer the business research of step 5 now (default: it costs little and finds what is taken for granted) or later, for a prototype or a well-known business.
3. **Choose the working profile** (constitution, Section 2). Explain the three in one line each and propose one from what you know:
   - **Guided:** "You decide and approve; I explain everything in everyday words and ask one thing at a time."
   - **Solo:** "You are a developer working alone: shorter documents, technical language, fewer pauses."
   - **Team:** "Several people review: approvals by role, a branch and a pull request per feature, checks in CI."
   For Team, ask who approves each phase (role and name).
4. **Git.** Check whether the folder is a git repository (run `git rev-parse --is-inside-work-tree`) and whether `git` is installed.
   - **Guided:** explain in two sentences: "Git keeps a saved copy of every approved step, so we can always go back. I would save one after each of your approvals and never send anything online unless you ask." Ask before running `git init`. If git is missing, give plain install steps, or continue without and recommend a backup copy of the folder before every phase.
   - **Solo:** ask whether checkpoint commits are wanted.
   - **Team:** git is required; ask the branch naming and the review rule. Add `project/approvals.md merge=union` to `.gitattributes`, so approvals given on two branches merge.
   Record the answer in the profile, Sections 0 and 2.
5. **Interview the human.** One question at a time (Solo and Team: up to three per message), each with your proposed default and a short reason. Skip what the description already answers. Cover these topics in order:
   1. Product and people: who uses it and who else it affects, v1 scope, out of scope, future plans.
   2. Platforms and **modules**: web, mobile, desktop, backend only, library, AI features, automations and integrations, data and reports; offline needs; installability. Match the answer with `nodfirst/modules/` and propose the modules that apply (several are normal: for example `web` with `backend`, or `mobile` with `backend`).
      - **A module the human declines:** say in everyday words what is lost (for example "no checks on cookies and privacy") and carry those items into `project/business.md`.
      - **Proven state.** Read the `State` line of every proposed module. **Solo and Team:** for each module that is not yet proven or only partly proven, say so plainly (never used on a real project, or which parts never were) and that some checks may be wrong, incomplete or only doable by the human; wait for an explicit yes. **Guided:** no warning when the module is chosen; one plain line in the summary (step 8): "Some of the checks I will use are newer than others; when we reach one, I will tell you and add a check." Record the module and the date in the profile, Section 1; later, when work reaches an unproven part, say so in one line with the extra check you add. If the human declines, use the core rules only.
      - If the kind of project has no module (for example a game or a device), say so: use the core rules only, and record in the profile that no module exists and which checklists you could not apply.
   3. Accounts and data: login, personal data, ownership, sharing. If the human will share files (documents, spreadsheets, screenshots), say once that data of real people is best removed or changed before attaching it (C6).
   4. Language and regions: UI languages now and later; **language of specs and other project documents** (default: English, whatever language the human writes in; one language per document body; C12), always shown to the human as a question or a default to approve; **language of messages and documentation versus language of identifiers**; legal regimes.
   5. Technology: ask whether the human, or whoever will maintain the product, already wants a language, framework or hosting (a **chosen stack**, also a house stack a team reuses). If so, record it as decided and say only where it conflicts with the spec, `project/business.md` or a quality gate. If not, record open decisions whose criteria come from the goal, `project/business.md` and who will maintain the product; the plan researches the options.
   6. Hosting, budget, operations: anything that costs money or creates an account is named as such; recurring costs, who maintains the product after release, and how data leaves if the human changes supplier.
   7. Quality: test policy (layers, critical flows), accessibility target, security level, performance. **Without CI, define one single local command that runs all quality gates** (it is written in Section 5 once the project is scaffolded).
   8. UI and design (if any).
   **No fixed number of questions.** Ask only what changes the product and has no safe default; the rest is a **default with a one-line reason**, in a list approved at once or corrected. In Guided, say how many real questions remain. "I don't know" becomes a default with its reason; anything unanswered, an open decision or an explicit assumption, never a silent guess.
   **Business and risks** (after topic 4, before topic 5, unless postponed in step 2; its questions join the interview). From the goal, name the kind of business, its country and the data of others it handles. **Search the web** for current legal obligations, business-critical risks and good practice for that kind of business (for example, for a site that replaces an old one: redirects of old addresses, rights on reused images and fonts, cookie consent for embedded services, details a business site must show). Turn each item into a question only if it has no safe default; otherwise a default with its consequence in everyday words. Legal items where a mistake costs money or rights are marked "confirm with an expert": you are not a lawyer. Draft `project/business.md` from its skeleton, with sources and the date; at most one page. **If the human postponed it:** write only the goal and the line `Research postponed by <name> on <date>`, and say once what is left unchecked.
6. **Check the machine.** For every runtime or tool the profile requires (language runtime and version, package manager, git), run its version command and report the result. If one is missing or too old, do not change the constraint: tell the human what to install (in plain steps for Guided) and continue only when it is resolved or the human decides otherwise.
7. **Draft `project/profile.md`** from its skeleton, keeping the section numbers: current state; product summary (modules, accepted unproven modules); way of working; v1 scope; technical profile (the chosen stack if any; "DECIDE" for undecided rows); commands (TBD until scaffolding); quality gates (numbered, checkable, from the modules' typical gates); design system rules (only with a UI); data, privacy and security; feedback loop (only if the human asks for one); exceptions; open decisions (each with *when*). Write the kit version from `nodfirst/VERSION` in the header. Cite rule IDs instead of repeating them; every "MUST" is checkable. If the human first wants to try an idea (a sketch), fill only Sections 0-4 and 6 (at most three gates); the others keep their heading and `N/A – completed if the sketch grows`.
8. **Show a summary and stop for approval** (C2): first, in at most five lines, **what you may have taken for granted** (the business risks the human did not name); then working profile, Git, decisions, assumptions, open decisions, exceptions, machine check, residue decisions, and the **modules not yet proven** (Guided: the one plain line of step 5.2).
9. **After approval, create the supporting files:**
   - `project/roadmap.md`: a title; **Features** as a numbered list (`1. <name> – one line – depends on: <feature or none>`), prerequisites first, then the riskiest; **Follow-ups** (empty at first; one line each, `- <what> – from <source>`); **Open decisions** (ID and when, from the profile, Section 11). Under one page. When the whole first version fits one screen and a few rules, propose one feature; split only into parts a person could use on their own, and say that each feature is a full round of approvals.
   - `project/lessons.md`: keep the empty log unless the human chose to keep entries.
   - `project/behaviour.md`: keep the empty skeleton; it fills as features close.
   - `specs/` and `docs/decisions/` with `.gitkeep`.
   - **Commands for the human's tool.** Ask which coding tool the human uses (Claude Code, Cursor, GitHub Copilot, Codex, other). Follow `nodfirst/adapters/README.md` to copy the matching command files. For another tool, say that the playbooks work by mentioning their file, and show one example.
   - Record the approval (C2): one line, `set-up (profile, business page)`, and `Status` in both headers.
   - With git checkpoints: commit the kit (`AGENTS.md`, `CLAUDE.md`, `nodfirst/`), the command files, `project/` and the new folders, with the message `nodfirst: project set up` (constitution, Section 4).
10. **Verify and report:** `project/business.md` has the goal and either sourced, dated risks within one page or the postponement line; the profile does not repeat the constitution; every "DECIDE" is in Open decisions; gates are checkable; Section 0 says `Active feature: none yet`; Commands are TBD; no names or terms of another project; nothing outside the listed files changed.
11. **Stop.** Offer the next step as a choice: writing the first feature from the roadmap (`/nf-idea`).

## After a kit update (`/nf-start update`)
Use when the `nodfirst/` folder was replaced with a newer version, by the human or by `INSTALL.md` (which already updated `AGENTS.md`).
1. Compare `nodfirst/VERSION` with the version in the profile header. Read `nodfirst/CHANGES.md` for every version between the two, and list what it says to replace: if one still differs from the new kit (for `AGENTS.md`, its NodFirst block), tell the human. Ask what changed only if `CHANGES.md` is missing.
2. If `project/business.md` is missing, postponed or verified more than 12 months ago, draft it (or a refreshed version, changes marked) as step 5 says, and write it when the human approves. List the sections or fields the new profile skeleton expects (step 7) and propose those that apply (for example "Repositories" only with several Git repositories); never remove or rewrite the human's content. Create the project files, and add the sections to existing ones, that `CHANGES.md` names, drafted from the existing documents as it says, and propose any move it describes; never overwrite an existing file. The human approves.
3. Re-copy the command files for the human's tool (`nodfirst/adapters/README.md`), replacing only files named `nf` or starting with `nf-`, and removing the old `nodfirst-*` command files as that file says.
   **Kit files outside `nodfirst/`** change only when `CHANGES.md` says so. In `AGENTS.md` NodFirst owns only the block between `<!-- BEGIN:nodfirst -->` and `<!-- END:nodfirst -->`: never touch the rest.
4. List any playbook or rule that changed in a way that affects work in progress (a feature between phases). Do not change existing specs, plans or tasks.
5. Stop for approval; then update the kit version in the profile header.

## Do not
- Edit the constitution or anything in `nodfirst/`, pick the stack for the human, create specs, plans, tasks or code, or continue past step 8 without approval.
