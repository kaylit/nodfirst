# NodFirst manual

**Version:** 0.14.1 · NodFirst, a Spec-Driven Development kit · works with any AI coding agent that can read and edit files in a folder.

This manual assumes **no technical knowledge**. Where a technical word is unavoidable, it is explained the first time, and every word is in the [Glossary](#glossary).

| You want to… | Start here |
|---|---|
| understand what NodFirst is | [What NodFirst is](#what-nodfirst-is) |
| start now | [Your first ten minutes](#your-first-ten-minutes) |
| know if the app you already have is safe | [Check if your app is safe](#check-if-your-app-is-safe) |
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
Building software with an AI agent is fast. The trouble comes later: it decided things you never saw, or it left a door open that you cannot see because you do not read code. NodFirst is a **safety net** for that: light on ordinary work, strict only where people can get hurt.

> **Note:** a one-minute video shows how it feels: [watch the demo](https://kaylit.github.io/nodfirst/#see-it-in-one-minute). It shows an earlier version, with more steps than today.

It works in four moves:
1. **You say what you want.** The agent looks at the code and at what could go wrong.
2. **It says what will change, and you say yes.** A few lines in the chat for something simple; one page for a feature; a spec and a plan only for the few things that really need them.
3. **It builds it in one go,** with tests. If you keep saved copies with Git, a small program looks at each one: passwords left inside, tests that fail, work you have not approved.
4. **You try it.** If it touches something delicate, another agent, in a fresh chat, first tests on a copy whether someone could see or do what they should not.

**Nothing is built until you say yes.** That is the heart of the method, and the reason for the name.

![The three lanes. Quick, for a bug or one clear change: say it, yes, built, done. One page, for most features: idea, one page to approve, built in one run, a safety check if it is delicate, you try it, closed. Full, for payments, a new way to sign in, a new role or moving stored data: spec, plan, built, independent review, you try it, closed.](../../media/nodfirst-cycle.svg)

| You | The agent |
|---|---|
| Say what you want, and why | Chooses the lane, and asks only what it needs, each question with a suggested answer |
| Read a few lines and decide | Writes what is needed and no more |
| Try the result and say yes or no | Builds with tests, and says what it could not check |

**What you never need to do:** write code, or judge technical choices alone. Now and then you may need to install a program or create an account: the agent tells you exactly what and how.

**Who it is for.** People who build with AI without being able to check the code (the *Guided* way of working, the default) gain the most. Developers (*Solo*) and teams with reviewers (*Team*) can use it for the work where a mistake costs a lot, and move fast on the rest. See [Ways of working](#ways-of-working).

**What it is not.** It does not make a product safe by itself, and it uses more of your AI plan than asking the agent directly. For one clear change made by someone who can read the result, the difference is small; for a large feature it is not ([How do I spend fewer tokens?](#frequently-asked-questions)).

**Next:** [What you need](#what-you-need)

---

# What you need

1. **An AI coding tool.** A program where an AI can read the files of a project folder, create and change them, and run checks. For example Claude (desktop app or Claude Code), Grok Build (formerly Cursor), GitHub Copilot in agent mode, or OpenAI Codex. This manual calls it "your tool", and the AI inside it "the agent".
2. **A folder for your project** on your computer. It can be empty, or hold a project that already exists.
3. **The NodFirst kit:** a set of text files. Your agent downloads them and puts them in your folder.

Nothing else to start. If the agent needs a program installed, it tells you which one, in plain words, and stops until you have done it.

**Good habits from day one**
- **A new chat for each new piece of work,** and always for `/nf-safe` and `/nf-review`. Everything in a chat is processed again at every answer, so a long one is expensive. The agent re-reads the files: nothing is lost.
- **Keep saved copies.** With Git the agent saves a copy at each step ([Keep saved copies with Git](#keep-saved-copies-with-git)). Without Git, copy the project folder before every step.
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

**A capable model matters.** NodFirst was made with the large models of today. In our trials two small models running on a laptop skipped files, or wrote that work was done when it was not. With such a model use NodFirst only for quick changes, and look at the result.

**Check it yourself:** when the agent says it has finished, your folder holds `AGENTS.md`, `CLAUDE.md`, `nodfirst`, `project`, `specs` and `docs`. A small or local model may skip some and still say all is done. If one is missing, write: *Something is missing: do step 5 of INSTALL.md again.*

The full map is in [Where everything is](#where-everything-is).

## By hand, if you prefer
For an **empty** folder: on the NodFirst page on GitHub, click the green **Code** button, then **Download ZIP**, and open the downloaded file. Open the `kit` folder inside it and copy **everything in it** (`AGENTS.md`, `CLAUDE.md`, `nodfirst`, `project`, `specs`, `docs`) into your project folder. If your folder already holds files with those names, use the sentence above: copying by hand could replace them.

> **Note:** The commands NodFirst installs go into folders whose name starts with a dot (for example `.claude`). Your computer hides them, and that is normal. To see them on a Mac, press **Cmd + Shift + .** in Finder; on Windows, in File Explorer choose **View → Show → Hidden items**.

**Next:** [Your first ten minutes](#your-first-ten-minutes)

---

# Your first ten minutes

## 1. Write your first message
When the kit is in your folder, the agent offers to start: choose it, and say your idea in a few words. If it is only a trial, add "it is a prototype, with invented data, only on my computer": the set-up is much shorter. In a new chat, or if you copied the kit by hand, type this, with your own idea after it:

```
follow nodfirst/playbooks/init.md
A personal habit diary: I tick off a few habits each day and see how many days in a row I kept each one.
```

For a project that **already has code**, write `follow nodfirst/playbooks/adopt.md` instead ([Adopt a project that already has code](#adopt-a-project-that-already-has-code)).

The short commands do not exist yet, which is why this message names the file. The agent installs them only after you approve the summary (step 3); from then on, in a new chat, you type `/nf-idea` instead of the file name. (In Codex, commands start with `$`.)

## 2. Answer the questions
The first question is the most important: **what problem do you want to solve, and for whom?** Then: **in a month, what would tell you it was worth it?**, with a few examples to pick from, or "not sure yet". Then the agent asks how you want to work, looks up what your kind of business must or should do, and proposes choices you accept or correct. You can always answer "your suggestion" or "I don't know". The details are in [Start a new project](#start-a-new-project).

## 3. Approve the summary
The agent shows a summary, starting with what you may have taken for granted, and waits. The project files are already there as drafts, for you to read; when you approve, they become valid and the agent installs the commands. Your tool may ask your permission to write in hidden folders such as `.agents` or `.git`: that is where the commands and the saved copies go, and it is normal.

**Then open a new chat.** The agent gives you the words to paste. The set-up fills a chat, and everything in it would be processed again at every step of the building.

## 4. Then, for each thing you want to build
Say it, in your own words: `/nf-idea` and your idea, or `/nf-fix` and what is wrong. The agent chooses the lane and tells you why.

| Lane | For | What you do |
|---|---|---|
| **Quick** | a bug, or one clear change | say yes to a few lines; look at the result |
| **One page** | most features | answer a few questions, approve one page, try the result |
| **Full** | taking payments, a new way to sign in, a new role, moving stored data; or something too big for a page | approve a spec, then a plan; have it reviewed in a new chat; try the result |

If a page touches something delicate, such as sign-in or people's data, the agent asks for one more thing before you close it: `/nf-safe` in a new chat, which tests that part on a copy, then closes the page with you.

To try an idea first, ask for a sketch ([Say what you want](#say-what-you-want)). Before your product goes online, run `/nf-safe` on all of it ([Check if your app is safe](#check-if-your-app-is-safe)).

## Four rules worth remembering
- **Nothing is built without your yes.** If the agent goes ahead on its own, stop it.
- **A new chat for each new piece of work.** The agent re-reads the files.
- **Never paste passwords or keys** into the chat.
- **When in doubt, ask:** "Explain this in everyday words and tell me what it means for me."

**Next:** [Tutorial: a habit diary](#tutorial-a-habit-diary)

---

# Tutorial: a habit diary

This is a real run, done on 4 December 2026 with kit 0.8.1, the Guided way of working and Claude Code. It follows one small product from the first message to the closed feature: a habit diary where people tick off their habits each day and look back at how it went. It took about three hours. What it cost is at the end.

Every quoted box below is what the agent really wrote.

> **Note:** this is what the **Full** lane looked like then, with more documents than today. With version 0.13.0 the same diary would be split into a few features of one page each: the questions of sections 1 and 2, then for each feature one page, one yes, the building and your trial. There is no separate list of steps, no required check of the documents, and no stop after every step. Read it for the questions, the boxes and the decisions: those are the same.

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

## 3. The spec
`/nf-idea` produced the spec. You read only the box at the top.

> People create habits (every day or chosen weekdays), mark them done with one tap, fix up to 7 days back, and see a monthly calendar per habit.
> Decided for you: names up to 60 characters and unique, at most 50 habits, no marks before a habit was created; deleting erases its history for good.
> Left out: accounts, reminders, backup, streaks, offline use, installation. Risk: a lost diary cannot be recovered.

> **Your part:** check the "Decided for you" line. Each item is a choice the agent made on your behalf; change any you disagree with before approving.

## 4. The plan and the steps
`/nf-plan` chose the lightest way that met the spec: plain web pages with no build step, free static hosting, data kept only in the browser. Its box names what costs you something: an account with the hosting provider, your name and contact in the privacy page, and a date by which a development tool must be updated.

The next command, which no longer exists (the steps are now in the plan), split the work into 20 small steps, one screen at a time, then the final checks. The box explains why there are more than 12: seven screens.

## 5. The check of the documents
`/nf-check` reads spec, plan and steps together and looks for gaps. Here it ran **four times**: the first run found two critical problems, the second a medium one, the third and fourth only medium and low ones. After each run the agent proposed the fixes, the owner approved them, and the documents were approved again.

This was the slowest part of the run: about half an hour, before any code. Today this check is optional, reports once, and writes no file.

## 6. Building
`/nf-build` builds one step at a time: it writes the tests first, makes them fail, writes the code, runs every check and saves a copy with Git. The first steps took a minute or two; later ones took 5 to 20 minutes, because every step re-ran all the tests written so far, in two browsers and at two screen widths. Today each step uses one, and all of them run at the end.

Two moments needed the owner:
- **A security warning** in a development tool. The agent proposed the newer version already allowed by the plan. The owner accepted; the plan was approved again.
- **A step that seemed stuck** for many minutes. If no output moves for several minutes, interrupt and ask: "Are you stuck? Close the servers you started and run the tests once."

> **Your part:** at the end of each step, look at the screen it built. If you do not know how to open it, ask the agent.

## 7. Your own checks
One step is yours: trying the app by hand with the keyboard only, with VoiceOver, in real Safari, in light and dark theme, with text at 200% and "reduce motion" on. The agent wrote the list in `manual-checks.md`; the owner ticked each line. About half an hour. (Today the agent gives you the few that matter most: *Try it yourself*.)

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

The documents are far too long for an app this small. The one-page lane is the answer.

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

It takes two rounds of questions and one approval. For a prototype it is shorter: see [A prototype](#a-prototype).

| The agent | You |
|---|---|
| Says what it understood, and asks for your goal | Correct it, and answer |
| Looks up what your kind of business must or should do | – |
| Sends two short lists: what it needs you to decide, and what it would do by itself | Answer the first; read the second and correct what you do not like |
| Shows a summary and waits | Approve it, or say what to change |

## What it asks, in order
1. **Your goal:** what problem you want to solve and for whom; in a month, what would tell you it was worth it (with a few examples; "not sure yet" is a good answer); and whether you write code yourself. From the last answer it proposes how to work: Guided, Solo or Team ([Ways of working](#ways-of-working)).
2. **What only you can decide:** what is in the first version and what stays out, accounts and personal data, costs, who will look after the product, a technology you already want.
3. **What it would do by itself,** each with a one-line reason: kind of project, languages, saved copies with Git and the [automatic checks](#the-automatic-checks), tests, and what it found about your business (laws on privacy and cookies, rights on images, details a business must show, risks), kept on your [business page](#your-business-page).

You may answer "I don't know" or "ok" to everything: the agent then takes its own proposal, writes it down, and you approve it in the summary. If a program is missing on your computer, it tells you how to install it. Technology you have not chosen is decided later, with the first feature that needs it.

> **Your part:** Specs and other documents are written in English unless you ask for another language; the agent always shows you this choice. The five lines you approve at the top of each document are always in your language, so a spec in English starts with a box in yours. To read whole documents in your language, choose it for the specs too.

## Which kind of project?
NodFirst has **modules**: extra rules for each kind of project (websites, phone apps, AI features, automations…). The agent proposes the ones that fit, and you confirm. Most products need two. If a module has not been fully proven on real projects, the agent says so once. See [Modules](#modules).

## A prototype
Say that it is a prototype, with invented data, only on your computer. The agent then asks how it will be used (who does what, what the others see, whether it must be the same on their devices) and only what else is missing, writes a short profile, and shows one summary: what comes first, the technology it proposes and what that means for you, **what it will not do**, what is postponed. Read that line: a prototype that runs in one browser does not show a friend what you did in yours. It does not look into laws and risks, and says so.

Before real people's data, money or going online, type `/nf-start complete`: the agent asks the rest and does the research. It reminds you when that moment comes.

## Postponing the business research
For a project whose business you know well, you can postpone the research. Your business page then keeps only your goal, and the agent reminds you before the first feature with personal data or payments, and before the product goes online.

## Before you approve
- Can you read the summary and recognise your project?
- Does the business page name the risks of your business, including those you had not thought of?
- Is the way of working right for you?
- Is there **one single check** (one command) that will test everything? It may still say "TBD" until the project is built; that is normal.
- If the agent proposed a technology, does the summary name it, and say what it means for you?
- Are the exceptions to the standard rules written, with a reason? (for example "this library has no screens, so accessibility does not apply")
- Do the open decisions say *when* they will be decided?

## What you get
The project profile (`project/profile.md`), the record of your approvals (`project/approvals.md`), your business page (`project/business.md`), the roadmap (`project/roadmap.md`: the features in order; if your first version fits one screen, expect **one** feature), the behaviour page (`project/behaviour.md`: what your product does, empty for now), and the short commands for your tool.

> **Stop the agent if:** it chooses a paid service or an account for you without asking, picks a technology without naming it in the summary, or starts building the product before you approved the summary. (Writing the project files as drafts is normal.)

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
- what the product does today, in detail with where it was seen (`specs/000-current-behaviour/`), and in short in `project/behaviour.md`, the page that is kept up to date from then on;
- a list of risks (parts without tests, security concerns, outdated components), each with a suggested first step, saved in your roadmap under Follow-ups: first an app with no automatic tests or a project with no single check, then the business research if you postponed it;
- your [business page](#your-business-page), as in a new project. If people already use your product and it takes payments or personal data, do the research now: you can postpone it, but the agent tells you what stays unchecked and puts it high on your roadmap.

**Several repositories.** If each app has its own Git repository, the agent asks where saved copies go: usually, the code of each step in the repository of the app it changes, and NodFirst's documents in a repository of their own in the main folder (the agent can create it, leaving the apps out).

**Your habits stay.** The agent reads how you name branches, versions and saved copies, and proposes to go on the same way. A check that already fails today (for example old style errors) is written down with its number: from then on the agent must add no new ones.

You approve, and from then on every change takes its lane. If the product is already online, the best first step is [`/nf-safe`](#check-if-your-app-is-safe) on a copy of it.

## Changing what the product already does
`project/behaviour.md` is a map at a large scale; details are added where you work. Before proposing a change, the agent reads the code and tests of that part and tells you how it works today.

- **One clear change:** `/nf-fix Guests may request 5 songs instead of 3.`
- **Something bigger:** `/nf-idea Change how the queue is reordered.`
- **Something the map does not list:** just say where you see it (a screen, an address). The agent finds it in the code and adds its line together with the change.

> **Not yet proven:** `/nf-adopt` has been used once, on a live product with three apps; the changes of 0.9.1 come from that run. Note anything that goes wrong in `project/lessons.md`.

**Next:** [Say what you want](#say-what-you-want)

---

# Say what you want

**When:** you want a new feature. A *feature* is one thing the product does: "sign in", "add an item to the list", "export a report". Command: [/nf-idea](#nf-idea).

## Just say it
`/nf-idea Users can save a recipe and mark it as a favourite. Not included: sharing, comments.`

You can also start from **material you have** (`/nf-idea Material: brief.docx, notes.txt, screens/home.png`; see [Give the agent your material](#give-the-agent-your-material)), or from a **prototype you tried and want to keep** (`/nf-idea from sketch 002`: every shortcut it took becomes something to fix).

## Three lanes, and a sketch
The agent reads the code, chooses the lane and tells you why in one line. You can say otherwise.

| Lane | When | What you get |
|---|---|---|
| **Quick** | a bug or one clear change, a few files, nothing delicate | no document: a few lines, your yes, done ([Make a quick change](#make-a-quick-change)) |
| **One page** | anything that fits one page and six steps, delicate parts included | one page, `feature.md`, one approval, built in one run |
| **Full** | taking payments, a new way to sign in, a new role, moving stored data in a way that could lose it; or too big for a page | a spec, then a plan with its steps, an approval for each, an independent review |
| **Sketch** | only if you ask for one: an experiment to throw away. Saying "prototype" is not asking for a sketch | one short file and a prototype labelled "not verified": not to be put online, nor used with real people's data |

**Large and delicate are two different things.** How much there is to do decides the lane; how *delicate* it is decides the checks. Delicate means: sign-in, accounts and permissions; personal data; money; deleting data; secrets; anything open to anyone; changing a format others rely on. A page that touches one of these says so, those parts always have automatic tests that try to get through, and `/nf-safe` makes its own attempts in a new chat. On security, people's data, costs and what cannot be undone, the agent always asks you.

## How one page goes
1. `/nf-idea` and your idea. If something is unclear, the agent asks everything in one message, each question with its suggestion: "ok" is a complete answer.
2. You read the page: what changes, a sketch of the screen, the choices, the steps. You say yes once.
3. The agent builds everything. It stops only if a check stays red, the page turns out wrong, or it needs you. Want to look at every step? Say "stop after every step".
4. It gives you a few lines to try, all together. Trying is yours: a minute with the real thing.
5. You answer in your own words. What is wrong is fixed at once. If something delicate is involved, you do this in a new chat, starting with `/nf-safe`.
6. One question closes everything: the page, a lesson if there is one, and with Git bringing the work into the main line. One yes, or strike out what you do not want.

If the work turns out larger or more delicate than expected, the agent stops and says so; what is built stays.

> **Not yet proven:** the lanes were redrawn in 0.13.0. The author used Quick and One page once each, on a small prototype; the Full lane has not been used yet. The short set-up was used once, in 0.14.0; its questions and the closing of a sketch, changed in 0.14.1, have not been used.

## Before you say yes to a page
- Is it what you want? Is there anything you did **not** ask for?
- What did the agent decide for you?
- Are the delicate parts named? If the page says "none" and it touches accounts, people's data or money, say so.
- What happens when something goes wrong: empty, too long, no internet, a stranger trying to see someone else's things?
- Costs, accounts, things only you can do?

## The Full lane
You get `specs/001-name/spec.md`: the five-line box, stories, requirements (R1…: MUST, SHOULD or MAY), acceptance criteria (AC1…: concrete examples that prove a requirement), what is left out, security and privacy, and which of today's behaviours change. Check that the numbers agree everywhere, and that no question is still open. Then comes [the plan](#review-the-plan).

**If a spec or a page is unclear,** type [/nf-clarify](#nf-clarify): the agent looks for words that can be read two ways, contradictions and missing cases, and asks you about them. *Not yet used on a real project.*

> **Stop the agent if:** it adds features you did not ask for, or asks you to approve something that still has open questions.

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

**When:** the feature has screens, and you want to see and decide what people will see before anything is built. This step is optional and belongs to the Full lane: on a page, the screens are sketched in the page itself. Command: [/nf-screens](#nf-screens).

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

**When:** the agent has finished a step and asks for your approval: a page, or a spec, a design or a plan. For a quick change, the few lines in the chat are all there is.

![How an approval works: the agent writes a draft and stops; you read the five lines at the top; you choose Approve, Change something or Explain more; on Approve the agent records your name and the date and offers the next step as a choice.](../../media/nodfirst-approval.svg)

| The agent | You |
|---|---|
| Writes the document, shows the five lines and a link to the file, then stops | Read the five lines; open the file if you want more |
| Lists the choices it made for you, and its open questions | Answer them, or correct a choice |
| Records your approval in `project/approvals.md` | Choose **Approve**, or write it; in Claude Code, confirm the line |

## 1. Read the box first
Every document starts with **What you are approving**: at most five lines, in your language. They say what changes for the people who use the product, what the agent decided for you, what is left out, and the risks. Often they are enough to decide. In the Guided way of working the box holds only what you can judge; technical choices take one line that says where they are. Read the rest of the document only when something in the box surprises you: the rest is mainly for the agent and the checks.

**The file is always linked.** Before every question about a document, the agent links the files it is asking about. Tools that can show a file beside the chat may open it too. If the link does not open, its text is the path: find the file there in your project folder.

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
- **Approve** (for example "Approve the spec"). The agent adds a line with your name (from your profile) and today's date to the record of your approvals, `project/approvals.md`, and saves a copy if you use Git. **In Claude Code the tool then asks you to confirm that line:** say yes only if it is the approval you just gave. You can also write it yourself: `Approved. Anna Rossi, 2026-12-01.` After your yes to a page the agent starts building it: that is what you approved. After a spec or a plan it offers the next step.
- **Change something.** Say what, in your own words. Before approval the agent simply edits the draft. After approval it first proposes the change and what it affects, and waits for your yes ([Change your mind](#change-your-mind)).
- **Explain more.** It explains in everyday words, then asks again.

> **Your part:** Approving does not mean "this is perfect". It means "I understand it and I accept it". Only you can approve.

> **Stop the agent if:** the tool asks you to confirm an approval you did not give (refuse it), it marks something approved by itself, builds something you have not said yes to, or asks you to approve a document that still has open questions.

**Next:** [Review the plan](#review-the-plan)

---

# Review the plan
**When:** Full lane only: the spec is approved, and the agent has to decide how to build it. Command: [/nf-plan](#nf-plan).

**What happens.** The agent works out what must be decided. If you chose a technology when you started the project, it uses it; otherwise it looks up today's options and proposes **the lightest** that meets your needs. It asks you, in one message, only about choices with a cost, an account, a lasting effect or something people will see, each with options and a recommendation. The rest it decides and writes down, with the reason.

If you do not know, say "Recommend one and explain the consequences", then decide.

**What you get:** `specs/001-name/plan.md`, with **the steps** at the end, and for lasting decisions a short **decision record** in `docs/decisions/`. Each step is a result you could see or try. A few are marked *Stop here*: that is where the agent waits for you to look.

**Solved problems get known solutions.** For dates and time zones, sign-in and passwords, encryption, sync or payments, the plan uses a well-known, maintained solution, never something home-made.

**Before you approve**
- Costs and commitments: is there anything you would pay for, or cannot undo? (hosting, accounts, licences)
- What happens to people's data? Where is it stored, for how long, who can read it?
- Versions, prices and limits come with a source and a date.
- Are the *Stop here* points where you would want to look?

**A second reading.** Before building something that takes money or moves stored data, let another chat read spec and plan: [/nf-check](#nf-check). It is optional.

> **Stop the agent if:** it picks a paid service or creates an account without asking, or states a version, a price or a limit without saying where and when it checked it.

**Next:** [Build a large feature](#build-a-large-feature)

---

# Build a large feature
**When:** Full lane only: the plan is approved. Command: [/nf-build](#nf-build). (A page is built by itself, right after your yes.)

The agent takes the steps in order: tests, code, checks, a saved copy, then the next step. It **does not stop after each one**: it stops where the plan says *Stop here*, when a check stays red after two attempts, when the spec or the plan turns out wrong, or when it needs a decision or something only you can do. Prefer to look every time? Say "stop after every step".

**At each stop** you get at most five lines: what you can try now and how, the checks with the number of tests, what you must do or decide, and what was left undone. Then you choose: go on, or change something. After a long run, going on in a new chat costs less.

**How to check, without reading code**
- Open what it built and try it.
- Does it say how many tests passed? Did it add anything you did not ask for?

**When you change your mind,** or a document turns out wrong, the agent proposes a **change request**: what changes and why, and what it touches. It edits nothing approved until you accept.

> **Stop the agent if:** it says "done" without the result of the checks, or lowers a version or skips a check "to continue".

**Next:** [Check and close a feature](#check-and-close-a-feature)

---

# Check and close a feature
**When:** everything is built. What happens depends on the lane.

| Lane | The check | Closing |
|---|---|---|
| **Quick** | its tests, and your look at the result | nothing to close |
| **One page,** nothing delicate | its tests, and your trial | your answers close it |
| **One page,** something delicate | also `/nf-safe` in a new chat: it tests that part with attempts of its own | in that same chat, with your answers |
| **Full** | `/nf-review` in a new chat | `/nf-review close` |

**Why a new chat.** The agent that wrote the code should not be the only one to say it is right. In a new chat, ideally with a different model, it reads only the files. See [Independent verification](#independent-verification).

## Try it yourself
The agent opens the product, or tells you how, and gives you a few lines: what to do and what you should see, the riskiest first. Answer in your own words.

> **Example:**
> - Add "Anna" twice. The second time you should see a warning, and only one Anna in the list. *Yes.*
> - Record an expense of €10 split three ways. The three shares should add up to exactly €10. *No: I see 9.99.*
> - Close the page and open it again. People and expenses should still be there. *Not now.*

A "no" is fixed and tried again. A "not now" stays open: you can answer later, or accept it when you close.

**These lines are yours.** The agent has already run its tests: what it cannot know is whether the result is what you meant. If you ask it to try them for you, it can, but the page will say so.

## The review of a large feature
`/nf-review` runs the checks itself, says for each requirement whether it is *met*, looks for things **nobody asked for**, tries to get through, and writes `verification.md` with a verdict:
- *not verified*: at least one serious problem (a security hole, lost data, missing behaviour, or people blocked or misled);
- *partly verified*: no serious problem found, but you have not yet answered every line to try;
- *verified*: no serious problem, and you have tried the product. If something can only be checked online, it says *verified; release checks deferred*.

Then you decide:
- **Fix:** the problems become steps, and only those are checked again.
- **Close:** you name each problem you accept, and why: `/nf-review close accept F3: the time is shown in UTC, fix it in the next feature`. The verdict never changes to fit your decision.

When only small problems are left, the agent says that closing is reasonable: each new run tends to find rarer cases.

## After closing: online
With Git, bringing the work into the main line (or opening a review request) is part of the question that closes a page; after a large feature the agent offers it separately. A version number comes only if your project uses them. Nothing is sent online unless you ask.

Some things can be checked only when the product goes online: a script to run first, a setting, a look at the real site. Tell the agent "I am putting it online": it goes through them with you, in the right order. If you have never run `/nf-safe` on the whole product, do it before.

> **Stop the agent if:** it changes the verdict to make closing easier, or answers a line to try in your place.

**Next:** [Check if your app is safe](#check-if-your-app-is-safe)

---

# Check if your app is safe

**When:** before your product goes online; when it is already online and you are not sure; after changing something delicate. Command: [/nf-safe](#nf-safe).

**It works on any app, even one not built with NodFirst.** Open the project in your tool, in a new chat, and write:
```
Check if my app is safe: read https://raw.githubusercontent.com/kaylit/nodfirst/main/kit/nodfirst/playbooks/safe.md and follow it. Talk to me in my language.
```

**What it does.** It lists every way into your product, searches the web for the faults known today in the parts it is made of, starts a **copy** of it on your computer with invented users, and tries to do what should not be possible: see another person's data by changing a number in the address, use the administrator's functions, get in with many wrong passwords, find keys left in the files, pay a different price, delete everything with one click.

**What you get.** Each problem in everyday words: what someone could do, how it was seen, and the fix. Then what held, how many doors were tried, only read or not looked at, and what this check does not cover.

> **Example:** *Serious. Anyone signed in can read every customer's orders by changing the number at the end of the address. Tried: user A opened an order of user B. Fix: the server must check whose order it is.*

**It must try, not only read.** Some tools refuse to make these attempts, or cannot start the copy. Then the first line of the report says "Read only", and the check stays open: try with another tool, or accept it knowingly.

**For one page,** the answer is short, in the chat, with one line written on the page; no separate report.

**Then you choose:** fix the serious ones, everything, some, or nothing. For each fix the agent first writes the attempt as a test, then closes the door, then tries again. If a key was exposed, removing it is not enough: you must change it where it was issued, and the agent tells you how.

> **Your part:** the check needs settings for a test copy. Never let it use the real database, and never run it against a site that is not yours.

**What it cannot do.** It never says "your app is safe": it says what it tried. It does not look at your hosting or at the accounts of the services you use. With payments, health data or many users, have a professional look too, before going online.

> **Partly proven:** on a public practice app made with faults on purpose it found all nine that its authors list, and six more. On the author's first small prototype it found a real error (a page that said "reserved" when nothing was), but the agent only read the code and ran the existing tests. With 0.14.0, on a second small prototype, it started the copy but mostly used it as intended, and said the check stayed open. Version 0.14.1 says that this does not count as an attempt; that has not been used yet.

**Next:** [Change your mind](#change-your-mind)

---

# Change your mind
**When:** you want something different from what you approved. Changes are normal: just say so, at any moment.

- **While it is being built:** the agent stops and shows what would change and what it touches: on the page, or in the spec and the plan. Nothing approved is edited until you accept; then it goes on.
- **After it is closed:** it is a new change. Say what you want, with `/nf-fix` or `/nf-idea`: the agent chooses the lane. Old pages and specs stay as they are, as history: `project/behaviour.md` is the page that says what the product does today.

IDs never change: a removed criterion stays listed as *Withdrawn*, and new ones get new numbers at the end.

**Next:** [Make a quick change](#make-a-quick-change)

---

# Make a quick change
**When:** a bug, or one clear change that touches nothing delicate. Command: [/nf-fix](#nf-fix).

```
/nf-fix When a list is empty, the "Share" button still appears. It should be hidden.
```

1. The agent finds the cause in the code.
2. It tells you in a few lines what happens today, what will happen, and how it will be proven. If you already said exactly what you want, it does not ask again.
3. You say yes. It writes a test that shows the bug, fixes it, runs the checks and saves a copy.
4. You look at the result. There is no document, no number and nothing to close.

If the change touches sign-in, permissions, people's data, money or stored data, it is not quick: the agent goes on with [one page](#say-what-you-want), and says why. The [automatic checks](#the-automatic-checks) notice files that look delicate, and ask the agent for a reason.

**Next:** [Keep saved copies with Git](#keep-saved-copies-with-git)

---

# Keep saved copies with Git

**Git** is a tool that keeps a history of your project: every saved copy (a *commit*) can be looked at or restored later. NodFirst uses it so that every approved step is saved.

- In the **Guided** way of working the agent proposes Git while setting up the project. If you agree, it saves a copy at each step of the work. It **never sends anything online** unless you ask; in Claude Code the tool also asks you to confirm.
- To go back, ask: "Show me the saved copies of the last week", then "Bring the project back to the copy called *Add the favourites list*". The agent explains what will be lost before doing it, and waits for your yes.
- If Git is not installed, the agent tells you how to install it. You can also work without it and copy the project folder before every step.
- **Each feature has its own branch,** a separate line of work: the main one stays as it was until you close the feature and choose to bring it in. Names, messages and version numbers follow the habits of your project.
- **Each saved copy says what changed,** in words anyone can read; its last line (`NodFirst: T2, feature 001`) tells the agent which step it was.
- In the **Team** way of working Git is required, with one review request per feature.

## The automatic checks
With Git, the agent proposes a small program, `nodfirst/tools/check.sh`, that looks at every saved copy before it is made. It installs nothing, and works the same with every AI tool. It refuses the copy when:
- a password, a key or a private file is about to be saved (it says where, never the value);
- the code is for a page or a spec that you have not approved;
- the tests do not pass (only for the agent's work, not for yours);
- a "quick" change touches files that look delicate, with no reason given.

The agent must fix the cause, not go around it. It is a net with known holes: it catches these mistakes, not every mistake. If your project already has checks of its own, they are left alone and the agent shows you the line to add. It works on the computer where it was turned on: on another computer, or in a new copy of the project, ask the agent to turn it on again (`/nf` reminds you). It recognises the agent's work by the last line of the message: a copy saved without that line is checked only for secrets. To turn it off, delete the file `.git/hooks/commit-msg`.

**Next:** [Update NodFirst](#update-nodfirst)

---

# Update NodFirst

**When:** a new version of NodFirst is out ([What's new](#whats-new)).

1. Paste the same sentence you used to install:
   ```
   Install NodFirst in this folder: read https://raw.githubusercontent.com/kaylit/nodfirst/main/INSTALL.md and follow it. Talk to me in my language.
   ```
   The agent sees that NodFirst is already there, says what it will replace, and waits for your yes. It replaces the `nodfirst/` folder and NodFirst's part of `AGENTS.md`; what is in `project/`, `specs/` and `docs/` is yours and stays.
2. Then it offers `/nf-start update`: it checks what changed, proposes additions to your profile (never removals), drafts any new project file the version adds (for example your business page) for you to approve, and refreshes the commands of your tool. Work in progress continues where it is.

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
Every change takes one of three lanes ([Say what you want](#say-what-you-want)).

```
Quick:     say it → yes → built and tested → done
One page:  idea → one page → yes → built in one run → (safety check) → you try it → closed
Full:      idea → spec → yes → plan with steps → yes → built → review in a new chat → you try it → closed
```

**Why three.** A document helps when there is much to agree on, and is only a cost when there is not. Tests by others in 2026 point the same way: written specs help on work that touches many files, and add nothing on small ones. So most work here has one page or none.

**Large and delicate are two different things.** The lane follows how much there is to do. The checks follow how delicate it is: one line about who may see people's data deserves more care than ten screens of text.

| Full lane | What it produces | In one sentence |
|---|---|---|
| Specify | `spec.md` | What you want and why, without technology |
| Clarify, Design *(optional)* | the same spec; `design.md` | No doubts left; what people will see |
| Plan | `plan.md` | How it will be built, and the steps |
| Second reading *(optional)* | an answer in the chat | Another chat looks for gaps before building |
| Build | the code and its tests | In runs, stopping where the plan says |
| Review | `verification.md` | An independent check, in a new chat |
| Close | your decision | Finished, with any problem left accepted knowingly |

**A sketch** is a prototype to try an idea: one approval, no review, labelled "not verified" until it becomes a real feature. When you have said how it went, one question closes it.

**One living document.** `project/behaviour.md` says what the product does today, and is updated together with the product. Pages and specs say what is about to change; once closed they are history, and nobody has to keep them up to date.

**The active feature** is the one being worked on; it is written in `project/profile.md`, so the commands know which one you mean. `/nf` can be used at any moment to see where it stands.

**Next:** [Ways of working](#ways-of-working)

---

# Ways of working

At the start, NodFirst asks how you want to work. You can change it later.

![Three ways of working. Guided, the default: you do not write code; everyday words, at most three questions at a time, everything explained. Solo: a developer alone; technical words, questions grouped, shorter answers. Team: several people review; approvals by role, a branch and a review per feature. In all three, nothing is built without a yes.](../../media/nodfirst-ways-of-working.svg)

| | **Guided** | **Solo** | **Team** |
|---|---|---|---|
| For whom | you do not write code | you are a developer working alone | several people review the work |
| How the agent talks | everyday words, at most three questions at a time | technical, all questions in one message | technical, all questions in one message |
| Approvals | yours, as the lane says | yours, as the lane says | each document approved by the right person (for example product approves the spec, engineering the plan) |
| Building | in one go; say "stop after every step" to look each time | in one go | one review request per feature |
| Saved copies (Git) | proposed | as you like | required |

The approvals never disappear: the ways of working change how things are said, not whether you are asked. **Guided** is the default.

**Next:** [Approvals and change requests](#approvals-and-change-requests)

---

# Approvals and change requests

**Only you approve.** Approval is explicit: a word, a click on "Approve", never silence. When you approve, the agent adds one line to `project/approvals.md` (date, what, your name) and changes the status of the document. A document without a line there is not approved. (A quick change has no document: your yes is in the chat, and the saved copy is the record.) Lines are never changed or removed, so the page is also the history of your decisions.

**A confirmation the agent cannot skip.** In Claude Code, the tool itself asks you before that page is edited, so you notice if the agent tries to approve something in your place: refuse. It is a strong signal, not a lock. With Git, the [automatic checks](#the-automatic-checks) add a second one, in every tool: code for a page that has no approval is not saved. In other tools (Grok Build, Copilot, Codex) the rule is written in the agent's instructions, and there is no confirmation by the tool.

**What you are approving.** Every page, spec, design and plan proposed for approval starts with at most five lines in everyday words: what changes for the people who use the product, what the agent decided for you, what is left out, and the risks. You can approve from that box alone; the rest of the document is mainly for the agent and the checks. How to read it: [Approve something](#approve-something).

**Interpretations.** Whenever your words could be read in two ways, the agent says which reading it chose. It never decides silently: no feature, licence, setting or tool that nobody named.

**Change requests.** An approved document is never edited first, not even when you change your mind. The agent first proposes the change: what changes and why, what it removes or makes unnecessary, which steps and tests it touches, and which approvals you will give again. It edits only after you accept. This keeps every approved document true to what you approved.

**One lighter case** needs your yes but no new approval: a newer version of a development tool, within the rule the plan sets, to fix a known security problem.

**After an approval** the agent offers the next step as a choice; you never have to remember a command. How to do it: [Change your mind](#change-your-mind).

**Next:** [Your business page](#your-business-page)

---

# Your business page

`project/business.md` is one page about your project as a business, not as code. The agent writes it when the project is set up, and reads it when a feature touches one of its points.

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

**A test** is a small program that checks one behaviour, for example "an empty name is refused". NodFirst asks for tests for every rule and every important flow. For rules on data, money or security, for calculations such as dates, and for fixes, the test is written **before** the code and shown failing first; for layout, colours and texts it may come with the code. A test that cannot fail proves nothing. Each test carries the number of the criterion it proves (AC3). On a page, what is easy to see may be proven by your own trial instead of a test; rules on data, money or security always have one, and it includes an attempt to get through.

**Tests stay away from real data.** A test that writes to a database refuses to start unless it is a test one. Keep a separate one for tests, and never let your project's local settings point to the real one.

**One single check.** All the automatic checks of your project (tests, style, known security problems in the components used) run with **one command**, written in your profile. A piece of work is finished only when that command passes. You never need to run it yourself: the agent does, and tells you the number of tests.

**A check that runs beats a rule that is read.** An agent usually follows written rules, and sometimes does not. So the few that matter most are also a small program that runs at every saved copy: [the automatic checks](#the-automatic-checks). What passes is not proof of quality; it only means that those mistakes were not found.

**What only a person can check** (a real phone, a screen reader, an account in a store) is never pretended: it becomes a line for you to try, or is named as not checked.

**Features that use AI.** An AI's answers change from one run to the next, so ordinary tests are not enough. The code around the AI is tested normally, and the AI's answers are checked with an **evaluation set**: a fixed list of example questions with the expected answers, and a minimum score. Running it costs money, so you decide how often.

**Searched today, never from memory.** What an AI remembers is months old. So the agent searches the web, official sources first, and writes the source and the date: when the project is set up (laws, risks and good practice of your kind of business); on every page that touches something delicate or adds something new (what is recommended today, known faults); in every plan; and in `/nf-safe` (faults published for the parts your product uses). It does not search to change a text or a colour. If your tool cannot search, it must say "not checked". Ask "Where did you check this, and when?" whenever one is missing.

**Next:** [Independent verification](#independent-verification)

---

# Independent verification
The agent that wrote the code should not be the only one to say it is right. So where a mistake could hurt someone, another chat looks at the result, ideally with another model. It reads only the files and the code, never the chat in which the code was written.

| | [`/nf-safe`](#nf-safe) | [`/nf-review`](#nf-review) |
|---|---|---|
| The question | can someone get in where they should not? | does it do what the spec says, and nothing else? |
| When | a page that touches something delicate; the whole product, before going online or at any time | a feature of the Full lane (it includes the first question) |
| How | it starts a copy with invented users, and tries | it runs the checks, reads code and tests, and tries |

**A refusal must be for the right reason.** When an attempt is refused, the agent also checks that the same action works for the person who is allowed. Otherwise a refusal proves nothing: the pass may simply have expired.

**After a fix, everything is tried again.** Fixes bring problems of their own.

**Problems by their effect on people.** Each problem says what someone could do or suffer, in everyday words, and how it was seen: tried, or only read.

**Its verdict cannot be bent.** When you close a feature with problems left, your decision is written next to the verdict; the verdict never changes to fit it.

If nothing delicate is involved, the tests and your own trial are enough, unless you ask for more.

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
| `project/behaviour.md` | What the product does today, one line per rule. The one document that is always kept true |
| `project/safety.md` | The last report of `/nf-safe` on the whole product |
| `project/lessons.md` | What went wrong and the rule added so it does not happen again |
| `specs/001-name/` | One feature: its page (`feature.md`); or, in the Full lane, spec, design, plan and verification; or `sketch.md`. History, once closed |
| `docs/decisions/` | Lasting technical decisions, with what else was considered |

**Who writes what:** the agent writes every file; you approve. You write only your idea, your material, your answers and your approvals.

**Next:** [Modules](#modules)

---

# Modules

NodFirst has general rules for every project, and **modules**: extra rules for one kind of project. A module adds checks; it never removes one.

![The NodFirst rules are the same for every project; modules add rules for one kind of project: web, backend, mobile, desktop, library, AI features, automations and data.](../../media/nodfirst-modules.svg)

When you set up the project, the agent proposes the modules that fit, and you confirm. **Several at once are normal:** a web app with accounts needs `web` and `backend`; a phone app with a server needs `mobile` and `backend`; a chatbot on a website needs `web` and `ai`; a scheduled report needs `data` and `automation`. The chosen modules are listed in your profile; the agent reads the rules that touch the work at hand.

**Modules point to current sources.** No module chooses a technology for you, and each is checked against current sources when it is used: the agent looks for newer versions, standards and laws in its area. A module is a starting point, not the last word.

**Not yet proven.** Each module says how far it has been used. If one has not been fully proven, the agent tells you so once, when the project is set up. You can say yes: its rules are an informed starting point, some checks need you, and you are asked to note in `project/lessons.md` whatever turns out wrong. If you decline a module, the agent tells you which checks you lose, and keeps those topics in your business page.

**Accounts and consoles** (app stores, cloud services, certificates) are always created by you: the plan marks them "Human action". Checks that need a real phone or computer are done by you too, and the agent tells you exactly what to try.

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

> **Note:** *For developers.* A module has rules, typical quality gates, and checklists for the spec, the design, the plan and its steps; the files are in `nodfirst/modules/`. A new module starts not yet proven, written from current guidance with its sources; the first real project of that kind reviews it.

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
| [`/nf-idea`](#nf-idea) | Say what you want: the agent chooses the lane |
| [`/nf-fix`](#nf-fix) | A bug, or one clear change |
| [`/nf-safe`](#nf-safe) | Tests, on a copy of your product, who can see or do what they should not |
| [`/nf-build`](#nf-build) | Builds, or goes on from where it stopped |
| | **Only for large or special work** |
| [`/nf-plan`](#nf-plan) | How a large feature will be built, with its steps |
| [`/nf-check`](#nf-check) | A second reading of spec and plan, optional |
| [`/nf-review`](#nf-review) | The independent check of a large feature, and closing it |
| [`/nf-clarify`](#nf-clarify) | Removes doubts from a page or a spec |
| [`/nf-screens`](#nf-screens) | The screens of a large feature |
| [`/nf-style`](#nf-style) | Colours, fonts and components, once per project |

Most days you need three: `/nf-idea`, `/nf-fix` and `/nf`. You can also just write what you want, without a command.

Each command follows its instruction file in `nodfirst/playbooks/`: that file is written for the agent; these pages are written for you.

---

# /nf-start

**What it does.** Sets up NodFirst in a new project: your goal, your business page, the way of working, saved copies, the project profile, and the short commands for your tool.

**When.** Once, at the start, in a folder that holds only the kit. The very first time the commands do not exist yet, so write `follow nodfirst/playbooks/init.md` instead.

**What you type**
```
/nf-start A personal habit diary on my phone, no account.
/nf-start update
/nf-start complete
```
The second form is for after a new version of NodFirst ([Update NodFirst](#update-nodfirst)); the third finishes the short set-up of [a prototype](#a-prototype), before it becomes a real product.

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

**What you get.** The project profile with the commands it found, what the product does today (`project/behaviour.md`, with the detail in `specs/000-current-behaviour/`), a list of risks with a suggested first step for each, your business page, the roadmap and the commands for your tool.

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

**What you get.** Where you are in one sentence; what is waiting for you (decisions, approvals, actions outside the computer); the next step as a choice (with its command, for reference), and whether to start a new chat; warnings, for example a product online that `/nf-safe` has never looked at, automatic checks that are off, or business research more than a year old.

**For the agent:** [`next.md`](playbooks/next.md)

---

# /nf-idea
**What it does.** Turns your idea into something you can say yes to. The agent reads the code, chooses the lane, asks what it needs in one message, and writes one page (or, for the few cases that need it, a spec).

**When.** For anything new, and whenever you change your mind about something not yet closed.

**What you type**
```
/nf-idea Users can save a recipe and mark it as a favourite. Not included: sharing.
/nf-idea Material: brief.docx, notes.txt, screens/home.png
/nf-idea I want to try an idea: a page where guests vote the next song. A sketch is enough.
/nf-idea from sketch 002
```

**What you get.** `specs/NNN-name/feature.md`; after your yes, it goes on to build. Full lane: `spec.md`. Sketch: `sketch.md`.

**Before you say yes.** It is what you want; the delicate parts are named; what was decided for you is fine; nothing you did not ask for; no open question.

**Guide:** [Say what you want](#say-what-you-want) · **For the agent:** [`small.md`](playbooks/small.md), [`specify.md`](playbooks/specify.md)

---

# /nf-clarify

**What it does.** Finds the sentences of a page or a spec that could be read two ways, and asks you about them, with options and a recommendation.

**When.** Optional: the spec has open questions, you wrote it yourself, or you feel the agent guessed.

**What you type**
```
/nf-clarify
```

**What you get.** The same spec, updated, with *Changes*, *Interpretations* and *Still open*. When nothing can be read two ways, say "the spec is clarified". Then approve the spec as usual. For a text of your own, use `/nf-idea` with it first.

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

**When.** Optional, Full lane, after the spec, for features with screens.

**What you type**
```
/nf-screens Screens: sign in, create account. Material: design/signin.png (follow it), Figma link (inspiration).
```

**What you get.** `specs/NNN-name/design.md`.

**Before you approve.** Each screen matches your material; the agent read your images correctly; each message says the right thing; every state is there; nothing the spec does not allow.

**Guide:** [Design the screens](#design-the-screens) · **For the agent:** [`design.md`](playbooks/design.md)

---

# /nf-plan

**What it does.** Full lane: decides how the feature will be built, and in which steps. It asks you, in one message, only about choices with a cost, an account, a lasting effect or something people will see.

**When.** After the spec (and the design, if any) is approved.

**What you type**
```
/nf-plan
```

**What you get.** `specs/NNN-name/plan.md`, with the steps, and decision records in `docs/decisions/` for lasting choices.

**Before you approve.** Costs, accounts and anything you cannot undo named; where people's data is kept and for how long; versions and prices with source and date; how it will be tested.

**Guide:** [Review the plan](#review-the-plan) · **For the agent:** [`plan.md`](playbooks/plan.md)

---

# /nf-check
**What it does.** Full lane, optional: another chat reads spec and plan before anything is built, and looks for what would make the product wrong: something nobody tests, two sentences that contradict each other, a failure nobody thought of.

**When.** After the plan is approved, **in a new chat**. Worth it for payments and for moving stored data.

**What you type**
```
/nf-check
```

**What you get.** At most ten findings in the chat, the most serious first, each with its fix. No file. You choose which fixes to apply.

**Guide:** [Review the plan](#review-the-plan) · **For the agent:** [`analyze.md`](playbooks/analyze.md)

---

# /nf-build
**What it does.** Builds the approved steps in one run, tests included, or goes on from where it stopped. After your yes to a page it starts by itself: you need this command only to resume, or for a large feature.

**What you type**
```
/nf-build
/nf-build T5
```

**What you get.** The code and its tests, a saved copy per step, and at each stop at most five lines: what you can try, the number of tests, what you must do, what was left undone.

**Guide:** [Build a large feature](#build-a-large-feature) · **For the agent:** [`implement.md`](playbooks/implement.md)

---

# /nf-review
**What it does.** Checks a feature of the Full lane independently, against the spec, the plan and the rules, tries to get through it, and then lets you close it. For a page, use [`/nf-safe`](#nf-safe).

**When.** After the last step, **in a new chat**, ideally with another model.

**What you type**
```
/nf-review
/nf-review close accept F3: the time is shown in UTC, fix it in the next feature
```

**What you get.** `specs/NNN-name/verification.md` with a verdict (*not verified*, *partly verified*, *verified*, or *verified; release checks deferred*), each problem with who could meet it, and the lines for you to try. When you close, `project/behaviour.md` is updated, and what you put off goes to the roadmap.

**Guide:** [Check and close a feature](#check-and-close-a-feature) · **For the agent:** [`verify.md`](playbooks/verify.md), [`close.md`](playbooks/close.md)

---

# /nf-safe

**What it does.** Tests your own product, on a copy with invented people: can an outsider, or a curious user, see or do what they should not? Then it tells you in everyday words what someone could do. For a page just built, it also closes it with you.

**When.** Before going online; on a product already online that nobody has checked; after a page that touches something delicate. **In a new chat.**

**What you type**
```
/nf-safe
/nf-safe 004
```
Alone, it looks at the whole product (or at the page just built, if one is waiting for it); with a number, only at that feature. In a project without NodFirst, use the sentence in [Check if your app is safe](#check-if-your-app-is-safe).

**What you get.** The problems, the most serious first, with the fix for each; what held; what was not looked at. For the whole product, also `project/safety.md`. Nothing is changed until you choose what to fix.

**Guide:** [Check if your app is safe](#check-if-your-app-is-safe) · **For the agent:** [`safe.md`](playbooks/safe.md)

---

# /nf-fix
**What it does.** The Quick lane: finds the cause, tells you in a few lines what will change, and after your yes makes the change, with a test. No document, nothing to close.

**When.** A bug, or one clear change that touches nothing delicate. If it does, the agent goes on with one page and says why.

**What you type**
```
/nf-fix When a list is empty, the "Share" button still appears. It should be hidden.
```

**What you get.** The change, its test, one saved copy, and three lines: what works now, the tests, what to look at.

**Guide:** [Make a quick change](#make-a-quick-change) · **For the agent:** [`fix.md`](playbooks/fix.md)

---

# Look up
<!-- section -->
Pages to look things up: the cycle on one page, words, files, the status of each part, examples and versions.

---

# The cycle on one page
Keep this page at hand. Lost? Type `/nf`.

| You want… | You type | Before you say yes | New chat? |
|---|---|---|---|
| to set up (once) | `/nf-start <a few lines>` (say if it is a prototype), or `/nf-adopt` if the code exists | you recognise your project · the risks of your business are named · what the agent decided by itself, technology included, is fine | then a new one |
| a bug fixed, one clear change | `/nf-fix <what is wrong>` | the few lines say what you mean · then look at the result |  |
| something new | `/nf-idea <idea>` | the page says what you want, and what was decided for you · the delicate parts are named · costs, accounts and data are clear · nothing you did not ask for · then try it | for each new idea |
| to know if it is safe | `/nf-safe` | nothing to approve: read what someone could do, then choose what to fix | yes |
| to go online | "I am putting it online" | `/nf-safe` run on the whole product · each *at release* line done, in order |  |
| to try an idea | `/nf-idea <idea>, a sketch is enough` | the idea to test and how you will know are clear · the shortcuts are listed · at the end, say how it went |  |

**Only when the agent says it takes the Full lane:**

| Step | You type | Before you say yes | New chat? |
|---|---|---|---|
| Spec | `/nf-idea` | the box matches what you want · numbers agree · what goes wrong is described · nothing extra · no open question |  |
| Plan and steps | `/nf-plan` | costs, accounts and what cannot be undone are named · where people's data is kept · sources with dates · you like where it will stop |  |
| Second reading *(optional)* | `/nf-check` | choose which fixes to apply | yes |
| Building | `/nf-build` | at each stop: try it · the tests passed · nothing extra | after a long run |
| Review | `/nf-review` | read the verdict, then answer the lines to try | yes |
| Closing | `/nf-review close accept F3: <reason>` | every problem left is accepted by you, with a reason |  |

---

# Glossary

- **Acceptance criterion (AC):** a concrete example that shows the product does what you want.
- **Agent:** the AI that reads files, writes files and runs checks for you.
- **Approval:** your explicit "approved", written or chosen from the options. Only you give it.
- **Approvals record** (`project/approvals.md`): one line for each document you approved or closed; a document without a line is not approved.
- **Automatic checks:** a small program that looks at every saved copy before it is made: secrets, approvals, tests ([more](#the-automatic-checks)).
- **Backend:** the part of a product users do not see: stores data, applies rules, talks to other services.
- **Behaviour page** (`project/behaviour.md`): one page with what the product does today; the one document always kept true.
- **Branch:** in Git, a separate line of work that is merged when it is ready.
- **Business page** (`project/business.md`): your goal, the people involved, the legal and business risks with their sources, running costs; written at `/nf-start` or `/nf-adopt`, read when a feature touches one of its points.
- **Change request:** what the agent proposes when an approved document must change (it is wrong, or you changed your mind): what changes, what it touches, which approvals you give again. Nothing approved is edited until you accept it.
- **Chosen stack:** the language, framework or hosting you or your team already want; recorded in the profile, and used by the plan instead of researching alternatives.
- **Commit:** in Git, a saved copy of the project.
- **Constitution:** the core rules of NodFirst, the same in every project (`nodfirst/constitution.md`).
- **Contrast:** the difference in brightness between text and its background; low contrast is hard to read.
- **Decision record:** a short note saying what was decided, why, and what else was considered.
- **Design system:** the shared rules for how everything looks and behaves.
- **Evaluation set:** for features that use AI, a fixed list of example questions with the answers expected, and a minimum score; it checks that the AI still behaves after every change.
- **Feature:** one thing the product does; has its own folder under `specs/`.
- **Follow-up:** something left for later when you close a feature (an accepted problem, a check, an unfinished step); listed under Follow-ups in the roadmap.
- **Gate:** a condition that must be met: an approval, or a quality check.
- **Git:** a tool that keeps the history of a project, so any saved copy can be restored.
- **Interpretation:** a choice the agent made where your text could be read in two ways.
- **Lane:** how a change travels: *Quick* (no document), *One page*, or *Full* (spec, plan, review). The agent chooses it, you can say otherwise.
- **Mode A / B / C / D:** names used in the instructions of `/nf-idea`: a new idea / a revision / your own material / a sketch that becomes a feature. You do not need them.
- **Module:** extra rules for one kind of project (web, mobile, AI features, automations…).
- **Plan:** how the feature will be built.
- **Playbook:** the instructions file the agent follows for one step.
- **Profile (project):** `project/profile.md`, the description of your project and how you work.
- **Pull request:** in Git hosting services, a request to review and merge a branch.
- **Quality checks:** automatic checks (style, correctness, tests) that run with one command.
- **Requirement (R):** in a spec, something the product must (MUST), should (SHOULD) or may (MAY) do.
- **Shortcut:** in a sketch, a corner cut on purpose (for example "data is lost when the page closes"); each becomes a criterion if the sketch becomes a feature.
- **Sensitive area:** a delicate part of the product (sign-in, permissions, personal data, money, deleting data, secrets, anything open to anyone): it always gets automatic tests and an independent check.
- **Sketch:** a quick prototype to test an idea; labelled "not verified" until it becomes a real feature.
- **Spec:** the written description of a feature.
- **Step:** one piece of the work, with a result you could see or try.
- **Test:** a small program that checks one behaviour.
- **Try it yourself:** the few lines you follow on the real product before a feature is closed.
- **Verification:** the independent check of the finished code against the spec.
- **Way of working (working profile):** Guided, Solo or Team: how much the agent explains and how often it stops.
- **What you are approving:** the lines at the top of every document you approve: what changes, what the agent decided for you, what is left out and the risks.

---

# Where everything is

```
AGENTS.md                short rules every agent reads first
CLAUDE.md                points to AGENTS.md (for tools that read CLAUDE.md)
nodfirst/                THE KIT – replaced on update, never edited
  VERSION                kit version
  CHANGES.md             what each version asks a project to do when updating
  constitution.md        core rules C1–C15, lanes, ways of working
  manual.md              this manual
  playbooks/             one instruction file per command
  templates/             empty forms: page, spec, plan, design, sketch
  tools/check.sh         the automatic checks
  modules/               extra rules by kind of project
  adapters/              command files for coding tools, and the confirmation rules for Claude Code
project/                 YOUR PROJECT – never touched by updates
  approvals.md           what you approved or closed, and when
  profile.md             active feature, way of working, scope, commands, quality checks, exceptions
  business.md            goal, people involved, legal and business risks, running costs
  roadmap.md             features in order, and follow-ups
  behaviour.md           what the product does today: always kept true
  safety.md              the last report of /nf-safe (created when needed)
  lessons.md             what went wrong and which rule was added
  design-system.md       colours, fonts, components (created when needed)
specs/001-name/          feature.md (one page)
                         or, for a large feature: spec.md · design.md · plan.md · verification.md · design/ (images)
                         or sketch.md; history, once closed
docs/decisions/          decision records
```

**Who writes what:** the agent writes every file; you approve. You write only your idea, your material, your answers and your approvals.

**If files disagree, this order wins:** the constitution (with your profile's exceptions), then `project/behaviour.md` for what is not being changed, the page or the spec, the design, the plan, and last the code. The agent stops and asks when they conflict.

---

# Status of the kit

NodFirst says honestly what has been used for real. "Not yet used" does not mean "does not work": it means nobody has tried it on a real project yet.

| Part | State |
|---|---|
| The short set-up of a prototype | used once (0.14.0): it asked nothing about use and built less than was meant; its question, new in 0.14.1, not yet used |
| One question to close a page or a sketch, `/nf-safe` that closes the page | **new in 0.14, not yet used** |
| The Quick and One page lanes, the shorter rules, the living behaviour page | used once each by the author, on a small prototype in Codex (0.13); not yet on a product in use |
| The Full lane with the steps inside the plan, building in runs | new in 0.13, not yet used |
| The automatic checks | used on one small prototype, on a Mac (0.13); their own tests pass on Linux; not yet used on Windows |
| `/nf-safe` | tried by the maintainer's agent on a public practice app: all nine listed faults found, and six more; used once on a small prototype: one real error found, but no attempts of its own made; with 0.14.0, on another, mostly normal use and no hostile attempt (answered in 0.14.1, not yet proven) |
| The earlier, longer forms of `/nf-start`, `/nf-idea`, `/nf-plan` and `/nf-build` | proven on two projects before the first release, used on three more after it |
| Working profile Solo, Git checkpoints, command files for Grok Build (formerly Cursor) | used on two real projects |
| `/nf-screens`, `/nf-review` (with its re-run rule), closing a feature after `/nf-review` | used on two real projects and two trial runs (closing six times, once after a partial verification) |
| Working profile Guided, command files for Claude Code, "What you are approving" box, `project/behaviour.md` | used three times, in trial runs by the maintainer (the last one: the habit diary, 0.8.1); not yet used by a non-technical person |
| `/nf` with its drift warning | used twice, in trial runs |
| Working profile Team, command files for other tools | new in 0.1, not yet used |
| `/nf-fix`, in its earlier form with a short spec | used once |
| `/nf-start update` | used several times on two projects |
| `/nf-adopt` | used once (a live product with three apps and three repositories) |
| Several Git repositories, Baseline in the profile, Follow-ups from adoption, research by default for a live product | used once, on one feature across three repositories |
| Reading the code before changing what an adopted product does; adding missing behaviour to the current-behaviour spec | new in 0.9.2, used once |
| Five-line reports, change requests before edits, severity by impact in `/nf-review`, Follow-ups in the roadmap, lightest stack first | used on three runs |
| Goal first, business research and `project/business.md`, no fixed number of questions in `/nf-start` | new in 0.7, used once (habit diary) |
| Numbered choices for questions and approvals, chosen stack in the profile | new in 0.8, used once (habit diary): choices were missed as plain text, fixed in 0.9 |
| Branches, messages and version tags as the project does them; going online after closing; no new problems compared with the starting point; tests that refuse real data | new in 0.12, not yet used on a real feature |
| The sketch, a sketch that becomes a feature, checks at release, personal data in your material | new in 0.9, partly used |
| Reading big files by searching, no re-reading, quiet test and install runs | new in 0.10.3, not yet used |
| The confirmation on the approvals record in Claude Code | tried once, in a test folder, with edits accepted automatically: it asked, and a refusal wrote nothing |
| Installing and updating with one sentence, the approvals record, *Try it yourself* | used on one real feature (0.11.0 and 0.11.1) |
| A link to the files before every approval; questions as text in Grok Build | new in 0.11.1 and 0.11.2, not yet used |
| `/nf-idea` from your own material, `/nf-clarify`, `/nf-style`, `/nf-check` in its optional form | written, not yet used |
| Module `library` | proven (on a sandbox project) |
| Module `web` | partly proven, on two projects and two trial runs |
| Module `backend` | used twice, not yet reviewed line by line |
| Modules `mobile`, `desktop` | written from standard practice, not yet used |
| Module `automation` | partly proven: an n8n workflow file imported and working, on one sketch |
| Modules `ai`, `data` | new in 0.8, written from current guidance, not yet used |

Every "not yet used" part improves with its first real use: note what you find in `project/lessons.md`.

---

# Worked examples

The `examples/` folder of the NodFirst repository holds real documents. Each is also on the documentation site. They were made with earlier versions, with more documents than today (a separate list of tasks, an analysis): read them for the boxes, the questions and what the checks found.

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

## 0.14.1 — ask how it will be used
From the first use of 0.14.0, on a small prototype.
- **The short set-up asks how it will be used** (who does what, what the others see), and its summary says what the product will not do. Before, it decided alone and built something else.
- **A sketch only if you ask for one,** and it ends with one question that closes it.
- **`/nf-safe`:** loading pages the normal way is not an attempt.
- **In Codex** you can type `$nf-idea` even if no list appears.

## 0.14.0 — shorter chats, one question to close
From the first measured use of 0.13, on a small prototype. The cost came mostly from one long chat, where each step carried everything said before.
- **A new chat after the set-up.** The agent stops there and gives you the words to paste.
- **A short set-up for prototypes.** Say it is a prototype with invented data: fewer questions, a shorter profile. `/nf-start complete` does the rest before it becomes a real product.
- **One question closes a page:** the page, a lesson, bringing the work into the main line.
- **`/nf-safe` for one page is shorter, and closes it** in the same chat. It must make attempts of its own; if it only read the code, it says so in the first line and the check stays open.
- **Trying the result is yours.** The agent no longer offers to do it in your place.
- **The technology is named** in the summary you approve, and the agent says when the commands will arrive.
- **Adding an optional detail** to a file or a format, without breaking what exists, can be a quick change.
- **A real browser once,** for anything with a screen: in that run it found a form that did not work although every test passed.
- **What is less than before:** a prototype starts without the research on laws and risks; a page's safety check leaves one line, not a report.
- **To update:** paste the installation sentence ([Update NodFirst](#update-nodfirst)), then accept `/nf-start update`.

## 0.13.0 — light by default, strict where it matters
The method cost too much for what most work needs. This version changes what NodFirst is: no longer a series of documents, but a safety net.
- **Three lanes.** Quick, with no document, for a bug or one clear change; one page for most features; spec and plan only for payments, a new way to sign in, a new role, stored data at risk, or something really large. The agent chooses and tells you why.
- **Fewer stops.** Questions all in one message; building in one go; the lines to try all together. The separate list of steps, its command `/nf-steps` and the required check of the documents are gone.
- **Much less to read, for the agent too.** For one page with something delicate the agent reads about a third of the rules it read before.
- **`/nf-safe`.** Tries to get into your product, on a copy, and tells you in everyday words what someone could do. It works also on apps not built with NodFirst.
- **Automatic checks.** At every saved copy a small program looks for passwords, missing approvals and failing tests.
- **Searched today, not remembered.** For delicate or new things the agent looks up current good practice and known faults, with source and date.
- **One living document.** `project/behaviour.md` is the page kept true; pages and specs are history once closed.
- **What is less than before:** a quick change leaves no document; a large feature has no required check of the documents before building; the choice of the lane relies on the agent's judgement, which is why it looks back at the work at the end, and why the automatic checks ask for a reason.
- **To update:** paste the installation sentence ([Update NodFirst](#update-nodfirst)), then accept `/nf-start update`. Work in progress continues as it began.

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
Tokens are what your AI plan counts. What costs is not the length of the documents but the length of the chat: everything in it is processed again at every answer.
- **A new chat for each new piece of work,** and always after the set-up. In a real run, a one-word answer late in a long chat used about 450,000 tokens; in another, building in the same chat as the set-up made every step carry about 50,000 tokens it did not need.
- **A prototype? Say so.** The set-up is much shorter.
- **Try the result yourself.** Asking the agent to do your part cost, in one run, 600,000 tokens.
- **Answer everything in one message.** "ok to all, but the second one is no" saves a round.
- **Say clearly what you want.** An exact request goes through the Quick lane without a question.
- **Do not ask for the Full lane** when one page is enough.
- **Use a standard-speed setting:** in some tools the fast one costs more.

NodFirst still uses more than asking the agent directly: it writes the page, the tests, and does the safety check. **Measured once,** on 24 December 2026, with the same small prototype in Codex: 21% of a five-hour allowance with NodFirst 0.13.0, set-up and safety check included; 5% with the tool's plan mode and a plain request to check its safety. Both versions had the same error, a confirmation shown when nothing had been saved: only NodFirst's check found it. Version 0.14.0 removed part of that waste. Its one run used 8% and 2.2 million tokens against 7.8 million, but it also built less than was asked, because it did not ask how the product would be used: that figure does not compare. Version 0.14.1 asks; how much it saves is still to be measured. For someone who can judge the code alone, a clear and harmless change may not need it.

## Can I add a tool that saves tokens?
Yes. Tools that shorten command output or the agent's replies work alongside NodFirst, which already keeps reports short and reads only what the work needs. NodFirst does not make the agent write telegraphically: what you approve must stay clear. If you add such a tool, compare what your AI tool reports for the same kind of work with and without it.

## How long does it take?
It depends on the product. A whole small product, the BuddySplit example (one screen, twelve tasks), went from the first message to the closed feature in under an hour and a half; the habit diary of the [tutorial](#tutorial-a-habit-diary) (seven screens, eighteen tasks) took about three hours with kit 0.8.1. A single switch in a live product of three apps took an hour and three quarters with 0.11, far too long: the lanes of 0.13 come from there. Their time on a real product is still to be measured.

## Do I have to read every document?
No. Every document starts with **What you are approving**: five lines in your language that are often enough to decide. The rest is mainly for the agent and the checks; read it when something in the box surprises you.

## Can I write in my own language?
Yes. Talk to the agent in any language: everything it shows you is in your language. Specs and project documents are written in English unless you ask for another language; the agent shows you this choice at the start.

## Why start a new chat?
The agent re-reads the files instead of relying on a long chat, so nothing depends on what it happens to remember, and a short chat costs less. Start one for each new piece of work. For `/nf-safe` and `/nf-review` it matters even more: an agent that did not write the code checks it with fresh eyes.

## Can I stop and continue another day?
Yes. Everything is in the files. When you come back, type `/nf`: it tells you where you are and what to type.

## What if the agent makes a mistake?
Stop it and ask it to explain in everyday words. With Git you can go back to any saved copy. Most situations are in [Something went wrong](#something-went-wrong).

## Can I change my mind after approving?
Yes, at any time. The agent shows what would change first, and changes nothing approved until you accept it. See [Change your mind](#change-your-mind).

## Is my data safe?
NodFirst itself is a set of text files: it sends nothing anywhere. Your AI tool reads the files of your project, under the terms of its provider. Never paste passwords or keys into the chat; the agent is told never to read or print secrets. Before attaching a file, remove or change the data of real people in it: if the agent finds some, it tells you and keeps it out of tests and saved copies, but what it has read has already reached the AI service. For the product you build, privacy is one of the delicate parts that always get tests and a check.

## Can I use NodFirst on a project that already exists?
Yes, with `/nf-adopt`: the agent reads the project without changing it and writes what it does today. See [Adopt a project that already has code](#adopt-a-project-that-already-has-code). If you only want to know whether it is safe, you do not need to install anything: see [Check if your app is safe](#check-if-your-app-is-safe).

## Does NodFirst make my app safe?
No tool can promise that. NodFirst makes the agent ask about the delicate parts, test them, and try to get through them; and it tells you what it did not look at. With payments, health data or many users, have a professional look too.

## Can I use it with a small model on my own computer?
Not for the whole method. Two models of that kind, tried on a laptop in December 2026, skipped files or wrote that work was done when it was not. Use a more capable model, or keep a small one to questions and quick changes that you check yourself.

## Does it work for things that are not websites?
Yes. Modules cover web apps, the behind-the-scenes part of a service, phone apps, desktop programs, code libraries, AI features, automations and data reports. Without a module, the general rules still apply. See [Modules](#modules).

## I am a developer. Is this for me?
It depends on the work. If you know the code and the change is clear, asking your agent directly (or its plan mode) is quicker and costs less. NodFirst is worth it where a mistake costs a lot, where someone else must understand later what was decided, or when several people approve: choose Solo or Team. `/nf-safe` is useful on its own.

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
| The agent edits an approved document before you agreed | it broke the change-request rule | "Bring back the approved version and show me the change first." Note it in `project/lessons.md` |
| The agent adds something you did not ask for | it filled a gap on its own | "Remove it and explain why you added it." Note it in `project/lessons.md` |
| Nothing moves for many minutes | a test run waiting, often for a test server left running | "Are you stuck? Stop the servers you started and run the tests once." |
| A saved copy is refused: "NodFirst: nothing was saved" | the automatic checks found something | let the agent fix the cause. If a harmless line looks like a secret, the message says how to mark it. Never accept "I will skip the check" |
| "NodFirst checks not found" when saving | the `nodfirst` folder was moved or renamed | "Turn the automatic checks on again" |
| The report of `/nf-safe` says "Read only" | the copy could not start, or the tool refused to make attempts | allow it to start the copy, or try with another tool; accept it only if you know what you leave open |
| The agent answers your *Try it yourself* lines | those are yours | "Leave them open: I will try them" |
| `/nf-safe` wants to use your real database or your live site | not allowed | "Stop. Only on a copy with invented data." |
| The agent asks you to type a command | the next step should be a choice | "Offer it as a choice and start it when I choose" |
| The agent uses technical words | the plain-language rule is not followed | "Explain this in everyday words and say what it changes for users." If it keeps happening, check that the profile says Guided |
| The work is blocked: a program is missing | the computer lacks something | install what it names (the agent explains how), then `/nf-build`. Never accept "lower the version to continue" |
| `/nf` warns about changes made without NodFirst | someone changed the code in another way | if they changed what the product does, let the agent update `project/behaviour.md` |
| `/nf-check` or `/nf-review` finds a contradiction | the documents or the code disagree | say which one is right; the agent aligns the other |
| A page touches sign-in, people's data or money, and says "Sensitive areas: none"; or the agent calls such a change Quick | the agent judged it wrongly | "This is sensitive: name it on the page, test it, and check it with /nf-safe" |
| The agent takes the Full lane for something simple | it is not sure it fits a page | "One page is enough", unless it takes payments, adds a way to sign in or a role, or moves stored data |
| Too many questions, or too many stops | it is not following the short road | "Ask me everything in one message, with your suggestions" or "Go on until it is finished" |
| The agent cannot open your Figma link | many agents cannot | export the screens as images; copy the colour and font values |
| The agent says "tests pass" but shows nothing | an unverified claim | "Show the command and its result" |
| A version, price, law, limit or security choice has no source | it may come from memory, and be out of date | "Search for it now and tell me the source and the date" |
| The file for n8n, Make or another tool does not import | it does not match the version you use | tell the agent your tool's version (in the tool's settings or help page) and ask it to check that version's documentation and write the file again |
| The `/nf…` commands do not appear | you have not approved the set-up yet (they arrive after your yes, in a new chat), or they are not installed for your tool | after the yes: "Install the NodFirst commands for <your tool>" (the agent follows `nodfirst/adapters/README.md`), or write "follow `nodfirst/playbooks/<name>.md`" |
| In Codex, typing `$` shows no list of commands | the list is not shown, though the commands may be there | type the whole name, for example `$nf-safe`, in a new chat; if the agent does not follow it, say "follow `nodfirst/playbooks/safe.md`" |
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
