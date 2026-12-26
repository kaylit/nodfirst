<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="media/nodfirst-logo-dark.svg">
    <img src="media/nodfirst-logo-light.svg" alt="NodFirst" width="400">
  </picture>

  <h3>Build with your AI agent. Know what it made, and who can get in.</h3>

  <p>Your agent builds. NodFirst makes sure that you agreed, that the delicate parts were tried,<br>
  and that the description of your app stays true.</p>

  <p>
    <img alt="Version 0.16.1" src="https://img.shields.io/badge/version-0.16.1-1B4A7A">
    <img alt="MIT licence" src="https://img.shields.io/badge/licence-MIT-177A4F">
    <img alt="Install with one sentence" src="https://img.shields.io/badge/install-one%20sentence-0D2240">
  </p>

  <p><a href="https://kaylit.github.io/nodfirst/"><strong>Read the documentation →</strong></a></p>
</div>

---

## What it is

AI agents build quickly. Two things stay hard, above all if you do not read code: knowing whether **someone could see or do what they should not** (in 2026 researchers audited 200 public apps made this way: [91% had at least one vulnerability](https://arxiv.org/abs/2606.23130)), and knowing, months later, **what the app does and why**.

NodFirst does not lead the building: your agent does, with its own plan mode if it has one. It adds four things:

- **An agreement, before.** A few lines: what will change, what it will *not* do, how you will see that it works. Nothing is built until you say yes.
- **Attempts on the delicate parts.** For sign-in, people's data and money, the agent starts a copy and tries what should be impossible. The attempts stay as tests and run again at every later change.
- **A description that stays true.** What the app does today, and why, in two short files. With Git, a small script stops a copy that changes the code and says nothing about them.
- **Facts looked up today,** not remembered: technologies, versions, security advice, prices, laws, with source and date.

Markdown and one small shell script: no program to install, no account, any language or technology. Works with Claude Code, OpenAI Codex, Grok Build (formerly Cursor), GitHub Copilot and any agent that can edit files.

![You say what you want. You and the agent agree in a few lines, and you say yes. Your agent builds, with tests. What the app does, and why, is written down. If the work touches sign-in, people's data or money, there is one page to agree on, and then a fresh chat tries to get in.](media/nodfirst-cycle.svg)

## When to use it, and when not

| | |
|---|---|
| Other people use your app, or it holds data or money, and you cannot check the code yourself | **yes, this is what it is for** |
| It must last, and pass through several people or agents | **yes** |
| You are a developer with tests, reviews and written decisions | you already have most of it; you gain that any agent finds it ready |
| A quick experiment, or a change you can judge alone | **no:** ask your agent directly, it costs less |

## Quick start

**Only want to know whether an app you already have is safe?** Nothing to install. Open it in your coding tool and paste:
```
Check if my app is safe: read https://raw.githubusercontent.com/kaylit/nodfirst/main/kit/nodfirst/playbooks/safe.md and follow it. Talk to me in my language.
```

**For a project, new or existing:**
1. Open its folder in your coding tool and paste:
   ```
   Install NodFirst in this folder: read https://raw.githubusercontent.com/kaylit/nodfirst/main/INSTALL.md and follow it. Talk to me in my language.
   ```
   The agent says what it will add, waits for your yes, and keeps the files you already have.
2. Say what you want in two or three sentences: above all **who does what, and what the others see**.
3. Read the summary, say yes, and build in a new chat by just saying what you want.

Four commands, when you need them (in Codex, `$` instead of `/`): `/nf` where are we · `/nf-safe` can someone get in · `/nf-docs` is the description still true · `/nf-start` set up or update.

**Before real people use it,** in a new chat: "Follow `nodfirst/playbooks/duties.md`". The agent searches today's legal duties of your app and says what is missing and what an expert must confirm. It is not legal advice.

**[The manual](https://kaylit.github.io/nodfirst/manual/)** is short and written for people who do not write code. It also travels with your project, as [`kit/nodfirst/manual.md`](kit/nodfirst/manual.md).

## What we know, and what we do not

Version **0.16.1**, a young project by one person.
- **Tried:** the whole path twice on the same small prototype, by the maintainer's agent and by Claude Code (Sonnet 5.6) used by the author; the checks at each saved copy (115 automatic tests, on Linux and on a Mac). `/nf-safe` found all nine known faults of a practice app and real errors in three small prototypes; in a fourth, an earlier version made only weak attempts. The check of the legal duties found all fifteen faults hidden in three small invented apps; never used on a real one.
- **Measured:** on one small prototype, version 0.13 cost about six times an agent's own plan mode, and did not build better. That is why 0.15 stopped leading the work. Its own cost is not measured yet; our estimate is one and a half to two times plan mode for a first version, safety check included.
- **Not known yet:** whether, on a real app, it finds more than asking your agent to check; how much the description helps whoever comes later; how someone who does not write code gets on alone. Not tried on Windows.

It never promises that an app is safe: it says what was tried. For payments, health data or many users, have a professional look too. Details: [Status of the kit](https://kaylit.github.io/nodfirst/manual/status-of-the-kit/), [`ROADMAP.md`](ROADMAP.md), [`CHANGELOG.md`](CHANGELOG.md).

## Compared with spec kits

[Spec Kit](https://github.com/github/spec-kit) and [OpenSpec](https://github.com/Fission-AI/OpenSpec) help developers agree on a specification before building, and OpenSpec also keeps living specifications. They have large communities and many integrations. NodFirst started as a kit of that kind and is no longer one: it writes a page only for delicate work, and spends its effort on trying the result and on a description that people who do not write code can read. If you want specifications to lead your development, choose one of those.

## Repository layout

```
INSTALL.md        what the agent follows to install or update the kit
kit/              what goes into your project
  AGENTS.md  CLAUDE.md
  nodfirst/       playbooks, commands, checks, manual
  project/        what your app is, does today, and why (empty forms)
  specs/          one page for each delicate change
examples/         documents made with earlier versions
media/  site/     logo, drawing, demo of an earlier version; settings of the documentation site
maintainers/      notes and tools for whoever develops NodFirst
```

## Contributing

What helps most is a lesson from real use: what the agent got wrong, which rule was vague. Open an issue with the **Lesson from real use** template, or read [`CONTRIBUTING.md`](CONTRIBUTING.md). Maintainers: start from [`maintainers/CONTEXT.md`](maintainers/CONTEXT.md).

## Licence

[MIT](LICENSE) © 2026 Luca Lanzano'
