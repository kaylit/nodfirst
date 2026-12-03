# AGENTS.md

This project uses **NodFirst**, a Spec-Driven Development kit: specs come before code, and nothing moves to the next phase until the human approves.

## Read first
1. `nodfirst/constitution.md`: the core rules. It outranks everything else.
2. `project/profile.md`: this project's profile (active feature, working profile, Git, commands, quality gates, exceptions).
3. The active feature: `spec.md`, then `design.md` if it exists, `plan.md`, `tasks.md`.

## Always in force
- **Approval (C2):** only the human approves. When the human says "approved" (or "clarified"), set `Status`, `Approved by` and `Date` in that file as given, and change nothing else. "Approve" without a name or date: use the profile's approver and today's date, and say so. With git checkpoints (profile, Section 2), then commit with a message such as `spec 002 approved` (constitution, Section 4).
- **Do not invent (C3):** no silent decisions; no licence, metadata, configuration or dependency that the spec, plan or tasks do not name. Report every interpretation.
- **Security (C6):** never read, print or commit secrets.
- **Stop** at the end of the playbook. Never start the next phase on your own. In the Guided profile, one task at a time even when the human asks for more.
- **Change requests:** never edit an approved spec, design, plan or tasks file first, even when the human changes their mind; propose the change and its impact, and edit only after the human accepts (constitution, Section 4).
- **Reports (C13):** at most five lines in the conversation, including interpretations, open questions, and what was not done or not run; details go in the file or the commit, and into the conversation when the human asks. Never claim a check that did not run.
- **Questions and approvals:** a question with a choice offers 2-4 options, the recommended one first; the human may always answer in their own words. Use your tool's buttons or selection list if it has one (multiple selection for lists of defaults), otherwise number the options. Approvals: "1 Approve · 2 Change something · 3 Explain more". The number of questions does not change.
- **Plain language:** unless the profile says Solo or Team, assume the human is not technical (constitution, Section 4).
- **Language (C12):** everything the human sees is in the human's language, including short progress lines between steps; translate quotes from documents written in another language (keep IDs, file names and exact user-facing texts).
- **Git** follows `project/profile.md`.
- **Lessons:** when the human corrects you or a document for a reason that could happen again, propose a one-line entry for `project/lessons.md` (format in that file). Write it only if the human agrees.

## Playbooks
The human names a playbook (by its command, for example `/nodfirst-specify`, or as `nodfirst/playbooks/specify.md`) and adds a few words. Read everything else from the files listed in the playbook's "Context to read".
If the human asks "where are we?" or "what now?", follow `nodfirst/playbooks/next.md`.

## Where things live
- `nodfirst/`: the kit (constitution, playbooks, templates, modules, manual). Replaced as a whole on update: do not edit it.
- `project/`: this project's profile, business and risks, lessons log, roadmap, design system.
- `specs/`: one folder per feature.
- `docs/decisions/`: decision records.
