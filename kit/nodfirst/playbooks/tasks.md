# Playbook: Tasks

**Version:** 0.6 (test-first and weight per task, criteria check in the set-up, new in 0.6, not yet proven; default tests and done-when written once new in 0.5; tested on six projects)
**Purpose:** break an approved plan into small, ordered, verifiable tasks.
**Prompt:** `/nodfirst-tasks` (or mention `nodfirst/playbooks/tasks.md`) (and a feature number only if it is not the active one).
**Output:** `specs/NNN-feature-name/tasks.md`, status `Draft`. A small feature has no `tasks.md`: its steps are in Part 2 of `feature.md`, written by `plan` with these rules.

## Context to read (do not ask the human to attach it)
`AGENTS.md`, `nodfirst/constitution.md`, `project/profile.md`, the modules it lists (`nodfirst/modules/`), `nodfirst/templates/tasks-template.md`, the active feature's `spec.md` and `plan.md` (and `design.md` if any).

## Preconditions
The spec and the plan are `Approved`, with no open questions. If not, stop and say so (C2).

## Instructions for the agent

You are planning the work, not doing it. Follow `nodfirst/constitution.md`, especially C1, C4, C5, C8 and C9.

1. **Derive tasks** from the plan, in dependency order, applying the "Tasks" checklist of every active module:
   - **Phase 1: setup and foundation.** Scaffolding and configuration; the runtimes and tools the plan lists, each checked; the environment; **a smoke test that proves the test runner before any task needs it**; the **single quality-gate command**, including the check that tests carry criterion IDs (C4), and Section 5 (Commands) of `project/profile.md`; CI if the project has one; migrations and how they run in production; shared helpers. **Keep it minimal:** with a small stack, one set-up task. It lists the tools' default settings that weaken a gate (for example a type checker not in strict mode) for the human to decide, and ignores operating-system and editor files.
   - **Phase 2: one group per user story**, each a vertical slice that delivers something demonstrable. Start with the smallest slice that proves the architecture. Pure logic comes before anything that needs infrastructure.
   - **Phase 3: hardening** only for what the earlier tasks do not cover.
2. **Shape each task:**
   - One coherent change that leaves the project building, linted, typed and tested (C9).
   - **Test first** (C5): `yes` for logic on data, money or security, calculations and bug fixes; `with the code` for layout, styles, texts and wiring. **Weight:** light (texts, styles, small document edits), normal, or heavy (logic on data, money or security; hard debugging). The template's header states the default once; a task writes "Tests" or "Done when" only to add what it does not say (an input chosen here, a prepared state, a human check) (C13). Done must be **provable inside the task**; it never relies on a later task to show that it works.
   - Cites the R and AC it covers, and the files or areas.
   - **Depends on:** the tasks it needs, or "—". **Requires human action:** anything outside the repository (accounts, consoles, secrets, installing a runtime). The agent stops and asks; it never pretends.
   - **Versions:** exact pins, verified on the registry with the date (release age: `plan`, step 2).
   - **One deliverable per task, sized by what it proves.** Criteria of the same screen or the same rule that share code and tests go in one task. Two forms with different rules, regular expressions or limits are two tasks, even when they look similar (for example "in N days" and "in N weeks" in a date parser).
   - **If the feature changes behaviour that existing tests cover, the first task updates those tests** and stays green before and after the change; the code change follows.
   - A temporary stub is allowed only if the task says so and names the task that replaces it.
   - If an AC is split across tasks, say which part each task covers.
   - `[P]` only when two tasks share no files and no dependency. No task without a source in the spec or plan (C1). No git instructions unless the profile uses git.
3. **Check traceability** (in the report; the file has no traceability table): every active R and AC in at least one task; every plan decision implemented by some task; every AC has a test level in the plan. **A requirement with no criterion that proves it is reported as a spec change request**, not patched inside a task. Every documentation requirement has a test that keeps the documentation true.
4. **Check:**
   - No task mixes more than one deliverable; nothing vague ("implement authentication").
   - Order respects dependencies, **tests included**: a test that needs a user, a page or an endpoint depends on the task that builds it (seeded data is fine until then, repeated with the real flow later). Test infrastructure comes before the first task that needs it. Anything created for one task but used by an earlier one is moved before its user.
   - Plain characters in the file, never HTML entities.
   - **Size signal, not a target:** more than 12 tasks for a feature with one screen, or more than 20 for any feature, means look again: merge tasks that split one deliverable, or say why in "What you are approving". Never merge different deliverables to stay under it, and never write "within the limit" as a reason: a hardening task with several unrelated checks is several tasks.
   - Nothing contradicts the plan or the spec; otherwise write a **change request** and stop. Report plan gaps the same way; never invent a mechanism.
5. **Stop.** Show "What you are approving" first (after approval, the next step is `/nodfirst-analyze`, required before the first task); then tasks per phase, the traceability result (every R and AC → task → test, in the report, not in the file), assumptions, change requests and **interpretations**. Ask for review. Do not implement.

## Revising existing tasks
Apply only the requested changes, keep untouched tasks identical, update dependencies and totals, re-check traceability (also when the spec's criteria changed, so test names and covers match the current text), and show two lists (changes and interpretations).

## Do not
- Write code or run commands, add behaviour, libraries or decisions the plan does not contain, or mark the tasks `Approved`.

## Extra instructions
<!-- Write below this line when you use the playbook. -->
