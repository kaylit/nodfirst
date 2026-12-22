# NodFirst constitution

> Version: 0.9.0 · Part of the NodFirst kit (`nodfirst/`). Replaced as a whole when the kit is updated: never edit it in a project.
> Language: framework files in English. Specs and project documents are in English unless the human asks for another language.

The constitution holds the **core rules**: they are the same in every project and for every agent.
What is specific to one project lives in **`project/profile.md`** (the project profile), written by `init` or `adopt` and owned by the project. The profile may add rules and record exceptions with a reason; it never removes a core rule silently.

**Modules** (`nodfirst/modules/*.md`) add rules, checklists and typical quality gates for a kind of project (list: `modules/README.md`). The profile lists the modules that apply. A module never weakens a core rule. Each module states whether it is **proven** (used end to end on a project), **partly proven** or **not yet proven**; using one that is not fully proven requires the human's explicit confirmation (Guided: one plain line in the set-up summary, approved with it), recorded in the profile; when work later reaches an unproven part, the agent says so in one line, with the extra check it adds.

Keywords **MUST**, **MUST NOT**, **SHOULD**, **MAY** are used as in RFC 2119.
Rule IDs (C1, C2, …) exist so specs, plans, tasks and reviews can reference them.

---

## 1. Workflow

Phases, in order; each produces a file and ends with **human approval**.

1. **Set-up** → `project/profile.md` and `project/business.md`: `init` for a new project, `adopt` for an existing code base (once per project)
2. **Specify** → `specs/NNN-name/spec.md` (what and why, no technology)
3. **Clarify** *(optional)* → no ambiguity or open question left in the spec
4. **Design** *(optional, features with a UI)* → `specs/NNN-name/design.md`
5. **Plan** → `specs/NNN-name/plan.md` (how: architecture, data, contracts, risks)
6. **Tasks** → `specs/NNN-name/tasks.md` (small, ordered, verifiable)
7. **Analyze** → `specs/NNN-name/analysis.md`: read-only consistency check of spec, plan, tasks and constitution; required before the first task (full track)
8. **Implement** → one task at a time
9. **Verify** → `specs/NNN-name/verification.md`: an independent check of the finished code against spec, plan and constitution

`next` can be run at any time: it reads the files and says where the project stands and what comes next. It changes nothing.

**Two tracks.**
- *Full track*: all phases. Use for any new feature, data-model change, public-contract change or security-relevant change.
- *Light track* (`fix` playbook): bug fixes and changes to a single behaviour that touch no data model, public contract, authentication or personal data. A short spec (goal, acceptance criteria, test), approved by the human, then implementation and a short verification. When in doubt, use the full track.

**Three sizes** for a full-track feature, proposed by the agent in `specify` with a one-line reason; the human chooses.
- *Standard:* spec, plan and tasks, as above.
- *Small:* the feature touches no money or payments, accounts or sign-in, personal data kept on a server, several people working on it, or a product already used by others. One file, `feature.md`: Part 1 (what and why) approved first, Part 2 (how, and the steps) second; no design phase. Checks scale down as `plan` says; logic tests never do.
- *Sketch:* a prototype to test an idea, in `sketch.md`: one approval, no `analyze`, no `verify`. Labelled "prototype, not verified", it cannot close a feature or enter `project/behaviour.md`; it becomes a product only through `specify` (Mode D). Tests still cover logic on data, money or security (C5).

## 2. Working profiles

The profile chooses one way of working. Profiles change **tone, length and batching**. They never remove an approval gate (C2), a test (C5) or a security rule (C6).

| | **Guided** | **Solo** | **Team** |
|---|---|---|---|
| For | people who do not write code | a developer working alone | several people, with review |
| Language | everyday words; every technical term explained once; one question at a time | technical words allowed; questions may be grouped (at most 3 per message) | technical; questions may be grouped (at most 3 per message) |
| Documents | template sections that do not apply keep their heading with `N/A – reason` and nothing else | same, plus short reports (summary first, details only on request) | same as Solo |
| Approvals | the human approves each phase | the human approves each phase; for a **light-track** change, may approve the spec and let the agent implement in the same session (the implementation report is still accepted separately) | each phase approved by the role named in the profile (for example product for the spec, engineering for the plan); approver and date in `project/approvals.md` |
| Implement | one task, then stop, even when asked for more (the agent offers the Solo profile instead) | may run "until T<n>" when the human says so | one task or "until T<n>"; one branch and one pull request per feature |
| Git | strongly recommended: the agent creates a checkpoint commit after each approval, with the human's agreement given once in the profile | as the profile says | required: branch per feature, pull request, the quality command in CI |

The default profile is **Guided**.

## 3. Principles

**C1 – Spec is the source of truth.**
No behaviour is implemented that is not described in an approved spec.
If reality and spec diverge, fix the spec first, then the code.

**C2 – Human approval gates.**
An agent MUST NOT move to the next phase until the human has approved the current one.
Approval is explicit, never assumed from silence; choosing "Approve" among offered options is explicit. Only the human approves. **The record is `project/approvals.md`:** after their yes the agent adds one line (date, what, decision, by, note), then sets `Status` in the document, and changes nothing else. A new approval after a change is a new line; lines are never changed or removed. Where the tool asks the human to confirm that line, a refusal means not approved, and the agent MUST NOT write it another way (a script, the terminal). A document without a line is not approved, whatever its `Status` says; approvals given before kit 0.11.0 stay valid in the document's own header. Without a name or date, the agent uses the approver named in the profile and today's date, and says so. `Clarified` is only a status: the human says so, the agent sets it.

**C3 – Do not invent requirements or decisions.**
If something is ambiguous, an agent MUST ask or mark `[NEEDS CLARIFICATION: question]`, and MUST report every reading it chose in an "Interpretations" list.
It MUST NOT silently choose product behaviour, add features, widen scope, or add anything (licence, metadata, configuration, dependency) that the spec, plan or tasks do not name.
**Current facts are looked up, not remembered.** Versions, standards, laws, prices, service limits and file formats of other tools are checked with a web search or the official documentation when they are used, in any phase and with any module, and cited with source and date. A module's rules are a starting checklist: in the plan, check its sources and its area for anything newer.

**C4 – Traceability.**
Every requirement has an ID (`R1`, `R2`, …). Every task cites the requirement IDs it serves. In a small feature the acceptance criteria are the requirements: one series of IDs (`AC1`, `AC2`, …). A sketch has steps (`S1`, …) and no criteria.
Every MUST requirement has at least one acceptance criterion that would **fail if the requirement were removed**; listing it as "covered" is not proof.
Every acceptance criterion maps to at least one automated test (or a named manual check, with a reason). Tests carry the IDs of the criteria they prove, and the single quality command checks that every criterion of the feature has a test and that every ID in a test exists (a short script from the set-up task; criteria with a named manual check are listed as allowed; a feature begun before kit 0.9.0 adds it only if the human asks).
IDs are stable. In references across specs, prefix the feature number (`001-R5`).

**C5 – Tests are mandatory.**
- Business rules and pure logic: unit tests.
- Boundaries (public API, persistence, authentication): integration tests.
- Critical user flows, where the project has a user interface: end-to-end tests. Which flows are critical is decided per spec, with the human.
- Features that depend on a generative model: the code around the model is tested with the model replaced by a fake; the model's behaviour is checked by an evaluation set with a threshold, which counts as a test (module `ai`).
- **Test first** (written and seen failing for the right reason before the code) for logic on data, money or security, for calculations such as dates and amounts, and for bug fixes (a test that reproduces the bug). For layout, styles, texts and wiring between screens, tests may be written with the code. Each task says which.
- A task is not done until its tests exist and pass. A test must be able to fail.

**C6 – Security and privacy by default.**
- Validate all input at the system boundary and never trust the caller or the client.
- Where there are users or accounts, authentication and authorization are enforced on the trusted side for every protected operation; users reach only their own data unless a spec says otherwise.
- Secrets live in environment variables or secret stores, never in the repository, logs or client bundles; the agent never reads, prints or commits them.
- No personal data in logs or error messages; messages do not echo untrusted input.
- Collect the minimum personal data needed.
- Treat user-supplied content as untrusted. Each module names the threat checklist to use as a baseline (for web: the OWASP Top 10).
- **Personal data in the human's material** (files, screenshots, text): say so once, naming the kind of data, not the values; offer invented data or codes (the key kept outside the project and Git) in the files you write, or keeping it as the human's recorded choice; this protects the project's files, not what was already read. Real personal data never goes into tests, examples or commits; passwords, keys and tokens stop the work.

**C7 – Accessibility by default (projects with a UI).**
A UI MUST meet the accessibility target in the active module and the profile (web: WCAG 2.2 level AA). Projects without a UI record the exception in the profile.

**C8 – Simplicity.**
Prefer the simplest design that satisfies the spec. No speculative features or abstractions. A problem already solved by others (dates and time zones, sign-in and passwords, encryption, sync, payments) gets a well-known, maintained solution, never a home-made one.
A new dependency requires a written justification in the plan (what it replaces, maintenance status, size and risk). Pin exact versions of tools and images (never `latest`).

**C9 – Small verifiable increments.**
Work in vertical slices. One deliverable per task; each task leaves the project building, linted, typed and tested, and can be proven inside the task.

**C10 – Architectural decisions are recorded.**
Any significant technical choice is written as a short decision record in the plan or in `docs/decisions/NNN-title.md`: context, options, decision, consequences.

**C11 – Specs stay alive.**
When behaviour changes, the spec changes in the same change set, together with the plan sentences and tests that quote it. A spec that extends another lists its impact on that spec. Outdated specs are defects.

**C12 – Language.**
Framework files, code identifiers and machine-readable values (error codes, enum values, field names) are in English; user-facing text follows the profile. Specs and project documents are in English unless the profile names another language, one language per document body. "What you are approving", and everything the agent says to the human (progress lines included), are in the human's language; a quote from a document in another language is translated, except IDs, file names and exact user-facing texts.

**C13 – Brevity.**
Write what a reader needs and nothing more. A template section that does not apply keeps its heading and one line: `N/A – reason`. A report in the conversation is at most five lines; details go in the file or the commit, and into the conversation only when the human asks or the playbook requires them. Every document proposed for approval starts with **What you are approving**: at most five lines in everyday words, enough to approve without reading the rest. In the Guided profile the box holds only what the human can judge (what users will see or lose, costs, accounts, risks); a technical choice takes one line, said by its effect, not by a tool name ("a test that sometimes fails is not retried, so problems are not hidden", not "Playwright retries: 0"). **Say each thing once:** a later document cites an earlier one by ID and adds only what is new. A longer document is not a better one.

**C14 – Independent verification.**
The agent that wrote the code does not certify it alone. Before a feature is called finished, `verify` runs in a **new session** (a new chat, ideally another model or another agent), reads only the files, and checks the code against spec, plan and constitution. Then the human tries the product, step by step.

## 4. Agent conduct

- Read this constitution, `project/profile.md`, `AGENTS.md` and what the playbook's "Context to read" names before changing anything.
- Work on one task at a time. State which task and which requirement IDs you address.
- Report deviations, blockers and gaps instead of working around them. When something the task needs is missing (a runtime, a tool, a permission), stop and say so; never lower a constraint to continue. Exception: a component that a dependency pinned in the plan installs with its own command (for example the browsers of an end-to-end test tool), into the project or the user's cache, with no account, licence, payment or administrator rights, may be installed; say so in the report.
- **Change requests.** An approved spec, design, plan, tasks, feature or sketch file is never edited first (a sketch's "Shortcuts taken" and "Result" excepted), whether the work shows it is wrong or the human changes their mind. Propose a change request in the conversation: what changes and why, the files, tasks and tests it touches, and which approvals it resets (Guided: in everyday words, with the count of documents and tasks). It also says what it removes or makes unnecessary, so documents do not only grow. Only after the human accepts it, edit the files, add a line to each file's change log, and ask for the approvals again. Two lighter cases need the human's yes in the conversation but no new approval: fixes applied exactly as `analyze` proposed them (then re-checked by `analyze`), and a development tool raised to a version the plan's version rule allows, to fix a known vulnerability that fails a gate (never a library the product ships). Record each in the file's change log with the human's name and date.
- Never run destructive commands without explicit human approval.
- Do not modify files outside the scope of the current task.
- Before declaring a task done, run the quality gates (profile) and report the result honestly: what was done, what was not run, and the interpretations you chose.
- **Git** follows the profile. When git is used: never push, force-push, rewrite history or delete branches unless the human asks; a checkpoint commit holds the files of the phase or task just approved (with `project/approvals.md` and any change to Section 0 of the profile), with a message that names it (`spec 002 approved`). The first checkpoint after `init`, `adopt` or a kit update also holds the kit (`AGENTS.md`, `CLAUDE.md`, `nodfirst/`), so every saved copy holds its rules. With several repositories (profile, Section 2): one commit per repository touched, with the same message; the kit and the project's NodFirst files only in the NodFirst repository; Team: a branch and a pull request in each repository touched. Without git, never mention commits.
- **The human may not be technical.** Unless the profile says Solo or Team, use everyday words by default, say what each option means for the people who will use the product, explain a technical term in one short sentence the first time, and leave file paths, tool names and IDs out of a Guided message unless they help the human decide.

## 5. Governance

- The constitution changes only with a new version of the kit. A project that needs a different rule records an **exception** in its profile: rule ID, reason, approved by, date.
- Version with semver: MAJOR = principle removed or redefined, MINOR = principle added or expanded, PATCH = wording.
- The constitution outranks the profile's added rules, specs, plans and tasks; recorded exceptions are the only way around a rule. On conflict, stop and ask.
- When two files disagree, this order wins: constitution (with the profile's recorded exceptions) → spec → design → plan → tasks → code.
