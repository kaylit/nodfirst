<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="media/nodfirst-logo-dark.svg">
    <img src="media/nodfirst-logo-light.svg" alt="NodFirst" width="400">
  </picture>

  <h3>Build with AI. Get stopped only where you could get hurt.</h3>

  <p>A safety net for any AI coding agent, for people who cannot check the code themselves.<br>
  Nothing gets built until you say yes.</p>

  <p>
    <img alt="Version 0.14.1" src="https://img.shields.io/badge/version-0.14.1-1B4A7A">
    <img alt="MIT licence" src="https://img.shields.io/badge/licence-MIT-177A4F">
    <img alt="Install with one sentence" src="https://img.shields.io/badge/install-one%20sentence-0D2240">
  </p>

  <p><a href="https://kaylit.github.io/nodfirst/"><strong>Read the documentation →</strong></a></p>
</div>

---

## See it in one minute

<a href="https://kaylit.github.io/nodfirst/#see-it-in-one-minute"><img src="media/nodfirst-demo-thumbnail.jpg" alt="Watch the one-minute NodFirst demo: one prompt, the agent's questions, your approvals, one tested step at a time" width="720"></a>

<sub>One prompt, the agent's questions, your approvals and one tested step at a time, in 53 seconds; it shows an earlier version, with more steps than today (<a href="media/nodfirst-demo.mp4">video file</a>). Music: Burgundy – Chances, from Free To Use (freetouse.com/music); the music is not covered by this repository's licence.</sub>

## What it is

AI agents build quickly. They also decide things you never saw, and leave doors open that you cannot see if you do not read code. In 2026 researchers audited 200 public apps made this way: [91% had at least one vulnerability](https://arxiv.org/abs/2606.23130), most often about who may see or do what.

NodFirst is light on ordinary work and strict on the delicate parts:
- a bug or a clear change: **a few lines, your yes, done**;
- a feature: **one page to approve**, built in one go, then you try it;
- payments, sign-in, roles, stored data at risk: a spec, a plan and an independent review;
- at any time: **`/nf-safe`**, which tests, on a copy of your app, whether someone could see or do what they should not, and tells you in everyday words.

It is plain Markdown and one small shell script: no program to install, no account, works with Claude Code, Grok Build (formerly Cursor), GitHub Copilot, OpenAI Codex and any agent that can read and edit files. The kit is written in English; you can talk to the agent in any language. Specs are written in English unless you ask for another language, and the short summary you approve is always in yours.

## Who it is for

| | You… | NodFirst gives you |
|---|---|---|
| **Guided** | have an idea but do not write code | everyday language, few questions each with a suggested answer, a check of the delicate parts, a saved copy at every step |
| **Solo** | are a developer working alone | a page only when it is worth it, technical language, checks at every commit |
| **Team** | work with reviewers | approvals by role, a pull request per feature, checks in CI |

## Quick start

1. Open your project folder (empty, or with code) in your coding tool and paste:
   ```
   Install NodFirst in this folder: read https://raw.githubusercontent.com/kaylit/nodfirst/main/INSTALL.md and follow it. Talk to me in my language.
   ```
   The agent says what it will add, waits for your yes, and keeps the files you already have. You install no program.
2. Choose the next step it offers, and say what you want to build in a few words: "A web app where a small gym books classes. Italian and English."
3. Answer the questions (or say "your suggestion"; a prototype with invented data has a shorter set-up: say so). After your yes the agent adds the commands for your tool; from then on, in a new chat:
   ```
   /nf-idea    something new              /nf-safe    can someone get in?
   /nf-fix     a bug or a clear change    /nf         where am I, what next?
   ```
   Or just write what you want: the agent chooses the lane. In Codex, type `$` instead of `/`.

**Only want to know whether an app you already have is safe?** Nothing to install. Open it in your coding tool and paste:
```
Check if my app is safe: read https://raw.githubusercontent.com/kaylit/nodfirst/main/kit/nodfirst/playbooks/safe.md and follow it. Talk to me in my language.
```

**By hand:** copy everything inside [`kit/`](kit/) into an **empty** folder and write `follow nodfirst/playbooks/init.md`. If the folder already has an `AGENTS.md`, a `CLAUDE.md`, `project/`, `specs/` or `docs/`, use the sentence above: copying by hand could replace them.

The documentation site, **[kaylit.github.io/nodfirst](https://kaylit.github.io/nodfirst/)**, has the full manual (written for non-technical readers, with a step-by-step start in Claude and Grok Build), a reference page for every command, and the examples. The same manual is in the kit as [`kit/nodfirst/manual.md`](kit/nodfirst/manual.md), so it travels with your project.
To see what the documents look like, open [`examples/`](examples/): a real deployed feature (Shortz), a whole small product in the Guided profile (BuddySplit), and a first draft with its review.

## Three lanes

![The three lanes. Quick, for a bug or one clear change: say it, yes, built, done. One page, for most features: idea, one page to approve, built in one run, a safety check if it is delicate, you try it, closed. Full, for payments, a new way to sign in, a new role or moving stored data: spec, plan, built, independent review, you try it, closed.](media/nodfirst-cycle.svg)

**How much changes decides the lane; how delicate it is decides the checks.** One line about who may see people's data deserves more care than ten screens of text.

## What makes it different

- **It tests the doors.** `/nf-safe` lists every way into the product, starts a copy with invented users, and attempts what should not be possible: another person's data, the administrator's functions, a changed price, keys left in the files. It says what it tried, what it only read (some tools refuse to make such attempts: then the check stays open) and what it did not look at, and never "your app is safe".
- **Checks that run, not only rules that are read.** At every commit a small script refuses secrets, code for a page nobody approved, and failing tests, with any AI tool.
- **A yes before building.** No code before your explicit approval; for a page, a spec or a plan it is recorded in one line, and in Claude Code the tool itself asks you to confirm it.
- **Few stops.** All the questions in one message, each with a suggested answer; one approval; one run; one list of things to try.
- **One living document.** `project/behaviour.md` says what the product does today. Pages and specs are history once closed: nothing to keep in step.
- **Another pair of eyes where it matters.** The delicate parts are checked in a fresh chat by an agent that did not write the code.
- **No silent decisions.** Every report lists the agent's *interpretations*: each place where your words could be read two ways and which reading it chose.
- **It starts from your goal and your business.** Before any technology, the agent asks what problem you want to solve and researches the legal obligations and risks of your kind of business, on one page you can share.
- **Searched today, never from memory.** Good practice, security guidance, known faults, versions, laws and prices are searched on the web when they are used, official sources first, with source and date. If the agent cannot search, it says so.
- **At home in your project.** Branches, commit messages and version tags follow the habits it finds in your Git history.
- **Tests where they matter:** always for rules, money, security and bugs, written first and seen failing; what is easy to see may be proven by your trial.
- **Plain language by default**, with every technical term explained once.
- **Honest about maturity.** Every playbook and module says whether it has been used on a real project.
- **Safe updates.** The kit (`nodfirst/`) and your project (`project/`, `specs/`) live in separate folders: updating means replacing one folder.

## NodFirst and GitHub Spec Kit

[Spec Kit](https://github.com/github/spec-kit) is GitHub's open-source toolkit for the same idea, and the reference in this space. They make different trade-offs:

| | NodFirst | Spec Kit |
|---|---|---|
| Install | one sentence to your agent, or copy a folder | a command-line tool (Python and uv) |
| Primary reader | someone who may not write code; profiles for solo developers and teams | developers |
| Documents | none, one page, or spec and plan, by size | spec, plan and tasks |
| Approval before building | built into every playbook, checked at every commit | available through workflows and extensions |
| Tests | required; written first for rules, calculations and fixes | generated when the spec or the user asks for them |
| Check of the result | `/nf-safe` tests the delicate parts on a copy; `/nf-review` for large features, in a separate session; then you try the product | `converge` |
| Screens and design system | `/nf-screens`, `/nf-style` | through extensions |
| Ecosystem | small and new | large: many agent integrations, extensions and presets |

If you are a developer who wants the widest integration and a large community, Spec Kit is the mature choice. NodFirst aims at people who cannot judge the code alone, and at the work where a mistake costs a lot. For a clear change made by someone who knows the code, asking the agent directly is quicker and cheaper than either.

## Status

Version **0.14.1**, an early release. Its core was run on two projects before release (a web project and a sandbox library), and on a first real project after it, built and deployed from `/nf-start` to `/nf-review` ([Shortz](examples/shortz/)). Versions 0.4.0 and 0.5.0 come from two runs of the Guided profile, 0.6.0 from a test of shorter documents on the second run, and 0.7.0 from a trial by a second person, with the maintainer playing a non-technical person; the second built a whole small product from `/nf-start` to closing ([BuddySplit](examples/buddysplit/)); 0.9.0 comes from a third Guided run, the habit diary of the manual's tutorial; 0.9.1 and 0.9.2 from adopting a live product of three apps; 0.10.2 from a first automation, an n8n workflow built as a sketch and imported into the owner's n8n; 0.10.3 from a review of token-saving tools, so the agent reads less; 0.11.0 from a review of the whole kit and of similar tools, and its new parts were first used there on one feature; 0.11.1 and 0.11.2 from a use in Grok Build, where the file to approve, then a change to accept, were not shown; 0.12.0 from the first feature on that live product, where one switch took far too long; 0.13.0 from what it cost, and from what others measured in 2026: 0.14.0 from its first measured use, a small prototype built twice in Codex: 21% of a five-hour allowance with NodFirst 0.13.0 and 5% with plan mode, both with the same error, found only by NodFirst's check. 0.14.0 removed part of that waste; its first use showed that the short set-up did not ask how the product would be used, and built less than was meant, so its lower cost does not compare. 0.14.1 answers that and has not been used yet. A run by a real non-technical person is still to come. Every part says honestly whether it has been used for real: the overview is in the manual, [Status of the kit](https://kaylit.github.io/nodfirst/manual/status-of-the-kit/).

Next steps are in [`ROADMAP.md`](ROADMAP.md); changes in [`CHANGELOG.md`](CHANGELOG.md).

## Repository layout

```
INSTALL.md        what the agent follows to install or update the kit
kit/              what goes into your project
  AGENTS.md  CLAUDE.md
  nodfirst/       the kit: constitution, playbooks, templates, modules, adapters, checks, manual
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
