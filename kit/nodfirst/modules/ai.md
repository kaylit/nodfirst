# Module: AI features

> **⚠ NOT YET PROVEN.** This module has never been used on a real project. Its rules come from current guidance (sources at the end, verified on 2026-12-03). `init` asks the human to confirm before using it, and the first project that uses it reviews every rule.

**Version:** 0.1
**Scope:** features that call a generative model: chat, summaries, extraction, classification, answers from the project's documents, agents that use tools. Not the training of models. Combine with the module of the product around it (`web`, `backend`, `automation`).
**State:** not yet proven.

## Rules (in addition to the constitution)

- **AI1 – Model output is untrusted input (C6).** It is never executed, inserted as markup, or used as a command, query or address without validation. Structured output is checked against a schema; anything that fails is rejected, not repaired silently.
- **AI2 – Instructions can hide in data.** Anything the model reads (user text, documents, web pages, emails, tool results) may contain instructions. The design stays safe when the model follows them: no secrets in prompts, permissions enforced outside the model, and the model's reach limited to what the feature needs.
- **AI3 – Least agency.** Every tool the model may call is named in the spec with what it can read and change, with the least privilege that works. Actions with effects outside the product (send, pay, delete, publish) ask a person first unless the spec decides otherwise with a reason. Steps per request are limited.
- **AI4 – Data sent to a provider.** Which personal or confidential data reaches which provider, where it is processed, how long it is kept and whether it may be used for training: in the spec's security section and in `project/business.md`. Send the minimum. The human approves the provider.
- **AI5 – Cost has limits.** Size limits per request, a cap per user or per day, a total budget with an alert, and what the product does when a limit is reached. Costs are named as costs, as in `init`.
- **AI6 – Wrong answers are expected.** The spec says what the product does when the model is wrong or unsure: show sources, say it does not know, or ask a person to review. No decision with consequences for a person rests on the model alone.
- **AI7 – People are told.** Where the law requires it (in the EU, the AI Act's transparency rules), people know when they talk with an AI or receive content it generated. A legal item in `project/business.md`, marked "confirm with an expert".
- **AI8 – Evaluation is a test (C5).** The code around the model has normal tests with the model replaced by a fake that returns fixed answers. The model's behaviour is checked by an **evaluation set**: fixed cases taken from the spec's criteria, including what must not happen (hidden instructions, out-of-scope requests, personal data in answers); a score per case (exact checks first; a model used as judge only with its known biases noted, for example favouring longer answers, and a sample reviewed by a person); a **threshold** decided in the plan. The set is versioned with the prompt and the model and runs on every change to them; a score below the threshold fails the gate. Each run costs money: the human approves how often it runs. `verify` reports the last run (date, score, cost) and runs the set again only if the human agrees.
- **AI9 – Model and prompts are pinned.** The model is named with its exact version; prompts are files in the repository. Changing either is a change request followed by an evaluation run.
- **AI10 – What is logged.** The spec decides which prompts and answers are kept, for how long and who can read them; personal data and secrets never go in logs by default.

## Typical quality gates (copy into `project/profile.md`, Section 6)
1. Lint and type check, 2. unit and integration tests with the fake model, 3. evaluation set at or above its threshold (on the schedule the human approved, and always before a release), 4. the attack cases of the evaluation set pass, 5. spending limits tested (a request over the limit is refused), 6. the gates of the other active modules.

## Checklists

**Specify.** For each behaviour that depends on the model: examples of good and bad answers, which become evaluation cases; what happens when the model is wrong, slow, unavailable or over budget; the tools it may use and their effects (AI3); the data it receives (AI4); who is told it is an AI (AI7).

**Plan.** Research now, with sources and dates: providers and models that fit the goal, cost and data location; the **current** OWASP Top 10 for LLM Applications, and with tools the OWASP Top 10 for Agentic Applications (check for a newer edition). Decide the evaluation set (size, cases, scoring, threshold), the cost of one run, the spending limits, the fallback when the provider is down, and how the fake model is built.

**Tasks.** Order: fake model and evaluation harness first, then the evaluation set written with the human (the human reviews the expected answers), then features, each adding its cases; a first full evaluation run before `verify`.

## Typical open decisions
Provider and model, where data is processed, budget and limits, evaluation threshold and how often it runs, who reviews answers with consequences.

## Sources (verified on 2026-12-03; check for newer versions in the plan)
OWASP GenAI Security Project: Top 10 for LLM Applications 2026 (August 2026) and Top 10 for Agentic Applications (December 2025). EU AI Act, Article 50 transparency obligations (applicable from 2 August 2026). Practice of LLM evaluation: fixed case sets with scoring and regression thresholds.

## Proven and not yet proven
- **Not yet proven:** every rule above.
