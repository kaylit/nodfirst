# Playbook: Adopt (existing project)

**Version:** 0.5 (used once, on a live product with three repositories; 0.5 changes not yet proven)
**Purpose:** bring NodFirst into a project that already has code: write the project profile from what exists, describe today's behaviour as a starting spec, and list the risks, so that new features follow the normal cycle.
**Prompt:** `/nf-adopt` (or mention `nodfirst/playbooks/adopt.md`) and a few lines about the project and what you want to do next with it.
**Output:** `project/profile.md`, `project/approvals.md`, `specs/000-current-behaviour/spec.md` (status `Draft`), `project/roadmap.md`, `project/lessons.md`, `project/behaviour.md`, command files for the human's tool. **No change to the existing code.**

## Context to read
`AGENTS.md`, `nodfirst/constitution.md`, `nodfirst/VERSION`, `project/profile.md` (skeleton), `nodfirst/modules/README.md` and the modules it lists, `nodfirst/adapters/README.md`, `nodfirst/templates/spec-template.md`, and the existing repository: README and docs, build and package files, configuration, tests, CI files, and the source tree.

## Instructions for the agent

Follow `nodfirst/constitution.md`, especially C1, C2, C3 and C13. Until the working profile is chosen, speak as in the **Guided** profile.

1. **Do steps 1 to 4 of `init`** (preconditions, goal and restatement, working profile, Git), with two differences: the existing code is expected, and the residue audit lists only leftovers of the kit or of another project, never the project's own files. **Several Git repositories** (for example one per app): list them, ask where code commits go (default: the repository of the app a task changes) and whether NodFirst's own files get a repository of their own; if the root folder is not one, offer `git init` there with the app folders in `.gitignore`, or no checkpoints for those files. Record it all in the profile, Section 2.
2. **Map the existing project** (read as AGENTS.md says; run nothing that changes state; before reading data files, exports or test fixtures, say once that real personal data found there is handled as C6 says):
   - kind of project and matching modules (with the proven-state warning of `init`, step 5.2);
   - languages, frameworks and runtimes with their versions, from the project files;
   - how to install, build, run and test it (from README, package files, scripts, CI); **run the test command once** if the human agrees, and record the result (number of tests, failures, time); record it, or `unknown (tests not run at adoption)`, as the Baseline of each app in the profile, Section 5;
   - main areas of the code and what each does, in plain words;
   - where data is stored, which external services are called, how users sign in (if they do), where secrets come from (names only, never values).
3. **Interview the human** only for what the code cannot tell you (topics of `init`, step 5): who uses it, what must not break, what is planned next, quality expectations, legal regimes; then the business research of `init` step 5, which drafts `project/business.md`. For a product already used by people, with payments or personal data, the default is to do it now; if the human postpones it, name in one line what stays unchecked (for example privacy notice, newsletter consent, cookies) and add it to the follow-ups, right after a missing test runner or quality command. Ask only what the code cannot tell you and has no safe default; one at a time in the Guided profile.
4. **Draft `project/profile.md`** as `init` step 7 does, with **Commands filled in** from what you found (marked "found, not yet verified" for any command you did not run) and quality gates that the project can pass **today** (list the gates the project should reach as open decisions, not as gates that fail on day one).
5. **Draft `specs/000-current-behaviour/spec.md`** from the spec template: the behaviour the product has **today**, as seen in the code, tests and documentation. Requirements describe what exists, not what should exist. For each requirement say where you saw it (file, test) and whether a test covers it. Behaviour you are not sure about becomes an open question, never a guess. Keep it to the main user-visible behaviour (C13); details are added when a feature touches them.
6. **Risk list**, saved after approval as roadmap Follow-ups: areas with no tests, security concerns seen while reading (C6), outdated or unpinned dependencies, secrets in the repository (name the file, never the value), anything that contradicts the constitution — each with a suggested first feature or fix. An app with no test runner, or no single quality command, comes first: the first task touching it would stop there (C4, C5).
7. **Stop for approval** (C2): show the profile summary, the spec summary (number of requirements, how many are covered by tests), the risk list and the open questions.
8. **After approval:** write `project/business.md`, create `project/behaviour.md` from `specs/000-current-behaviour/spec.md` (one line per requirement, ID first, under its area), `project/roadmap.md` (the human's next features, in the shape `init` uses, and the risk list under **Follow-ups** as `- <what> – from adoption`, with `(first)` on those the human chose to address first), `project/lessons.md`, `docs/decisions/` (with a first record for each important existing technical choice, marked "existing, recorded at adoption"), install the command files (`nodfirst/adapters/README.md`), record the approval (C2: one line, `adoption (profile, business page, spec 000)`, and each `Status`), and with git checkpoints commit the kit (`AGENTS.md`, `CLAUDE.md`, `nodfirst/`), the command files, `project/`, `specs/` and `docs/` (create `specs/.gitkeep` and `docs/decisions/.gitkeep` if missing) to the NodFirst repository, with the message `nodfirst: project adopted` (constitution, Section 4).
9. **Stop.** Offer the next step as a choice: the first follow-up or feature, with `/nf-idea` or `/nf-fix` as it suggests. New specs that change existing behaviour list their impact on `000-R…` items.

## Do not
- Change, format, upgrade or "clean up" existing code, dependencies or configuration.
- Describe behaviour you did not see in the code, tests or documentation.
- Read or print the value of a secret.
