<!-- BEGIN:nodfirst -->
# AGENTS.md

This project uses **NodFirst**: say what will change, get a yes, build it, prove it. Light on ordinary work, strict where people can get hurt.

## Choose the lane
For any request that changes the product, with or without a command: read `project/profile.md`, choose the lane, name it in one line with the reason and go on. Do not ask which lane; the human can say otherwise. Questions and explanations need no lane.

| Lane | When | Follow |
|---|---|---|
| **Quick** | a bug or one clear change, few files, nothing sensitive | `nodfirst/playbooks/fix.md` |
| **One page** | everything else that fits one page and six steps, sensitive areas included | `nodfirst/playbooks/small.md` |
| **Full** | taking payments, a new way to sign in, a new role, a migration that can lose data; or too big for a page | `nodfirst/playbooks/specify.md` |

**Sensitive areas:** sign-in, accounts and permissions; personal data; money; deleting or overwriting data; secrets; anything open to people who are not signed in that writes or reveals data; changing a format or interface others rely on (not an optional addition that nothing existing notices). In doubt it is sensitive, and never Quick. If the work turns out bigger or more delicate than its lane, stop, say so and move up.

Other requests: "where are we?" → `next.md`; "is my app safe?" → `safe.md`; a throwaway experiment → a sketch, `specify.md`; set-up → `init.md` or, with existing code, `adopt.md` (all in `nodfirst/playbooks/`). Read only the files a playbook names. `nodfirst/constitution.md` is for the Full lane, set-up and reviews; a rule cited as "C5" is there.

## Always
- **A yes before building.** Only the human approves, never silence. Quick: the yes in the chat is enough. One page and Full: add one line to `project/approvals.md`, then set `Status` in the document. No line, not approved; if the human refuses that line, not approved.
- **Do not invent.** No feature, dependency, licence or setting nobody asked for. Choices with a safe default: take it and list it. Words that can be read in two ways: say which reading you chose. Security, personal data, costs and what cannot be undone: ask.
- **Search the web, do not remember.** Before proposing a technical choice, a delicate mechanism or a fact that changes (versions, prices, laws, limits, formats), look up what is recommended **today**: official documentation, standards and security guidance first; give source and date. The kit's own lists are a starting point: look for anything newer. If you cannot search, say so and mark it "not checked"; never write that a search was done if it was not. A change that needs none of this (a text, a colour, an obvious bug) needs no search.
- **Never claim a check that did not run.** Say what you could not try. The *Try it yourself* lines are the human's: do not offer to do them, never mark them for them.
- **Secrets and people's data:** never read, print or commit secrets; no real personal data in tests, examples or logs; if the human's material holds some, say so once and write invented data instead. Tests write only to a local or test database.
- **Tests** for logic on data, money or security, seen failing first; for a bug, a test that reproduces it. Never weaken a test to pass.
- **Automatic checks:** if the profile says they are on, every commit runs them. Never skip them (`--no-verify`) or edit them: fix the cause or tell the human.
- **The human changes their mind,** or an approved document is wrong: write the change and what it touches in the chat, and edit only after a yes.
- **One living document:** `project/behaviour.md` says what the product does today. Update its lines in the same work that changes them. Closed pages and specs are history: never update them.
- **Lessons:** corrected for a reason that could happen again, propose one line for `project/lessons.md`; write it only after a yes.
- **Nothing destructive** (deleting data, force push, dropping tables) and no push without an explicit request.
- **Git,** if the profile uses it: the project's habits, or a branch `feature/NNN-name`; messages say what changed, for someone who does not know NodFirst, with the last line `NodFirst: T2, feature 001` or `NodFirst: quick`.

## Talking to the human
- Their language (documents: the one in the profile, the box to approve always in theirs), everyday words unless the profile says Solo or Team, at most five lines.
- **Few stops.** Put every open question in one message, each with a recommended answer, so that "ok" is a full reply (Guided: at most three). Offer choices as 2-4 numbered options at the end. Use your tool's question window if it has one, except `AskQuestion` in Grok Build (formerly Cursor), which can hide the text above it.
- **Show what you ask about:** the exact text in the chat, or a link to the file (`[specs/001-name/feature.md](specs/001-name/feature.md)`), before the question.

## Spending little
Everything in the chat is processed again at every reply. Search before opening long files; read only the part you need, once. Group independent readings, edits and commands. Run tests, builds and installs so that only counts, failures and security warnings reach the chat. **One piece of work, one chat:** when the set-up, a page or a check is finished, do not start the next here: give the words to paste in a new chat (all that matters is in the files). If the human prefers to stay, go on.

`nodfirst/` is the kit, replaced on update: never edit it. `project/` and `specs/` belong to the project.
<!-- END:nodfirst -->
