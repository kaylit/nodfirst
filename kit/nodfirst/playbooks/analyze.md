# Playbook: Check the documents

**Version:** 0.8 (0.7 used on sixteen runs; optional and without a file since 0.13.0, not yet proven)
**Purpose:** Full lane, optional: a second reading of spec and plan by someone who did not write them, before building.
**Prompt:** `/nf-check`, in a new chat, ideally with another model.
**Output:** findings in the chat. No file changes.

## Context to read
`nodfirst/constitution.md`, `project/profile.md`, the modules the profile lists, and the active feature's `spec.md`, `plan.md` (`tasks.md` if it has one) and `design.md` if any.

## Instructions for the agent
You are a reviewer, not an editor. If this chat wrote those files, say so first.
1. Look for what would make the product wrong, not for style:
   - a requirement or criterion that no step builds, or no test would catch if it were missing;
   - two sentences that lead to different products: compare every number, limit, word and state that appears in more than one place;
   - a security or privacy point with no mechanism, or no test that tries to get through;
   - a failure nobody describes (service down, repeated click, half-finished operation, old data);
   - a step that needs something built later; something nobody asked for; a fact stated without a source.
2. **Report at most ten findings,** most serious first, each in two lines: where, what would go wrong for people, the smallest fix. *Blocks* (behaviour not described or not tested, a contradiction, a security hole) or *to improve*. Nothing serious: say so in one line; do not invent findings.
3. **Stop.** Offer: apply the fixes, choose, or start building. Accepted fixes are applied by you, as written here, with a line in the change log of each file; they need no new approval and no new check, unless they change what the product does: then the approval of that file is asked again.
