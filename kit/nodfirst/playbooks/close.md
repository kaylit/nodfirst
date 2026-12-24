# Playbook: Close (part of `verify`)

**Version:** 0.3 (0.2 used six times; 0.3 changes not yet proven)
**Purpose:** Full lane: record the human's decision to close a feature after its review. It checks nothing. A page closes with `small.md`, section 3.
**Prompt:** `/nf-review close` and the findings the human accepts, each with a reason (any chat).
**Output:** the lines named in step 2. Nothing else changes.

## Context to read
`AGENTS.md`, `project/profile.md`, `project/roadmap.md`, `project/behaviour.md`, `project/lessons.md`, the header of `project/business.md` and its sign of success, and of the active feature: `verification.md`, the requirements of `spec.md` with the lines of `behaviour.md` it changes, and the marks of its steps. Not the design, the rest of the plan, modules or code. No `verification.md`: stop and offer `/nf-review`.

## Instructions for the agent
The human decides, never you (C2): **fix** (findings become steps or change requests, then those are checked again) or **close**, with `/nf-review close …` or in words ("close feature 001, accept F3 and F7"). Even a `verified` feature is finished only when the human closes it. Closing needs no new chat. Then:
1. **Open steps.** If steps of the feature are not done, list them and ask whether they become a follow-up, a later feature, or are dropped. **Every Critical or High finding left, and every open *Try it yourself* line, is named by the human as accepted** (or, for a line, answered: record it there; files from before kit 0.11.0 call these lines "open now"), each with a reason and a follow-up (a roadmap item, a later feature, or "none"); open lines that only try the product may be accepted together. Ask for whatever is missing. Anything the human does not name stays open, and the feature is not closed. Checks *at release* are recorded with the follow-up "at publishing" unless the human says otherwise. Before recording an accepted Critical or security finding, say in one sentence what it means for the people who use the product (Guided profile: in everyday words).
2. **Record the decision,** changing nothing else (no code, no finding, no verdict):
   - `project/approvals.md`: one line, `<NNN> feature`, decision `closed`, the accepted findings in the note;
   - `verification.md`: a final section **Closure** with closed by, date (as the human gives them), the verdict at closure (unchanged), and a table finding or check → reason → follow-up (for a feature with nothing left: "Nothing left open");
   - `project/behaviour.md`: add, change or remove the lines of the requirements this feature changed (one line each, precise enough to be read instead of the spec, ID first, under its area; what is no longer true disappears). With steps still open, write only what is done, and say in the area heading what is open;
   - `project/profile.md`, Section 0: `Active feature: none`, if it names this feature;
   - `project/business.md`: the product's sign of success: if it is still to decide, ask for it now;
   - `project/roadmap.md`: the feature's line (add it if missing), with `– closed <date> (verified)` or `– closed <date> (findings accepted: F…)`; each follow-up the human wants, as one line under **Follow-ups** (`- <what> – from verification NNN`); only a follow-up the human calls a feature gets a numbered line.
   - the profile's Baseline, if the number of tests changed.
   Then name the open decisions of the profile (Section 11) whose moment has come, and ask for them.
3. **Lessons.** Propose up to three entries for `project/lessons.md` from this feature: findings the human accepted, corrections the human made along the way, rules that were vague. Write only those the human accepts.
4. **Git checkpoints:** commit those files (several repositories: in the NodFirst repository) with the message `feature NNN closed`.
5. **Bring it together** (with Git): offer, as choices and following the project's habits (profile, Section 2), to merge the branch or open a pull request, and to add the next version tag, in each repository touched. Do only what the human chooses; the push stays theirs unless they ask. If a merge or a push puts the product online, say so first and go through the checks *at release* that come before it.

The verdict is never changed to make a closure possible: a feature closed with accepted findings stays `partly verified` or `not verified`, and says so.

## At release
When the human says the product is going online, or has: read the open *At release* lines of every closed page and feature. If `/nf-safe` has never been run on the whole product, or not since its sensitive areas changed, offer it first. Then give the lines in the order they must happen (what to do, what they should see), and record each answer on its line (who, date). A "no" becomes a fix.
