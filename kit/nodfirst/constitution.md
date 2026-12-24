# NodFirst constitution

> Version: 0.14.1 · Part of the NodFirst kit (`nodfirst/`). Replaced as a whole when the kit is updated: never edit it in a project.
> Language: framework files in English. Specs and project documents are in English unless the human asks for another language.

The constitution holds the **core rules**: they are the same in every project and for every agent. `AGENTS.md` carries what ordinary work needs; this file is read for the Full lane, set-up and reviews, or to look up a rule cited by its number.
What is specific to one project lives in **`project/profile.md`**, written by `init` or `adopt` and owned by the project. It may add rules and record exceptions with a reason; it never removes a core rule silently.

**Modules** (`nodfirst/modules/*.md`) add rules, checklists and typical quality gates for a kind of project (list: `modules/README.md`). The profile lists the modules that apply. A module never weakens a core rule. Each module states whether it is **proven** (used end to end on a project), **partly proven** or **not yet proven**; using one that is not fully proven requires the human's explicit confirmation (Guided: one plain line in the set-up summary, approved with it), recorded in the profile.

Keywords **MUST**, **MUST NOT**, **SHOULD**, **MAY** are used as in RFC 2119.

---

## 1. Workflow

**How much changes decides the lane; how delicate it is decides the checks.** The agent chooses the lane, says why in one line and goes on; the human can say otherwise.

| Lane | When | Documents | The human's yes |
|---|---|---|---|
| **Quick** (`fix`) | a bug or one clear change, few files, no sensitive area, no new dependency, no change to data already stored | none: the commit and `project/behaviour.md` | one, in the chat |
| **One page** (`small`) | what fits one page and six steps, sensitive areas included | `feature.md` | one, then the trial |
| **Full** (`specify` → `plan` → `implement` → `verify`) | taking payments, a new way to sign in, a new role, a migration that can lose or rewrite stored data; or too big for a page | `spec.md`, `plan.md` with its steps, `verification.md`; `design.md` if wanted | spec, plan, then the trial |
| **Sketch** (`specify`) | a prototype to try an idea | `sketch.md`, labelled "prototype, not verified" | one |

A sketch cannot close a feature or enter `project/behaviour.md`; it becomes a product only through `specify` (Mode D).

**Sensitive areas,** whatever the lane: sign-in, accounts and permissions; personal data; money; deleting or overwriting data; secrets; anything open to people who are not signed in that writes or reveals data; changing a format or interface others rely on (an optional addition that existing files and callers do not notice is not). In doubt, it is sensitive, and never Quick.

**Moving up.** Work that turns out bigger or more delicate than its lane stops and moves up; what is built stays.

Set-up comes once per project: `init` (new; short for a prototype, completed before real people's data, money or going online) or `adopt` (existing code). At any time: `next` says where the project stands; `safe` tests on a local copy who can see or do what they should not, with or without the rest of NodFirst.

## 2. Working profiles

The profile chooses one way of working. Profiles change **tone, length and batching**. They never remove an approval gate (C2), a test (C5) or a security rule (C6).

| | **Guided** | **Solo** | **Team** |
|---|---|---|---|
| For | people who do not write code | a developer working alone | several people, with review |
| Language | everyday words; every technical term explained once; at most three questions per message | technical words allowed; questions grouped | technical; questions grouped |
| Approvals | as Section 1 | as Section 1 | each document approved by the role named in the profile (for example product for the spec, engineering for the plan); approver and date in `project/approvals.md` |
| Building | in runs, stopping where the plan says "stop here"; the human may ask for a stop after every step | in runs | in runs; one pull request per feature |
| Git | strongly recommended: the agent commits at each step, with the human's agreement given once in the profile | as the profile says | required: pull request, the quality command in CI |

The default profile is **Guided**.

## 3. Principles

**C1 – Nothing is built that was not agreed.**
No behaviour is built that the human has not said yes to: in the chat (Quick), on the page, or in the spec.
**`project/behaviour.md` is the one document that stays true:** what the product does today. Pages and specs say what is about to change; once closed they are history. When they and `behaviour.md` disagree, `behaviour.md` wins; when it and the code disagree, ask which is right.

**C2 – Human approval gates.**
An agent MUST NOT build, or move to the next phase, before the human's yes (Section 1 says which each lane has).
Approval is explicit, never assumed from silence; choosing "Approve" among offered options is explicit. Only the human approves. **The record is `project/approvals.md`** (a Quick change is recorded by its commit): after their yes the agent adds one line (date, what, decision, by, note), then sets `Status` in the document, and changes nothing else. A new approval after a change is a new line; lines are never changed or removed. Where the tool asks the human to confirm that line, a refusal means not approved, and the agent MUST NOT write it another way (a script, the terminal). A document without a line is not approved; approvals given before kit 0.11.0 stay valid in the document's own header. `Clarified` is only a status: the human says so, the agent sets it.

**C3 – Do not invent requirements or decisions.**
If something is ambiguous, an agent MUST ask or mark `[NEEDS CLARIFICATION: question]`, and MUST report every reading it chose in an "Interpretations" list.
It MUST NOT silently choose product behaviour, add features, widen scope, or add anything (licence, metadata, configuration, dependency) that nobody agreed to.
**Current facts are looked up, not remembered.** Versions, standards, laws, prices, service limits and file formats of other tools are checked with a web search or the official documentation when they are used, in any phase and with any module, and cited with source and date. A module's rules are a starting checklist: in the plan, check its sources and its area for anything newer.

**C4 – Traceability.**
Every requirement has an ID (`R1`, `R2`, …). Every step cites the IDs it serves. A page has criteria only: one series of IDs (`AC1`, `AC2`, …). A sketch has steps (`S1`, …) and no criteria.
Every MUST requirement has at least one acceptance criterion that would **fail if the requirement were removed**; listing it as "covered" is not proof.
Every acceptance criterion maps to at least one automated test (or a named manual check, with a reason). Tests carry the IDs of the criteria they prove, and the single quality command checks that every criterion of the feature has a test and that every ID in a test exists (Full lane: a short script from the set-up step; criteria with a named manual check are listed as allowed).
IDs are stable. In references across specs, prefix the feature number (`001-R5`).

**C5 – Tests are mandatory.**
- Business rules and pure logic: unit tests.
- Boundaries (public API, persistence, authentication): integration tests.
- Critical user flows, where the project has a user interface: end-to-end tests. Which flows are critical is decided per spec, with the human. A page or a Quick change uses the test tools the project has; without one, the human tries the flow.
- Features that depend on a generative model: the code around the model is tested with the model replaced by a fake; the model's behaviour is checked by an evaluation set with a threshold, which counts as a test (module `ai`).
- **Test first** (written and seen failing for the right reason before the code) for logic on data, money or security, for calculations such as dates and amounts, and for bug fixes (a test that reproduces the bug). For layout, styles, texts and wiring between screens, tests may be written with the code.
- A step is not done until its tests exist and pass. A test must be able to fail.
- **Tests write only to test data:** a test that writes to a database or an outside service refuses to start unless it is a local or a test one; when that cannot be told without reading a secret, ask the human. Code only tests use stays out of what is published.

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
Work in vertical slices. One result per step; each step leaves the project building and tested, and can be proven inside the step.

**C10 – Architectural decisions are recorded.**
Any significant technical choice is written as a short decision record in the plan or in `docs/decisions/NNN-title.md`: context, options, decision, consequences.

**C11 – One living document.**
When behaviour changes, `project/behaviour.md` changes in the same work, with the tests that prove it. A page or spec that changes today's behaviour quotes the lines it changes. A line of `behaviour.md` that is no longer true is a defect; a closed spec that is out of date is not.

**C12 – Language.**
Framework files, code identifiers and machine-readable values (error codes, enum values, field names) are in English; user-facing text follows the profile. Specs and project documents are in English unless the profile names another language, one language per document body. "What you are approving", and everything the agent says to the human (progress lines included), are in the human's language; a quote from a document in another language is translated, except IDs, file names and exact user-facing texts.

**C13 – Brevity.**
Write what a reader needs and nothing more. A template section that does not apply keeps its heading and one line, `N/A – reason` (one page: it is left out). A report in the conversation is at most five lines; details go in the file or the commit, and into the conversation only when the human asks or the playbook requires them. Every document proposed for approval starts with **What you are approving**: at most five lines in everyday words, enough to approve without reading the rest. In the Guided profile the box holds only what the human can judge (what users will see or lose, costs, accounts, risks); a technical choice takes one line, said by its effect, not by a tool name. **Say each thing once:** a later document cites an earlier one by ID and adds only what is new.

**C14 – Independent verification.**
The agent that wrote the code does not certify it alone. In the Full lane, before a feature is called finished, `verify` runs in a **new session** (a new chat, ideally another model or another agent), reads only the files, and checks the code against spec, plan and constitution. A page with a sensitive area is checked, also in a new session, by `safe`, limited to that area; that session then closes the page. A check that only read the code is named "read only" and does not count as done unless the human accepts it by name. The human tries the product: the agent never does it in their place. With no sensitive area, the tests and the trial are enough, unless the human asks for more.

**C15 – A check that runs beats a rule that is read.**
Where the project uses Git and the human agrees, `nodfirst/tools/check.sh` runs at every commit: no secret in the files, no code for a page or spec nobody approved, tests passing, no sensitive file in a Quick change without a reason. An agent MUST NOT skip it (`--no-verify`), edit it or work around it: it fixes the cause, or tells the human. What passes is not proof of quality: it only means that these mistakes were not found.

## 4. Agent conduct

- Report deviations, blockers and gaps instead of working around them. When something the task needs is missing (a runtime, a tool, a permission), stop and say so; never lower a constraint to continue. Exception: a component that a dependency pinned in the plan installs with its own command (for example the browsers of an end-to-end test tool), into the project or the user's cache, with no account, licence, payment or administrator rights, may be installed; say so in the report.
- **Change requests.** An approved spec, design, plan, page or sketch is never edited first (records of the work excepted: marks, notes, answers, a sketch's "Shortcuts taken" and "Result"), whether the work shows it is wrong or the human changes their mind. Propose a change request in the conversation: what changes and why, the steps and tests it touches, and which approvals it resets. It also says what it removes or makes unnecessary, so documents do not only grow. Only after the human accepts it, edit the files, add a line to each file's change log, and ask for the approvals again. One lighter case needs the human's yes in the conversation but no new approval: a development tool raised to a version the plan's version rule allows, to fix a known vulnerability that fails a gate (never a library the product ships). Record it in the file's change log with the human's name and date.
- Never run destructive commands (data deletion, force push, dropping tables, mass file removal) without explicit human approval.
- Do not modify files outside the scope of the current work.
- **Git** follows the profile. When git is used: never push, force-push, rewrite history or delete branches unless the human asks, or says yes to that very thing named in a question; the approval of a spec or plan is saved in a commit that names it (`spec 002 approved`), with `project/approvals.md`; the approval of a page goes in the first commit of its building. **Code follows the project's habits** (profile, Section 2; by default the branch `feature/NNN-name`): one branch per feature or sketch in each repository that holds code (Quick: as the project does), started before its first commit (work already begun stays where it is; uncommitted changes of the human: ask first); a commit message that says what changed, for someone who does not know NodFirst, with the last line `NodFirst: T6, feature 001` (or `quick`; `S2, sketch 003`). A repository that holds only NodFirst files stays on its main branch. The first checkpoint after `init`, `adopt` or a kit update also holds the kit (`AGENTS.md`, `CLAUDE.md`, `nodfirst/`), so every saved copy holds its rules. With several repositories (profile, Section 2): one commit per repository touched; the kit and the project's NodFirst files only in the NodFirst repository. Without git, never mention commits.
- **The human may not be technical.** Unless the profile says Solo or Team, use everyday words by default, say what each option means for the people who will use the product, explain a technical term in one short sentence the first time, and leave file paths, tool names and IDs out of a Guided message unless they help the human decide.

## 5. Governance

- The constitution changes only with a new version of the kit. A project that needs a different rule records an **exception** in its profile: rule ID, reason, approved by, date.
- Version with semver: MAJOR = principle removed or redefined, MINOR = principle added or expanded, PATCH = wording.
- The constitution outranks the profile's added rules, specs and plans; recorded exceptions are the only way around a rule. On conflict, stop and ask.
- When two files disagree, this order wins: constitution (with the profile's recorded exceptions) → `project/behaviour.md` for what is not being changed → spec or page → design → plan → code.
