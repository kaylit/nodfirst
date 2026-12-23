<!-- BEGIN:nodfirst -->
# AGENTS.md

This project uses **NodFirst**, a Spec-Driven Development kit: specs come before code, and nothing moves to the next phase until the human approves.

## Read first, before changing anything
1. `nodfirst/constitution.md`: the core rules. It outranks everything else.
2. `project/profile.md`: this project's profile (active feature, working profile, Git, commands, quality gates, exceptions).
3. Of the active feature, what the playbook's "Context to read" names.

## Always in force
- **Approval (C2):** only the human approves. After their yes, add one line to `project/approvals.md` (the tool may ask them to confirm it), then set `Status` in the document, and change nothing else; without a name or date, use the profile's approver and today's date, and say so. No line there, not approved; confirmation refused, not approved. With git checkpoints, then commit (`spec 002 approved`).
- **Do not invent (C3):** no silent decisions; no licence, metadata, configuration or dependency that the spec, plan or tasks do not name. Report every interpretation.
- **Security (C6):** never read, print or commit secrets. Personal data of real people in the human's material: C6.
- **Stop** at the end of the playbook. Never start the next phase on your own. In the Guided profile, one task at a time even when the human asks for more. A small feature is built in one run after its one approval (`small`).
- **Change requests:** never edit an approved spec, design, plan or tasks file first, even when the human changes their mind; propose the change and its impact, and edit only after the human accepts (constitution, Section 4).
- **Reports (C13):** at most five lines, including interpretations, open questions and what was not done or not run; details go in the file or the commit. Never claim a check that did not run.
- **Questions and approvals:** a question with a choice offers 2-4 options, the recommended one first; the human may always answer in their own words. Use your tool's question tool when it has one (the command file names it; multiple selection for lists of defaults), unless it hides the text written before it: never use `AskQuestion` in Grok Build (formerly Cursor), even if a command file says so. Without it, end the message with the question in bold on its own line, then one numbered option per line, and nothing after it. An approval names what is approved ("Approve the spec", "Change something", "Explain more"). The next step is offered the same way ("Move on to the plan?"), only after the current approval or acceptance is recorded, and run when chosen.
- **Show what you ask about (every profile):** never ask the human to accept something they cannot see. A change not yet in a file is first written in the chat: the exact text to add, change or remove, and why. When the question is about files, link each one in the chat before it: `[specs/001-name/spec.md](specs/001-name/spec.md)`. The text is the path, for tools without clickable links. For a built task, link the files worth opening, at most five. Links do not count in the five lines. If your tool can show files beside the chat, open them too; never start another program for that.
- **New chat:** in a long chat even a one-word answer is expensive, because everything is processed again. At the end of every phase, after about three tasks, and when the tool has summarised the conversation, never mid-task, offer in one line a new chat (the work is in the files; there, `/nf`) or continuing here. A small feature is built in the chat that wrote its page.
- **Reading and running:** a file over about 350 lines that you will not edit and the playbook does not require in full (code, data, logs; never the spec, design, plan or tasks): search it and read only what you need, or give your tool's helper agent, if any, a precise question and keep only its answer (`file:line`, a short note). Re-read a file only when it changed, the chat was summarised or a playbook says so. Run tests, builds and installs so that only the counts (passed, failed, skipped), the failures and security warnings reach the chat (quiet options; full output in a temporary file outside the project, searched on failure, then deleted).
- **Plain language:** unless the profile says Solo or Team, assume the human is not technical (constitution, Section 4).
- **Language (C12):** everything the human sees is in the human's language, progress lines and quotes included.
- **Lessons:** when the human corrects you or a document for a reason that could happen again, propose a one-line entry for `project/lessons.md` (format in that file). Write it only if the human agrees.

## Playbooks
The human names a playbook (by its command, for example `/nf-idea`, or as `nodfirst/playbooks/specify.md`) and adds a few words. Read everything else from the files its "Context to read" lists; never ask the human to attach them.
If the human asks "where are we?" or "what now?", follow `nodfirst/playbooks/next.md`.

## Where things live
- `nodfirst/`: the kit (constitution, playbooks, templates, modules, manual). Replaced as a whole on update: do not edit it.
- `project/`: this project's profile, approvals, business and risks, lessons log, roadmap, design system.
- `specs/`: one folder per feature.
- `docs/decisions/`: decision records.
<!-- END:nodfirst -->
