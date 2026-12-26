# Context for whoever maintains NodFirst (human or agent)

**Start here.** Then `README.md` in this folder (how to change and release), `../ROADMAP.md` (what comes next), the top of `../CHANGELOG.md` (what changed last, and why). In a new chat, use the prompt at the end of this page.

**Careful:** `kit/AGENTS.md` is part of the product, copied into users' projects. It is not the instructions for this repository.

## Where we are (2026-12-26)
- **0.16.1, 2026-12-26,** tag `v0.16.1`: `safe.md` 0.6, after a safety check on a real app. Tried once on that app, after publication (`trials/safety-2026-12-26.md`): real faults found; the tests were not saved and the web was not searched. Wait for a second case before changing the kit. Also seen there: an agent upgraded the framework without opening the screens, against rule 4, which already says it: no rule added.
- **0.16.0, 2026-12-26,** tag `v0.16.0`: the check of the legal duties, `playbooks/duties.md`. Tried on three invented apps (`trials/duties-2026-12-26.md`). The birthday list was not repeated, by the author's choice: do it before the next change to what an agent always reads.
- **0.15.1 is online:** commit `d97028f`, tag `v0.15.1`. It corrects the commit checks only (`check.sh`), after a review by two agents; 115 tests pass on Linux and on the author's Mac. The birthday list was not repeated for it, by the author's choice. What was agreed for later is in `../ROADMAP.md`, "After trials 1 and 2".
- **0.15.0, 2026-12-25:** commit `d3bcf22`, tag `v0.15.0`. It is a change of direction, not one more version: see below.
- **Tried:** the birthday list from start to end, twice (`trials/gift-list-0.15-2026-12-25.md`). Four small corrections came after the second run and nobody has used them yet.
- **Not tried:** the page for delicate work from start to finish, someone who does not write code, Windows, Codex with this version. The cost is not measured.
- **The next step is a trial, not a change.**

## What it is
The user's agent builds, in its own way. NodFirst adds what agents do not do by themselves: an agreement before (with what the app will *not* do), hostile attempts on the delicate parts, a description of the product that stays true, facts searched on the web when they are used. First for people who do not write code; usable by developers and teams.

| Piece | Role |
|---|---|
| `kit/AGENTS.md` | the six rules every agent always reads (under 500 words) |
| `kit/nodfirst/playbooks/` | `start`, `delicate`, `safe`, `duties`, `document`, `status`: opened only when needed |
| `kit/nodfirst/tools/check.sh` | what must happen every time: secrets, description, tests, at every commit |
| `kit/project/` | empty forms: `profile`, `behaviour`, `decisions` |
| `INSTALL.md` | what an agent follows to install or update; it downloads the tag it names |

## Why it became small
On the same prototype 0.13 used about six times the tokens of plan mode without building better; 0.14 showed that a shorter road still depended on many rules being followed. Studies read that day agreed (links in the changelog). So: stop leading the work, keep what is missing elsewhere.

| Run (small birthday list) | Tokens, model calls | Notes |
|---|---|---|
| Plan mode, with a plain safety request (Codex, GPT-6.2 Sol, medium) | 1.2 million, 31 | missed a false "reserved" message |
| 0.13.0, same tool and model | 7.8 million, 141 | `/nf-safe` found that message |
| 0.14.0, same tool and model | 2.2 million, 63 | asked nothing, built less than was meant: not comparable |
| 0.15.0, Claude Code, Sonnet 5.6, medium | not measured; at most 7 points of a five-hour allowance, another long chat included | asked, built what was meant, `/nf-safe` found three things |

## Beside other tools (looked up on 2026-12-26; look again before using it)
- **[Spec Kit](https://github.com/github/spec-kit), [OpenSpec](https://github.com/Fission-AI/OpenSpec):** for developers, very large communities; specifications lead the work. OpenSpec also keeps living specifications.
- **The security tools of the agents' makers** ([Claude Security](https://stackhawk.com/blog/claude-code-security), [Codex Security](https://developers.openai.com/blog/building-security-review-into-your-sdlc-with-codex-security)): a deeper analysis, with a second look at what they find. The hardest comparison, never made.
- **Scanners for apps made with AI:** quick, many since 2026; some sign in with a test user.
- **What NodFirst has:** the combination, for people who do not write code: an agreement in plain words, attempts that stay as tests, a description checked at every commit, any agent, no account. No single part is unique, and nobody has shown that it works better: do not claim it.
- The maintainer's agent suggests to present it as "you know what you approved, and it stays true", with `/nf-safe` as the proof. The author has not decided.

## Decided with the author (keep unless he changes them)
- **No dependencies,** no account, no program to install. Markdown and one POSIX shell script. Installing must stay possible for someone who does not write code: one sentence.
- **Language and technology agnostic.** Facts, versions and security advice are searched on the web when used, never from memory.
- **Documentation stays,** short and true: the app must be maintainable for years, by other people and other agents.
- **The questions, "what it will not do" and the lines to try stay:** they are what helps people who do not write code.
- **It must not cost people many tokens.** When it does, cut before adding.
- **The kit, the manual and this repository are in English;** the agent talks to people in their language.
- **Honest about what is proven,** in the README, the manual and the release notes. Never "safe", never "stable" before the trials say so.
- **Existing projects are never broken:** an update deletes nothing in `project/` or `specs/`.
- Name: NodFirst. Licence: MIT, © Luca Lanzano'. `0.x` until the criteria in the roadmap are met.
- Published as a normal release, not a beta; if it goes badly, go back to the version before.
- **Law:** the kit holds no list of laws; it has them searched when needed, never says that an app complies, and sends to an expert. Asked for by the author on 2026-12-26, with the condition that everyday work costs no more.
- **Design** is the agent's and the human's: no commands or documents in the kit. A line in the profile only if trial 3 shows that the look falls apart.

## What we learned by getting it wrong
- **0.14.0 went out untried** and had a fault that ten minutes would have shown. An agent that did not write the change tries it before every release.
- **Ambiguous words become behaviour.** "To try" sent a feature to another path; "end the message with" made a line appear in the chat. Read every sentence as someone who takes it literally.
- **What matters must reach the human in the chat.** A choice written only in a file is a choice nobody approved.
- **Using the app is not testing it:** the attempts must be named, and hostile.
- **Rules are followed most of the time, scripts every time.** If it must never be missed, it goes in `check.sh`.
- **The chat costs more than the documents:** every call processes all of it again.

- **A check can be satisfied by the wrong thing.** A deleted test counted as a test, an empty line as a description: when a check is written, try to pass it without doing what it asks.

## The next trials
Order, and what each decides: `../ROADMAP.md`. How to run them:
1. **Birthday list in Codex.** New empty folder, same model as above. The short request: *"A list of presents for my birthday: friends open the page and reserve a present. It is a prototype with invented data, it runs only on my computer. I do not write code."* The full one, used with plan mode: *"A list of presents for my birthday. A friend, without signing up, opens the page, writes an invented name and reserves a free present. The others see that it is taken, not by whom. I add the presents, without access from the site. It is a prototype with invented data, it runs only on my computer. I do not write code."* To compare the cost, use the **full** one on both sides, then a safety check on both. Target: at most 2.4 million tokens.
2. **A delicate change on a real app.** Two copies of the same commit; one request, same model; one with plan mode and *"check the safety of this change by trying to get in, on a copy"*, one with NodFirst (`delicate.md`, then `/nf-safe NNN`). Count tokens, faults found, faults missed (someone reads both results), existing things broken.
3. **A later change,** in a new chat, on that app: once with `project/`, once without. Does the description help?
4. **Someone who does not write code,** alone. Watch, do not help; write down where they stop.

**Counting tokens in Codex** (with the author's permission, only the chats of that folder): `~/.codex/sessions/YYYY/MM/DD/rollout-*.jsonl`; the first line gives the folder (`cwd`), the last `token_count` the total of the chat; add the chats up, leave out those of the model `codex-auto-review`. Percentages of an allowance include every other chat on the same account.

## Working with the author
He writes in Italian: answer in Italian, in everyday words, short, without inventing or simplifying. He wants an honest opinion, also when it is not the pleasant one, and a recommendation rather than a list. He pushes and publishes himself: prepare the commit and the tag, give him the commands, then check online. Correct a version by amending only while it is not online; after that, a new version.

## Older history
Until 0.14 NodFirst was a Spec-Driven Development kit with phases, lanes, modules and approvals: [this page as it was](https://github.com/kaylit/nodfirst/blob/v0.14.1/maintainers/CONTEXT.md), `lessons-origin.md`, `trials/`, `../examples/`.

## Prompt for a new chat
> Read `maintainers/CONTEXT.md`, `maintainers/README.md`, `ROADMAP.md` and the first two versions in `CHANGELOG.md`; then tell me in a few lines where NodFirst is and what you suggest. Change nothing before my yes. Talk to me in Italian, in simple words.
