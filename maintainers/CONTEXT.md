# Context for whoever maintains NodFirst (human or agent)

Read this first, then `README.md` (this folder), `../ROADMAP.md` and `../CHANGELOG.md`.
**Important:** `kit/AGENTS.md` is part of the **kit** (it is copied into user projects). It is not the instruction file for maintaining this repository. Maintenance rules are in `maintainers/`.

## What NodFirst is (since 0.15.0, 2026-12-25)
A few rules, five playbooks, one shell script and three short project files, for any AI coding agent. The agent builds in its own way; NodFirst keeps the human's yes, tries the delicate parts (`safe.md`), and keeps the description of the product true (`behaviour.md`, `decisions.md`, checked at every commit). For people who do not write code first; usable by developers and teams. No dependency, no language assumed, facts searched on the web when they are used.

**Decided with the author on 2026-12-25,** after measuring 0.13 and 0.14 against plan mode and reading the studies named in the changelog: stop leading the building; documentation stays, short and true; keep the questions, "what it will not do" and the lines to try, because they help people who do not write code; `/nf-safe` attempts become permanent tests. The author chose to publish before other agents had tried it. What would change the direction: `../ROADMAP.md`, "Next: the trials that decide".

> **Everything below was written for earlier versions.** It explains where NodFirst comes from. Still valid: name, licence, language, layout (`kit/`, `nodfirst/`, `project/`), plain language, secrets, honesty about what is proven, easy installation. No longer: specs, plans, profiles by name, modules, constitution, approvals register, phases.

## Direction (decided with the author, 2026-12-02)
**NodFirst is the method for people who cannot read the code but must be able to trust what the agent built.** The product is trust, not specs: documents are a means; what counts is the answer to three questions a non-technical person asks: *did it build what I wanted? does it work? what happens when it breaks?*
- **Why this place:** among developer kits the field is taken (Spec Kit: ecosystem and integrations; OpenSpec: the light, tool-agnostic option; Kiro: the integrated IDE). Most people who build with AI agents are not developers, and they hit a wall on bugs, security and maintenance after the first 80%. Evidence so far (late 2026) does not show that spec documents alone reduce defects; executable checks, criteria that become tests, interviews before building and verification by a person do. NodFirst's own runs agree: independent `verify` found what green tests missed (Shortz, BuddySplit); volume of documents was the weak point.
- **Second audience:** the freelancer or small agency building for a non-technical client: the approval box and the guided acceptance check become the contract with the client.
- **Do not:** compete on integrations, extensions, a CLI or an IDE; add phases or documents (every change should reduce what the human reads); claim that specs reduce defects (claim verification).
- **Main risk:** non-technical people may prefer integrated app builders that add approvals and version restore. Validate with real non-technical users before building the direction out.
- Moves and order: `ROADMAP.md`, section "Direction".

## Who it is for
Three working profiles: **Guided** (people who do not write code), **Solo** (a developer alone), **Team** (several people with review). It must be replicable, clear and short: one-line prompts or commands, rules live in the playbooks ("Context to read"), examples help.

## Decisions taken with the author (keep unless the author changes them)
- **Name:** NodFirst ("nothing gets built until you say yes").
- **Licence:** MIT, © Luca Lanzano'.
- **Language:** framework files, manual, prompts and identifiers in **English only**. The author talks to agents in Italian; product specs may be in any language (C12).
- **Markdown only:** no CLI, no script required in user projects. A tool's own settings file (for example `.claude/settings.json`) is allowed when it needs no program (0.11). A document checker may be evaluated after real use (ROADMAP backlog). Maintainer tools (`maintainers/tools/`) may use Python's standard library.
- **Layout:** `kit/` is what users copy. Inside it, `nodfirst/` belongs to the kit (replaced on update), `project/`, `specs/`, `docs/` belong to the user's project. A kit update never needs the user to merge text by hand.
- **Role of the human:** decide and approve. The agent never approves, never starts the next phase, never decides silently (C2, C3). Profiles change tone, length and batching, never the gates, the tests or the security rules.
- **Plain language** by default (Guided); technical language only when the profile says Solo or Team.
- **Git:** follows the project profile. Guided: checkpoint commits after approvals, with the human's agreement; never push unless asked.
- **Independent verification (C14):** `verify` runs in a new session, ideally another model.
- **Secrets:** never read, printed or committed.
- **Versions:** NodFirst starts at 0.1.0 on 2026-11-26. `0.x` until the criteria in `ROADMAP.md` are met.
- **Proven state is honest:** anything not used on a real project is marked "not yet proven" (playbook version line, module `State` line and banner; one overview table, the manual's "Status of the kit"), and `init` asks the human to confirm before using such a module.
- **Light to approve (0.3):** every document proposed for approval opens with "What you are approving" (five lines, everyday words); the human may approve from it. Details stay below for whoever wants them.
- **Guided means short and plain (0.4):** reports of five lines in every profile, the approval box only with what the human can judge, one task at a time even under pressure, change requests before any edit of an approved file; specs in English by default, the box in the human's language. From the BuddySplit trial (`trials/`).
- **Size follows the product (0.4):** one feature when v1 fits one screen, the lightest stack first, grouped tasks with a size check.
- **Approvals in one record (0.11):** `project/approvals.md`, one line each, so a tool can be told to ask the human before that single file changes. Honest limit: a script in the terminal can still write it.
- **Easy to install (0.11):** one sentence, `INSTALL.md`, nothing of the user overwritten, no program.
- **One page for today's behaviour (0.3):** `project/behaviour.md`, updated at every closing; no CLI, no delta files, no archive step (compared with OpenSpec and Spec Kit, November 2026).
- **Context and tokens:** reduce only where it costs nothing in rigour (short task notes, no duplicated tables). `implement` reads only the parts a task cites (0.9); `analyze` and `verify` always read everything, because that is where defects are found.
- **Sandbox first, then real use:** rules are added only with the defect that justified them (see `lessons-origin.md`).

## How it was built
Two proving grounds before the first release, run with an AI coding agent under the author's review:
1. A web project (email and password accounts; spec, plan, tasks and first implementation tasks; paused after the third task). It produced the security and privacy rules, the handoff list in `plan`, the dependency and human-action rules in `tasks`, and the web module.
2. A Python library parsing Italian deadline phrases (two features, 15 tasks, 160 tests, all gates green from a clean environment). It produced the boundary-input checklist, the revision mode and its three lists (Changes, Interpretations, Downstream impact), the severity rule of `analyze`, the final verification in `implement`, and the library module.
After the release, a first real project (Shortz, a URL shortener; Solo profile, Cursor, modules `web` and `backend`) ran one feature from `init` to `verify` and deployment: see `examples/shortz/` and the Shortz entries in `lessons-origin.md`.

Version 0.1.0 of NodFirst had added, before that real use: the kit/project separation, working profiles, Git checkpoints, command files, `adopt`, `next`, `verify`, `fix`, C13 and C14. These came from a comparison with GitHub Spec Kit (its `converge` command, brownfield guide, agent integrations, and the common criticism of verbose Markdown).

## Known open items
See `../ROADMAP.md`; what has been used for real is in the manual, "Status of the kit".

## Starting prompt for a new agent
> Read `maintainers/CONTEXT.md`, `maintainers/README.md`, `ROADMAP.md` and `CHANGELOG.md`. I want to work on NodFirst: <what you want>. Follow the rules for editing the kit. Show me what you intend to change before editing, and add a line under `[Unreleased]` in the changelog for every change.
