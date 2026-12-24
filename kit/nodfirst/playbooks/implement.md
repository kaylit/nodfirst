# Playbook: Build

**Version:** 0.13 (0.12 used on seven features; the runs of steps, new in 0.13.0, not yet proven)
**Purpose:** Full lane and sketches: build the approved steps, with their tests, and stop only where the plan says or something is wrong.
**Prompt:** `/nf-build` (goes on from the first open step) or a step, for example `T5`.
**Output:** code, tests, and the steps marked in `plan.md` (or `sketch.md`; `tasks.md` before kit 0.13.0). **A page** (`feature.md`): follow `nodfirst/playbooks/small.md`, from section 2, instead.

## Context to read
`project/profile.md`; of the active feature, the plan (its steps, decisions and the parts the next steps cite) and the requirements and criteria those steps cover; the "Rules" of the modules the profile lists, once per chat; the code of the area. The constitution only to look up a rule.

## Preconditions
Spec and plan (or sketch) are `Approved`. The tools the steps need are installed: if one is missing, mark the step `[!]`, say what the human must do and stop. Never lower a version or relax a rule to go on.

## Instructions for the agent
1. **Take the steps in order.** For each:
   - Tests first where the step says so, seen failing for the right reason (only the new ones, one configuration). Otherwise with the code. Names carry the criterion IDs.
   - The least code that satisfies it. Nothing the plan does not name. A file another tool will read follows that tool's current documentation, checked now. A fix on input covers the class of inputs, not only the example.
   - Run its tests, then the quality command as the profile writes it. A check that failed before the feature (Baseline) asks for no new problem. Browser or device tests on one configuration; all of them at the end.
   - Mark it `[x]` with at most one note line; one commit in each repository touched (C15; message as in `AGENTS.md`).
   - Test servers: check that the port is free, never stop someone else's, stop your own; give every run a time limit.
2. **Go on without asking** to the next step. **Stop** at a step marked "Stop here"; when a check stays red after two attempts; when the plan or the spec is wrong or silent on something that matters (change request: constitution, Section 4); for a decision on security, personal data, costs or what cannot be undone; for something only the human can do; when the human asked for a stop after every step.
3. **At a stop, report** in at most five lines: what can be tried now and how, the tests, what the human must do or decide, what you interpreted or left undone. Offer to go on. After a long run, suggest going on in a new chat.
4. **At the last step:** the quality command from a clean copy (dependencies reinstalled, rebuilt), every configuration; a list of any criterion without a test; anything left as TBD; files that do not belong. Then offer `/nf-review` **in a new chat** (C14).

**Sketch:** tests only where the step says; every corner cut goes to "Shortcuts taken"; a choice the profile leaves open is written there as `provisional (sketch NNN)`. At the end the human tries it, and you write "Result" in their words (confirmed, rejected, to revise; who, date). No review. Then **one question closes it,** naming what the yes covers: `Active feature: none` and one commit; with Git, bringing the branch into the main line on this computer and removing the merged branch. If it keeps data or others can open it, say in one line that `/nf-safe` has not been run on it. It may grow with `/nf-idea` (Mode D).
