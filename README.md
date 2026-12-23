<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="media/nodfirst-logo-dark.svg">
    <img src="media/nodfirst-logo-light.svg" alt="NodFirst" width="400">
  </picture>

  <h3>Nothing gets built until you say yes.</h3>

  <p>A Spec-Driven Development kit for any AI coding agent.<br>
  You decide and approve; the agent writes, checks, reports and stops.</p>

  <p>
    <img alt="Version 0.12.0" src="https://img.shields.io/badge/version-0.12.0-1B4A7A">
    <img alt="MIT licence" src="https://img.shields.io/badge/licence-MIT-177A4F">
    <img alt="Install with one sentence" src="https://img.shields.io/badge/install-one%20sentence-0D2240">
  </p>

  <p><a href="https://kaylit.github.io/nodfirst/"><strong>Read the documentation →</strong></a></p>
</div>

---

## See it in one minute

<a href="https://kaylit.github.io/nodfirst/#see-it-in-one-minute"><img src="media/nodfirst-demo-thumbnail.jpg" alt="Watch the one-minute NodFirst demo: one prompt, the agent's questions, your approvals, one tested step at a time" width="720"></a>

<sub>One prompt, the agent's questions, your approvals and one tested step at a time, in 53 seconds (<a href="media/nodfirst-demo.mp4">video file</a>). Music: Burgundy – Chances, from Free To Use (freetouse.com/music); the music is not covered by this repository's licence.</sub>

## What it is

NodFirst turns "build me an app" into a sequence of short documents you can read and approve: **what** you want (spec), **how** it will be built (plan), **small steps** (tasks), then **one step at a time** with tests, and finally an **independent check** of the result. Nothing is built until you say yes. A small feature takes a short road: **one page, one approval**, then the agent builds it and you try it.

It is plain Markdown: no program to install, no account, works with Claude Code, Grok Build (formerly Cursor), GitHub Copilot, OpenAI Codex and any agent that can read and edit files. The kit is written in English; you can talk to the agent in any language. Specs are written in English unless you ask for another language, and the short summary you approve is always in yours.

## Who it is for

| | You… | NodFirst gives you |
|---|---|---|
| **Guided** | have an idea but do not write code | everyday language, one question at a time, small features built in one go, a saved copy at every step, a command that tells you where you are |
| **Solo** | are a developer working alone | short documents, technical language, several tasks in a row when you ask |
| **Team** | work with reviewers | approvals by role, a pull request per feature, checks in CI |

## Quick start

1. Open your project folder (empty, or with code) in your coding tool and paste:
   ```
   Install NodFirst in this folder: read https://raw.githubusercontent.com/kaylit/nodfirst/main/INSTALL.md and follow it. Talk to me in my language.
   ```
   The agent says what it will add, waits for your yes, and keeps the files you already have. You install no program.
2. Choose the next step it offers, and say what you want to build in a few words: "A web app where a small gym books classes. Italian and English."
3. Answer the questions (or say "your suggestion"). At the end the agent adds the commands for your tool, and from then on:
   ```
   /nf          where am I, what next?     /nf-idea    a new feature or change
   /nf-build    build, or go on            /nf-fix     a small fix
   ```
   The agent offers the other steps as choices (`/nf-plan`, `/nf-steps`, `/nf-check`, `/nf-review`…). In Codex, type `$` instead of `/`.

**By hand:** copy everything inside [`kit/`](kit/) into an **empty** folder and write `follow nodfirst/playbooks/init.md`. If the folder already has an `AGENTS.md`, a `CLAUDE.md`, `project/`, `specs/` or `docs/`, use the sentence above: copying by hand could replace them.

The documentation site, **[kaylit.github.io/nodfirst](https://kaylit.github.io/nodfirst/)**, has the full manual (written for non-technical readers, with a step-by-step start in Claude and Grok Build), a reference page for every command, and the examples. The same manual is in the kit as [`kit/nodfirst/manual.md`](kit/nodfirst/manual.md), so it travels with your project.
To see what the documents look like, open [`examples/`](examples/): a real deployed feature (Shortz), a whole small product in the Guided profile (BuddySplit), and a first draft with its review.

## The cycle

![The NodFirst cycle: set up once with /nf-start or /nf-adopt; then for each feature /nf-idea, optional /nf-clarify and /nf-screens, /nf-plan, /nf-steps, /nf-check, /nf-build one step at a time, /nf-review in a new chat, close. You approve after every step. Small fix: /nf-fix. Lost: /nf.](media/nodfirst-cycle.svg)

This is the road of a **standard** feature. A **small** one is shorter: `/nf-idea` → one page to approve → building → `/nf-review` only if it touches something delicate (sign-in, personal data, money…) → you try it and close.

`/nf` tells you at any moment where you are and offers the next step. Small fixes take the light track: `/nf-fix`.

## What makes it different

- **You judge the product by using it.** At the end of a feature the agent goes through it with you, one step at a time ("add Anna twice: do you see a warning?"): yes, no, not now. A "no" becomes a problem to fix. No code to read.
- **Independent verification.** Before that, for a standard feature and for the delicate parts of a small one, `/nf-review` runs in a fresh chat (ideally another model), reads only the files and the code, and classifies each requirement it checks as met, partial, missing, contradicting or untested — including anything nobody asked for.
- **Approval gates are the method, not an option.** Nothing is built before your explicit approval, one line in `project/approvals.md`. In Claude Code the tool itself asks you to confirm that line; in the other tools it is a written rule.
- **No silent decisions.** Every report lists the agent's *interpretations*: each place where your words could be read two ways and which reading it chose.
- **It starts from your goal and your business.** Before any technology, the agent asks what problem you want to solve and researches the legal obligations and risks of your kind of business, on one page you can share.
- **Current facts, never from memory.** Versions, laws, prices and the formats of other tools are looked up when they are used, with source and date.
- **The right size for the job.** How much changes decides the paperwork; how delicate it is decides the checks. A small feature gets one page; an idea to try gets a sketch that can later grow into a real feature.
- **At home in your project.** Branches, commit messages and version tags follow the habits it finds in your Git history.
- **Tests always, first where they matter.** Every task has its tests (in a small feature, what is easy to see may be proven by your trial); for rules, calculations and fixes they come first and must fail for the right reason.
- **Plain language by default**, with every technical term explained once.
- **Honest about maturity.** Every playbook and module says whether it has been used on a real project.
- **Safe updates.** The kit (`nodfirst/`) and your project (`project/`, `specs/`) live in separate folders: updating means replacing one folder.

## NodFirst and GitHub Spec Kit

[Spec Kit](https://github.com/github/spec-kit) is GitHub's open-source toolkit for the same idea, and the reference in this space. They make different trade-offs:

| | NodFirst | Spec Kit |
|---|---|---|
| Install | one sentence to your agent, or copy a folder | a command-line tool (Python and uv) |
| Primary reader | someone who may not write code; profiles for solo developers and teams | developers |
| Approval between phases | built into every playbook | available through workflows and extensions |
| Tests | required; written first for rules, calculations and fixes | generated when the spec or the user asks for them |
| Check of the code against the spec | `/nf-review`, in a separate session (small features: only the delicate parts), then you try the product step by step | `converge` |
| Screens and design system | `/nf-screens`, `/nf-style` | through extensions |
| Ecosystem | small and new | large: many agent integrations, extensions and presets |

If you are a developer who wants the widest integration and a large community, Spec Kit is the mature choice. NodFirst aims at people who want the agent to stop, explain and wait.

## Status

Version **0.12.0**, an early release. Its core was run on two projects before release (a web project and a sandbox library), and on a first real project after it, built and deployed from `/nf-start` to `/nf-review` ([Shortz](examples/shortz/)). Versions 0.4.0 and 0.5.0 come from two runs of the Guided profile, 0.6.0 from a test of shorter documents on the second run, and 0.7.0 from a trial by a second person, with the maintainer playing a non-technical person; the second built a whole small product from `/nf-start` to closing ([BuddySplit](examples/buddysplit/)); 0.9.0 comes from a third Guided run, the habit diary of the manual's tutorial; 0.9.1 and 0.9.2 from adopting a live product of three apps; 0.10.2 from a first automation, an n8n workflow built as a sketch and imported into the owner's n8n; 0.10.3 from a review of token-saving tools, so the agent reads less; 0.11.0 from a review of the whole kit and of similar tools, and its new parts were first used there on one feature; 0.11.1 and 0.11.2 from a use in Grok Build, where the file to approve, then a change to accept, were not shown; 0.12.0 from the first feature on that live product, where one switch took far too long: its short road for small features is not yet used on a real project. A run by a real non-technical person is still to come. Every part says honestly whether it has been used for real: the overview is in the manual, [Status of the kit](https://kaylit.github.io/nodfirst/manual/status-of-the-kit/).

Next steps are in [`ROADMAP.md`](ROADMAP.md); changes in [`CHANGELOG.md`](CHANGELOG.md).

## Repository layout

```
INSTALL.md        what the agent follows to install or update the kit
kit/              what goes into your project
  AGENTS.md  CLAUDE.md
  nodfirst/       the kit: constitution, playbooks, templates, modules, adapters, manual
  project/        your project's profile and lessons (skeletons)
  specs/  docs/decisions/
examples/         illustrative documents and how to review them
media/            logo, pictures and the demo video
site/             configuration of the documentation site (pages are generated from the files above)
maintainers/      notes and tools for whoever develops NodFirst
```

## Contributing

Lessons from real use are the most valuable contribution: what the agent got wrong, which rule was vague, which section was useless. Open an issue with the **Lesson from real use** template. To propose changes, read [`CONTRIBUTING.md`](CONTRIBUTING.md). Maintainers: start from [`maintainers/CONTEXT.md`](maintainers/CONTEXT.md).

## Licence

[MIT](LICENSE) © 2026 Luca Lanzano'
