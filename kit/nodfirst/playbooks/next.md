# Playbook: Next (where are we, what now?)

**Version:** 0.9 (drift warning used twice; changes since 0.6 not yet proven)
**Purpose:** read the project files and tell the human, in a few lines, where the project stands and what to do next. Safe to run at any time.
**Prompt:** `/nf` (or mention `nodfirst/playbooks/next.md`), or simply ask "where are we?".
**Output:** a short answer in the chat. **No file changes.**

## Context to read
`AGENTS.md`, `project/profile.md`, `project/approvals.md`, the header of `project/business.md` and `project/roadmap.md` if they exist, and for every folder in `specs/`: the header (status, approval) of `spec.md`, `feature.md`, `sketch.md`, `design.md`, `plan.md`, `tasks.md`, `analysis.md`, `verification.md`, and the task checkboxes. With Git: the branch in use, and the commit list since the last closed feature, finished fix or `nodfirst: project adopted` commit; with several repositories, the commits of each since that commit's date.

## Instructions for the agent

Follow the working profile's language (constitution, Section 2). Read only: change, start and approve nothing.

1. **Set-up.** If `project/profile.md` is still the empty skeleton: the next step is `/nf-start` (new project) or `/nf-adopt` (existing code); say which one fits. If it is filled in but not `Approved`: the human reviews and approves the profile. In both cases, answer (step 5) and stop.
2. **Find the active feature** (profile, Section 0). If none is set, list the features in `specs/` with their state, and the first idea in `project/roadmap.md`.
3. **Work out the state of the active feature** from the files, in this order, and stop at the first gap:
   - **light track** (`Track: Light` in the spec): spec `Draft` → review and approval; approved but not implemented → `/nf-fix` in a new chat to implement it; implemented but the report not yet accepted → the human reviews it; accepted and security-relevant, no verification → `/nf-review` in a new chat; verification without **Closure** → the human closes it (`/nf-review close`); otherwise → finished. Skip the rest of this list.
   - **sketch** (`sketch.md`): `Draft` → review and approval; a step `[?]` → the human accepts it; steps not all `[x]` → `implement`; a step `[!]` or no "Result" → ask how the trial went and record it (`implement`); result recorded → finished as a prototype: suggest growing it (`specify`, Mode D) or the next roadmap item. Skip the rest of this list.
   - **small** (`feature.md`): `Draft` → review and approval; steps not all built → `/nf-build` (it goes on from the first open one; name a step `[!]` with its blocker); all built, a sensitive area and no `verification.md` → `/nf-review` in a new chat; findings Critical or High → fix or accept them; *Try it yourself* lines open → answer them; no **Closure** → the human closes it. Two parts (before kit 0.12.0): `small`, last section. Skip the rest of this list.
   - no active feature and Follow-ups marked `(first)` in the roadmap → suggest those before the Features list;
   - no spec → `specify`;
   - spec `Draft` with open questions → answer them or `clarify`;
   - spec `Draft` or `Clarified` without open questions → the human reviews and approves the spec;
   - spec approved, feature with screens, and no `project/design-system.md` → `design-system` first (optional, recommended once per project);
   - spec approved, feature with screens, no design and the human has not skipped it → `design` (optional);
   - no plan → `plan`; plan `Draft` → review and approval;
   - no tasks → `tasks`; tasks `Draft` → review and approval;
   - no analysis, or an analysis older than the latest change to spec, plan or tasks (apart from changes it re-checked and tool versions recorded as constitution Section 4 allows) → `analyze`;
   - analysis with Critical or High findings not accepted → fix them (`specify` Mode B, `plan` or `tasks` revision), then `analyze` again;
   - a task `[?]` → the human accepts it or says what to change;
   - tasks not all `[x]` → `implement` (name the next task, and any task marked `[!]` with its blocker or "Requires human action");
   - all tasks done, no verification → `verify` in a new chat;
   - verification with Critical or High findings and no **Closure** section → the human decides: fix them (`tasks` revision; then `verify` again in a new chat) or close the feature accepting them (`/nf-review close` with the findings accepted and their reasons);
   - verification with no Critical or High finding and no **Closure** section → the human answers the open *Try it yourself* lines (offer to go through them), then closes the feature (`/nf-review close`);
   - **Closure** recorded → the feature is finished: suggest the next roadmap item, and mention the follow-ups of accepted findings.
4. **Look for warnings:** `project/business.md` research postponed, when the product is already in use, the next feature handles personal data or payments, or the next roadmap item puts the product online (suggest `/nf-start update` to do it); research verified more than 12 months ago (suggest `/nf-start update`, which refreshes it); a document whose `Status` is `Approved` with no line in `project/approvals.md` and no approval in its own header (ask the human whether they approved it); a file changed after its approval (changes to Section 0 of the profile and lighter cases recorded in a change log do not count); a task in progress `[~]` with no report; a change request that nobody has answered; a "Requires human action" item ahead; Commands still TBD after the scaffolding task; `Baseline: unknown` before the first task that touches tested code (suggest running the tests once); *At release* lines still open in closed features (`close`, "At release"); open decisions of the profile whose moment has passed; the active feature has a branch and another is in use; **drift:** commits since the last closed feature or fix that change code or tests and carry no `NodFirst:` line (before kit 0.12.0: `T<n> done`, `S<n> done`, `fix NNN done`), merges apart: list them and suggest `/nf-fix` to record each change, or a spec update.
5. **Answer** in at most ten lines:
   - **Where we are:** one sentence.
   - **What is waiting for you** (decisions, approvals, actions outside the computer), if anything.
   - **Next step:** offered as a choice ("Shall I start the plan?"), with the command for reference and whether a new chat is better.
   - **Warnings**, if any.

6. **Stop.**
