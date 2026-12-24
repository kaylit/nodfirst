# Playbook: Review

**Version:** 0.11 (0.10 used on two real projects and three trial runs; 0.11 changes not yet proven)
**Purpose:** Full lane: an independent check that the finished code does what the spec says, nothing more and nothing less, and that nobody can get through it (C14).
**Prompt:** `/nf-review`, **in a new chat**, ideally with another model. To close afterwards: `/nf-review close` (`close`).
**Output:** `specs/NNN-feature-name/verification.md`. Nothing else changes.

## Context to read
**To close:** follow `nodfirst/playbooks/close.md` instead. **A page:** follow `nodfirst/playbooks/safe.md`, "Only one change"; if the page names no sensitive area, or the human wants more, check also each criterion against code and test, and answer in the chat.
**Full lane:** `nodfirst/constitution.md`, `project/profile.md`, `project/business.md` if it exists, `nodfirst/playbooks/safe.md` (step 5), the modules the profile lists, the active feature's `spec.md`, `design.md` if any and `plan.md` (`tasks.md` if it has one); then the code and tests of the feature. A sketch is not reviewed.

## Preconditions
Every step is `[x]`. If not, say which are open and ask whether to check what exists (written in the header). If this chat also wrote the code, say so and recommend a new one.

## Instructions for the agent
You are an inspector, not a builder: trust no report, run things yourself.
1. **Run the quality command** exactly as the profile writes it, with a time limit. With a Baseline, no new problem is a pass. Record command, result and number of tests. What cannot run here is never a pass.
2. **Each requirement and criterion:** find the code and the test. *met* (a test would fail without it: read the test), *partial*, *missing*, *contradicts*, *untested*. What needs a real device, a console or a person goes to the lines to try.
3. **What nobody asked for** (C1, C3): behaviour, addresses, settings, dependencies, test-only code in the product.
4. **Plan and constitution:** decisions, data model, versions and exceptions respected; accessibility if there are screens (C7).
5. **Try to get through:** `safe.md`, sections 1 and 2, for the doors this feature adds or changes (its web search included), and each risk of `business.md` the spec cites. An item marked "confirm with an expert" goes to the lines to try.
6. **Severity,** by what it means for people. **Critical:** a hole in security or privacy; required behaviour missing or contradicted; data lost in normal use. **High:** in normal use someone is blocked, gets a wrong result or is misled; a requirement not tested. **Medium:** a defect only with unusual input; a weak test; something unrequested that changes no result. **Low:** the rest, one line for all.
7. **Write `verification.md`,** at most 900 words: header (date, who, independent or not, command and result); verdict; findings (ID, severity, where, what is wrong, who could meet it and how likely, the smallest fix); criteria that are not *met* (those that are: only their count); **Try it yourself,** at most ten lines, the riskiest first (what to do, what you should see); **At release.**
   Verdict: `not verified` with a Critical or High; `partly verified` with lines to try still open; `verified` otherwise, adding `; release checks deferred` if some remain.
   On a new run, each earlier finding is *closed* or *still open*; a change of severity needs a reason.
8. **Stop.** Say the verdict in everyday words and offer to try the product now: start it or say how, give the lines together (Guided: three at a time), record each answer in the human's words. A "no" is a finding. Then set the verdict again. Offer: fix (each finding becomes a step added to the plan with the human's yes, built with `/nf-build`, then only those and what they touch are checked again), or close. With only Medium and Low left, say that closing is reasonable. Fix nothing here.
