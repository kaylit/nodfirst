# Modules

A module adds rules, checklists and typical quality gates for one **kind of project**, on top of the constitution. A module never weakens a core rule. `init` (or `adopt`) asks which modules apply and records them in `project/profile.md`, Section 1.

Playbooks read the active modules listed in the profile (`Context to read`) and apply their checklists in `specify` and `plan` (the "Tasks" checklist is for the steps of the plan; one page uses only the rules that touch it).

| Module | File |
|---|---|
| Library or package | `library.md` |
| Web application | `web.md` |
| Backend service (HTTP API, jobs, events) | `backend.md` |
| Mobile app (native or cross-platform) | `mobile.md` |
| Desktop app | `desktop.md` |
| AI features (generative models, agents, evaluation) | `ai.md` |
| Automations and integrations (workflows, webhooks, automation tools) | `automation.md` |
| Data and reports (imports, transformations, spreadsheets, dashboards) | `data.md` |

**Several modules at once** are normal: a web app with its own server activates `web` and `backend`; a mobile app with a server activates `mobile` and `backend`; a chatbot on a website activates `web` and `ai`; a scheduled report activates `data` and `automation`. When two modules disagree, the stricter rule wins; record the conflict in the profile, Section 10.

Each module says on its `State` line (and in a banner when it is not fully proven) how far it has been used; the overview of the whole kit is in the manual, "Status of the kit".

**State values.** *Proven*: used end to end on a project (a real product, or a sandbox built to test the kit; the module says which). *Partly proven*: some phases used; the unproven parts are listed in the module. *Not yet proven*: never used, or used without the line-by-line review its first project must do. `init` warns the human and asks for confirmation for the last two cases (for *partly proven*, it names the unproven parts).

**Every module is checked against current sources** when it is used (constitution, C3): the agent searches the web for newer standards, versions and practices in its area, whatever the module's state.

**An unproven module** is a starting checklist, not a verdict: the first project that uses it reviews every rule, records in `project/lessons.md` what was wrong or missing, and the module is updated afterwards.
