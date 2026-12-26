# NodFirst manual

**Version:** 0.16.1 · for any AI coding agent that can read and edit files in a folder.

This manual assumes **no technical knowledge**. Words you may not know are in the [Glossary](#glossary). In a hurry, read [What NodFirst is](#what-nodfirst-is) and [Your first ten minutes](#your-first-ten-minutes): the rest is there for when you need it.

| You want to… | Go to |
|---|---|
| know if an app you already have is safe | [Check if your app is safe](#check-if-your-app-is-safe) |
| know what the law asks, before people use it | [Check the legal duties](#check-the-legal-duties) |
| start something new | [Your first ten minutes](#your-first-ten-minutes) |
| see how it goes, before trying | [An example from start to end](#an-example-from-start-to-end) |
| use NodFirst on a project that already has code | [Start from existing code](#start-from-existing-code) |
| let someone else, or another agent, take over | [Hand over the project](#hand-over-the-project) |
| solve a problem | [Something went wrong](#something-went-wrong) |

> **Note:** Lost? Type `/nf` in your tool (in Codex, `$nf`). It tells you where you are and what comes next.

---

# Get started
<!-- section -->
What NodFirst is, what you need, and your first project.

---

# What NodFirst is
AI agents build quickly, and better every month. Two things stay hard, above all if you do not read code: knowing whether **someone could see or do what they should not**, and knowing, months later, **what the product does and why it is made that way**.

NodFirst looks after those two. It does not lead the building: your agent does that, with its own plan mode if it has one. NodFirst adds:

1. **An agreement, before.** In a few lines: what will change, what it will *not* do, how you will see that it works. You say yes.
2. **Attempts, on the delicate parts.** Sign-in, people's data, money: the agent starts a copy and tries what should be impossible. The attempts stay in your project and are repeated, by themselves, after every later change.
3. **A description that stays true.** One page says what the product does today, another says why. The agent updates them together with the product. If it forgets, a small program reminds it, and does not let it save its work until it has dealt with it (this needs [Git](#keep-saved-copies-with-git), which keeps the history of your project).
4. **Facts looked up today.** Technologies, versions, security advice, prices, laws: searched on the web when they are used, with source and date.

![You say what you want. You and the agent agree in a few lines, and you say yes. Your agent builds, with tests. What the product does, and why, is written down in the same step. If the work touches sign-in, people's data or money, there is one page to agree on, and then a fresh chat tries to get in.](../../media/nodfirst-cycle.svg)

**When it is worth it:** an app that other people use, that holds data or money, or that must last and pass through several hands. **When it is not:** a quick experiment, or a change you can judge alone. Ask your agent directly: it costs less.

**What it cannot do.** It cannot promise that an app is safe. And it cannot force the agent to follow every rule: the rules are a text that the agent reads, and sometimes it misses one. Only the small program above never forgets, once it is turned on.

**Next:** [What you need](#what-you-need)

---

# What you need
1. **An AI coding tool:** a program where an AI can read and change the files of a folder. For example Claude, OpenAI Codex, Grok Build (formerly Cursor) or GitHub Copilot in agent mode. This manual says "your tool", and "the agent" for the AI in it.
2. **A folder** on your computer, empty or with a project in it.

The agent downloads the rest. If a program is missing it tells you which one, in plain words.

**A capable model matters.** In our trials two small models running on a laptop skipped files, or wrote that work was done when it was not.

**Two habits**
- **A new chat for each new piece of work.** Everything in a chat is processed again at every answer, so long chats are expensive. What matters is in the files: nothing is lost.
- **Never paste passwords or keys into the chat.** The agent does not need to see them.

**Next:** [Your first ten minutes](#your-first-ten-minutes)

---

# Your first ten minutes

## 1. Open your folder in your tool
- **Claude** (desktop app, needs a paid plan): the **Code** tab → **Local** → choose your folder. While you learn, choose the permission mode **Manual**: Claude asks before every change.
- **Grok Build** (formerly Cursor): **File → Open Folder**, then open the agent panel.
- **Codex, Copilot and others:** open the folder, then the chat in the mode that can edit files.

Menus change over time; if one is not where this page says, ask the agent.

## 2. Paste this
```
Install NodFirst in this folder: read https://raw.githubusercontent.com/kaylit/nodfirst/main/INSTALL.md and follow it. Talk to me in my language.
```
The agent says what it will add and waits for your yes. It installs no program, and files you already have stay as they are.

> **Stop the agent if:** it wants to delete or rewrite one of your files, or to install a program.

## 3. Say what you want
Two or three sentences. The part people forget is **who does what, and what the others see**:

> **Example:** A list of presents for my birthday. A friend, without signing up, writes a name and reserves a present. The others see that it is taken, not by whom. I add the presents myself, in a file. It is a prototype with invented data, only on my computer. I do not write code.

The agent asks what is missing, each question with a suggestion: "ok" is a full answer. If you say it is a prototype, it leaves the search on laws and risks for later, and writes that down.

## 4. Read the summary, and say yes
Look for three things: is this what you want to build **first**? What does it say it will **not** do? What is the technology, and does it cost anything? Then the agent prepares the project, and gives you the words for a new chat.

## 5. Build
In the new chat, paste those words. From here on you just say what you want.

**Next:** [An example from start to end](#an-example-from-start-to-end)

---

# An example from start to end
The app and the two faults below are real: they come from a trial of this version, made by the maintainer's agent. The conversation was written for this page, shorter than a real one. Your agent will use other words.

**You:** *A list of presents for my birthday. A friend, without signing up, writes a name and reserves a present. The others see that it is taken, not by whom. I add the presents myself, in a file. It is a prototype with invented data, only on my computer. I do not write code.*

**The agent** has nothing to ask, because you said who does what. It shows the summary:

> **First version:** one page with the presents, each free or reserved. To reserve, a friend writes a name.
> **It will not:** let anyone cancel a reservation; work outside this computer; check who people are, so anyone can write any name.
> **Made with:** Node.js, already on your computer. No costs, no accounts.
> **Left for later:** laws and risks, before real people use it.
> Shall I go on?

**You:** *Yes.* The agent prepares the project and gives you a line to paste in a new chat. There it builds, checks its work and tells you:

> The page is ready: open http://127.0.0.1:8000. Try two things: reserve a present, then open the page in another browser. It must say "Reserved", with no name.

**You try,** and it works. In a new chat you type `/nf-safe`. The agent starts a copy and tries what should be impossible:

> **Everything I tried was refused, except two things, both to improve:**
> 1. *Another website, open in the same browser, could reserve a present in your place.* Seen by trying. Fix: accept reservations only from your page.
> 2. *If the file with the reservations is damaged, the whole page stops working.* Seen by trying. Fix: say so, and leave the file alone.
>
> **Refused:** reading the names, taking a present already reserved, and five other attempts.
> **Not looked at:** what happens if you put the page online.
> Shall I fix both?

**You:** *Yes.* The attempts stay in the project. Weeks later, if a change makes it possible to reserve a present twice, the agent finds out before saving it.

**What is left** is a page that anyone can read, `project/behaviour.md`:

> - A friend writes a name and reserves a free present; it stays reserved after a restart.
> - A present can be reserved only once, even if two friends press together.
> - The page never shows who reserved.

**Next:** [Say what you want](#say-what-you-want)

---

# Guides
<!-- section -->
How to do one thing at a time.

---

# Say what you want
There is no special command. Write it as you would to a person:

> **Example:** Next to each present, show an approximate price.

- **An exact request is done at once.** "Change the title to *Luca's presents*" needs no question.
- **Anything else starts with a few lines:** what will change, what it will not do, how you will see it. Correct it, or say yes. You can use your tool's plan mode for this: NodFirst does not mind.
- **Something delicate** gets one page instead ([Delicate work](#delicate-work)).
- **How it looks is between you and your agent:** NodFirst has no steps for design. Ask for two proposals before building, and have your choices (colours, letters, buttons) saved in a file; then write in `AGENTS.md`, outside NodFirst's part, to read it before changing a screen.
- **At the end** you get at most three things to try with your own hands. Trying is yours: a minute with the real thing finds what tests do not.

You can hand the agent anything you have: notes, a drawing, screenshots, a document. Remove real people's data first.

**Changed your mind?** Say so at any time. The agent says what that touches, and goes on after your yes.

**Something is broken?** Say what you did, what you saw and what you expected. The agent first writes a test that shows the fault, then repairs it. If the fault ever comes back, the test shows it.

---

# Delicate work
Some changes can hurt people even when they are small: sign-in and permissions, personal data, money, deleting or moving stored data, secrets, anything that strangers can use to read or write data.

For these the agent looks up what is recommended today, then writes **one page**: what changes, **who may and who may not**, what happens when it goes wrong, how it will be proven. It shows you the first lines and asks for one yes.

Before you say yes, ask yourself:
- Is "who may not" what I would want if the data were mine?
- What does the person see when they are refused?
- What can be lost, and can it be brought back?

After building, the agent gives you a line to paste in a new chat, and there the delicate parts are tried. A new chat, because whoever wrote something is not its best judge.

**A prototype** with invented data, only on your computer, is ordinary work. When real people are about to use it, that changes: type `/nf-safe` first.

> **Your part:** if a change touches one of these things and the agent treats it as ordinary, write: *"This is delicate: write the page."*

---

# Check if your app is safe
This works on **any** app you have the code of, with or without NodFirst.

**With NodFirst:** a new chat, then `/nf-safe` (in Codex, `$nf-safe`). **Without:** open the project in your tool and paste:

```
Check if my app is safe: read https://raw.githubusercontent.com/kaylit/nodfirst/main/kit/nodfirst/playbooks/safe.md and follow it. Talk to me in my language.
```

**What happens.** The agent lists every way into the app, starts a copy on your computer with invented users, and tries what should not be possible: reading another person's data, acting as the administrator, changing a price, finding keys left in the files, making the app say "done" when nothing was done. You get a report like this:

> **Example:** *Serious.* Anyone signed in can read every customer's orders by changing a number in the address. Seen by trying. Fix: the server checks whose order it is.

**Read the first line.** "Read only" or "Partly" means that some attempts were not made: some tools refuse to make them. The check is then still open. Allow the agent to start the copy, or try with another tool.

**Then you choose** what to fix. The attempts stay in your project as tests: from then on they run by themselves at every change, and cost nothing.

**When to do it:** before real people use the app, after a delicate change, before an important release, and every few months: faults are discovered later in parts that were fine.

> **Your part:** never let it use the real database, and never run it against a site that is not yours.

**What it cannot do.** It never says "your app is safe": it says what it tried. It does not see your hosting or the accounts you use. With payments, health data or many users, have a professional look too.

> **Partly proven:** on a public practice app made with faults on purpose it found all nine that its authors list, and six more. On two small prototypes of the author it found a real error in one, and in the other it mostly used the app the normal way. The version that asks for hostile attempts was tried first by the maintainer's agent, on an app it had just written: it found two faults that the app's own tests had missed. Then by Claude Code on another version of the same app: it found three things to improve, among them the two that the maintainer's agent had already seen, and had not told.

---

# Check the legal duties
An app can be safe and still break the law: a box already ticked, a chat that hides that it is a program, a part whose licence does not allow you to sell. Do this **before real people use the app**, and again when something important changes: new data, a new country, payments, AI. A prototype with invented data does not need it.

In a new chat, write:
```
Follow nodfirst/playbooks/duties.md
```
**What happens.** The agent starts from the facts of your app, whatever kind it is, and searches the web for the duties that they bring today. For each one it says: **present**, **missing**, **later** (a law that starts on a date) or **to confirm**. The whole report, with sources and dates, is in `project/duties.md`. Then you choose what to fix.

> **Example:** *Missing, stops the launch.* The box "send me your offers" is already ticked, so the yes is not valid. Fix: leave it empty.

> **Your part:** answer its questions, and take the points "to confirm" to an expert. With health data, minors, payments, or a program that decides about people, do it in any case.

**What it cannot do.** It is not legal advice, and it never says that you comply: contracts, notices and how you run the business are not in the code. It looks for ten duties at most, and names what it left out.

> **Partly proven:** on three small invented apps it found all fifteen faults hidden on purpose. Nobody has used it on a real app yet.

---

# Keep the description true
Three files in `project/` are the memory of your product. They are plain text: open them whenever you like.

| File | What it says | Example |
|---|---|---|
| `behaviour.md` | what the product does today | *A present can be reserved once, even if two friends press together (test: two friends together).* |
| `decisions.md` | why it is made that way | *Prices are approximate, on purpose: exact ones made people uncomfortable.* |
| `profile.md` | what it is, for whom, how to start and check it, what comes next | *Start it: `npm start`* |

After each line of `behaviour.md` there is **how we know**: a test, a person who tried it, or only "seen in the code".

**You do not maintain them by hand.** The agent updates them when it changes the product, and, with Git, if it forgets it cannot save its work. But a program can only see that the page was updated, not that what it says is right. So now and then, and after working without NodFirst, type `/nf-docs`: the agent compares the description with the code and shows you what was wrong or missing.

**Why so short?** Agents follow what is written even when it is out of date: in a 2026 experiment they followed an old instruction instead of the code [nine times out of ten](https://arxiv.org/abs/2610.30571). A short page that is true is worth more than a long one that nobody trusts. When the page and the code disagree, the agent must tell you.

---

# Hand over the project
**To another agent, or a new chat:** nothing to do. Every common agent reads `AGENTS.md`, which sends it to the three files. For the short commands in a new tool, write: *"Install the NodFirst commands for this tool."*

**To another person:** type `/nf-docs handover`. The agent follows the documents as a stranger would, on a clean copy, and corrects whatever does not work or has to be guessed. Then share the project, for example through Git.

**On another computer** the files are there, but the [automatic checks](#keep-saved-copies-with-git) must be turned on again. Write: *"Turn on the NodFirst checks here."*

What was only said in a chat is lost. If a choice matters, say: *"Write it in the decisions, with the reason."*

---

# Start from existing code
Paste the same [installation sentence](#your-first-ten-minutes). Your code is not changed.

The agent reads how the project is built, tells you what it thinks it does, and asks what it cannot know: who uses it, what you want to do next, what must not break. Then it describes **the areas**, in detail only the one you will work on first. The other areas are described when you come to change them, or with `/nf-docs <area>`.

It will find things that look wrong. It does not write them down as if they were wanted: it asks you, *wanted, to fix, or to remove?*

If real people already use the app, the best first step is [`/nf-safe`](#check-if-your-app-is-safe).

---

# Keep saved copies with Git
**Git** is a free program that keeps the history of a folder. Each time the agent finishes a step it saves a copy (a *commit*), and you can always return to an earlier one. You do not need to learn it: say yes when the agent offers it. To go back, write: *"Bring the project back to how it was before the last change."*

Nothing leaves your computer unless you ask for it.

## The automatic checks
Before each copy is saved, a small program of NodFirst (`nodfirst/tools/check.sh`) looks at it. It does not let the copy be saved when it finds:
- **secrets:** files that usually hold them, and keys of kinds it knows. A plain password, or a signed token (JWT), written in the code is **not** recognised;
- **a change to the code, and none to the description.** If people will notice nothing, the agent writes `Behaviour: unchanged` in the note that goes with the copy;
- **files that look delicate** (sign-in, payments, permissions…) and no test, or their test deleted. If none is needed, the agent writes why: `Safety: …`;
- **a file saved only in part,** because the tests would try something else. If it is on purpose, the agent writes why: `Partial: …`;
- **tests that fail.** They run when the code changes, and also when only the versions of its parts do.

It costs no tokens and works with any tool. It also looks at the copies *you* save. If your project already has checks of its own they are not touched: the agent tells you which line to add.

> **Stop the agent if:** it proposes to skip the check. It must fix the cause.

---

# Update NodFirst
Paste the [installation sentence](#your-first-ten-minutes) again. The agent replaces the `nodfirst/` folder and its part of `AGENTS.md`, tells you what changes for you, and waits. What is in `project/` and `specs/` is yours and is never replaced.

**Coming from 0.14 or earlier?** NodFirst became much smaller: see [What's new](#whats-new).

---

# For developers and teams
- **It stays out of the way.** No phases, no required documents for ordinary work, no dependency: Markdown and one POSIX shell script. Use your own plan mode, skills, linters and review.
- **What an agent always reads:** about 450 words of `AGENTS.md`, and your one-page profile. The rest is opened only when asked for.
- **Your rules** go in `AGENTS.md`, outside the NodFirst block: updates do not touch them.
- **Commits:** the check runs in the `commit-msg` hook. Three lines matter: `Behaviour: unchanged`, `Safety: <why>` and, for a file staged only in part, `Partial: <why>`. The tests run on the working folder, not on a clean copy: a file you forgot to add is not noticed. Merges, rebases, cherry-picks and reverts are looked at only for secrets. With husky or another tool, add the line that `check.sh install` prints. If your tests are slow, give it a quick subset: `sh nodfirst/tools/check.sh install . "<command>"`.
- **Several repositories:** the documents live in one; in the others the message says `Behaviour: updated` or `unchanged`. The program cannot verify it there.
- **Teams:** the profile says who agrees to what; a delicate page is a good first file of a pull request. Each person turns on the checks on their own computer.
- **Honest comparison:** with good tests, code review and a habit of writing decisions down, you already have most of this. What you gain is that any agent, and any colleague, finds it ready.

---

# Look up
<!-- section -->
Commands, files, words, and what has really been tried.

---

# Commands
In Codex type `$` instead of `/`; the command runs even if no list appears. In a tool without commands, write "follow `nodfirst/playbooks/<name>.md`".

| Command | What it does | File |
|---|---|---|
| `/nf` | where are we, what comes next; changes nothing | `status.md` |
| `/nf-safe` | tries to get into a copy of the whole product; `/nf-safe 003` only what page 003 touches | `safe.md` |
| `/nf-docs` | compares the description with the code; `/nf-docs payments` for one area; `/nf-docs handover` before someone takes over | `document.md` |
| `/nf-start` | sets up a project; `/nf-start update` after a new version | `start.md` |

Building has no command: say what you want. Nor has the check of the [legal duties](#check-the-legal-duties): write "Follow `nodfirst/playbooks/duties.md`".

---

# Where everything is
```
AGENTS.md            the few rules every agent reads; your own rules go outside NodFirst's part
CLAUDE.md            one line that sends Claude to AGENTS.md
project/             yours, never replaced by an update
  profile.md         what it is, for whom, how to start and check it, what comes next
  behaviour.md       what the product does today
  decisions.md       why it is made that way
  safety.md          the last safety check of the whole product
  duties.md          the last check of the legal duties
specs/               one page for each delicate change; history, once done
nodfirst/            the kit, replaced by an update: do not edit it
  playbooks/         instructions for the agent, opened only when needed
  adapters/          the commands for each tool
  tools/check.sh     the checks at each saved copy
  manual.md          this manual
```
The commands go into folders whose name starts with a dot (for example `.claude`): your computer hides them, and that is normal.

---

# Glossary
- **Agent:** the AI that reads and writes files and runs programs for you.
- **Behaviour page:** `project/behaviour.md`, what the product does today.
- **Branch:** in Git, a separate line of work, joined to the main one when ready.
- **Commit:** in Git, a saved copy.
- **Delicate work:** a change that can hurt people: sign-in, permissions, personal data, money, deleting data, secrets, things open to strangers.
- **Door:** any way into an app: a screen, an address, a file upload, a message from another service.
- **Playbook:** a page of instructions for the agent.
- **Prototype:** a first version to try an idea, with invented data.
- **Secret:** a password, a key or a code that opens something.
- **Server:** the part of an app that runs far from the person using it, and that decides who may do what.
- **Test:** a small program that checks one behaviour, always in the same way.
- **Token:** the unit in which AI tools count what they read and write, and what you pay for.

---

# Status of the kit
"Not yet used" does not mean "does not work": it means that nobody has tried it on real work yet.

| Part | State |
|---|---|
| The whole of 0.15: agreement in the chat, one page for delicate work, the description checked at each copy | **new.** Tried twice from start to end on the birthday list: by the maintainer's agent, and by Claude Code (Sonnet 5.6) used by the author. The page for delicate work has not been used yet; nothing has been tried on a product in use |
| `/nf-safe` | used on a practice app and four small prototypes, with mixed results ([details](#check-if-your-app-is-safe)) |
| The check of the legal duties | tried on three small invented apps; not on a real one, and its last small corrections not at all |
| The checks at each saved copy | 115 automatic tests, on Linux with three shells and on a Mac; **not tried on Windows** |
| `/nf-docs`, handover, starting from existing code | not yet used in this form; an earlier, longer form was used on one live product |
| Update from earlier versions | tried on copies of three projects (0.12, 0.13, 0.14) |
| Someone who does not write code, alone | **not yet** |

**What we do not know yet:** whether, on a real app, NodFirst finds more faults than asking your agent to check, and how much the description helps whoever comes later. These two trials decide what NodFirst becomes: see the [roadmap](https://kaylit.github.io/nodfirst/roadmap/).

---

# What's new

## 0.16.1 — the safety check looks first at one person against another
On a real app, a partial check passed by what one visitor can reach of another's. Now `/nf-safe` tries it also for visitors without an account and on live connections, and if it did not, the report says so in its first line. After a fix, every screen that uses it is tried. Everyday work costs no more.

## 0.16.0 — before real people use it, the legal duties
A new check, only when you ask for it: [what the law asks](#check-the-legal-duties) of your app today, what is missing, what an expert must confirm. `/nf-safe` reminds you of it. Everyday work costs no more. And a thing that 0.15.0 had not said: NodFirst no longer guides the design of screens ([what to do](#say-what-you-want)).

## 0.15.1 — the commit checks miss less
The small program that looks at each saved copy now also stops: a delicate change whose test was deleted, new versions of the parts that make the tests fail, a file saved only in part, a description "updated" with an empty line. What the agent reads has not changed.

## 0.15.0 — smaller, and only where it helps
Trials with 0.13 and 0.14 showed that leading the whole work cost far more than an agent's own plan mode, without building better. Research points the same way: in a 2026 study, instruction files for agents raised the cost by over 20% and in general [did not improve the results](https://arxiv.org/abs/2602.11988). So NodFirst stopped doing what agents now do well.
- **Gone:** the three lanes, specs and plans, the approvals register, most commands, the rules for each kind of project (the agent looks up today's instead).
- **Stays:** your yes, the questions about who does what, the search on the web, the things to try yourself, `/nf-safe`.
- **New:** a small program checks that the description is not forgotten; `/nf-docs`; the reasons, in `project/decisions.md`; the attempts of `/nf-safe` stay as tests; [an example](#an-example-from-start-to-end) in this manual.
- **What is less than before:** no guided steps for a large feature, no independent review of the whole code, and no register of approvals. If you need them, version [0.14.1](https://github.com/kaylit/nodfirst/tree/v0.14.1) remains available.

**To update,** paste the installation sentence. Your files stay, and work already agreed goes on as it was written.

Earlier versions: [changelog](https://kaylit.github.io/nodfirst/changelog/).

---

# Help
<!-- section -->
Questions, and what to do when something goes wrong.

---

# Frequently asked questions

## Do I need to know how to code?
No. You need to know what you want, read a few lines, and try the result. Nobody who does not write code has yet used this version alone: if you do, [tell us how it went](https://github.com/kaylit/nodfirst/issues).

## My tool already has a plan mode. Why this?
Use it: it is the best way to build. A plan says what will be done **now**. It does not try to break into the result, and ten plans do not add up to a description of what the app does today. NodFirst adds those two things. If you do not need them, plan mode is enough.

## What does it cost in tokens?
More than asking your agent alone. **Measured** on the same small prototype in Codex: plan mode with a safety review, 1.2 million tokens; NodFirst 0.13, 7.8 million. Version 0.15 was cut down for this reason: our **estimate**, not yet measured, is one and a half to two times plan mode for a first version with its safety check, and close to it for small changes. To spend less: a new chat for each piece of work, exact requests, and `/nf-safe` when it matters, not every time.

## Is the web always searched?
For technologies, versions, services, security, prices, laws and limits: yes, with source and date. For changing a text or a colour: no. It is a rule for the agent, not a lock: if a statement has no source, ask *"Search for it now and tell me the source and the date."*

## Can I change tool, or use two?
Yes. The files are the same for every tool.

## In which language?
Talk in yours. The documents of your project are in the language you choose at the start; the kit is in English.

## Is my data safe?
NodFirst sends nothing anywhere and has no account. Your AI tool does read the files of the folder: its own terms apply.

## Is NodFirst finished?
No. It is a young project by one person. [Status of the kit](#status-of-the-kit) says what has really been tried.

---

# Something went wrong

| What you see | What to do |
|---|---|
| You do not know where you are | `/nf` |
| The agent builds before your yes, or adds something you did not ask for | "Stop. Undo that, tell me what you were going to change, and wait." |
| "NodFirst: nothing was saved" | the check found something: let the agent fix the cause. If a harmless line looks like a secret, the message says how to mark it |
| "NodFirst checks not found", or you moved the folder | "Turn on the NodFirst checks here" |
| The agent writes `Behaviour: unchanged` every time | "Compare `project/behaviour.md` with the last changes", or `/nf-docs` |
| The description says one thing and the app does another | "Which one is right?" is yours to answer; the agent aligns the other |
| The safety report says "Read only" or "Partly" | allow it to start the copy, or try with another tool; accept it only if you know what stays open |
| It wants to use your real database or your live site | "Stop. Only on a copy, with invented data." |
| A version, a price, a law or a security choice has no source | "Search for it now and tell me the source and the date" |
| It says "the tests pass" and shows nothing | "Show me the command and its result" |
| Words you do not understand | "Explain it in everyday words, and say what it changes for the people who use the app" |
| The commands do not appear | open a new chat; in Codex type the whole name, for example `$nf-safe`; otherwise "Install the NodFirst commands for this tool" |
| In Grok Build a question appears with nothing above it | do not accept: "Write it as a normal message" (its question window can hide the text) |
| It is stuck for many minutes | "Are you stuck? Stop the servers you started and run the tests once." |
| It reads or prints a password | stop, change that password, and say so |

> **Your part:** when in doubt, stop the agent and ask it to explain. A pause costs nothing.
