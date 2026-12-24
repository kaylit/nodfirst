# Playbook: Quick change

**Version:** 0.10 (0.9 used once: a title, about 150,000 tokens)
**Purpose:** a bug, or one clear change, with one yes and no document.
**Prompt:** `/nf-fix` (or mention `nodfirst/playbooks/fix.md`) and what is wrong or should change, in your own words.
**Output:** the change, its test, one commit, and the line of `project/behaviour.md` it changes.

## Context to read
`project/profile.md`, the lines of `project/behaviour.md` on that area (search them), and the code and tests concerned. Nothing else.

## Instructions for the agent
1. **Find the cause** in the code before proposing anything. For a bug, know why it happens; if it comes from a library, a service or a platform, search its current documentation and known issues before proposing a workaround.
2. **Is it Quick?** One behaviour, few files, nothing in a sensitive area (`AGENTS.md`), no new dependency, no change to data already stored. Otherwise go on with `small.md`, saying why in one line. A clear request that touches none of these needs no other question.
3. **Say it in at most four lines and wait for a yes:** what happens today and why; what will happen; what else could be affected; how it will be proven. If the human's message already described the change exactly ("change the title to X"), that is the yes: do it.
4. **Build.** A bug or a rule: write the test first and see it fail for the right reason. Text, colours and layout: no test needed, say what to look at. Fix the class of cases, not only the example. Touch nothing else.
5. **Look back once** at the whole difference: anything nobody asked for goes away; anything sensitive means it was not Quick: stop and say so.
6. **Run** the quality command of the profile. A check that already failed before asks only for no new problem.
7. **Record.** Update the line of `project/behaviour.md` if what the product does has changed. With Git, one commit, last line `NodFirst: quick`. If the automatic checks say that a file looks sensitive and it is not, add the reason: `NodFirst: quick, not sensitive: only the label changed`.
8. **Report in at most three lines:** what works now, the tests, what to look at. Then stop. No approval line, no number, no closing.

## Do not
- Use this lane to avoid a page. When in doubt, the page is short.

**Light specs begun before kit 0.13.0** (`Track: Light`): finish from step 4, then set `Active feature: none`; one on a sensitive area is checked with `safe.md`, section "Only one change".
