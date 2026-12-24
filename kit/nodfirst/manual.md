# NodFirst manual

**Version:** 0.12.0 · NodFirst, a Spec-Driven Development kit · works with any AI coding agent that can read and edit files in a folder.

This manual assumes **no technical knowledge**. Where a technical word is unavoidable, it is explained the first time, and every word is in the [Glossary](#glossary).

| You want to… | Start here |
|---|---|
| understand what NodFirst is | [What NodFirst is](#what-nodfirst-is) |
| start now | [Your first ten minutes](#your-first-ten-minutes) |
| do one thing: approve, change your mind, fix something | the **Guides**, starting with [Start a new project](#start-a-new-project) |
| understand why it works this way | the **Concepts**, starting with [The cycle](#the-cycle) |
| know what a command does | [Commands](#commands) |
| look up a word, a file or a version | **Look up**, starting with [The cycle on one page](#the-cycle-on-one-page) |
| solve a problem | [Frequently asked questions](#frequently-asked-questions) and [Something went wrong](#something-went-wrong) |

> **Note:** Lost? Type `/nf` in your tool. It reads the project files and tells you where you are and what to type.

---

# Get started
<!-- section -->
What NodFirst is, what you need, and your first project.

---

# What NodFirst is

Building software with an AI agent without a plan is like asking a builder to build a house with no blueprint: the builder decides everything, and you find out at the end.

> **Note:** a one-minute video shows how it feels: [watch the demo](https://kaylit.github.io/nodfirst/#see-it-in-one-minute).

NodFirst works the other way round. The method is called **Spec-Driven Development** (SDD):

1. You say **what** you want and **why**. This is the *specification*, or *spec*.
2. The agent proposes **how** to build it. This is the *plan*.
3. The plan is cut into small steps. These are the *tasks*.
4. The agent does **one task at a time**, and proves each works with tests.
5. Another agent, in a fresh chat, **checks the result** against what you asked for.

**Nothing is built until you say "approved".** That is the heart of the method, and the reason for the name. For something large the agent stops after every step. **For something small it is quicker:** one page to approve, then the agent builds everything and you try it ([Three sizes](#say-what-you-want)).

![The NodFirst cycle: set up once with /nf-start or /nf-adopt; then for each feature /nf-idea, optional /nf-clarify and /nf-screens, /nf-plan, /nf-steps, /nf-check, /nf-build one step at a time, /nf-review in a new chat, close. You approve after every step. Small fix: /nf-fix. Lost: /nf.](../../media/nodfirst-cycle.svg)

| You | The agent |
|---|---|
| Say what you want, and why | Asks only what it needs, one question at a time, each with a suggested answer |
| Read five lines and decide | Writes every document, with five lines in everyday words at the top |
| Try the result, one step at a time, and say yes or no | Builds with tests, then has the work checked in a separate chat |

**Why this helps**
- The agent cannot silently decide things for you: every decision is written in a file you can read.
- If something is wrong, you find it in a short document, not in finished software.
- The work can be picked up again: by you after a break, by another person, or by another agent, because everything is in the files.

**What you never need to do:** write code, or judge technical choices alone. The agent explains every choice in plain words and recommends one. Now and then you may need to install a program or create an account: the agent tells you exactly what and how.

**Who it is for:** people who have an idea but do not write code (the *Guided* way of working, the default), developers working alone (*Solo*), and teams with reviewers (*Team*). See [Ways of working](#ways-of-working).

**Next:** [What you need](#what-you-need)

---

# What you need

1. **An AI coding tool.** A program where an AI can read the files of a project folder, create and change them, and run checks. For example Claude (desktop app or Claude Code), Grok Build (formerly Cursor), GitHub Copilot in agent mode, or OpenAI Codex. This manual calls it "your tool", and the AI inside it "the agent".
2. **A folder for your project** on your computer. It can be empty, or hold a project that already exists.
3. **The NodFirst kit:** a set of text files. Your agent downloads them and puts them in your folder.

Nothing else to start. If the agent needs a program installed, it tells you which one, in plain words, and stops until you have done it.

**Good habits from day one**
- **A new chat when the agent offers it** (at the end of a phase, or when the chat gets long), and always for `/nf-review`. The agent does not remember earlier chats: it re-reads the files, so nothing is lost.
- **Keep saved copies.** With Git the agent saves a copy at each approval ([Keep saved copies with Git](#keep-saved-copies-with-git)). Without Git, copy the project folder before every step.
- **Never paste passwords or keys into the chat.** The agent never needs to see them.

**Next:** [Install the kit and set up your tool](#install-the-kit-and-set-up-your-tool)

---

# Install the kit and set up your tool

## 1. Open the folder in your tool
Create a folder for your project (for example `book-club` in your Documents), or use the folder of a project that already exists.

Two common tools, described for someone who has never used them. Menus may change slightly over time.

**Claude (desktop app, Code tab)** — needs a paid Claude plan.
1. Download the Claude app from claude.ai for macOS or Windows, install it, open it and sign in.
2. Click the **Code** tab.
3. Under the box where you type, choose **Local** (so Claude works on files on your computer), then click the folder control next to it and pick your project folder.
4. For the permission mode choose **Manual**: Claude asks before every change and every command. It is the safest choice while you learn.
5. Paste the sentence of step 2 below and press Enter. For a new chat later: **+ New** in the sidebar.

Developers can use Claude Code in the terminal instead: install it, open the project folder in a terminal, type `claude`.

**Grok Build (formerly Cursor)** — has a free plan with limits.
1. Download the desktop app from cursor.com (it was renamed on 30 November 2026), install it, open it and sign in (you can create an account there).
2. **File → Open Folder**, and pick your project folder.
3. Open the Agent panel: **Cmd + I** on Mac, **Ctrl + I** on Windows.
4. Paste the sentence of step 2 below. For a new chat later: **Cmd + N** (Mac) or **Ctrl + N** (Windows) in the panel.

**Other tools** (GitHub Copilot in VS Code, OpenAI Codex and others): open the project folder, open the agent chat in *agent* mode (the mode that can edit files), and paste the same sentence.

## 2. Ask the agent to install the kit
Paste this in the chat:

```
Install NodFirst in this folder: read https://raw.githubusercontent.com/kaylit/nodfirst/main/INSTALL.md and follow it. Talk to me in my language.
```

The agent looks at your folder, says in a few lines what it will add and what stays as it is, and waits for your yes. Then it downloads the kit, puts it in place and offers the next step. It installs no program. Your tool may ask you to allow the download: that is normal.

**If your folder already has files,** they stay. When there is already an `AGENTS.md` or a `CLAUDE.md` (instructions other people or tools wrote for agents), the agent adds NodFirst's part and leaves the rest as it was. If a folder called `project` is already there for something else, it stops and tells you: NodFirst needs that name.

> **Stop the agent if:** it wants to delete or rewrite one of your files, or to install a program.

What it adds:
- `nodfirst/` belongs to the kit: rules, instructions, templates. You never edit it; an update replaces it.
- `project/` belongs to your project: its profile, your approvals, its business page, lessons, roadmap. Updates never change what is in it.
- `specs/` will hold one folder per feature; `docs/decisions/` the records of technical decisions.

**Check it yourself:** when the agent says it has finished, your folder holds `AGENTS.md`, `CLAUDE.md`, `nodfirst`, `project`, `specs` and `docs`. A small or local model may skip some and still say all is done. If one is missing, write: *Something is missing: do step 5 of INSTALL.md again.*

The full map is in [Where everything is](#where-everything-is).

## By hand, if you prefer
For an **empty** folder: on the NodFirst page on GitHub, click the green **Code** button, then **Download ZIP**, and open the downloaded file. Open the `kit` folder inside it and copy **everything in it** (`AGENTS.md`, `CLAUDE.md`, `nodfirst`, `project`, `specs`, `docs`) into your project folder. If your folder already holds files with those names, use the sentence above: copying by hand could replace them.

> **Note:** The commands NodFirst installs go into folders whose name starts with a dot (for example `.claude`). Your computer hides them, and that is normal. To see them on a Mac, press **Cmd + Shift + .** in Finder; on Windows, in File Explorer choose **View → Show → Hidden items**.

**Next:** [Your first ten minutes](#your-first-ten-minutes)

---

# Your first ten minutes

## 1. Write your first message
When the kit is in your folder, the agent offers to start: choose it, and say your idea in a few words. In a new chat, or if you copied the kit by hand, type this, with your own idea after it:

```
follow nodfirst/playbooks/init.md
A personal habit diary: I tick off a few habits each day and see how many days in a row I kept each one.
```

For a project that **already has code**, write `follow nodfirst/playbooks/adopt.md` instead ([Adopt a project that already has code](#adopt-a-project-that-already-has-code)).

The short commands do not exist yet, which is why this message names the file. At the end, the agent installs them for your tool, and from then on you type `/nf-idea` instead of the file name. (In Codex, commands start with `$`.)

## 2. Answer the questions
The first question is the most important: **what problem do you want to solve, and for whom?** Then: **in a month, what would tell you it was worth it?**, with a few examples to pick from, or "not sure yet". Then the agent asks how you want to work, looks up what your kind of business must or should do, and proposes choices you accept or correct. You can always answer "your suggestion" or "I don't know". The details are in [Start a new project](#start-a-new-project).

## 3. Approve the summary
The agent shows a summary, starting with what you may have taken for granted, and waits. When you approve, it writes the project files and installs the commands.

## 4. Then, for each thing you want to build
Type `/nf-idea` and your idea. The agent tells you whether it is small or not, and you choose.

**Something small** (most things): you answer a few questions, approve **one page**, and the agent builds it all. Then you try it and close it. If it touches something delicate, such as sign-in or people's data, a second agent checks that part first, in a new chat.

**Something larger** goes step by step:

| Step | You type | You decide |
|---|---|---|
| Say what you want | `/nf-idea` and your idea | Is this what I want? |
| How it will be built | `/nf-plan` | Costs, accounts, people's data: am I fine with them? |
| Small steps | `/nf-steps` | Does the list make sense? |
| A check of the documents | `/nf-check` | Nothing, unless it finds a problem |
| Building, one step at a time | `/nf-build` | Does this step work? |
| The independent check | `/nf-review`, in a new chat | Does it work when you try it? Then close the feature, or fix what was found |

Two optional steps, for unclear ideas and for screens, are in [The cycle on one page](#the-cycle-on-one-page). To try an idea first, ask for a sketch ([Say what you want](#say-what-you-want)).

## Four rules worth remembering
- **Nothing moves on without your yes.** If the agent goes ahead on its own, stop it.
- **A new chat when the agent offers it,** and always for `/nf-review`. The agent re-reads the files.
- **Never paste passwords or keys** into the chat.
- **When in doubt, ask:** "Explain this in everyday words and tell me what it means for me."

**Next:** [Tutorial: a habit diary](#tutorial-a-habit-diary)

---

# Tutorial: a habit diary

This is a real run, done on 4 December 2026 with kit 0.8.1, the Guided way of working and Claude Code. It follows one small product from the first message to the closed feature: a habit diary where people tick off their habits each day and look back at how it went. It took about three hours. What it cost is at the end.

Every quoted box below is what the agent really wrote. Your project will differ in the details, not in the steps. Where version 0.9.0 changed a step after this run, a note says how.

## 1. The first message
In a new chat, inside an empty project folder with the kit copied in, the owner typed this (in Italian; write in your own language):

```
follow nodfirst/playbooks/init.md
I want to build an app to keep a diary of my habits. Explain everything in simple words.
Before the spec, ask me about the goal, the people involved and the risks, one at a time,
with a few numbered options. Do not choose the technology for me: propose options with a reason.
```

The last two lines are optional: the kit already works this way. Writing them did no harm.

## 2. The questions about the goal and the risks
The agent asked what problem the app solves, for whom, and **how you will know it worked**. That last question is the one that makes you stop and think.

> **Your part:** answer with something you could notice in a month. Here: "a person creates a first habit within a few minutes and is still recording it two weeks later". If nothing comes to mind, answer "not sure yet": the agent asks again at the end.

Then the agent searched the web and wrote a one-page `project/business.md`. Three findings the owner had not thought of:
- **Safari may delete the diary** after about seven days without a visit, and changing phone loses it too. The owner chose a clear warning, no backup file.
- **Anyone holding the phone can read the habits**, which may be personal (health, medicines). Said in the warning.
- **The web address must be chosen before real people use the app:** a new address does not carry their diaries over.

> **Note:** when the agent picked the "web" set of checks, it said that some of them have not been proven on real projects yet. It is an honest notice, not a problem. From 0.9.0, in the Guided way of working, this is one line in the summary, and the agent tells you only when the work reaches such a part.

## 3. The spec
`/nf-idea` produced the spec. You read only the box at the top. (Today the agent first proposes a size, and a larger product like this one would be split into small features, each on one page.)

> People create habits (every day or chosen weekdays), mark them done with one tap, fix up to 7 days back, and see a monthly calendar per habit.
> Decided for you: names up to 60 characters and unique, at most 50 habits, no marks before a habit was created; deleting erases its history for good.
> Left out: accounts, reminders, backup, streaks, offline use, installation. Risk: a lost diary cannot be recovered.

> **Your part:** check the "Decided for you" line. Each item is a choice the agent made on your behalf; change any you disagree with before approving.

## 4. The plan and the steps
`/nf-plan` chose the lightest way that met the spec: plain web pages with no build step, free static hosting, data kept only in the browser. Its box names what costs you something: an account with the hosting provider, your name and contact in the privacy page, and a date by which a development tool must be updated.

`/nf-steps` split the work into 20 small steps, one screen at a time, then the final checks. The box explains why there are more than 12: seven screens.

## 5. The check of the documents
`/nf-check` reads spec, plan and steps together and looks for gaps. Here it ran **four times**: the first run found two critical problems, the second a medium one, the third and fourth only medium and low ones. After each run the agent proposed the fixes, the owner approved them, and the documents were approved again.

> **Stop the agent if:** it starts building after a change to the documents without a new check. In this run it caught itself: "the last check is older than the fixes".

This was the slowest part of the run: about half an hour, before any code. From 0.9.0, one run reports everything at once, the fixes it proposes are re-checked on their own without new approvals, and low findings never block.

## 6. Building
`/nf-build` builds one step at a time: it writes the tests first, makes them fail, writes the code, runs every check and saves a copy with Git. The first steps took a minute or two; later ones took 5 to 20 minutes, because every step re-ran all the tests written so far, in two browsers and at two screen widths. From 0.9.0, each step uses one browser and one width, and all of them run at the end of each phase.

Two moments needed the owner:
- **A security warning** in a development tool. The agent proposed the newer version already allowed by the plan. The owner accepted; the plan was approved again.
- **A step that seemed stuck** for many minutes. If no output moves for several minutes, interrupt and ask: "Are you stuck? Close the servers you started and run the tests once."

> **Your part:** at the end of each step, look at the screen it built. If you do not know how to open it, ask the agent.

## 7. Your own checks
One step is yours: trying the app by hand with the keyboard only, with VoiceOver, in real Safari, in light and dark theme, with text at 200% and "reduce motion" on. The agent wrote the list in `manual-checks.md`; the owner ticked each line. About half an hour. (From 0.11.0 the agent goes through these checks with you at the end of `/nf-review`, one at a time: *Try it yourself*.)

## 8. Changing your mind: not publishing
The last two steps would put the diary online. The owner decided not to publish, and wrote:

```
I do not want to publish the app. Propose a change request to remove the last two steps,
postponed until I decide to publish, and tell me which criteria stay unproven.
```

The agent never skips approved steps in silence: it proposed the change, the owner approved it, and what can only be checked on a live site was marked "deferred to publishing".

## 9. The independent check and closing
`/nf-review`, in a new chat, re-read everything and ran all the checks. Result: every requirement met, and one low finding (an invisible character pasted inside a name allows two names that look the same). The verdict was "partly verified" only because of the publishing checks the owner had deferred.

> **Your part:** accept or fix each finding. Here the owner accepted the low one: rare, harmless, and fixing it would have cost another full round. Then he closed the feature, and the agent proposed two lessons for `project/lessons.md`.

## What it cost

| | Habit diary |
|---|---|
| Time | 3 h 10 min: 40 min before any code, 2 h 15 min building, 15 min checking and closing |
| Your approvals | 8: three first approvals, five more after changes (mostly from the document checks) |
| Documents | about 13,700 words (you read the boxes, about 30 lines) |
| Code | about 1,300 lines of app, 2,700 lines of tests |
| Problems after building | 1, low |

The documents are long for an app this small. Version 0.9.0 answers with the small size: one file, with a word limit shown in each box.

## What to take away
- **Read the boxes, not the documents.** Every approval in this run was decided from the box.
- **The questions at the start pay off.** The three risks above would have surfaced only after release.
- **"Not now" is a valid answer.** Publishing was deferred with one message, and nothing was lost.

**Next:** [Start a new project](#start-a-new-project)

---

# Guides
<!-- section -->
Help for one task at a time. Each guide says when you need it, what the agent does and what you do, what to check, and when to stop the agent.

---

# Start a new project

**When:** your project folder holds only the kit, and you want to set NodFirst up. Command: [/nf-start](#nf-start).

| The agent | You |
|---|---|
| Says in one sentence what will happen | Read it |
| Asks its questions one at a time, each with a suggested answer, and tells you how many are left | Answer, or reply "your suggestion" or "I don't know" |
| Looks up what your kind of business must or should do | Accept or correct its proposals |
| Shows a summary and waits | Approve it, or say what to change |

## What it asks, in order
1. **Your goal:** what problem you want to solve and for whom; then how you will know it worked, asked as "In a month, what would tell you it was worth it?", with a few examples fitted to your goal. If nothing comes to mind, answer "not sure yet": it is written on your business page and asked again at the end of the first feature. Every later question starts from your answers. Then it restates your project to check it understood.
2. **How you want to work:** Guided, Solo or Team ([Ways of working](#ways-of-working)), and whether to keep saved copies with Git ([Keep saved copies with Git](#keep-saved-copies-with-git)).
3. **Your project:** who it is for, what is in the first version and what is not, which kind of project it is, which languages it speaks, how careful to be with personal data, how quality is checked, what it will cost over time, and who will look after it.
4. **Your business:** the agent searches the web for what your kind of business must or should do (laws on privacy and cookies, rights on images, details a business must show, risks and good practice), and writes it on one page, your [business page](#your-business-page). It asks only about what has no safe choice; the rest comes as a list of proposals, each with why it matters to you.
5. **Technology:** if you, or whoever will look after the product, already want a language, a framework or a hosting service, say so: the agent uses it, and warns you only where it causes a problem. If not, it researches the options later, in the plan.
6. **Your computer:** it checks that the programs the project needs are installed, and tells you what to install if not.

You may answer "I don't know" to any question: the agent then proposes a choice with its reason, for you to approve. The number of questions is not fixed: only what has no safe answer is asked; everything else comes as proposals you approve together.

> **Your part:** Specs and other documents are written in English unless you ask for another language; the agent always shows you this choice. The five lines you approve at the top of each document are always in your language, so a spec in English starts with a box in yours. To read whole documents in your language, choose it for the specs too.

## Which kind of project?
NodFirst has **modules**: extra rules for each kind of project (websites, phone apps, AI features, automations…). The agent proposes the ones that fit, and you confirm. Most products need two. If a module has not been fully proven on real projects, the agent says so (in the Guided way of working, in one line of the summary), and tells you again when the work reaches a part that was never tried, with the extra check it adds. If you decline one, it tells you which checks you lose. See [Modules](#modules).

## Postponing the business research
For a quick prototype, or a project whose business you know well, you can postpone the research. Your business page then keeps only your goal, and the agent reminds you before the first feature with personal data or payments, and before the product goes online.

## Before you approve
- Can you read the summary and recognise your project?
- Does the business page name the risks of your business, including those you had not thought of?
- Is the way of working right for you?
- Is there **one single check** (one command) that will test everything? It may still say "TBD" until the project is built; that is normal.
- Are the exceptions to the standard rules written, with a reason? (for example "this library has no screens, so accessibility does not apply")
- Do the open decisions say *when* they will be decided?

## What you get
The project profile (`project/profile.md`), the record of your approvals (`project/approvals.md`), your business page (`project/business.md`), the roadmap (`project/roadmap.md`: the features in order; if your first version fits one screen, expect **one** feature, because each feature is a full round of approvals), the behaviour page (`project/behaviour.md`: what your product does, empty for now), and the short commands for your tool.

> **Stop the agent if:** it chooses a technology, a paid service or an account for you without asking, or writes files before you approved the summary.

**Next:** [Say what you want](#say-what-you-want)

---

# Adopt a project that already has code

**When:** your project already exists, and you want to continue it with NodFirst. Command: [/nf-adopt](#nf-adopt).

```
follow nodfirst/playbooks/adopt.md
Our booking website. Next we want to add online payments.
```

The agent reads the existing project **without changing it**, asks only what it cannot see in the code (starting from your goal), and writes:
- the project profile, with the commands it found to install, run and test the project. It offers to run the tests once, so you know where you start; if you say no, the profile says the starting point is unknown, and you are reminded before the first change to tested code;
- a "current behaviour" spec (`specs/000-current-behaviour/`): what the product does today, and which parts are covered by tests;
- a list of risks (parts without tests, security concerns, outdated components), each with a suggested first step, saved in your roadmap under Follow-ups: first an app with no automatic tests or a project with no single check, then the business research if you postponed it;
- your [business page](#your-business-page), as in a new project. If people already use your product and it takes payments or personal data, do the research now: you can postpone it, but the agent tells you what stays unchecked and puts it high on your roadmap.

**Several repositories.** If each app has its own Git repository, the agent asks where saved copies go: usually, the code of each step in the repository of the app it changes, and NodFirst's documents in a repository of their own in the main folder (the agent can create it, leaving the apps out).

**Your habits stay.** The agent reads how you name branches, versions and saved copies, and proposes to go on the same way. A check that already fails today (for example old style errors) is written down with its number: from then on the agent must add no new ones.

You approve, and from then on new features follow the normal cycle. A new spec that changes something the product already does says so, citing the current-behaviour spec.

## Changing what the product already does
The current-behaviour spec is a map at a large scale; details are added where you work. Before writing a change, the agent reads the code and tests of that part and tells you how it works today and where it saw it (for a small feature, on the page you approve).

- **One behaviour:** `/nf-fix Guests may request 5 songs instead of 3.`
- **A bigger change:** `/nf-idea Change how the queue is reordered.`
- **Something the map does not list**, but you know exists: say where you see it. `/nf-idea Mode B on 000: hosts can duplicate an event (Events page, "Duplicate" button).` The agent finds it in the code, describes it, and adds it to the map with your approval; then you change it as above.

> **Not yet proven:** `/nf-adopt` has been used once, on a live product with three apps; the changes of 0.9.1 come from that run. Note anything that goes wrong in `project/lessons.md`.

**Next:** [Say what you want](#say-what-you-want)

---

# Say what you want

**When:** you want a new feature. A *feature* is one thing the product does: "sign in", "add an item to the list", "export a report". Command: [/nf-idea](#nf-idea).

## Four ways to start
- **A short idea:** `/nf-idea Users can save a recipe and mark it as a favourite. Not included: sharing, comments.` The agent asks only questions that would change the spec, at most five, then writes it. If your idea only changes one thing the product already does, it tells you that [a small fix](#make-a-small-fix) is enough.
- **Material you already have** (notes, a brief, screenshots, a design link): `/nf-idea Mode C. Material: brief.docx, notes.txt, screens/home.png`. The agent keeps your words, shows where each sentence went, describes each image back to you for confirmation, and tells you what it could not place. See [Give the agent your material](#give-the-agent-your-material).
- **A change to an existing spec** (Mode B): `/nf-idea Mode B on 001: 1. The password must be at least 12 characters, not 8. 2. Remove the "remember me" option.` See [Change your mind](#change-your-mind).
- **A prototype you tried and want to keep** (Mode D): `/nf-idea from sketch 002`. Every shortcut the prototype took becomes a criterion to fix.

## Three sizes
Before writing, the agent proposes a size, with the reason in one line. You choose.

| Size | When | What you get |
|---|---|---|
| **Small** | it fits one page and at most six steps, also in a product people already use | one page, `feature.md`, and one approval. The agent builds every step, then you try it |
| **Standard** | anything larger; and always taking payments, a new way to sign in, a new role, or moving stored data in a way that could lose it | spec, plan and tasks, as below, with an approval for each |
| **Sketch** | you want to try an idea first | one short file, `sketch.md`: the idea to test, how you will know, the shortcuts taken. One approval, then the agent builds it, labelled "prototype, not verified" |

**Small does not mean careless.** The size says how much there is to do; how *delicate* it is decides the checks. If a small feature touches sign-in, accounts, permissions, personal data, money, deleting data or something open to anyone, the page says so, those parts always have automatic tests, and `/nf-review` checks them in a new chat before you try the result. On security, people's data, costs and anything that cannot be undone, the agent always asks you.

**How a small feature goes**
1. `/nf-idea` and your idea. The agent proposes the size and asks a few questions, only those that change the result.
2. You read the page: what changes, a sketch of the screen, the choices, the steps. You approve once.
3. The agent builds everything. It stops only if something does not work, the page turns out wrong, or it needs you. Want to look at every step? Say "stop after every step".
4. If it touches something delicate, `/nf-review` in a new chat.
5. You try it, with at most five steps to follow, and close it.

If it turns out larger than expected, the agent stops and offers to split it or to go on step by step; what is built stays.

When you have tried a sketch, tell the agent how it went (for example by ticking the trial list it gave you): it writes the result in the file. A sketch never closes a feature, and it is not ready for use: do not put it online or enter real people's data in it. When the idea works, Mode D turns it into a real feature. A *small feature* is not a [small fix](#make-a-small-fix): a fix changes one thing the product already does; a small feature adds something new.

> **Not yet proven:** the small size was rewritten in 0.12.0 and has not been used on a real project yet; the sketch has been used once.

## What you get
For the standard size, `specs/001-name/spec.md`, status *Draft*, with (a small feature has only its page, with the criteria in place of the requirements):
- **What you are approving** at the top: five lines in everyday words. Start there ([Approve something](#approve-something)).
- **User stories** ("As a … I want … so that …").
- **Requirements** (R1, R2…): what must happen. Each says MUST (obligatory), SHOULD (recommended) or MAY (optional).
- **Acceptance criteria** (AC1…): concrete examples that prove a requirement ("If the password has 11 characters, the message says…").
- **Out of scope**, **Open questions**, **Security and privacy**, and **Impact on existing specs** if the feature changes an earlier one.

The new feature becomes the **active feature**, so the next commands know which one you mean.

## Before you approve
- Read the user stories. Is that what you want?
- Read each requirement: does a normal person understand it? Could two people read it differently?
- For each MUST requirement ask: "Which acceptance criterion would fail if we removed this requirement?" If there is none, the requirement is not really checked.
- Look at the numbers (limits, times, lengths). Do all places that mention the same number agree?
- Check the edge cases: empty, too long, wrong kind of input, no internet, a stranger trying to see someone else's data.
- Is anything you did **not** ask for in the spec? Remove it.
- No open question may remain when you approve.

A spec for a small library needed four rounds of corrections in a real run. That is normal: gaps are found by reading carefully.

## When the spec is unclear: clarify
If the spec has open questions, you wrote it yourself, or you feel the agent guessed, type [/nf-clarify](#nf-clarify). The agent lists the doubts (vague words, contradictions, missing cases) by priority and asks **one question at a time**, with options and a recommendation. You get the same spec, updated, with three lists: *Changes*, *Interpretations*, *Still open*. When no sentence can be read two ways, tell the agent "the spec is clarified". *Clarified* is not *approved*: approve the spec as usual before the plan. If you wrote the spec in your own format, `/nf-clarify` first asks you to run `/nf-idea` in Mode C.

> **Not yet proven:** `/nf-clarify` and Mode C have not yet been used on a real project.

> **Stop the agent if:** it adds features you did not ask for, or asks you to approve a spec that still has open questions.

**Next:** [Approve something](#approve-something), or for features with screens, [Design the screens](#design-the-screens)

---

# Give the agent your material

**When:** you have notes, pictures or design files that describe what you want.

| Material | Good for | Tips |
|---|---|---|
| **Words** (notes, a brief, your own spec) | intent, rules, tone | Write like you speak. Say what must never happen. Give numbers (how many, how long). |
| **Images** (screenshots, photos of sketches, exported screens, PDFs) | what screens look like | One screen per image, clear names (`signin.png`), say what each is. |
| **Design-tool links or files** (Figma and similar) | appearance, styles, flows | Many agents cannot open them. If yours cannot, **export** the screens as images or PDF and copy the colour and font values. |
| **A running product** | patterns to keep | Say what to keep and what to fix. |

**Say what each item is worth:** *follow it* (the agent matches it) or *inspiration* (the agent borrows ideas). If you say nothing, the agent asks.

> **Your part:** before attaching a file, remove or change the data of real people in it (names, emails, phone numbers, health, bank details). If the agent finds some, it says so and offers invented data or codes in the files it writes, and never puts real data in tests or saved copies. It cannot undo what it has already read: that has reached the AI service.

**What the agent does with it**
- It lists every item and tells you what it **read** from it ("a blue button labelled 'Sign in'"). You confirm or correct.
- It never pretends to have read a link it could not open.
- **Behaviour comes from the spec, appearance from the pictures.** A picture shows a screen, not a rule: "the button is there" does not say who may press it or how many times. Those become questions.
- **Conflicts are asked, never decided silently.** If you have not said otherwise, this order wins: what you say in the chat, then the spec, then pictures and design files, then the design system, then written taste, then inspiration.

> **Example:** A good first description:
>
> ```
> Product: <one sentence>
> Who uses it: <people and what they want>
> What it must do (first version): <list>
> What it must NOT do / out of scope: <list>
> Important numbers: <limits, times, sizes>
> Languages: <…>
> What is sensitive: <personal data, money, health…>
> Material: <files and links, each with "follow it" or "inspiration">
> ```

**Next:** [Say what you want](#say-what-you-want)

---

# Design the screens

**When:** the feature has screens, and you want to see and decide what people will see before anything is built. This step is optional, and a small feature does not have it: its screens are described in the first part of `feature.md`. Command: [/nf-screens](#nf-screens).

```
/nf-screens Screens: sign in, create account, "something went wrong". Material: design/signin.png (follow it), Figma link for the other screens (inspiration: colours and mood only).
```

**What you get:** `specs/001-name/design.md` with the **sources** you gave and what the agent *read* from each image; the flows; the screens; a table of **states** (empty, loading, error, offline…); every message people will read, with what it must say; accessibility notes; and **conflicts and gaps** (for example: the picture shows no error screen, so the agent *proposed* one, marked "proposed").

**Before you approve**
- Does each screen match your material? Is the agent's reading of your images correct?
- Does each message say the right thing?
- Is every state there, including what the screen shows while a warning blocks part of it?
- Does any screen show something the spec does not describe? The spec wins on behaviour.

## The design system, once per project
Before the first feature with screens, the agent can create the **design system**: the shared colours, fonts, spacing and buttons. Command: [/nf-style](#nf-style).

```
/nf-style Direction: calm and clear, light and dark mode. Brand colour #2F5D8A (follow it). Material: brand/logo.png
```

The agent **calculates** the contrast of every text colour, so text stays readable by people with low vision, and marks each value *given* (from your material) or *proposed*.

> **Not yet proven:** `/nf-screens` has been used on one real project; `/nf-style` not yet.

**Next:** [Approve something](#approve-something)

---

# Approve something

**When:** the agent has finished a step and asks for your approval: a spec, a design, a plan, a list of tasks, or one finished task.

![How an approval works: the agent writes a draft and stops; you read the five lines at the top; you choose Approve, Change something or Explain more; on Approve the agent records your name and the date and offers the next step as a choice.](../../media/nodfirst-approval.svg)

| The agent | You |
|---|---|
| Writes the document, shows the five lines and a link to the file, then stops | Read the five lines; open the file if you want more |
| Lists the choices it made for you, and its open questions | Answer them, or correct a choice |
| Records your approval in `project/approvals.md` | Choose **Approve**, or write it; in Claude Code, confirm the line |

## 1. Read the box first
Every document starts with **What you are approving**: at most five lines, in your language. They say what changes for the people who use the product, what the agent decided for you, what is left out, and the risks. Often they are enough to decide. In the Guided way of working the box holds only what you can judge; technical choices take one line that says where they are. Read the rest of the document only when something in the box surprises you: the rest is mainly for the agent and the checks.

**The file is always linked.** Before every question about a document or a finished task, the agent links the files it is asking about. Tools that can show a file beside the chat may open it too. If the link does not open, its text is the path: find the file there in your project folder.

> **Example:** From the spec of BuddySplit, a small product built with NodFirst:
> - One screen: add the housemates, record expenses and see at once who owes whom, with the fewest possible payments.
> - Decisions taken for you: leftover cents go one each to the first people of the expense; at most 12 people and 500 expenses.
> - Not in this version: unequal splits, other currencies, sharing between phones.

## 2. Read the report
Every report in the chat is **at most five lines**; say "show me the details" for more. When there is more to tell you, it comes in this order:
1. **Interpretations**, the most important part: every place where your words could be read two ways, and the reading the agent chose. If you disagree, say so now: later it costs more.
2. **Open questions and gaps:** what is still unclear. Answer them.
3. **What was not done or not checked.** A good report says this honestly.

## 3. Ask yourself three things
- **Is it what I want?** A line about something you never asked for is a reason to say no.
- **Did it choose for me?** Read the interpretations.
- **Money, accounts, people's data?** Anything that costs money, needs an account or touches personal data must be named. If it is not clear, ask "What does this mean for me?"

## 4. Answer
Questions and approvals come as choices, the suggested one first: buttons when your tool has them, otherwise a question in bold at the end of the message with one numbered option per line (answer with the number). In Grok Build they are always numbered: its question window can hide the text the agent wrote before it. The next step is offered the same way ("Move on to the plan?"): choose it, and the agent starts it; you do not need to type commands. You can always write your own answer instead.
- **Approve** (for example "Approve the spec"). The agent adds a line with your name (from your profile) and today's date to the record of your approvals, `project/approvals.md`, and saves a copy if you use Git. **In Claude Code the tool then asks you to confirm that line:** say yes only if it is the approval you just gave. You can also write it yourself: `Approved. Anna Rossi, 2026-12-01.` Then the agent stops and offers the next step.
- **Change something.** Say what, in your own words. Before approval the agent simply edits the draft. After approval it first proposes the change and what it affects, and waits for your yes ([Change your mind](#change-your-mind)).
- **Explain more.** It explains in everyday words, then asks again.

> **Your part:** Approving does not mean "this is perfect". It means "I understand it and I accept it". Only you can approve.

> **Stop the agent if:** the tool asks you to confirm an approval you did not give (refuse it), it marks something approved by itself, starts the next step without your choice, or asks you to approve a document that still has open questions.

**Next:** [Review the plan](#review-the-plan)

---

# Review the plan

**When:** the spec is approved, and the agent has to decide how to build it. Command: [/nf-plan](#nf-plan).

**What happens.** The agent first lists what it needs to decide, and waits. If you chose a technology when you started the project, it uses it. Otherwise it searches the web for the current options that fit your goal and proposes **the lightest way to build** that meets your needs first. Then it asks **one decision at a time**, with options, the sources it checked and a recommendation, in plain words. In the Guided way of working, technical choices you cannot judge (a programming language version, a test tool) come together, one line of reason each, and you approve them together; anything with a cost, an account or an effect people will see is asked on its own.

**It never chooses for you.** If you do not know, say "Recommend one and explain the consequences", then decide.

**What you get:** `specs/001-name/plan.md`, and for lasting decisions a short **decision record** in `docs/decisions/`. If the feature has screens and you skipped their design, the plan shows a simple sketch of each.

**Solved problems get known solutions.** For dates and time zones, sign-in and passwords, encryption, sync or payments, the plan uses a well-known, maintained solution and says in one line what it guarantees, never something home-made. It also states which updates of development tools are allowed without asking you again.

**Before you approve**
- For every decision, can you say in one sentence what was chosen and why?
- Costs and commitments: is there anything you would pay for, or cannot undo? (hosting, accounts, licences)
- What happens to people's data? Where is it stored, for how long, who can read it?
- Versions, prices and limits come with a source and a date.
- "How will this be tested?" has a real answer.

> **Stop the agent if:** it picks a paid service or creates an account without asking, or states a version, a price or a limit without saying where and when it checked it.

**Next:** [Build, one step at a time](#build-one-step-at-a-time)

---

# Build, one step at a time

A small feature is built in one run ([How a small feature goes](#say-what-you-want)); this page is for the others.

**When:** the plan is approved. Three commands follow each other: [/nf-steps](#nf-steps), [/nf-check](#nf-check) and [/nf-build](#nf-build).

## 1. The tasks
`/nf-steps` cuts the plan into small steps.
- Each task fits in one sentence. A feature with one screen usually needs about a dozen tasks. Above 12 (or 20 for any feature) the agent looks again and merges tasks that split one piece of work, or tells you why. The number is a signal, not a target: a task that bundles unrelated checks to stay under it should be split.
- Every acceptance criterion has a task that tests it; the agent shows this check in its report.
- Tasks that need **you** (create an account, buy a domain) are marked "Requires human action" and placed before they are needed.
- The last task is a **final check** of the whole feature.
- Each task says whether its test comes **first** (rules on data, money or security, calculations such as dates, and fixes) or **with the code** (layout, colours, texts), and its weight: light, normal or heavy. For a light task the agent may tell you that a faster, cheaper setting of your tool is enough.

## 2. The check of the documents
`/nf-check`, after approving the tasks, is **required** before the first task: `/nf-build` stops and asks for it if it is missing. It is a read-only check that spec, plan and tasks agree with each other and with the rules. It writes `analysis.md` with findings by severity: **Critical** (something unspecified or untested), **High** (a requirement not properly proven, or documents that contradict each other), lower levels for wording. One run reports everything at once. If you accept the fixes it proposes, they are applied and re-checked on their own, without a full new run or new approvals. Low findings never block. Start building only when no Critical or High finding is left, or you have accepted them knowingly.

## 3. Building
`/nf-build` builds the next task (or a named one: `/nf-build T5`). It reads only the parts of the documents the task needs. At the end of each phase, and after about three tasks, it offers a new chat: say yes. In a long chat even a short answer is expensive, and the work is in the files, so nothing is lost.

The agent writes the tests (first, when the task says so, and shows them failing), writes the smallest change that makes them pass, runs the single check, and reports in **at most five lines**: what works now, the checks with the number of tests passed, anything you must do or decide, and deviations (or "none"). The details are in the saved copy; ask "show me the details" to see them.

A task that is built waits for you: it is marked `[?]`, and becomes `[x]` only when you accept it. You choose: accept and build the next one, accept and stop, or change something; in Solo and Team also build the rest of the phase in one run. A task needs no line in the record of approvals.

**How to check, without reading code**
- Does it say the checks passed, and how many tests?
- Is every deviation explained? Did the agent add anything you did not ask for?
- In the Guided way of working: **one task at a time**, even if you ask for more. The agent does the next task only, and offers the Solo way of working if you want longer runs.

**When the agent stops.** If a task cannot be done because the spec or plan is wrong, a program is missing, or **you change your mind** about something already approved, the agent stops and proposes a **change request**: what changes and why, which documents, tasks and tests it touches, and which approvals you will give again. It edits nothing approved until you accept. That is good behaviour: you decide.

Browser tests run on one browser and one screen size at each task, and on all of them at the end of each phase: this keeps each task to a few minutes. If a task seems stuck for several minutes, ask the agent; it should stop a test run that takes too long and tell you.

> **Stop the agent if:** it says "done" without showing the check result, runs several tasks in a row in the Guided way of working, or lowers a version or skips a check "to continue".

**Next:** [Check and close a feature](#check-and-close-a-feature)

---

# Check and close a feature

**When:** all tasks are done. Command: [/nf-review](#nf-review), in a **new chat**, ideally with a different model or tool. A small feature needs it only for its delicate parts; without any, go straight to [Try it yourself](#try-it-yourself).

**Why.** The agent that wrote the code should not be the only one to say it is right. `/nf-review` reads only the files and the code, runs the checks itself, and answers for each requirement: *met*, *partial*, *missing*, *contradicts* or *untested*. It also looks for things **nobody asked for**, reviews security and privacy, and lists the checks only a person can do (for example "open the app on your phone and try to sign in with a wrong password"). See [Independent verification](#independent-verification).

**What you get:** `verification.md` with a verdict:
- *not verified*: at least one serious problem (Critical or High: a security hole, lost data, missing behaviour, or people blocked, given a wrong result or misled about it);
- *partly verified*: no serious problem found, but you have not yet answered every line of *Try it yourself* (below);
- *verified*: no serious problem, and you have tried the product. Checks that need the published product (for example the speed on a phone network) are listed apart, "at release": if you have not published yet, the verdict reads *verified; release checks deferred*.

Each problem says in one line who could meet it in normal use and how likely, so you can judge it without reading code.

## Try it yourself
At the end of the check the agent offers to try the product with you. It opens it, or tells you how, and gives you a few steps, one at a time (at most ten for a normal feature, plus any check that needs a person, such as a real phone). For each you answer **yes**, **no** or **not now**.

> **Example:**
> - Add "Anna" twice. The second time you should see a warning, and only one Anna in the list. *Yes.*
> - Record an expense of €10 split three ways. The three shares should add up to exactly €10. *No: I see 9.99.*
> - Close the page and open it again. People and expenses should still be there. *Not now.*

A "no" becomes a problem to fix, in your words. A "not now" stays open: you can answer later, or accept it when you close. When every line has an answer, the agent updates the verdict; no new check is needed.

> **Used once,** on a real product (0.11).

## Fix or close

**What you do.** You decide.
- **Fix:** the problems become new tasks or spec changes, and `/nf-review` runs again in a new chat.
- **Close:** you close the feature knowingly, naming each problem you accept, why, and what will be done later: `/nf-review close accept F3: the time is shown in UTC, fix it in the next feature`. The agent writes your decision in the file, updates `project/behaviour.md` (what the product does today), puts each follow-up in the **Follow-ups** list of the roadmap, and never changes the verdict to fit your decision. The feature is finished when you close it, even when it is *verified*.

**When to stop.** Each new run tends to find rarer cases. When only medium and minor problems are left, the agent says that closing with them accepted is a reasonable choice; you decide.

**Stopping early.** You may verify before all tasks are done: the agent asks, and the verification says it is partial. If you then close the feature, the open tasks become follow-ups or a later feature, and `project/behaviour.md` lists only what was actually built.

## After closing: online
With Git, the agent then offers to bring the work into the main line (or to open a review request) and to add a version number, the way your project does it. It does only what you choose.

Some things can be checked only when the product goes online: a script to run first, a setting, a look at the real site. They are listed *at release*. Tell the agent "I am putting it online": it goes through them with you, one at a time and in the right order. `/nf` reminds you of those still open.

> **Stop the agent if:** it changes the verdict to make closing easier, or answers a *Try it yourself* line in your place.

**Next:** [Change your mind](#change-your-mind)

---

# Change your mind

**When:** you want something different from what you approved. Changes are normal.

For a small feature, just say what you want: the agent shows what would change on the page, and goes on when you accept.

**The rule: change the document first, then everything after it.** If you change your mind while the agent is building, just say so: it stops and proposes a **change request** first, and nothing approved is edited until you accept it.

1. Revise the spec: `/nf-idea Mode B on 001: …`, one numbered change per point, mentioning the IDs ("R5", "AC3").
2. The agent returns **Changes**, **Interpretations** and **Downstream impact**: which parts of the plan and tasks now disagree.
3. Approve the spec again, then revise the plan and the tasks the same way, then run `/nf-check`.
4. Only then is the code changed.

IDs never change: a removed requirement stays listed as *Withdrawn*, and new ones get new numbers at the end.

**Extending a feature** (002 adds to 001): write a new spec. It lists its impact on 001.

**Next:** [Make a small fix](#make-a-small-fix)

---

# Make a small fix

**When:** a bug, or a small change to **one behaviour** that touches no stored data structure, public interface, sign-in or personal data. Command: [/nf-fix](#nf-fix).

```
/nf-fix When a list is empty, the "Share" button still appears. It should be hidden.
```

1. The agent first checks that the change is really small. If it is not, it recommends the full cycle.
2. It writes a short spec (goal, criteria, the test) and waits for your approval.
3. It writes a test that fails, fixes the problem, runs the checks and reports.
4. When you accept the report, the fix is done. If it changed what the product does, the agent also updates `project/behaviour.md`.

If the fix touched security (input checks, access, secrets, personal data), the agent asks you to run `/nf-review` in a new chat first; you then close it with `/nf-review close`. If in doubt, use the full cycle.

**Next:** [Keep saved copies with Git](#keep-saved-copies-with-git)

---

# Keep saved copies with Git

**Git** is a tool that keeps a history of your project: every saved copy (a *commit*) can be looked at or restored later. NodFirst uses it so that every approved step is saved.

- In the **Guided** way of working the agent proposes Git while setting up the project. If you agree, it saves a copy each time you approve something (for example "spec 002 approved"). It **never sends anything online** unless you ask; in Claude Code the tool also asks you to confirm.
- To go back, ask: "Show me the saved copies of the last week", then "Bring the project back to the copy called *spec 002 approved*". The agent explains what will be lost before doing it, and waits for your yes.
- If Git is not installed, the agent tells you how to install it. You can also work without it and copy the project folder before every step.
- **Each feature has its own branch,** a separate line of work: the main one stays as it was until you close the feature and choose to bring it in. Names, messages and version numbers follow the habits of your project.
- **Each saved copy says what changed,** in words anyone can read; its last line (`NodFirst: T2, feature 001`) tells the agent which step it was.
- In the **Team** way of working Git is required, with one review request per feature.

**Next:** [Update NodFirst](#update-nodfirst)

---

# Update NodFirst

**When:** a new version of NodFirst is out ([What's new](#whats-new)).

1. Paste the same sentence you used to install:
   ```
   Install NodFirst in this folder: read https://raw.githubusercontent.com/kaylit/nodfirst/main/INSTALL.md and follow it. Talk to me in my language.
   ```
   The agent sees that NodFirst is already there, says what it will replace, and waits for your yes. It replaces the `nodfirst/` folder and NodFirst's part of `AGENTS.md`; what is in `project/`, `specs/` and `docs/` is yours and stays.
2. Then it offers `/nf-start update`: it checks what changed, proposes additions to your profile (never removals), drafts any new project file the version adds (for example your business page) for you to approve, and refreshes the commands of your tool. Features in progress continue where they are.

**By hand:** replace the `nodfirst/` folder with the new one; in `AGENTS.md`, replace only the part between the lines `BEGIN:nodfirst` and `END:nodfirst`, if the new `nodfirst/CHANGES.md` says so; then type `/nf-start update`.

**Lessons.** Whenever you correct the agent for a reason that could happen again, it proposes a line for `project/lessons.md` (date, what happened, cause, rule added); when you close a feature, it proposes up to three. You choose which to keep. If a lesson is general, it can improve NodFirst itself: open an issue or a pull request in the NodFirst repository.

**Exceptions.** If a rule of NodFirst does not fit your project, the agent records an exception in `project/profile.md` with the reason, and you approve it. The rules themselves are never edited in a project.

**Next:** [The cycle](#the-cycle)

---
# Concepts
<!-- section -->
Why NodFirst works the way it does. Read these when you want to understand, not when you need to act.

---

# The cycle

A **small** feature takes a short road: one page, one approval, building, your trial ([Say what you want](#say-what-you-want)). A **standard** one goes through all the steps below. Each step writes a file and ends with your approval.

```
specify → (clarify) → (design) → plan → tasks → analyze → implement (task by task) → verify → close
```

Steps in brackets are optional. Before the first feature, the project is set up once with `/nf-start` (or `/nf-adopt` for a project that already has code).

| Step | What it produces | In one sentence |
|---|---|---|
| Specify | `spec.md` | What you want and why, without technology |
| Clarify *(optional)* | the same spec, clearer | No sentence left that can be read two ways |
| Design *(optional, screens)* | `design.md` | What people will see |
| Plan | `plan.md` | How it will be built, one decision at a time |
| Tasks | `tasks.md` | Small, ordered steps that can each be checked |
| Analyze | `analysis.md` | A read-only check that the documents agree; required before building |
| Implement | the code and its tests | One task at a time; tests first for rules, calculations and fixes |
| Verify | `verification.md` | An independent check of the result, in a new chat |
| Close | your decision in `verification.md` | The feature is finished, with any problem left accepted knowingly |

**Two tracks.**
- The **full track** (all the steps) is for any new feature, a change to stored data, to a public interface, or anything about security.
- The **light track** ([Make a small fix](#make-a-small-fix)) is for a bug or a change to one behaviour: a short spec, your approval, the fix, a short report. When in doubt, use the full track.

**Three sizes** of a full-track feature ([Say what you want](#say-what-you-want)): *small* puts everything on one page, `feature.md`, with one approval, and is built in one run; *standard* follows the table above; *sketch* is a prototype to try an idea, with one approval and no checks of the documents, labelled "not verified" until it becomes a real feature.

**The active feature.** `/nf-idea` makes the new feature the *active feature* in `project/profile.md`, so the next commands know which one you mean.

**If files disagree,** this order wins: the rules of NodFirst (with your project's exceptions), then the spec, the design, the plan, the tasks, and last the code. The agent stops and asks when they conflict.

`/nf` can be used at any moment: it reads the files and says where the feature stands and what comes next. It changes nothing.

**Next:** [Ways of working](#ways-of-working)

---

# Ways of working

At the start, NodFirst asks how you want to work. You can change it later.

![Three ways of working. Guided: you do not write code; everyday words, one question at a time, one task then stop. Solo: a developer alone; technical words, up to three questions at once, several tasks if asked. Team: several reviewers; approvals by role, a branch and a review per feature. In all three, every step waits for approval.](../../media/nodfirst-ways-of-working.svg)

| | **Guided** | **Solo** | **Team** |
|---|---|---|---|
| For whom | you do not write code | you are a developer working alone | several people review the work |
| How the agent talks | everyday words, one question at a time | technical, up to three questions at once | technical, up to three questions at once |
| Documents | short; sections that do not apply say only "N/A" and why; reports of five lines, in everyday words | shorter still; reports of five lines, technical | as Solo |
| Approvals | you approve each step | you approve each step; small fixes in one go | each step approved by the right person (for example product approves the spec, engineering the plan) |
| Building (standard size; a small feature is built in one run in all three) | one task, then stop, even if you ask for more (the agent offers Solo instead) | several tasks in a row if you ask | one review request per feature |
| Saved copies (Git) | the agent saves a copy at each approval | as you like | required |

The approvals never disappear: the ways of working change how much you read and how often you are asked, not whether you are asked. **Guided** is the default.

**Next:** [Approvals and change requests](#approvals-and-change-requests)

---

# Approvals and change requests

**Only you approve.** Approval is explicit: a word, a click on "Approve", never silence. When you approve, the agent adds one line to `project/approvals.md` (date, what, your name) and changes the status of the document, nothing else. A document without a line there is not approved. Lines are never changed or removed, so the page is also the history of your decisions.

**A confirmation the agent cannot skip.** In Claude Code, the tool itself asks you before that page is edited, so you notice if the agent tries to approve something in your place: refuse. It is a strong signal, not a lock: a program run in the terminal could still write the file, and `/nf` warns you about a document marked approved without a line. In other tools (Grok Build, Copilot, Codex) the rule is written in the agent's instructions, and there is no confirmation by the tool.

**What you are approving.** Every spec, design, plan and tasks file proposed for approval starts with at most five lines in everyday words: what changes for the people who use the product, what the agent decided for you, what is left out, and the risks. You can approve from that box alone; the rest of the document is mainly for the agent and the checks. How to read it: [Approve something](#approve-something).

**Interpretations.** Whenever your words could be read in two ways, the agent says which reading it chose. It never decides silently: no feature, licence, setting or tool that nobody named.

**Change requests.** An approved document is never edited first, not even when you change your mind. The agent first proposes the change: what changes and why, what it removes or makes unnecessary, which documents, tasks and tests it touches, and which approvals you will give again. It edits only after you accept. This keeps every approved document true to what you approved.

**Two lighter cases** need your yes but no new approval: fixes that the check of the documents proposed, applied exactly as proposed and then re-checked; and a newer version of a development tool, within the rule the plan sets, to fix a known security problem. Each is written in the document's change log with your name and the date.

**After an approval** the agent offers the next step as a choice; you never have to remember a command. How to do it: [Change your mind](#change-your-mind).

**Next:** [Your business page](#your-business-page)

---

# Your business page

`project/business.md` is one page about your project as a business, not as code. The agent writes it when the project is set up, and reads it at every new feature and every verification.

It holds:
- **your goal:** the problem, for whom, and how you will know it worked;
- **the people involved:** who uses the product, and who else it affects (your clients, visitors, suppliers, authorities);
- **risks and obligations,** found by a web search on your kind of business and your country, each with why it matters to you, the choice the agent proposes, the source and the date. They come in three groups: *law*, *business-critical*, *good practice*;
- **running it:** what it costs every month or year, who looks after it after release, and how your data leaves if you change supplier.

**Why it exists.** People take some things for granted until they are missing. For example, for a site that replaces an old one: keeping the old page addresses working so search rankings are not lost; the rights on reused photos and fonts; cookie consent for maps and embedded fonts; the details a business site must show by law. The business page makes the agent ask.

**Confirm with an expert.** The agent is not a lawyer. Legal items where a mistake costs money or rights are marked "confirm with an expert".

**Written to be shared.** The page is short and written for someone outside the project: a client, an accountant, a lawyer.

**Postponed or old.** You can postpone the research for a prototype; the agent reminds you before the first feature with personal data or payments, and before the product goes online. Laws change: when the research is more than a year old, `/nf` suggests refreshing it with `/nf-start update`.

**Next:** [Tests and quality, in plain words](#tests-and-quality-in-plain-words)

---

# Tests and quality, in plain words

**A test** is a small program that checks one behaviour, for example "an empty name is refused". NodFirst asks for tests for every rule and every important flow. For rules on data, money or security, for calculations such as dates, and for fixes, the test is written **before** the code and shown failing first; for layout, colours and texts it may come with the code. A test that cannot fail proves nothing. Each test carries the number of the criterion it proves (AC3). In a small feature, what is easy to see may be proven by your own trial instead of a test; rules on data, money or security always have one.

**Tests stay away from real data.** A test that writes to a database refuses to start unless it is a test one. Keep a separate one for tests, and never let your project's local settings point to the real one.

**One single check.** All the automatic checks of your project (tests, style, known security problems in the components used) run with **one command**, written in your profile. A task is finished only when that command passes. You never need to run it yourself: the agent runs it and tells you the result, with the number of tests.

**What only a person can check** (a real phone, a screen reader, an account in a store) is never pretended: it goes in the verification under "Needs a human", with steps you can follow.

**Features that use AI.** An AI's answers change from one run to the next, so ordinary tests are not enough. The code around the AI is tested normally, and the AI's answers are checked with an **evaluation set**: a fixed list of example questions with the expected answers, and a minimum score. Running it costs money, so you decide how often.

**Current facts, never from memory.** Versions, standards, laws, prices, service limits and the formats of other tools are looked up when they are used, with the source and the date. Ask "Where did you check this, and when?" whenever one is missing.

**Next:** [Independent verification](#independent-verification)

---

# Independent verification

The agent that wrote the code should not be the only one to say it is right. So, at the end of a feature, `/nf-review` runs **in a new chat**, ideally with another model or tool. For a small feature it looks only at the delicate parts; if there are none, the tests and your own trial are enough, unless you ask for it. It reads only the files and the code, never the chat in which the code was written.

**What it does**
- Runs all the checks itself.
- For each requirement says *met*, *partial*, *missing*, *contradicts* or *untested*.
- Looks for things **nobody asked for** in the code.
- Reviews security and privacy, and tries a few inputs meant to break each security rule.
- Lists what needs a person, as steps you can follow: *Try it yourself*, which the agent goes through with you, and *at release*, which waits for the published product.

**Problems by their effect on people.** Each problem is rated by what it means for the people who use the product (Critical, High, Medium, Low), and says in one line who could meet it in normal use and how likely. A wrong colour is not High; lost data is.

**Its verdict cannot be bent.** When you close a feature with problems left, your decision is written next to the verdict; the verdict itself never changes to fit it.

**After closing.** The agent updates `project/behaviour.md`, one page with what the product does today, and puts every problem you accepted in the **Follow-ups** list of the roadmap. How to do it: [Check and close a feature](#check-and-close-a-feature).

**Next:** [The project's memory](#the-projects-memory)

---

# The project's memory

The agent remembers nothing between chats. Everything it needs is in files, so you, another person or another agent can pick the work up at any moment.

![Where everything lives: nodfirst/ is the kit, replaced on update; project/ holds your profile, business page, roadmap, behaviour page and lessons; specs/ holds one folder per feature; docs/decisions/ holds the records of technical decisions.](../../media/nodfirst-files.svg)

| File | What it remembers |
|---|---|
| `project/profile.md` | Your project in short: the active feature, the way of working, the scope, the technology, the single check command, exceptions, open decisions |
| `project/approvals.md` | What you approved or closed, and when |
| `project/business.md` | Your goal and the risks of your business ([Your business page](#your-business-page)) |
| `project/roadmap.md` | The features in order, and the follow-ups left from verifications |
| `project/behaviour.md` | What the product does today, one line per rule, updated at every closing |
| `project/lessons.md` | What went wrong and the rule added so it does not happen again |
| `specs/001-name/` | Everything about one feature: spec, design, plan, tasks, analysis, verification (a small feature: `feature.md`; a sketch: `sketch.md`) |
| `docs/decisions/` | Lasting technical decisions, with what else was considered |

**Who writes what:** the agent writes every file; you approve. You write only your idea, your material, your answers and your approvals.

**Next:** [Modules](#modules)

---

# Modules

NodFirst has general rules for every project, and **modules**: extra rules for one kind of project. A module adds checks; it never removes one.

![The NodFirst rules are the same for every project; modules add rules for one kind of project: web, backend, mobile, desktop, library, AI features, automations and data.](../../media/nodfirst-modules.svg)

When you set up the project, the agent proposes the modules that fit, and you confirm. **Several at once are normal:** a web app with accounts needs `web` and `backend`; a phone app with a server needs `mobile` and `backend`; a chatbot on a website needs `web` and `ai`; a scheduled report needs `data` and `automation`. The chosen modules are listed in your profile, and the agent reads them in every step.

**Modules point to current sources.** No module chooses a technology for you, and each is checked against current sources when it is used: the agent looks for newer versions, standards and laws in its area. A module is a starting point, not the last word.

**Not yet proven.** Each module says how far it has been used. If one has not been fully proven, the agent tells you so and asks whether to continue (in the Guided way of working, one line in the set-up summary, approved with it; later it speaks up when the work reaches an untried part). You can say yes: its rules are an informed starting point, some checks need you, and you are asked to note in `project/lessons.md` whatever turns out wrong. If you decline a module, the agent tells you which checks you lose, and keeps those topics in your business page.

**Accounts and consoles** (app stores, cloud services, certificates) are always created by you: the task list marks them "Requires human action". Checks that need a real phone or computer are done by you too, and the agent tells you exactly what to try.

**If your kind of project has no module** (for example a game or a device), the agent uses the general rules and tells you what it could not check.

## web — websites and web apps
For anything used in a browser. It adds: support for the browsers and screen sizes you choose, accessibility (people with disabilities can use it), privacy and cookie rules where EU users are involved, security of forms and of what the browser stores, speed targets, and safe delivery. *Partly proven, on two projects and two trial runs.*

## backend — the behind-the-scenes part
For services that store data, apply rules and talk to other services. It adds: checks on every request on the trusted side, safe handling of stored data and its changes, limits that protect the service, logs without personal data, backups and their restore. *Used once, not yet reviewed line by line.*

## mobile — phone and tablet apps
For apps on iPhone, Android or both. It adds: tests on the oldest supported systems, permissions asked only when needed, working without connection where promised, store rules. Some checks need a real phone: the agent asks you to run the app and report. *Not yet proven.*

## desktop — programs installed on a computer
For Windows, macOS or Linux applications. It adds: the least permissions possible, safe updates, signing and installers, tests on each system. Store and signing accounts are always yours to create. *Not yet proven.*

## library — reusable code for other programmers
For a package other code uses. It adds: the public interface as a contract, fixed error messages, documentation that is tested, versioning that tells users when something breaks. Screens and accessibility do not apply, and this is written as an exception. *Proven, on a sandbox project.*

## ai — features that use AI models
For chat, summaries, answers from documents, classification, agents that use tools. It adds: the AI's answers are treated as untrusted, hidden instructions in data are expected, an agent gets the least freedom that works, costs have limits, people are told when they talk with an AI where the law requires it, and answers are checked with an evaluation set ([Tests and quality, in plain words](#tests-and-quality-in-plain-words)). *New in 0.8, not yet proven.*

## automation — connecting existing services
For workflows started by a schedule or an event, webhooks, syncing apps, scripts; in code or in tools such as n8n or Make. It adds: failures are never silent, running twice is safe, incoming calls are verified, and passwords and keys never go in files. A workflow built in a tool is delivered as **the file you import into the tool**, a short setup guide and test cases. You create the connections to your accounts yourself. Each time it writes the file, the agent first checks the tool's current documentation for the version you use; it may ask which version you have. *Partly proven: an n8n file made this way was imported and worked (0.10.2).*

## data — data and reports
For imports, cleaning, spreadsheets, reports and dashboards. It adds: every input is checked before use, rules on data run as checks, every figure has a written definition, results can be reproduced, and every report shows the date of its data. *New in 0.8, not yet proven.*

> **Note:** *For developers.* A module has rules, typical quality gates, and checklists for specify, design, plan and tasks; the files are in `nodfirst/modules/`. A new module starts not yet proven, written from current guidance with its sources; the first real project of that kind reviews it.

**Next:** [Commands](#commands)

---
# Commands
<!-- section -->
Every command, in plain words. After `/nf-start` or `/nf-adopt` your tool knows them: type the command, then your words after it. In Codex, type `$` instead of `/`. In a tool without commands, write "follow `nodfirst/playbooks/<name>.md`" instead.

| Command | What it does |
|---|---|
| [`/nf-start`](#nf-start) | Sets up a new project (and `update` after a new version) |
| [`/nf-adopt`](#nf-adopt) | Sets up a project that already has code |
| [`/nf`](#nf) | Where are we, and what now? |
| [`/nf-idea`](#nf-idea) | Writes or changes what a feature must do |
| [`/nf-clarify`](#nf-clarify) | Removes doubts from a spec |
| [`/nf-style`](#nf-style) | Colours, fonts and components, once per project |
| [`/nf-screens`](#nf-screens) | The screens of a feature |
| [`/nf-plan`](#nf-plan) | How the feature will be built |
| [`/nf-steps`](#nf-steps) | The work in small steps |
| [`/nf-check`](#nf-check) | Checks that the documents agree |
| [`/nf-build`](#nf-build) | Builds the next step |
| [`/nf-review`](#nf-review) | The independent check, and closing a feature |
| [`/nf-fix`](#nf-fix) | A small fix |

Each command follows its instruction file in `nodfirst/playbooks/`: that file is written for the agent; these pages are written for you.

---

# /nf-start

**What it does.** Sets up NodFirst in a new project: your goal, your business page, the way of working, saved copies, the project profile, and the short commands for your tool.

**When.** Once, at the start, in a folder that holds only the kit. The very first time the commands do not exist yet, so write `follow nodfirst/playbooks/init.md` instead.

**What you type**
```
/nf-start A personal habit diary on my phone, no account.
/nf-start update
```
The second form is for after a new version of NodFirst ([Update NodFirst](#update-nodfirst)).

**What you get.** `project/profile.md`, `project/approvals.md`, `project/business.md`, `project/roadmap.md`, `project/behaviour.md`, `project/lessons.md`, the folders `specs/` and `docs/decisions/`, and the commands for your tool.

**Before you approve.** You recognise your project in the summary; the business page names the risks of your business; the way of working is right; there is one single check command (or "TBD" until the project is built); exceptions have reasons; open decisions say when they will be decided.

**Guide:** [Start a new project](#start-a-new-project) · **For the agent:** [`init.md`](playbooks/init.md)

---

# /nf-adopt

**What it does.** Sets up NodFirst in a project that already has code, without changing the code.

**When.** Once, instead of `/nf-start`, when the project already exists.

**What you type**
```
/nf-adopt Our booking website. Next we want to add online payments.
```

**What you get.** The project profile with the commands it found, a spec of what the product does today (`specs/000-current-behaviour/`), a list of risks with a suggested first step for each, your business page, the roadmap and the commands for your tool.

**Before you approve.** The description of what the product does today is right; the risks make sense; the checks the project can pass today are separated from those it should reach later.

**Guide:** [Adopt a project that already has code](#adopt-a-project-that-already-has-code) · **For the agent:** [`adopt.md`](playbooks/adopt.md)

---

# /nf

**What it does.** Reads the project files and tells you, in a few lines, where you are, what is waiting for you, and the next step, offered as a choice. It changes nothing until you choose.

**When.** Any time: after a break, when you are unsure, or simply by asking "Where are we?".

**What you type**
```
/nf
```

**What you get.** Where you are in one sentence; what is waiting for you (decisions, approvals, actions outside the computer); the next step as a choice (with its command, for reference), and whether to start a new chat; warnings, for example a document changed after you approved it, changes to the code made outside a task, or business research that is postponed or more than a year old.

**For the agent:** [`next.md`](playbooks/next.md)

---

# /nf-idea

**What it does.** Turns your idea into a spec: who uses the feature, what must happen, what must not, and how we will know it works. It also changes an existing spec, or turns your own material into a spec.

**When.** At the start of every feature, and whenever you change your mind about one.

**What you type**
```
/nf-idea Users can save a recipe and mark it as a favourite. Not included: sharing.
/nf-idea Mode B on 001: 1. The password must be at least 12 characters, not 8.
/nf-idea Mode C. Material: brief.docx, notes.txt, screens/home.png
```
Mode A (a new idea) is the default; Mode B revises a spec; Mode C starts from material you wrote or collected; Mode D (`from sketch NNN`) turns a prototype into a feature. The agent first proposes a size: small, standard or sketch. For a small one it goes on to build after your one approval.

**What you get.** For the standard size, `specs/NNN-name/spec.md` (small: the page `feature.md`; sketch: `sketch.md`) with the five-line box, user stories, requirements (R1…), acceptance criteria (AC1…), out of scope, security and privacy, and open questions.

**Before you approve.** It is what you want; each requirement is clear and proven by a criterion; numbers agree; edge cases are covered; nothing you did not ask for; no open question left.

**Guide:** [Say what you want](#say-what-you-want) · **For the agent:** [`specify.md`](playbooks/specify.md), [`small.md`](playbooks/small.md)

---

# /nf-clarify

**What it does.** Finds the sentences of a spec that could be read two ways, and asks you about them one at a time, with options and a recommendation.

**When.** Optional: the spec has open questions, you wrote it yourself, or you feel the agent guessed.

**What you type**
```
/nf-clarify
```

**What you get.** The same spec, updated, with *Changes*, *Interpretations* and *Still open*. When nothing can be read two ways, say "the spec is clarified". Then approve the spec as usual. A spec you wrote in your own format goes through `/nf-idea` Mode C first.

**Guide:** [Say what you want](#say-what-you-want) · **For the agent:** [`clarify.md`](playbooks/clarify.md)

> **Not yet proven:** not yet used on a real project.

---

# /nf-style

**What it does.** Creates the design system of the project: colours, fonts, spacing, buttons and other components, with the contrast of every text colour calculated.

**When.** Once, before the first feature with screens. Optional.

**What you type**
```
/nf-style Direction: calm and clear, light and dark mode. Brand colour #2F5D8A (follow it). Material: brand/logo.png
```

**What you get.** `project/design-system.md`, with each value marked *given* (from your material) or *proposed*.

**Guide:** [Design the screens](#design-the-screens) · **For the agent:** [`design-system.md`](playbooks/design-system.md)

> **Not yet proven:** not yet used on a real project.

---

# /nf-screens

**What it does.** Describes the screens of a feature: flows, screens, states (empty, loading, error…), the messages people read, accessibility, and any conflict between your material and the spec.

**When.** Optional, after the spec, for features with screens.

**What you type**
```
/nf-screens Screens: sign in, create account. Material: design/signin.png (follow it), Figma link (inspiration).
```

**What you get.** `specs/NNN-name/design.md`.

**Before you approve.** Each screen matches your material; the agent read your images correctly; each message says the right thing; every state is there; nothing the spec does not allow.

**Guide:** [Design the screens](#design-the-screens) · **For the agent:** [`design.md`](playbooks/design.md)

---

# /nf-plan

**What it does.** Decides how the feature will be built, one decision at a time, with options, sources and a recommendation. It uses your chosen technology if you have one; otherwise it researches the current options and proposes the lightest first.

**When.** After the spec (and the design, if any) is approved.

**What you type**
```
/nf-plan
```

**What you get.** `specs/NNN-name/plan.md`, and decision records in `docs/decisions/` for lasting choices. A small feature does not need this command.

**Before you approve.** Every decision explained in one sentence; costs, accounts and anything you cannot undo named; where people's data is kept and for how long; versions and prices with source and date; how it will be tested.

**Guide:** [Review the plan](#review-the-plan) · **For the agent:** [`plan.md`](playbooks/plan.md)

---

# /nf-steps

**What it does.** Cuts the plan into small, ordered steps, each with its tests; each step says whether its test comes first (rules, calculations, fixes) or with the code, and how heavy it is. A small feature does not need this command: its steps are on its page.

**When.** After the plan is approved.

**What you type**
```
/nf-steps
```

**What you get.** `specs/NNN-name/tasks.md`: about a dozen tasks for a feature with one screen; the ones that need you marked "Requires human action"; a final check as the last task.

**Before you approve.** Each task fits in one sentence; every criterion is tested; what needs you (accounts, costs) is named in the box.

**Guide:** [Build, one step at a time](#build-one-step-at-a-time) · **For the agent:** [`tasks.md`](playbooks/tasks.md)

---

# /nf-check

**What it does.** Reads spec, plan and tasks without changing them, and reports where they disagree with each other or with the rules.

**When.** After the tasks are approved. Required before the first task.

**What you type**
```
/nf-check
```

**What you get.** `specs/NNN-name/analysis.md`, with findings by severity and a verdict: ready to build, or not yet.

**What you do.** Accept the fixes it proposes (they are applied and re-checked on their own) or have them changed, until no Critical or High finding is left, or you accept them knowingly. Low findings never block. A small feature and a sketch do not need it.

**Guide:** [Build, one step at a time](#build-one-step-at-a-time) · **For the agent:** [`analyze.md`](playbooks/analyze.md)

---

# /nf-build

**What it does.** Builds one task: its tests (first and shown failing, when the task says so); then the smallest change that makes them pass; then the single check of the whole project. It reads only the parts of the documents the task needs. For a small feature it builds all the steps, or goes on from where it stopped.

**When.** After the analysis (a sketch and a small feature need only their approval).

**What you type**
```
/nf-build
/nf-build T5
```

**What you get.** The code and its tests, the task marked `[?]` (built, waiting for your yes), and a report of at most five lines: what works now, the checks with the number of tests, what you must do, deviations.

**Before you accept.** The checks passed, with the number of tests; every deviation is explained; nothing was added that you did not ask for.

**Guide:** [Build, one step at a time](#build-one-step-at-a-time) · **For the agent:** [`implement.md`](playbooks/implement.md)

---

# /nf-review

**What it does.** Checks the finished feature independently against the spec, the plan and the rules, and then lets you close it.

**When.** After the last task, **in a new chat**, ideally with another model or tool; for a small feature, only when it touches something delicate, or when you want it. Then again after fixes, always in a new chat.

**What you type**
```
/nf-review
/nf-review close accept F3: the time is shown in UTC, fix it in the next feature
```

**What you get.** `specs/NNN-name/verification.md` with a verdict (*not verified*, *partly verified*, *verified*, or *verified; release checks deferred*), every problem with who could meet it and how likely, and the steps for you to try, one at a time (*Try it yourself*); checks that wait for the published product are listed apart (*at release*). When you close, your decision is added, `project/behaviour.md` is updated, and accepted problems become follow-ups in the roadmap.

**Guide:** [Check and close a feature](#check-and-close-a-feature) · **For the agent:** [`verify.md`](playbooks/verify.md)

---

# /nf-fix

**What it does.** The light track: a bug fix or a small change to one behaviour, with a short spec, your approval, a failing test, the fix and a short report.

**When.** The change touches no stored data structure, public interface, sign-in or personal data. Otherwise, the full cycle.

**What you type**
```
/nf-fix When a list is empty, the "Share" button still appears. It should be hidden.
```

**What you get.** A short spec to approve, then the fix with its test, and a report. A fix that touches security also gets an independent `/nf-review`.

**Guide:** [Make a small fix](#make-a-small-fix) · **For the agent:** [`fix.md`](playbooks/fix.md)

---
# Look up
<!-- section -->
Pages to look things up: the cycle on one page, words, files, the status of each part, examples and versions.

---

# The cycle on one page

Keep this page at hand. Each row is one step: what to type, and what to check before you say yes. Lost? Type `/nf`. Every document you approve starts with **What you are approving**: read it first.

| Step | What you type | Before you say yes | New chat? |
|---|---|---|---|
| Set up (once) | `/nf-start <a few lines>`, or `/nf-adopt` if the code exists | you recognise your project · the business risks are named · the way of working is right · one command for all checks (or TBD until the project is built) · exceptions written with reasons · open decisions have a time |  |
| Specify | `/nf-idea <idea>` | the box matches what you want · stories are what you want · each requirement understandable and testable · each MUST proven by a criterion · numbers consistent · edge cases covered · out of scope clear · no open questions · impact on earlier specs listed |  |
| Clarify *(optional)* | `/nf-clarify` | every doubt answered by you · nothing decided in your place |  |
| Design *(optional, screens)* | `/nf-screens <screens, material>` | the box is right · matches your material · the agent's reading of images confirmed · each message says the right thing · states complete · conflicts and gaps decided · nothing the spec does not allow |  |
| Plan | `/nf-plan` | the box names every decision taken for you · your chosen stack is used, or the options were researched with sources and dates · every decision explained and recorded · covers every requirement, nothing extra · data and privacy clear · costs and commitments known · testing described · versions fixed |  |
| Tasks | `/nf-steps` | the box names what needs you (accounts, costs) · small · every criterion tested · your own actions marked · final check last |  |
| Analyze | `/nf-check` | no Critical or High finding left, or accepted by you knowingly |  |
| Implement | `/nf-build` (next task) | five-line report: what works now · checks passed, with the number of tests · what you must do · deviations explained · nothing unrequested added | at the end of each phase, and after about three tasks (the agent offers it) |
| Verify | `/nf-review` | nothing to approve: read the verdict, then answer the *Try it yourself* steps | yes |
| Close | `/nf-review close accept F3: <reason>` | `/nf-review` run in a new chat · verdict *verified*, or every problem left accepted by you with a reason and a follow-up · the *Try it yourself* steps answered, or accepted the same way |  |
| Small fix | `/nf-fix <what is wrong>` | the short spec says what you want and names the test · then, the report: the test failed first and passes now |  |
| **Small feature** | `/nf-idea <idea>`; then choices, no other command | the page says what you want, and what was decided for you · the delicate parts are named · costs, accounts and data are clear · nothing you did not ask for · then try it: at most five steps | only for `/nf-review`, if it has delicate parts |
| Going online | "I am putting it online" | each *at release* line done, in order |  |
| Sketch | `/nf-idea <idea to try>`, choose "sketch", then `/nf-build` | the idea to test and how you will know are clear · the shortcuts are listed · at the end, say how it went: the agent writes the result | |

---

# Glossary

- **Acceptance criterion (AC):** a concrete example that shows a requirement works.
- **Agent:** the AI that reads files, writes files and runs checks for you.
- **Approval:** your explicit "approved", written or chosen from the options. Only you give it.
- **Approvals record** (`project/approvals.md`): one line for each thing you approved or closed; a document without a line is not approved.
- **Backend:** the part of a product users do not see: stores data, applies rules, talks to other services.
- **Behaviour page** (`project/behaviour.md`): one page with what the product does today, one line per requirement; updated every time a feature or fix is closed.
- **Branch:** in Git, a separate line of work that is merged when it is ready.
- **Business page** (`project/business.md`): your goal, the people involved, the legal and business risks with their sources, running costs; written at `/nf-start` or `/nf-adopt`, read at every new feature.
- **Change request:** what the agent proposes when an approved document must change (it is wrong, or you changed your mind): what changes, what it touches, which approvals you give again. Nothing approved is edited until you accept it.
- **Chosen stack:** the language, framework or hosting you or your team already want; recorded in the profile, and used by the plan instead of researching alternatives.
- **Commit:** in Git, a saved copy of the project.
- **Constitution:** the core rules of NodFirst, the same in every project (`nodfirst/constitution.md`).
- **Contrast:** the difference in brightness between text and its background; low contrast is hard to read.
- **Decision record:** a short note saying what was decided, why, and what else was considered.
- **Design system:** the shared rules for how everything looks and behaves.
- **Evaluation set:** for features that use AI, a fixed list of example questions with the answers expected, and a minimum score; it checks that the AI still behaves after every change.
- **Feature:** one thing the product does; has its own folder under `specs/`.
- **Follow-up:** something left for later when you close a feature (an accepted problem, a check, an open task); listed under Follow-ups in the roadmap.
- **Gate:** a condition that must be met: an approval, or a quality check.
- **Git:** a tool that keeps the history of a project, so any saved copy can be restored.
- **Interpretation:** a choice the agent made where your text could be read in two ways.
- **Light track:** a short route for small fixes (`/nf-fix`).
- **Mode A / B / C / D:** new spec / revise a spec / adopt material you wrote or collected / turn a sketch into a feature.
- **Module:** extra rules for one kind of project (web, mobile, AI features, automations…).
- **Plan:** how the feature will be built.
- **Playbook:** the instructions file the agent follows for one step.
- **Profile (project):** `project/profile.md`, the description of your project and how you work.
- **Pull request:** in Git hosting services, a request to review and merge a branch.
- **Quality checks:** automatic checks (style, correctness, tests) that run with one command.
- **Requirement (R):** something the product must (MUST), should (SHOULD) or may (MAY) do. In a small feature, the acceptance criteria play this role.
- **Shortcut:** in a sketch, a corner cut on purpose (for example "data is lost when the page closes"); each becomes a criterion if the sketch becomes a feature.
- **Sensitive area:** a delicate part of the product (sign-in, permissions, personal data, money, deleting data, anything open to anyone): it always gets automatic tests and an independent check.
- **Size:** how much paperwork a feature gets: *small* (one page, `feature.md`, one approval), *standard* (spec, plan, tasks) or *sketch* (a prototype to try an idea).
- **Sketch:** a quick prototype to test an idea; labelled "not verified" until it becomes a real feature.
- **Spec:** the written description of a feature.
- **Task:** one small step of the work.
- **Test:** a small program that checks one behaviour.
- **Traceability:** the chain requirement → criterion → plan → task → test.
- **Try it yourself:** the steps you do on the real product at the end of `/nf-review`, answering yes, no or not now.
- **Verification:** the independent check of the finished code against the spec.
- **Way of working (working profile):** Guided, Solo or Team: how much the agent explains and how often it stops.
- **What you are approving:** the five lines at the top of every document you approve; they say what changes for users, what the agent decided for you, what is left out and the risks.

---

# Where everything is

```
AGENTS.md                short rules every agent reads first
CLAUDE.md                points to AGENTS.md (for tools that read CLAUDE.md)
nodfirst/                THE KIT – replaced on update, never edited
  VERSION                kit version
  CHANGES.md             what each version asks a project to do when updating
  constitution.md        core rules C1–C14, ways of working, the cycle
  manual.md              this manual
  playbooks/             one instruction file per step
  templates/             empty forms: spec, plan, tasks, design, small feature, sketch
  modules/               extra rules by kind of project
  adapters/              command files for coding tools, and the confirmation rules for Claude Code
project/                 YOUR PROJECT – never touched by updates
  approvals.md           what you approved or closed, and when
  profile.md             active feature, way of working, scope, commands, quality checks, exceptions
  business.md            goal, people involved, legal and business risks, running costs
  roadmap.md             features in order, and follow-ups
  behaviour.md           what the product does today, one line per requirement
  lessons.md             what went wrong and which rule was added
  design-system.md       colours, fonts, components (created when needed)
specs/001-name/          spec.md · design.md · plan.md · tasks.md · analysis.md · verification.md · design/ (images)
                         (small: feature.md, and verification.md if it has delicate parts; sketch: sketch.md)
docs/decisions/          decision records
```

**Who writes what:** the agent writes every file; you approve. You write only your idea, your material, your answers and your approvals.

**If files disagree, this order wins:** the constitution (with your profile's exceptions), then the spec, the design, the plan, the tasks, and last the code. The agent stops and asks when they conflict.

---

# Status of the kit

NodFirst says honestly what has been used for real. "Not yet used" does not mean "does not work": it means nobody has tried it on a real project yet.

| Part | State |
|---|---|
| `/nf-start` interview and profile, `/nf-idea` (Modes A and B), `/nf-plan`, `/nf-steps`, `/nf-check`, `/nf-build` | proven on two projects before the first release, used on two more after it |
| Working profile Solo, Git checkpoints, command files for Grok Build (formerly Cursor) | used on two real projects |
| `/nf-screens`, `/nf-review` (with its re-run rule), closing a feature after `/nf-review` | used on two real projects and two trial runs (closing six times, once after a partial verification) |
| Working profile Guided, command files for Claude Code, "What you are approving" box, `project/behaviour.md` | used three times, in trial runs by the maintainer (the last one: the habit diary, 0.8.1); not yet used by a non-technical person |
| `/nf` with its drift warning | used twice, in trial runs |
| Working profile Team, command files for other tools | new in 0.1, not yet used |
| `/nf-fix` | used once |
| `/nf-start update` | used several times on one project |
| `/nf-adopt` | used once (a live product with three apps and three repositories) |
| Several Git repositories, Baseline in the profile, Follow-ups from adoption, research by default for a live product | used once, on one feature across three repositories |
| Reading the code before changing what an adopted product does; adding missing behaviour to the current-behaviour spec | new in 0.9.2, used once |
| Five-line reports, change requests before edits, the Guided stop rule, severity by impact in `/nf-review`, grouped tasks, Follow-ups in the roadmap, lightest stack first | new in 0.4, used once (BuddySplit rerun) |
| Say each thing once in plan and tasks, likelihood line and when-to-close hint in `/nf-review`, analysis required, grouped test strategy, default tests written once in tasks | new in 0.5 and 0.6, used once (habit diary) |
| Goal first, business research and `project/business.md`, no fixed number of questions in `/nf-start` | new in 0.7, used once (habit diary) |
| Numbered choices for questions and approvals, chosen stack in the profile | new in 0.8, used once (habit diary): choices were missed as plain text, fixed in 0.9 |
| The small size as one page, one approval and one run; sensitive areas; branches, messages and version tags as the project does them; going online after closing; no new problems compared with the starting point; tests that refuse real data | new in 0.12, not yet used |
| The sketch, `/nf-idea` Mode D, reading only what a task needs, test runs on one configuration, re-check after fixes, checks open now and at release, personal data in your material, question tools named in the command files | new in 0.9, partly used |
| Reading big files by searching, no re-reading, quiet test and install runs | new in 0.10.3, not yet used |
| The confirmation on the approvals record in Claude Code | tried once, in a test folder, with edits accepted automatically: it asked, and a refusal wrote nothing |
| Installing and updating with one sentence, the approvals record in a whole feature, tasks built and accepted as two states, *Try it yourself*, closing that reads only what it needs | used on one real feature (0.11.0 and 0.11.1) |
| A link to the files before every approval; questions as text in Grok Build | new in 0.11.1 and 0.11.2, not yet used |
| `/nf-idea` Mode C, `/nf-clarify`, `/nf-style` | written, not yet used |
| Module `library` | proven (on a sandbox project) |
| Module `web` | partly proven, on two projects and two trial runs |
| Module `backend` | used twice, not yet reviewed line by line |
| Modules `mobile`, `desktop` | written from standard practice, not yet used |
| Module `automation` | partly proven: an n8n workflow file imported and working, on one sketch |
| Modules `ai`, `data` | new in 0.8, written from current guidance, not yet used |

Every "not yet used" part improves with its first real use: note what you find in `project/lessons.md`.

---

# Worked examples

The `examples/` folder of the NodFirst repository holds real documents. Each is also on the documentation site.

**BuddySplit: a whole small product, in the Guided way of working.** A page where flatmates split shared expenses, built from `/nf-start` to the closed feature in under an hour and a half: one feature, twelve tasks, two change requests, two verification runs. Read it to see what the five-line boxes look like, and how a verification and its fixes go. Folder: `examples/buddysplit/`.

**Shortz: a feature from start to finish, put online.** A small web app that shortens links, built in one day by an agent and deployed. Follow it from the profile to the last verification: the check that added two missing criteria before any code, a security problem found by the independent check and fixed through the normal path, and how the owner closed the feature knowingly with fourteen problems accepted. Folder: `examples/shortz/`.

**Book club: a first draft and how to review it.** The files an agent wrote for an imaginary book club (profile, roadmap, first spec) **exactly as drafted**, with a review of what a careful reader should catch before approving: a criterion with no action, an edge case decided by the agent instead of asked, an assumption hidden in a sentence, a rule that only exists in an edge case. Read the draft first, try to find the problems yourself, then read the review. Folder: `examples/book-club/`.

**A date-phrase library, in short.** A small code library that understands date phrases written in Italian (such as "in 3 days"), run with a pre-release version of the kit:
1. **init:** about nine questions. The library rules apply; one command checks everything; screens and accessibility do not apply, written as exceptions with reasons.
2. **specify:** four rounds of review. A careful human read found what counts as a digit, what counts as a space, accents written in two ways, what happens if the wrong kind of value is passed, and two criteria that contradicted each other (one accepted the plural form with the number 1, another rejected it).
3. **plan:** decisions asked one by one. A table in the plan accepted a wrong phrase; found and fixed in review.
4. **tasks:** ten tasks; the analysis found problems; fixed; run again.
5. **implement:** ten tasks, 112 tests, all checks passing from a clean start.
6. **A second feature** added more phrases in five tasks, with 160 tests in total.

What the method prevented: a lookalike character accepted as a weekday; a plural form accepting the number 1; a task too large to verify; a plan that quoted an outdated criterion.

---

# What's new

What changed in each version, in plain words, and what to do to update. The technical list of every change is `CHANGELOG.md` in the NodFirst repository; what your project must do is also in `nodfirst/CHANGES.md`. How to update: [Update NodFirst](#update-nodfirst).

## 0.12.0 — small things, quickly
From the first feature on a live product: one switch took sixteen steps, about 12,000 words and an hour and three quarters.
- **A short road for small features.** One page, one approval, then the agent builds everything and you try it. It works in every way of working, also in a product people already use.
- **Delicate is not the same as large.** Sign-in, personal data, money and the like add tests and an independent check, not documents. The agent always asks you about security, data, costs and what cannot be undone.
- **Your project's habits.** One branch per feature, messages that say what changed, version numbers the way you already do them; at closing the agent offers to bring the work together.
- **Going online.** What must be checked at release comes back, one step at a time.
- **Projects with a past.** A check that already fails asks only for no new problems, and tests refuse to write to real data.
- **New chats sooner,** because long ones are expensive.
- **What is less than before:** a small feature with nothing delicate has no independent check unless you ask, and leaves less to read later.
- **To update:** paste the installation sentence ([Update NodFirst](#update-nodfirst)), then accept `/nf-start update`. Features in progress continue as they began.

## 0.11.2 — never approve what you cannot see
- **Changes written out first.** Before asking you to accept a change, the agent writes the exact change in the chat, and why.
- **In Grok Build, questions are text with numbered options.** Its question window can hide what the agent wrote before it, so you were asked to accept changes you could not see. In the other tools the buttons stay.
- **The language of specs is clearer:** when you choose it, the agent says that the five lines you approve stay in your language.
- **To update:** paste the installation sentence ([Update NodFirst](#update-nodfirst)), then accept `/nf-start update`, which replaces the commands. Features in progress continue.

## 0.11.1 — see what you approve
- **The file is always linked.** Whenever the agent asks you to approve, accept or decide something about files, it links them first, in any tool; where the tool can show a file beside the chat, it opens it too. Before, this depended on the tool.
- **A clearer warning on sketches.** The box you approve says not to put a prototype online or enter real people's data.
- **Cursor is now called Grok Build:** the manual uses the new name; the command files stay where they were.
- **To update:** paste the installation sentence ([Update NodFirst](#update-nodfirst)). Features in progress continue.

## 0.11.0 — easier to install, harder to skip your yes
- **One sentence to install, and to update.** You paste it in your tool and the agent does the rest, keeping the files you already have. Copying the folder by hand still works for an empty folder.
- **Your approvals in one place.** `project/approvals.md` holds one line for each thing you approve or close. In Claude Code the tool asks you to confirm each line, so an agent that approves in your place is noticed.
- **Built is not accepted.** A task the agent has built is marked `[?]` until you accept it.
- **Try it yourself.** At the end of the independent check, the agent goes through the product with you, one step at a time: yes, no, not now. A "no" becomes a problem to fix.
- **Less reading.** Closing a feature reads only what it needs, building skips the checklists meant for the spec and the plan, and rarely used instructions are read only when used. No rule was removed.
- **Fixed:** places where this manual contradicted the kit or itself (when to start a new chat, who writes the result of a sketch).
- **To update:** paste the installation sentence ([Update NodFirst](#update-nodfirst)). What you approved before stays approved, in the documents where it is written; features in progress continue.

## 0.10.3 — reading less
Most of what an AI tool spends goes on what the agent reads, not on what it writes: files, and the output of the commands it runs. So the agent now reads less, without answering more tersely.
- **Big files by searching.** A long file the agent will not change (code, data, logs; never the documents you approve) is searched, and only the part it needs is read, or your tool's helper agent reads it and returns a short answer.
- **Nothing read twice.** A file already read in the chat is read again only when it changed, the chat was summarised or a step asks for it.
- **Quiet test runs.** Tests, builds and installs show only the summary, the failures and security warnings; the full output goes to a temporary file outside your project, searched when something fails and then deleted. The profile's quality command now records its quiet options.
- **To update:** replace `nodfirst/` and `AGENTS.md` (keep blocks other tools added). Optionally, add the quiet options to the quality command in Section 5 of your profile.

## 0.10.2 — what a first automation taught
From a real sketch: a contact-form automation for n8n, built in about ten minutes and imported into the owner's n8n, where it worked once the owner linked their accounts.
- **A sketch ends with your result.** A step only you can do (importing, trying) waits for you with its checklist; when you say how it went, the agent writes the result in the sketch.
- **Choices made in a sketch are kept.** If the sketch settles something the profile left open (for example the tool's version), the profile records it as provisional.
- **A shorter profile for a first sketch.** If you start by trying an idea, set-up fills only the essential parts of the profile; the rest comes if the sketch grows.
- The `automation` module is now partly proven.
- **To update:** replace `nodfirst/`.

## 0.10.1 — one question less
- Setting up a project no longer asks whether you are also using it to give feedback on NodFirst: that question was for the kit's makers, not for you.
- The README, the manual and the pictures now use the new commands everywhere.
- A one-minute demo video is on the home page of the documentation site.
- **To update:** replace `nodfirst/`.

## 0.10.0 — shorter commands, in plain words
The commands now start with `nf` and use everyday words; `/nf` alone tells you where you are and offers the next step. Most of the time you only need `/nf`, `/nf-start` (or `/nf-adopt`), `/nf-idea` and `/nf-fix`: after each approval the agent offers the next step as a choice.

| Before | From 0.10.0 |
|---|---|
| `/nodfirst-next` | `/nf` |
| `/nodfirst-init` | `/nf-start` |
| `/nodfirst-adopt` | `/nf-adopt` |
| `/nodfirst-specify` | `/nf-idea` |
| `/nodfirst-clarify` | `/nf-clarify` |
| `/nodfirst-design-system` | `/nf-style` |
| `/nodfirst-design` | `/nf-screens` |
| `/nodfirst-plan` | `/nf-plan` |
| `/nodfirst-tasks` | `/nf-steps` |
| `/nodfirst-analyze` | `/nf-check` |
| `/nodfirst-implement` | `/nf-build` |
| `/nodfirst-verify` | `/nf-review` |
| `/nodfirst-fix` | `/nf-fix` |

The playbook files keep their names (`specify.md`, `implement.md`…), so "follow `nodfirst/playbooks/specify.md`" still works.
- **To update:** replace `nodfirst/` and `AGENTS.md`, then type `follow nodfirst/playbooks/init.md update` (the old `/nodfirst-init update` also works once): it installs the new commands and removes the old `nodfirst-*` command files, or lists them for you if it cannot.

## 0.9.2 — changing what an adopted product already does
- Before a change to something the product already does, the agent reads the code and tests of that part, tells you how it works today with where it saw it, and waits for your confirmation.
- Behaviour the adoption did not list can be added to the current-behaviour spec first, from where you see it in the product; then it is changed like the rest.
- `fix` reads the code first too. Roadmap follow-ups have one format everywhere. The rules grew by 0.2%.
- **To update:** replace `nodfirst/`.

## 0.9.1 — adopting a live product
From the first real adoption: a live product with three apps, each in its own repository, with payments and personal data.
- **Several repositories:** the agent asks where commits go (the code of each step in the repository of the app it changes) and follows it while building and checking.
- **Business research** is done at once for a product already in use with payments or personal data; if you postpone it, what stays unchecked goes high on your roadmap.
- **Risks are kept:** the risk list of the adoption is saved in your roadmap, with missing tests or a missing single check first.
- **A known starting point:** if you do not run the tests at adoption, the profile says so and you are reminded before the first change to tested code.
- The rules grew by under 1%: shorter version lines in the playbooks paid for most of these changes.
- **To update:** replace `nodfirst/` (`AGENTS.md` is unchanged). Adopted projects with several repositories: add "Repositories" and "Where commits go" to Section 2 of the profile (`/nodfirst-init update` proposes them).

## 0.9.0 — the right size for the job
From a real run, the habit diary of the tutorial, which needed about 13,700 words of documents for a small app.
- **Three sizes.** Before writing, the agent proposes one: *small* (one file, `feature.md`, two approvals, a word limit shown in each box), *standard* (as before) or *sketch*, a prototype to try an idea, labelled "not verified", that can later grow into a real feature from its own notes.
- **Fewer rounds.** The check of the documents reports everything in one run; the fixes it proposes are re-checked on their own, without new approvals; low findings never block. A development tool updated for security within the plan's rule needs no new approval.
- **Faster and cheaper building.** Each task reads only the parts of the documents it needs; browser tests run on one configuration per task and on all of them at the end of each phase; the agent stops servers it started and never waits forever; after about five tasks it offers a new chat.
- **Easier choices.** Questions and approvals use your tool's own question window, named in each command file; otherwise a clear block at the end of the message. The next step is offered as a choice, not as a command to type. The question about success comes with examples.
- **Safer material.** If your files contain data of real people, the agent says so and offers invented data; real data never goes into tests or saved copies.
- **Clearer results.** Tests written first only where they pay (rules, calculations, fixes), and named after the criteria they prove, with an automatic check. `verify` separates checks you can do now from checks at release, so an app you have not published can be *verified; release checks deferred*.
- **To update:** replace `nodfirst/` and `AGENTS.md`, then run `/nodfirst-init update` to copy the new command files. Features in progress continue as before; the new sizes apply to new features.

## 0.8.1 — a new manual
- **The manual, rewritten.** Organised like the documentation of well-known tools: Get started, Guides for one task at a time, Concepts, one page per command, Look up and Help with a FAQ. Every guide says what the agent does and what you do, what to check, and when to stop the agent. New pictures explain the ways of working, approvals, files and modules. A tutorial will follow.
- **A new logo:** the head now nods forward over the check mark. Same colours.
- No rule of the kit changed.
- **To update:** replace `nodfirst/`. Nothing else to do.

## 0.8.0 — one click, your stack, and modules for AI, automations and data
- **Choose with one click.** Questions and approvals come with two to four options, the suggested one first: buttons where your tool can show them, numbers elsewhere.
- **Your technology, or the best one for your goal.** If you or your team already want a language, framework or hosting, say so at the start: it is used. If not, the plan researches the current options.
- **Three new modules:** AI features, automations (with the file to import into tools such as n8n or Make), and data and reports.
- **Current facts, never from memory:** versions, laws, prices and formats are looked up when used, with source and date.
- **To update:** replace `nodfirst/` and `AGENTS.md`, then `/nodfirst-init update`.

## 0.7.0 — understand the business, not only the code
- **The goal comes first:** what problem, for whom, how you will know it worked.
- **Your business page:** the agent researches the obligations and risks of your kind of business, on one page you can share. You can postpone it for a prototype.
- **No fixed number of questions:** only what has no safe answer is asked; the rest comes as proposals you approve together.
- **To update:** replace `nodfirst/` and `AGENTS.md`, then `/nodfirst-init update`: it drafts your business page.

## 0.6.0 — fewer words, same rules
- The documents repeat less: tests, decisions and messages are written once, and later documents point to them. The steps, approvals and checks are the same.
- **To update:** replace `nodfirst/`, then `/nodfirst-init update`.

## 0.5.0 — say it once, in your language
- Everything you see is in your language, even short progress lines.
- The check of the documents (`analyze`) is required before building.
- Each problem found by `verify` says who could meet it and how likely.
- **To update:** replace `nodfirst/` and `AGENTS.md`, then `/nodfirst-init update`.

## 0.4.0 — the Guided way of working, tried
- Reports of at most five lines; one task at a time in Guided; changes to approved documents are proposed first; problems rated by their effect on people; follow-ups in the roadmap.
- **To update:** replace `nodfirst/` and `AGENTS.md`, then `/nodfirst-init update`.

## 0.3.0 — lighter to approve
- **What you are approving:** five lines at the top of every document.
- **The behaviour page:** one page with what your product does today.
- **To update:** replace `nodfirst/`, then `/nodfirst-init update`: it creates the behaviour page.

## 0.2.1 and 0.2.0 — lessons from the first real project
- Closing a feature knowingly after `verify`; lessons kept in every project; the light track for small fixes finished end to end.
- **To update:** replace `nodfirst/` (and `AGENTS.md` from 0.1.0), then `/nodfirst-init update`.

## 0.1.0 — first release
- The cycle, the three ways of working, the playbooks, the first modules and this manual.

---
# Help
<!-- section -->
Answers to common questions, what to do when something goes wrong, and the sentences you can always use.

---

# Frequently asked questions

## Do I need to know how to code?
No. You decide and approve; the agent writes, checks and explains. The Guided way of working, the default, uses everyday words and explains every technical term once.

## Which AI tool should I use?
Any tool where an AI can read and edit the files of a folder and run commands: Claude (desktop app or Claude Code), Grok Build (formerly Cursor), GitHub Copilot in agent mode, OpenAI Codex and similar. The steps for Claude and Grok Build are in [Install the kit and set up your tool](#install-the-kit-and-set-up-your-tool). NodFirst works the same in all of them; only how commands look may change (in Codex they start with `$`).

## How much does it cost?
NodFirst is free and open source (MIT licence). Your AI tool may need a plan: Claude's Code tab needs a paid plan, Grok Build has a free plan with limits. What you build may have costs too (hosting, paid services, accounts): the agent names each one before you decide, and your business page lists the recurring ones.

## How do I spend fewer tokens?
- **Keep features small,** and let them take the short road: one page and one run.
- **Start a new chat** whenever the agent offers it. In a long chat every action processes the whole conversation again: in a real run a one-word answer late in a chat used about 450,000 tokens.
- **Answer several things in one message.**
- **Use a standard-speed setting:** in some tools the fast one costs more.

## Can I add a tool that saves tokens?
Yes. Tools that shorten command output or the agent's replies work alongside NodFirst, which already keeps reports to five lines and reads only what each step needs. NodFirst does not make the agent write telegraphically: what you approve must stay clear. If you add such a tool, compare what your AI tool reports for the same kind of work with and without it.

## How long does it take?
It depends on the product. A whole small product, the BuddySplit example (one screen, twelve tasks), went from the first message to the closed feature in under an hour and a half; the habit diary of the [tutorial](#tutorial-a-habit-diary) (seven screens, eighteen tasks) took about three hours with kit 0.8.1. A single switch in a live product of three apps took an hour and three quarters with 0.11, far too long: the small size of 0.12 was rewritten for cases like that, and its time is still to be measured.

## Do I have to read every document?
No. Every document starts with **What you are approving**: five lines in your language that are often enough to decide. The rest is mainly for the agent and the checks; read it when something in the box surprises you.

## Can I write in my own language?
Yes. Talk to the agent in any language: everything it shows you is in your language. Specs and project documents are written in English unless you ask for another language; the agent shows you this choice at the start.

## Why start a new chat?
The agent re-reads the files instead of relying on a long chat, so nothing depends on what it happens to remember, and a short chat costs less. You can start one after any approval; while building, the agent offers one at the end of each phase and after about three tasks. For `/nf-review` it is required: an agent that did not write the code checks it with fresh eyes.

## Can I stop and continue another day?
Yes. Everything is in the files. When you come back, type `/nf`: it tells you where you are and what to type.

## What if the agent makes a mistake?
Stop it and ask it to explain in everyday words. With Git you can go back to any approved step. Most situations are in [Something went wrong](#something-went-wrong).

## Can I change my mind after approving?
Yes, at any time. The agent proposes a change request first, and changes nothing approved until you accept it. See [Change your mind](#change-your-mind).

## Is my data safe?
NodFirst itself is a set of text files: it sends nothing anywhere. Your AI tool reads the files of your project, under the terms of its provider. Never paste passwords or keys into the chat; the agent is told never to read or print secrets. Before attaching a file, remove or change the data of real people in it: if the agent finds some, it tells you and keeps it out of tests and saved copies, but what it has read has already reached the AI service. For the product you build, privacy is part of every spec and every verification.

## Can I use NodFirst on a project that already exists?
Yes, with `/nf-adopt`: the agent reads the project without changing it and writes what it does today. See [Adopt a project that already has code](#adopt-a-project-that-already-has-code).

## Does it work for things that are not websites?
Yes. Modules cover web apps, the behind-the-scenes part of a service, phone apps, desktop programs, code libraries, AI features, automations and data reports. Without a module, the general rules still apply. See [Modules](#modules).

## I am a developer. Is this for me?
Yes: choose the Solo way of working for technical language, shorter documents and several tasks in a row, or Team for approvals by role and a review per feature.

## Is NodFirst finished?
No: it is an early release. Each part says honestly whether it has been used on a real project; see [Status of the kit](#status-of-the-kit). What is new in each version is in [What's new](#whats-new).

---

# Something went wrong

| What you see | What it means | What to do |
|---|---|---|
| You do not know where you are | normal after a break | `/nf` |
| Your tool asks you to confirm a change to `project/approvals.md` | the agent is recording an approval | say yes only if you just gave it; otherwise refuse, and ask "What are you approving, and why?" |
| In Claude Code no confirmation appears when you approve | the rule is not active: it was just installed, or it is missing | start a new chat; if it still does not appear, "Install the NodFirst commands and rules for Claude Code" |
| The agent asks you to approve something but shows no link to the file | it skipped a rule, or the kit is older than 0.11.1 | "Link the file you are asking me about", then decide |
| The agent asks "Do you accept this change?" and you see no change | it did not write it, or the tool's question window hides it (known in Grok Build) | do not accept, and do not press Skip. Answer in the free field: "Not accepted. Do not use the question window: write the proposal as a normal message, with numbered options, and stop." |
| The agent starts building before you approved | it broke the approval rule | "Stop. Nothing proceeds without my approval. Undo what you did after <file> and wait." With Git: "Bring the project back to the last approved copy." |
| The agent runs several tasks in a row (Guided, standard size; a small feature is meant to), or edits an approved document before you agreed | it broke the stop rule or the change-request rule | "Stop. One task at a time", or "Bring back the approved version and propose a change request first." Note it in `project/lessons.md` |
| The agent adds something you did not ask for | it filled a gap on its own | "Remove it and explain why you added it." Note it in `project/lessons.md` |
| A task seems stuck for many minutes, with nothing moving | a test run waiting, often for a test server left running | "Are you stuck? Stop the servers you started and run the tests once." |
| The check of the documents keeps finding something new | each run should report everything; fixes it proposed need only a re-check | "Report all findings now, of every severity", then accept the fixes and ask for the re-check |
| The agent asks you to type a command | the next step should be a choice | "Offer it as a choice and start it when I choose" |
| The agent uses technical words | the plain-language rule is not followed | "Explain this in everyday words and say what it changes for users." If it keeps happening, check that the profile says Guided |
| A task is blocked: a program is missing | the computer lacks something | install what it names (the agent explains how), then run the task again. Never accept "lower the version to continue" |
| `/nf` warns about changes made outside a task or a fix | someone changed the code without the method (a quick fix, another tool) | for each change: keep it with `/nf-fix` (describe it, add its test), or ask the agent to bring back the approved version |
| `/nf-check` or `/nf-review` finds a contradiction | the documents or the code disagree | fix the document that is wrong ([Change your mind](#change-your-mind)), then run the check again |
| The plan quotes old numbers after you changed the spec | the plan was not updated | ask for a revision of the plan, using the *Downstream impact* list |
| A small feature seems to touch sign-in, people's data or money, and its page says "Sensitive areas: none" | the agent judged it wrongly | "This is sensitive: add it to the page, test it, and check it with /nf-review" |
| The agent treats something simple as standard size | it is not sure it fits | "Make it small", unless it takes payments, adds a way to sign in or a role, or moves stored data |
| A task is huge | it bundles several things | "Split this into tasks of one deliverable each" |
| Many tasks for something small | the tasks were split too finely | "Merge the tasks of the same screen or rule, and tell me why if more than 12 remain" |
| The agent cannot open your Figma link | many agents cannot | export the screens as images; copy the colour and font values |
| The agent says "tests pass" but shows nothing | an unverified claim | "Show the command and its result" |
| A version, price, law or limit has no source | it may come from memory, and be out of date | "Search for it now and tell me the source and the date" |
| The file for n8n, Make or another tool does not import | it does not match the version you use | tell the agent your tool's version (in the tool's settings or help page) and ask it to check that version's documentation and write the file again |
| The `/nf…` commands do not appear | the command files are not installed for your tool | "Install the NodFirst commands for <your tool>" (the agent follows `nodfirst/adapters/README.md`), or write "follow `nodfirst/playbooks/<name>.md`" |
| The agent ignores a file | it did not read it | name the file in your message, or "Read the Context to read list of the playbook" |
| The agent reads or prints a password | not allowed | stop, change that password, tell the agent never to read secrets |

> **Your part:** When in doubt, stop the agent and ask it to explain. A pause costs nothing; a wrong step costs a lot.

---

# Questions and replies you can always use

## Questions
- "Explain this decision in simple words and tell me what it means for the people who will use the product."
- "What happens if the user does something unexpected here?" (an empty field, no internet, a wrong password…)
- "Which sentence in my spec does this come from?"
- "What did you assume that I did not tell you?"
- "How did you check that this works? Show me the result."
- "Where did you check this, and when?" (for a version, a price, a law, a limit of a service)

## Replies
```
Approved. <name>, <date>.
Stop. Explain what you did in everyday words and wait for my approval.
Show the command you ran and its result.
Explain this decision in simple words, give the options, and recommend one. I will decide.
Recommend one and explain the consequences.
Show me the details.
```

## Red flags
Stop the agent and reply "Stop. Re-read `AGENTS.md`. Explain what you did in plain words and wait for my approval." when:
- it used a word you do not understand and did not explain it;
- the report does not say what was **not** checked;
- it added something you never asked for (a feature, a licence, an extra tool);
- it says "done" but shows no check result;
- it moved to the next step without waiting for you;
- it states a version, a price, a law or a limit without saying where and when it checked it.
