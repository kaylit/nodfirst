# Playbook: Specify, Modes B, C and D

Read with `nodfirst/playbooks/specify.md`, which holds the context, Mode A and the checks these modes refer to. Follow only the mode in use.

## Mode B: revise a spec not yet closed

A closed one is history: a change to it is a new Quick change, page or spec.

1. Read the spec (or `feature.md`, whole) and the change requests. Edit only that file.
2. **IDs are stable:** never renumber or reuse. A removed requirement stays in the table as `Withdrawn` with the reason and where it moved. New items get the next free ID.
3. Resolved open questions: remove the marker, apply the decision, delete the entry from "Open questions".
4. **Parts the change request does not mention stay identical** (no compaction of tables).
5. After a change to a rule or form, **re-read every criterion and edge case that mentions the same token.**
6. Re-run the checks of Mode A step 7. Update "Last updated". Set the status to `Draft`.
7. **Stop.** Show three lists:
   - **Changes:** what changed, with IDs added, changed or withdrawn.
   - **Interpretations:** every ambiguity in the change request, the reading you chose and the alternative. Never resolve an ambiguity silently.
   - **Downstream impact:** the plan sections and steps that quote a changed ID; propose to align them in the same round.

## Mode C: adopt material the human wrote or collected

For a spec, document, notes, brief, screenshots, mockups or links (for example Figma) the human already has.

1. **List what you received** (each file or link, with what it appears to contain). Links you cannot open: say so and ask for an export (image, PDF or text); never guess their content. Personal data of real people in the material: C6. Before the human attaches anything, say once that removing or changing such data first is safest.
2. **Keep the human's words;** do not rewrite meaning. Map each statement to the template (story, requirement, criterion, out of scope, open question) and show the **mapping list**: source sentence → place in the spec. What does not fit goes to "Open questions".
3. **Images and mockups are evidence of behaviour only when they show it.** Write down what you *read* from each (screens, actions, texts, states) for the human to confirm. A screen does not prove a rule (a limit, a permission, a lifetime): such rules become open questions. Visual style goes to the design phase.
4. **Conflicts are reported, never resolved silently:** between two documents, between text and image, or between the material and the constitution. Order of authority when the human has not said otherwise: the human's explicit statement in this conversation > written spec text > images and mockups > inferred intent.
5. Then continue as in Mode A from step 4, or with `small.md` (mark unknowns, look for what is missing, keep it technology-free, check, stop). Add to "Stop": the mapping list, the reading of each image, and the conflicts found.

## Mode D: grow a sketch into a product

1. Read `sketch.md`, its result and the code it produced.
2. The hypothesis and the result become the goal. **Each shortcut becomes a criterion**, or an out-of-scope item the human accepts; none is dropped silently. Behaviour the code has but the sketch never named is listed for the human to keep or drop.
3. Choose the lane (one page or Full), then continue as in Mode A from step 3, or with `small.md`. The new spec cites the sketch; the sketch file stays as history.
