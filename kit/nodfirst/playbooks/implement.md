# Playbook: Implement

**Version:** 0.9 (used on six features; 0.8 and 0.9 changes not yet proven)
**Purpose:** carry out one task of an approved task list: tests first, minimal code, quality gates, honest report.
**Prompt:** `/nf-build` (or mention `nodfirst/playbooks/implement.md`) (next task) or add `T5` (a named task).
**Output:** the code and tests of the task, and its task list updated (`tasks.md`, Part 2 of `feature.md`, or the steps of `sketch.md`).

## Context to read
Always in this order, so the tool can reuse what it already read: `AGENTS.md`, `nodfirst/constitution.md`, `project/profile.md`, the modules it lists (`nodfirst/modules/`); then, of the active feature, **only what the task needs**: the task and the header of its task list, the requirements and criteria in its "Covers" line, the plan sections and design screens it cites or that hold its files, and whatever those cite in turn. Read the whole spec, plan and tasks only for the last task, or when the task is unclear; for anything outside the cited parts (a dependency, a possible conflict), read the relevant section before deciding.

## Preconditions
- Spec, plan and tasks are `Approved` (small: both parts of `feature.md`; sketch: `sketch.md`), and `analysis.md` exists, has no Critical or High left (or the human accepted them), and is newer than the last change to them, apart from changes it re-checked and development-tool versions recorded as constitution Section 4 allows. If not, say in one line what is missing and offer the check as a choice. A light fix and a sketch have no analysis.
- The task's dependencies are `[x]` (or `[?]`, built earlier in the same run). A task `[?]` from another chat is accepted first.
- The tools and runtimes the task needs are installed (components of a pinned dependency excepted: constitution, Section 4). If one is missing, mark the task `[!]`, say what the human must do, and stop. **Never lower a version or relax a constraint to continue.**

## Instructions for the agent

Follow `AGENTS.md`, `nodfirst/constitution.md` and `project/profile.md`, especially C1, C2, C3, C5, C6, C8 and C9.

1. **Restate the task:** ID, requirement and criterion IDs, files or areas, "done when". If anything is unclear or conflicts with the plan or spec, stop and ask (C3).
2. **Tests.** Write or extend the tests the task lists, named with its criterion IDs. When the task says `Test first: yes` (or says nothing and covers logic on data, money or security, a calculation or a bug fix), run them before the code and show that they fail for the right reason: only the new tests, on one configuration, with a short time limit. If the task's test runner is installed by a later task, say which command you used meanwhile. **Sketch:** tests only where the step says; every corner cut goes to "Shortcuts taken"; a choice the profile leaves as DECIDE and a step settles goes there as `provisional (sketch NNN)`.
3. **Implement the minimum** that passes the tests and satisfies "done when". A file another tool will read (an import file, a configuration schema, a manifest) follows that tool's **current documentation for the version in use**, checked now and named in the note with the date; never from memory. When the task fixes a check on input (a verification finding or a bug), the fix and its test cover the **class** of inputs (for example every character that shows nothing), not only the reported example. No extra features, no refactoring outside the task, no dependency, licence, metadata or configuration that the plan or tasks do not name (C8, C3). A tool warning alone is not a reason to add one.
4. **Run the quality gates** quietly (AGENTS.md) with the commands in `project/profile.md`, Section 5 (read the project files if it says TBD): all tests, with browser or device tests on one configuration; every configuration at the end of each phase and in the final verification (plan, "Checks by size"). If the profile's Baseline is `unknown` for an app, record this run's result there. Fix failures. Never weaken, skip or delete a test to make a gate pass. If you must change an earlier task's test because the behaviour legitimately changed (for example a stub is replaced), say so and keep what the test verified.
   - **Servers and time.** Before starting a test server, check that its port is free; if another session holds it, wait or ask, never stop it. Give every test run a time limit; when it is reached, stop and say so in one line. Before the commit, stop the servers you started and delete temporary files you made.
   - **A gate fails because of a known vulnerability in a development tool:** propose the newer version the plan's version rule allows (constitution, Section 4, lighter cases).
5. **Update the records:** mark the task `[?]` (built, waiting for the human's yes) in its task list, with at most one note line (`Note: …`); put the details in the task's commit message, or in the report without git. If the scaffolding task created the project, fill Section 5 (Commands) of `project/profile.md`. If the work shows that the spec or plan is wrong or incomplete, or the human changes their mind about an approved document, **stop and propose a change request** (constitution, Section 4); do not edit the approved files before the human accepts it, and do not work around them.
6. **Report in at most five lines** (C13; a sketch says "prototype, not verified"): what works now that did not before; the gates, passed or not, with the number of tests; anything the human must do or decide; deviations, interpretations and anything left undone (or "none"). In the Guided profile, everyday words: no file paths, tool names or IDs unless they help the human decide. The details go in the task's commit message (or below the report without git), and into the conversation only when the human asks: **Before** (which tests failed and why; required when the task is test first), tests added, files created or changed, each gate command and its result.
7. **Stop.** Offer: accept and build the next task (named), accept and stop here, or change something. On acceptance mark the task `[x]`; if the next one's weight is light, say in one line that a faster, cheaper setting is enough (how to change it: the tool's current documentation); never for heavy tasks, `analyze` or `verify`. Do not start the next task unless the human chooses it, or said "continue until T<n>" and the working profile allows it (Solo, Team) (C2): in such a run each task stays `[?]` and is committed when its gates pass, and all are accepted together at the end. **In Guided, a request for several tasks does not change this:** do the next one only and offer the Solo profile (Section 2) for runs of tasks. Outside a run, when the human accepts the task and the profile uses git checkpoints, commit the task's files (several repositories: one commit per repository touched, NodFirst files in the NodFirst repository, as the profile's Section 2 says), with the message `T<n> done (feature NNN)` (sketch: `S<n> done (sketch NNN)`) (constitution, Section 4).

## Final verification (the last task of the feature)
The report of the last task is **incomplete** without all four items:
1. The single quality command run **from a fresh environment** (remove installed dependencies and build outputs, reinstall, rebuild, run), with its result.
2. A table of every criterion of the feature and the test that verifies it.
3. A search for `TBD` in the docs and `project/profile.md`, with the result.
4. A list of files that do not belong to the project (leftovers, notes of other projects, editor files).

Then suggest the next step: run `/nf-review` **in a new chat**, ideally with another model or agent (C14). A sketch has no verification: a step only the human can do (importing, trying) stays `[!]` with its checklist; when the human reports, mark it `[x]` and write "Result" from their words (what was seen, who, date; confirmed, rejected or to revise). It may grow with `/nf-idea` (Mode D). The feature is finished only when the human closes it after the verification (`verify`, "Closing the feature").

## Safety
- Never run destructive commands (data deletion, force push, dropping tables, mass file removal) without explicit approval.
- Do not touch files outside the task's scope.

## Extra instructions
<!-- Write below this line when you use the playbook. -->
