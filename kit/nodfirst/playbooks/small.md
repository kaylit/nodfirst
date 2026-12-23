# Playbook: Small feature

**Version:** 0.1 (not yet proven)
**Purpose:** take a small feature (constitution, Section 1) from idea to closing with one page, one approval and one run.
**Prompt:** none of its own: `/nf-idea` starts it once the human has chosen the small size, `/nf-build` builds or resumes it, `/nf-review` checks its sensitive areas.
**Output:** `specs/NNN-feature-name/feature.md`, the code and its tests.

## Context to read
`AGENTS.md`, `nodfirst/constitution.md`, `project/profile.md`, `nodfirst/templates/feature-template.md`, `project/behaviour.md` and the specs it names for the area, the points of `project/business.md` it touches, the code and tests of the area. Of the active modules, the rules, and only the checklist points on its sensitive areas or new screens. Not the other playbooks.

## 1. Write the page
1. **Sensitive areas.** Go through the list in the constitution, Section 1, and name on the page those the feature touches, with the reason, or "none". In doubt, it is sensitive.
2. **Ask** only what changes the result and has no safe default, at most five questions, as the profile groups them. **Always ask, never decide alone,** about security, personal data, costs and what cannot be undone, including what happens when something fails (a state that cannot be read, a save that does not work). Everything else is a default with its reason, on the page.
3. **Look up** (C3) the sensitive areas, any new dependency or outside service, and prices, limits or formats that may have changed. Do not research again a stack already chosen.
4. **Write** `feature.md` from the template, within its word limit, and set `Active feature` in the profile, Section 0.
   - Criteria say what a person can notice, failures included. A guarantee nobody sees (the same request sent twice) goes in "How", with its test. No control on the screen may do nothing when used.
   - Anything people type has its empty, too long and repeated cases. A sensitive area says who may do it, how often, what an answer or a message reveals, what is never logged, and how long data is kept.
   - Each criterion is proven by an automated test or by a *Try it yourself* line. Logic on data, money or security, and every sensitive area, always has an automated test, with an input meant to get through it. Use the test tools the project has: a missing one is a follow-up, unless a sensitive area needs it.
   - At most six steps, each leaving the project working. If existing tests cover what changes, the first step updates them.
5. **Check it yourself:** every criterion has its proof and its step; no two contradict each other; no step adds anything the criteria or "How" do not name; existing behaviour that changes is listed by ID, or described as the code shows it today when no spec has it; no question is open.
6. **Stop.** Show the box and ask for approval ("Approve and build"). One yes covers what, how and steps, and starts the building (Team: the yes of every role that approves spec and plan). Record it (C2: `NNN feature page`).

## 2. Build
1. With Git, work on the feature's branch (constitution, Section 4). Build the steps in order, as `Test first` says (C5); after each, run the quality commands exactly as the profile writes them, mark it `[?]` and commit. Never weaken or skip a test.
2. **Go on without asking. Stop only** when a test or a gate stays red after two attempts; when the page is wrong or silent on something that matters (change request); for a decision on security, personal data, costs or what cannot be undone; for something only the human can do. If the human wants a stop after every step, do that.
3. **It was not small:** more than six steps, or a case for the standard size. Stop, say so, and offer to split it or to move to the standard size; what is built stays.
4. At the end read the whole difference once: remove what nobody asked for, and check it against the list of sensitive areas. One the page does not name is noted in its change log, said plainly, and checked like the others.

## 3. Check, try, close
1. **Report** in at most five lines, with the tests run and what only the human can see.
2. **With a sensitive area:** offer `/nf-review` in a new chat; it checks those areas, then goes on with step 3. **Without:** go on here; the human may still ask for `/nf-review`.
3. Offer *Try it yourself*, as `verify` step 9 does. A "no" that the page already covers is fixed at once and tried again (in a review chat it becomes a step to build elsewhere); anything else is a change request.
4. When every line has an answer, ask once whether to close: the yes accepts the steps (`[x]`) and closes the feature (`nodfirst/playbooks/close.md`).

## A page begun before kit 0.12.0
It has two parts. An approved part stays approved. Name its sensitive areas first. If Part 2 is missing, write the template's sections from "How" to "At release" and have them approved; if only "Try it yourself" and "At release" are missing, add them and say so. Then sections 2 and 3 apply, with no `analysis.md`.
