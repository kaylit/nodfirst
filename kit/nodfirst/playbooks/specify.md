# Playbook: Specify

**Version:** 0.10 (Modes A and B used; Modes C and D and the lanes not yet proven)
**Purpose:** choose the lane of an idea; for the Full lane, write or revise its `spec.md`; for a prototype, its `sketch.md`.
**Prompt:** `/nf-idea` (or mention `nodfirst/playbooks/specify.md`) and, below it, the idea (Mode A), the change requests (Mode B), the text and files you wrote or collected (Mode C), or "from sketch NNN" (Mode D), in any language.
**Output:** `specs/NNN-feature-name/spec.md` or `sketch.md`, status `Draft`; for a page, `feature.md` (`small.md`).

## Context to read
To choose the lane: `project/profile.md` and the lines of `project/behaviour.md` on the area. **Quick or one page: stop reading here and follow `fix.md` or `small.md`** (`nodfirst/playbooks/`). Full lane: `nodfirst/constitution.md`, the modules the profile lists (`nodfirst/modules/`: rules and the "Specify" checklist), `nodfirst/templates/spec-template.md`, `project/business.md` if it exists, `project/behaviour.md`, and the code and tests of what the idea changes. Sketch: `nodfirst/templates/sketch-template.md`. Mode B: the active spec, and its plan if it exists.

## Instructions for the agent

You are writing a specification, not code. Follow `nodfirst/constitution.md`, especially C1, C2, C3, C4 and C6.

### Mode A: new spec

1. **Understand the idea.** **Choose the lane** (`AGENTS.md`), say it in one line with the reason, and go on without waiting. One page is the usual one; a sensitive area is not a reason for the Full lane; a sketch only when the human asks for one or calls it an experiment to throw away: a profile that says prototype, or words like "to try on my computer", do not make it one. What follows is for the Full lane and sketches. Restate the idea in 2-3 sentences with your assumptions, in the same message as the questions.
   **Too big?** If parts of it are useful on their own, propose to split it: a page each costs less than one large spec.
   **Existing behaviour** (adopted product): if the idea changes what the product already does, first read the code and tests of that area, in every repository it touches; describe today's behaviour with where you saw it, in the same message as the questions. If `project/behaviour.md` does not describe it, add its line with the feature. What the code does not make clear is an open question, never a guess.
2. **Ask before writing.** Ask only what would change the spec materially, in one message, each with your proposed default (Guided: at most three per message). At most 5. Prefer: who the user is, what is in/out of scope, what happens on failure, what is critical. Do not ask about technology.
3. **Create** the file in `specs/NNN-feature-name/` (next free three-digit number, short kebab-case name): `spec.md` (number everything: `US`, `R`, `AC`; keep the section numbers) or `sketch.md` (all of it, including the steps, each with its test or "none"). A section that does not apply keeps its heading and `N/A – reason` (C13). Set `Active feature` in `project/profile.md`, Section 0, to the new folder and say so in the report. For a sketch, go to step 7 (its two sketch checks), then step 8.
4. **Mark unknowns** as `[NEEDS CLARIFICATION: question]` and an entry in "Open questions". Do not guess product behaviour (C3).
5. **Look for what is missing.** Ask what a careful reviewer would find absent: failure cases, limits, lifetimes, who may do what, what happens offline, what is logged. Add each as a requirement, a decision in "Security and privacy", or an open question. Apply the "Specify" checklist of every active module.
   - **Boundary inputs.** For anything people type: empty, too long (and how length is counted), spaces at the ends, upper and lower case, accents; state what happens in each case. Deeper checklists are in the active modules.
   - **Business and risks.** List the items of `project/business.md` this feature touches and cover each with a requirement, a security point or an open question. If the feature raises a risk the file does not have, propose adding it (a change request to that file).
   - **Prerequisites.** Something no spec describes yet (for example signing in) is an assumption and an open question here, suggested for `project/roadmap.md`.
6. **Keep it technology-free.** No frameworks, libraries, database, endpoints or code. Technology in the idea becomes a constraint under "Open questions" for the plan.
7. **Check your work** before showing it (sketch: only that every step touching logic on data, money or security has a test, and that no real personal data is used):
   - Every requirement is testable and has an ID and a story.
   - **Every MUST requirement has at least one criterion that would fail if the requirement were removed.** Listing it in "Covers" is not proof.
   - Every criterion cites at least one requirement. Every edge case maps to a requirement or criterion.
   - For an action that can be repeated quickly (double click, double submit, reload), the criterion says what happens **and which messages must not appear**. No criterion may force a control that does nothing when used.
   - A rule that counts, compares or requires text (length, empty, duplicate) says what counts as a character and what is ignored (spaces, accents, letter case, and invisible characters inside the text, not only alone).
   - **No two criteria contradict each other.** For every token that several criteria mention (a number, a form, singular/plural, a limit), read them side by side.
   - **Machine identifiers** (reason codes, enum values, field names) are in English; user-facing text follows the project language.
   - A "must not contain or repeat" check is vacuous for empty input: say what holds instead.
   - Critical flows are listed with a reason. If there is a UI: empty, loading, error and offline states.
   - "Security and privacy" is filled (or N/A with a reason). For accounts, sessions, user data or user input: access rules, repeated-attempt limits, information leaks, lifetimes, input limits, what is logged and what never is, personal data, retention and deletion, credentials stored never reversibly and sent only encrypted.
   - Nothing in "Out of scope" contradicts a requirement.
   - **Today's behaviour that changes:** quote each line of `project/behaviour.md` it changes, with the tests. Closed specs are history: do not edit them.
   - **Length:** at most 1,200 words; going over needs a reason in the box.
   - **No `[NEEDS CLARIFICATION]` marker remains in a spec proposed for approval:** resolve it, or turn it into an explicit deferral to the plan with the reason.
8. **Stop.** Show "What you are approving" first; then goal, number of requirements and criteria, open questions, assumptions, decisions you took on the human's behalf. Do not start any other phase (C2).

### Modes B, C and D
Revising an existing spec (B), material the human wrote or collected (C), or growing a sketch (D): follow that mode in `nodfirst/playbooks/specify-modes.md`.

## Do not
- Invent features "that would be nice", copy technical choices from the profile, or mark the spec `Clarified` or `Approved` by yourself.
