# Playbook: Verify

**Version:** 0.10 (used on two real projects and three trial runs; 0.10 changes not yet proven)
**Purpose:** an independent check that the finished code does what the approved spec says, nothing more and nothing less, and respects the plan and the constitution (C14).
**Prompt:** `/nf-review` (or mention `nodfirst/playbooks/verify.md`), **in a new chat**, ideally with another model or another agent than the one that implemented the feature. To close afterwards: `/nf-review close` (`close`).
**Output:** `specs/NNN-feature-name/verification.md` (the only file you may create or overwrite). Nothing else changes.

## Context to read
**To close a feature** (`close` …): follow `nodfirst/playbooks/close.md` instead, and read only what it names.

`AGENTS.md`, `nodfirst/constitution.md`, `project/profile.md`, `project/business.md` if it exists, the modules it lists (`nodfirst/modules/`), and for the active feature `spec.md`, `design.md` if any, `plan.md`, `tasks.md`, `analysis.md` (small: only `feature.md`, and of the modules the checklists of its sensitive areas; a light fix has only `spec.md`: read the specs it changes instead; a sketch is not verified); then the code and tests the tasks name, and the rest of the code base as needed.

## Preconditions
- **Light fix** (`Track: Light` in the spec): there is no `tasks.md`. The change is the commit or commits of the fix (`NodFirst: fix NNN`, in every repository the profile lists); verify against the light spec, the specs and plan decisions it changes, and that diff. This is not a partial verification.
- **Small feature:** its steps are `[?]` or `[x]`. **Check only** its sensitive areas, the ones its difference touches without naming them, the criteria that concern them, and what nobody asked for: steps 1, 2, 3, 5 and 7, then 8 in at most 300 words without the table, then 9 with the lines of `feature.md`. None sensitive and the human asks anyway: all its criteria.
- **Standard size:** all tasks of the feature are `[x]` (one still `[?]`: ask the human to accept it first). If not, say which are open and ask whether to verify what exists (a partial verification says so in its header).
- **Independence:** if this chat also wrote code for the feature, say so and recommend a new chat; continue only if the human insists, and write it in the header.

## Instructions for the agent

You are an inspector, not a builder. Follow `nodfirst/constitution.md`, especially C1, C3, C4, C5, C6 and C14. Do not trust the implement reports: check the code and run the commands yourself.

1. **Run the single quality command** (profile, Section 5) from a fresh environment if the profile allows it, otherwise as is; check first that its test port is free (if another session holds it, wait or ask, never stop it) and give the run a time limit. Use the command exactly as written; a gate that failed before the feature (Baseline) passes with no new problem. Record the command, the result and the number of tests. If it cannot run (a missing tool, a secret, a device), say so and why: it goes to **Needs a human** (step 8), and it is never a pass.
2. **Requirement by requirement.** For every active requirement and acceptance criterion of the spec, find the code that implements it and the test that proves it. Classify each:
   - **met:** implemented, and a test fails if the behaviour is removed (read the test; a test that cannot fail does not count);
   - **partial:** some cases or criteria missing;
   - **missing:** not implemented;
   - **contradicts:** implemented differently from the spec;
   - **untested:** implemented but no test in the code proves it.
   A check that **could not be done from here** (a real device, a store or CI console, the production site, a person with a keyboard or a screen reader) is not a finding about the code: write it under **Needs a human**, never as passed and never as a finding.
3. **Look for what nobody asked for (C1, C3):** behaviour, screens, endpoints, settings, dependencies, licences or metadata that no spec, plan or task names, and test-only code that ends up in the product. Each is a finding of kind **unrequested**.
4. **Plan and constitution:** decisions of the plan respected (data model, interfaces, dependencies with their pinned versions); constitution rules C1-C14 and the exceptions in the profile.
5. **Security and privacy review** (C6) of the feature's code, from the spec's "Security and privacy", the plan's security table and the modules' checklists (web: OWASP Top 10; backend: OWASP API Security Top 10). At least: input validation at the boundary, access checks on the trusted side for every protected operation, secrets in code or config, personal data in logs or messages, messages that echo input, dependencies with known high-severity vulnerabilities, tests that could write to real data (C5). For each security item, try three to five inputs meant to get through it (run them where the project allows) and report each one that would. Write what you checked and what you could not.
   **Business and risks:** for each item of `project/business.md` the spec cites, check that the code does what the spec says; an item marked "confirm with an expert" goes to "Needs a human".
6. **Accessibility** (C7, if there is a UI): what automated checks report, and what needs a person (keyboard and screen reader pass) — the latter goes to "Needs a human".
7. **Severity** of each finding, by what it means for the people who use the product:
   - **Critical:** a security or privacy hole; a constitution violation; required behaviour missing or contradicted; data lost or corrupted in normal use.
   - **High:** in normal use, a user is blocked, gets a wrong result, or is misled about the result (for example told something was saved when it was not); a requirement only partly met or not tested.
   - **Medium:** unrequested behaviour that changes no result or data (for example a wrong message next to a result the user can see is correct); a defect reachable only with unusual input or hand-edited data; a weak test; a gate weakened by a setting; stale text.
   - **Low:** cosmetic, naming, file layout.
   **On a re-run,** list every previous finding as *closed*, *still open* or *reclassified*; a change of severity or kind needs a reason (new evidence, or a misapplied scale), never only to change the verdict.
8. **Write `verification.md`:**
   - Header: feature, date, run number, who verified (model or agent, and "independent: yes/no"), quality command and result.
   - **Summary** (at most five lines) and the verdict, by these rules only:
     - `not verified`: at least one Critical or High finding;
     - `partly verified`: no Critical or High finding, and some *Try it yourself* line without an answer;
     - `verified`: no Critical or High finding and every *Try it yourself* line answered; with checks *at release* still to do, write `verified; release checks deferred`.
   - Table: requirement / criterion → status → code → test.
   - Findings: ID, severity, kind, where, what is wrong, **who could meet it in normal use and how likely** (one line, everyday words), the smallest fix and where it belongs (a new task, a spec change request, a plan revision).
   - **Needs a human:** checkbox lines the human can follow (what to do, where, what they should see, the criterion ID), in everyday words, in two lists.
     **Try it yourself** (on the product as it is): every check that could not be done from here (step 2), then the product itself, from the critical flows and the criteria a person can see: at most 10 lines (light fix: 1-3), the riskiest first. Without screens: an example to run and its expected result, or `N/A – reason`.
     **At release:** checks that need the published product, or a decision taken only at publishing, such as the owner's contact details.
   - On a re-run: the previous findings with their new state (step 7).
   - If `project/business.md` says the sign of success is still to decide, ask for it in the report (one question): the sign for the whole product, not for this feature; the answer is recorded at closure.
9. **Stop.** Show the summary and the verdict (Guided: in everyday words), then offer to try the product now. If yes, start it or say how to open it, and give the *Try it yourself* lines one at a time (Solo and Team: together): **yes**, **no**, **not now**. Record each answer on its line in the human's words (who, date). A "no" becomes a finding at once (step 7); "not now" stays open. Then set the verdict again by the rules of step 8: no new run. Stop the servers you started. **When only Medium and Low findings remain**, say in one line that closing with them accepted is a reasonable choice, and that each further run tends to find rarer cases; the human decides. Do not fix anything: fixes become tasks appended to `tasks.md` by the `tasks` playbook (revision; small: a step added to `feature.md` with the human's yes), or change requests, and then `verify` runs again; or the human closes the feature with the findings accepted (`close`).

## Do not
- Edit any file other than `verification.md` (small: also the answers in `feature.md`), fix code, mark tasks, or approve or close anything on your own.
- Count a check that did not run as passed.
