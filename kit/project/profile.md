# Project profile

> Owned by this project. Written by `init` (new project) or `adopt` (existing code). Kit updates never replace this file.
> Section 0 is updated by the playbooks as work moves on; changing it does not undo the approval of the profile.
> Status: Draft | Approved (who and when: `project/approvals.md`)
> Written with NodFirst kit version: <!-- copied from nodfirst/VERSION by init or adopt -->

<!--
Rules for whoever fills this in:
- Do not repeat the constitution: cite rule IDs (C1…C15).
- Every MUST is checkable. Undecided rows say DECIDE and appear in Section 11.
- Keep the section numbers. A section that does not apply: "N/A – reason".
- One or two lines per item; a module rule that applies as written is cited by ID, not copied (C13).
-->

## 0. Current state
- **Active feature:** none yet <!-- `specs/NNN-name/` when a feature starts; playbooks use it when the human names no feature -->
- **Working profile:** Guided | Solo | Team <!-- constitution, Section 2 -->
- **Set-up done:** full | short (prototype) <!-- short: `init`, "Short set-up"; completed before real people's data, money or going online -->
- **Git:** not used | used <!-- `used`: the agent follows Section 2 of this file for commits -->

## 1. Product summary
<!-- 3-5 sentences: product, users, kind of project, language of user-facing text and documentation. -->
- **Modules:** <none, or names from `nodfirst/modules/README.md`>
- **Modules not fully proven, accepted by the human:** <none | module names, date of confirmation>

## 2. Way of working
- **Who approves:** <name, or for Team: role → name for spec, design, plan, page, code>
- **Language of conversation:** <the language the human uses with the agent>
- **Language of specs and project documents:** <default: English; another language only if the human asks>
- **Git checkpoints:** <none | the agent commits after each approval | the human commits>
- **Repositories:** <one | each app → its folder; the NodFirst repository: the root folder, or none (no checkpoints for NodFirst files)>
- **Where commits go:** <one repository | code in the repository of the app a task changes; NodFirst files in the NodFirst repository>
- **Git habits:** <branch names, commit message style, merge or pull request, version tags; read from the history, or the defaults of the constitution, Section 4>
- **Automatic checks:** <on in: each repository, with its test command | off, and why>
- **Review (Team):** <pull request, required reviewers, CI>

## 3. v1 scope
**In scope**
- 

**Out of scope for v1**
- 

## 4. Technical profile
| Area | Decision |
|---|---|
| Chosen stack (optional) | <language, framework or hosting the human wants, or a house stack; empty: the plan researches the options> |
| Language / runtime (with minimum version) | |
| Framework / main libraries | |
| Data storage | |
| Hosting / distribution | |
| Language of messages and documentation vs identifiers | |

## 5. Commands
<!-- Filled by the first step of the first feature (or by `adopt`). Until then: TBD. Agents read the project files; they never guess commands. -->
- **Set-up:** TBD
- **Single quality command (runs every gate below; quiet options, so only the summary, failures and security warnings reach the chat):** TBD <!-- several apps: one per app, and one in the root that runs them all, or a decision to make -->
- **Baseline:** <for each app: tests, failures, time, date, and the count of any gate that already fails | unknown (tests not run at adoption)>
- **Other:** TBD

## 6. Quality gates (a step is done only if all pass)
<!-- Numbered, checkable. Start from the active modules' typical gates. Without CI, ONE local command runs them all (Section 5). -->
1. 

## 7. Design system rules (only if there is a UI)
<!-- Binding rules; tokens and components live in `project/design-system.md`. -->

## 8. Data, privacy and security specifics
<!-- Legal regimes, personal data, retention, ownership of data, project-specific threats. -->
- 

## 9. Feedback loop (only if the human asks for one)
- Keep `project/lessons.md`: where an agent misunderstood, improvised or skipped a gate; which template section was missing or useless; which rule was vague. Review after each feature.

## 10. Exceptions to the constitution
<!-- Each exception: rule ID, reason, approved by, date. -->
- None.

## 11. Open decisions
| # | Decision | When | Candidates / criteria |
|---|---|---|---|
| D1 | | | |
