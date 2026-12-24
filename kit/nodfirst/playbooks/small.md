# Playbook: One page

**Version:** 0.2 (rewritten in 0.13.0, not yet proven)
**Purpose:** take a feature from idea to closing with one page, one approval, one run and one trial.
**Prompt:** `/nf-idea` and the idea; `/nf-build` resumes the building.
**Output:** `specs/NNN-feature-name/feature.md`, the code, its tests, and the lines of `project/behaviour.md` it changes.

## Context to read
`project/profile.md`, `nodfirst/templates/feature-template.md`, `project/behaviour.md` (the area; all of it if short), and the code and tests of the area. **Only if it applies:** the items of `project/business.md` the idea touches; for a new screen or a sensitive area, the "Rules" of the module that covers it (`nodfirst/modules/`). Not the constitution, not other playbooks, not closed specs.

## 1. Write the page
1. **Read the code first,** then decide. Name the sensitive areas it touches (`AGENTS.md`), or "none". A case for the Full lane: say so and go on with `specify.md`. If `project/business.md` says the research was postponed and the page touches personal data or money, offer it first (`init.md`, step 3).
   **A new project has nothing to build on yet:** if the technology is not chosen, propose the simplest that fits, searched today, with what it costs and ties you to, among the questions; the first step then sets up the tools, one quality command that runs the tests, Section 5 of the profile and, with Git, the test command of the automatic checks (`sh nodfirst/tools/check.sh install <repository> "<command>"`).
2. **Questions:** only what changes the result and has no safe default, all in one message, each with your recommendation (at most five; Guided three). None: go straight to the page. Always ask, never decide alone, about security, personal data, costs, what cannot be undone, and what happens when something fails there.
3. **Search the web** (`AGENTS.md`) for: the practice recommended today for each sensitive area and each mechanism new to the project, for its technology and version; new dependencies or services (maintained? known faults?); prices, limits, laws and formats. What you find goes in "How", one line each with source and date. A technology the project already uses is not researched again.
4. **Write `feature.md`** from the template, at most 500 words, 700 with a sensitive area, and set `Active feature` in the profile, Section 0.
   - Criteria say what a person can notice, failures included, each with its proof: a test, or a line to try.
   - Things people type: empty, too long, repeated.
   - A sensitive area says who may do it, how often, what an answer reveals, what is never logged, how long data is kept. Its test includes an attempt to get through.
   - At most six steps, each leaving the product working. If existing tests cover what changes, updating them comes first.
   - Today's behaviour that changes: quote its line of `behaviour.md`, or what the code does.
5. **Check it yourself:** every criterion has a proof and a step; none contradicts another; nothing is there that nobody asked for.
6. **Stop.** Show the box, link the file, ask: "Build it?" One yes covers what, how and steps (Team: the yes of each role that approves).

## 2. Build, in one run
1. Record the approval (one line in `project/approvals.md`: `NNN page`; then `Status`). It goes in the first commit, not in one of its own; if NodFirst's files have a repository apart from the code, commit them there twice only, now and at closing.
2. With Git, a branch in each repository touched. Build the steps in order. After each: its tests, the mark `[x]`, one commit. The whole quality command once, at the end (the automatic checks run the tests at every commit, out of the chat).
3. **Do not stop between steps.** Stop only when: a check stays red after two attempts; the page is wrong or silent on something that matters; a decision on security, personal data, costs or what cannot be undone appears; only the human can do it; it needs more than six steps.
4. **Look back once** at the whole difference: remove what nobody asked for; compare it with the sensitive areas. One the page does not name: say so, and treat it as named.

## 3. Try and close, in one message
1. **Report** in at most five lines, then the *Try it yourself* lines, all together (Guided: at most three). Say how to open the product, or open it.
2. **With a sensitive area,** say that one check remains before closing: in a new chat, `/nf-safe` (it reads this page and tries to get through that area only). **Without,** none.
3. The human answers in their own words. A "no" is fixed at once and tried again; a wish that the page does not hold is a new change.
4. When all is answered (and `/nf-safe` has left nothing serious, or the human accepts it by name), **close**, in one go: record the answers on the page; update `project/behaviour.md`; the feature's line in `project/roadmap.md`, with what was put off under Follow-ups; `Active feature: none`; one line in `project/approvals.md` (`NNN page`, `closed`, findings accepted). If the number of tests in the profile's Baseline changed, update it. If the sign of success in `project/business.md` is still to decide, ask for it. One commit, last line `NodFirst: closing, feature NNN`.
5. Offer, once: merge or pull request, and the next version tag, as the project does. If that puts the product online, first go through *At release*. The push stays theirs unless they ask.

## Pages begun before kit 0.13.0
A page approved with 0.12.0 goes on from section 2 as it is; `[?]` counts as `[x]`. A page in two parts (before 0.12.0): the approved part stays approved; add the missing sections and have them approved.
