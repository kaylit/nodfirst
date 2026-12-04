# Playbook: Specify

**Version:** 0.6 (sizes, Mode D and personal data in material new in 0.6, not yet proven; business items checked new in 0.5; Modes A and B tested on two projects, Mode A on four more; Mode C and `behaviour.md` not yet proven)
**Purpose:** turn a feature idea into a draft `spec.md`, or revise an existing spec.
**Prompt:** `/nodfirst-specify` (or mention `nodfirst/playbooks/specify.md`) and, below it, the idea (Mode A), the change requests (Mode B), the text and files you wrote or collected (Mode C), or "from sketch NNN" (Mode D), in any language.
**Output:** `specs/NNN-feature-name/spec.md` (standard size), Part 1 of `feature.md` (small) or `sketch.md` (sketch), status `Draft`.

## Context to read (do not ask the human to attach it)
`AGENTS.md`, `nodfirst/constitution.md`, `project/profile.md`, the modules it lists (`nodfirst/modules/`), the template of the chosen size (`nodfirst/templates/spec-template.md`, `feature-template.md` or `sketch-template.md`), `project/business.md` if it exists; `project/behaviour.md` (what the product does today) and only the specs it names for the areas this idea touches; in Mode B also the active feature's spec, and plan and tasks if they exist (to report downstream impact).

## Instructions for the agent

You are writing a specification, not code. Follow `nodfirst/constitution.md`, especially C1, C2, C3, C4 and C6.

### Mode A: new spec

1. **Understand the idea.** Restate it in 2-3 sentences and list your assumptions. Do not write the spec yet. If the idea changes **one existing behaviour** and touches no data model, public contract, sign-in, permissions or personal data, say that `/nodfirst-fix` is enough and stop, unless the human prefers the full track. Otherwise propose a **size** (constitution, Section 1) with a one-line reason: small when none of its signals applies, standard otherwise, sketch when the human wants to try an idea before building it properly. The human chooses.
2. **Ask before writing.** Ask only questions that would change the spec materially, one at a time (Solo and Team profiles: up to three per message), with your proposed default. At most 5. Prefer: who the user is, what is in/out of scope, what happens on failure, what is critical. Do not ask about technology.
3. **Create** the file of the chosen size in `specs/NNN-feature-name/` (next free three-digit number, short kebab-case name): `spec.md` (number everything: `US`, `R`, `AC`; keep the section numbers), Part 1 of `feature.md` (one series of IDs, `AC`; respect its word limit), or `sketch.md` (all of it, including the steps, each with its test or "none"). A section that does not apply keeps its heading and `N/A – reason` (C13). Set `Active feature` in `project/profile.md`, Section 0, to the new folder and say so in the report. For a sketch, go to step 7 (its two sketch checks), then step 8.
4. **Mark unknowns** as `[NEEDS CLARIFICATION: question]` and an entry in "Open questions". Do not guess product behaviour (C3).
5. **Look for what is missing.** Ask what a careful reviewer would find absent: failure cases, limits, lifetimes, who may do what, what happens offline, what is logged. Add each as a requirement, a decision in "Security and privacy", or an open question. Apply the "Specify" checklist of every active module.
   - **Boundary inputs.** For anything people type: empty, too long (and how length is counted), spaces at the ends, upper and lower case, accents. State what happens in each case. Deeper checklists (text encodings, digits of other scripts, wrong types from a calling program) are in the active modules, for example `library`.
   - **Business and risks.** List the items of `project/business.md` this feature touches and cover each with a requirement, a security point or an open question. If the feature raises a risk the file does not have, propose adding it (a change request to that file).
   - **Prerequisites.** Something no spec describes yet (for example signing in) is not specified here: record it as an assumption and an open question, and suggest it for `project/roadmap.md`.
6. **Keep it technology-free.** No frameworks, libraries, database, endpoints or code. Technology in the idea becomes a constraint under "Open questions" for the plan.
7. **Check your work** before showing it (small feature: the checks on requirements apply to the criteria; skip stories and "every criterion cites a requirement"; sketch: only that every step touching logic on data, money or security has a test, and that no real personal data is used):
   - Every requirement is testable and has an ID and a story.
   - **Every MUST requirement has at least one criterion that would fail if the requirement were removed.** Listing it in "Covers" is not proof.
   - Every criterion cites at least one requirement. Every edge case maps to a requirement or criterion.
   - For an action that can be repeated quickly (double click, double submit, reload), the criterion says what happens **and which messages must not appear**.
   - A rule that counts, compares or requires text (length, empty, duplicate) says what counts as a character and what is ignored (spaces, accents, letter case, and invisible characters inside the text, not only alone).
   - **No two criteria contradict each other.** For every token that several criteria mention (a number, a form, singular/plural, a limit), read them side by side.
   - **Machine identifiers** (reason codes, enum values, field names) are in English; user-facing text follows the project language.
   - A "must not contain or repeat" check is vacuous for empty input: say what holds instead.
   - Critical flows are listed with a reason. If there is a UI: empty, loading, error and offline states.
   - "Security and privacy" is filled (or N/A with a reason). For accounts, sessions, user data or user input: access rules, repeated-attempt limits, information leaks, lifetimes, input limits, what is logged and what never is, personal data, retention and deletion, credentials stored never reversibly and sent only encrypted.
   - Nothing in "Out of scope" contradicts a requirement.
   - **Extension of another spec:** if this spec changes behaviour another spec defines (a closed list, an out-of-scope item, an example in a criterion), fill "Impact on existing specs" with each affected item (`001-R5`) and test; do not edit the other spec. Parallel rows or criteria use the same wording.
   - **No `[NEEDS CLARIFICATION]` marker remains in a spec proposed for approval:** resolve it, or turn it into an explicit deferral to the plan with the reason.
8. **Stop.** Show "What you are approving" first; then goal, number of requirements and criteria, open questions, assumptions, decisions you took on the human's behalf. Do not start any other phase (C2).

### Mode B: revise an existing spec

1. Read the spec (small: Part 1 of `feature.md`, with `feature-template.md`) and the change requests. Edit only the spec.
2. **IDs are stable:** never renumber or reuse. A removed requirement stays in the table as `Withdrawn` with the reason and where it moved. New items get the next free ID.
3. Resolved open questions: remove the marker, apply the decision, delete the entry from "Open questions".
4. **Parts the change request does not mention stay identical** (no compaction of tables).
5. After a change to a rule or form, **re-read every criterion and edge case that mentions the same token.**
6. Re-run the checks of Mode A step 7. Update "Last updated". Set the status to `Draft`.
7. **Stop.** Show three lists:
   - **Changes:** what changed, with IDs added, changed or withdrawn.
   - **Interpretations:** every ambiguity in the change request, the reading you chose and the alternative. Never resolve an ambiguity silently.
   - **Downstream impact:** the other specs, the sections of the plan (test strategy, security table, change log) and the tasks (mapping, tests) that quote a changed ID. Do not edit them: the human decides whether to align them in the same round.

### Mode C: adopt material the human wrote or collected

Use when the human already has a spec in their own words, a document, notes, a product brief, screenshots, mockups or links (for example Figma), and wants them turned into a spec in the template.

1. **List what you received** (each file or link, with what it appears to contain). Links you cannot open: say so and ask for an export (image, PDF or text); never guess their content. Personal data of real people in the material: C6. Before the human attaches anything, say once that removing or changing such data first is safest.
2. **Keep the human's words.** Do not rewrite meaning. Map each statement to the template (story, requirement, criterion, out of scope, open question) and show the **mapping list**: source sentence → place in the spec. Anything that does not fit the template goes to "Open questions", not to the bin.
3. **Images and mockups are evidence of behaviour only when they show it.** Write down what you *read* from each (screens, actions, texts, states) and ask the human to confirm that reading. A screen shows what users see; it does not by itself prove a rule (a limit, a permission, a lifetime): such rules become open questions. Visual style goes to the design phase, not to the spec.
4. **Conflicts are reported, never resolved silently:** between two documents, between text and image, or between the material and the constitution. Order of authority when the human has not said otherwise: the human's explicit statement in this conversation > written spec text > images and mockups > inferred intent.
5. Then continue as in Mode A from step 4 (mark unknowns, look for what is missing, keep it technology-free, check, stop). Add to "Stop": the mapping list, the reading of each image, and the conflicts found.

### Mode D: grow a sketch into a product

1. Read `sketch.md`, its result and the code it produced.
2. The hypothesis and the result become the goal. **Each shortcut becomes a criterion**, or an out-of-scope item the human accepts; none is dropped silently. Behaviour the code has but the sketch never named is listed for the human to keep or drop.
3. Propose a size (small or standard), then continue as in Mode A from step 3. The new spec cites the sketch; the sketch file stays as history.

## Do not
- Invent features "that would be nice", copy technical choices from the profile, or mark the spec `Clarified` or `Approved` by yourself.

## Feature idea or change requests
<!-- Write below this line when you use the playbook. -->
