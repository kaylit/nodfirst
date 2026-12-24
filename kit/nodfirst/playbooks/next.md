# Playbook: Next (where are we, what now?)

**Version:** 0.11 (0.10 used once)
**Purpose:** say in a few lines where the project stands and what comes next. Safe at any time: it changes nothing.
**Prompt:** `/nf`, or simply "where are we?". Words after `/nf` that ask for a change: choose the lane (`AGENTS.md`) and go on there.

## Context to read
`project/profile.md` (Sections 0, 2, 5 and 11), `project/approvals.md`, `project/roadmap.md` if it exists, the first lines of `project/business.md`; of the active feature only: status lines, steps and lines to try. With Git: the branch in use and the commits since the last closed feature (each repository). Not the whole `specs/` folder.

## Instructions for the agent
1. **Set-up.** Profile still the empty skeleton → `/nf-start`, or `/nf-adopt` with existing code. Filled in but not approved → the human approves it. Then answer and stop.
2. **Active feature:** the first line that is true gives the next step.
   - Page (`feature.md`): `Draft` → the human approves it; steps open → `/nf-build` (name a step `[!]` with what blocks it); a sensitive area with no `Safety check` line, or one that says "read only" → `/nf-safe` in a new chat, which also closes the page; lines to try open → the human tries them and answers (never offer to do it for them); otherwise → close it (`small.md`, section 3).
   - Full: spec with open questions → answer them; spec `Draft` → approve it; no plan → `/nf-plan` (with screens, `/nf-screens` first if the human wants); plan `Draft` → approve it; steps open → `/nf-build`; no `verification.md` → `/nf-review` in a new chat; serious findings → fix or accept them; lines to try open → try them; no **Closure** → `/nf-review close`. (A feature begun before kit 0.13.0 has its steps in `tasks.md`; an `analysis.md` is no longer needed.)
   - Sketch: `Draft` → approve it; steps open → `/nf-build`; no "Result" → ask how it went; result recorded → close it if still open (`implement.md`, "Sketch"), then grow it (`/nf-idea`) or leave it.
   - None: follow-ups marked `(first)`, then the first open feature of the roadmap.
3. **Warnings,** only those that apply: `Set-up done: short`, and the product is about to get real people's data, money or go online (`/nf-start complete`); `/nf-safe` never run, and the product is in use or about to go online; business research postponed or older than 12 months with personal data or payments (`/nf-start update`); a document `Approved` with no line in `project/approvals.md`; automatic checks off although Git is used, or on in the profile but not on this computer (a new copy of the project does not bring them: no `commit-msg` hook that names `check.sh`; `sh nodfirst/tools/check.sh install <repository>` turns them on); commands still TBD, or Baseline unknown, before touching tested code; a decision whose moment has come; the sign of success still to decide after a feature is closed; *At release* lines still open; the branch in use is not the active feature's; commits that change code without a `NodFirst:` line (merges apart): if they changed what the product does, offer to update `project/behaviour.md`.
4. **Answer** in at most eight lines: where we are; what waits for the human; the next step as a choice, with whether a new chat is better; warnings. Then stop.
