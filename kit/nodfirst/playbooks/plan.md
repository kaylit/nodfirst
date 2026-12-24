# Playbook: Plan

**Version:** 0.9 (0.8 used on seven projects; the steps inside the plan, new in 0.13.0, not yet proven)
**Purpose:** Full lane: turn an approved spec into `plan.md`: how the feature will be built, the technical decisions, and the steps.
**Prompt:** `/nf-plan` (or mention `nodfirst/playbooks/plan.md`).
**Output:** `specs/NNN-feature-name/plan.md`, status `Draft`. A page has no plan of its own (`small.md`).

## Context to read
`nodfirst/constitution.md`, `project/profile.md`, `project/business.md` if it exists, the modules the profile lists (`nodfirst/modules/`: rules and the "Plan" and "Tasks" checklists), `nodfirst/templates/plan-template.md`, the active feature's `spec.md` (and `design.md` if any), the decisions in `docs/decisions/` it touches, and the code it changes.

## Preconditions
- The spec is `Approved`, with no open question. If not, stop and say so (C2).
- With screens and no `design.md`: the plan shows a plain-text sketch of each new screen, approved with it.

## Instructions for the agent
You are designing, not coding. Do not run commands that change anything.

1. **List what must be decided** (for yourself): what the spec leaves to the plan; for every requirement, the mechanism that satisfies it; the open decisions of the profile this feature needs; where state can live in the hosting environment; how each mechanism is tested with the same component as in production. An inconsistency in the spec is a change request, not a plan decision.
2. **Decide.** A stack the profile names is decided. For the rest:
   - **Search the web now,** official sources, standards and OWASP first: the approach the framework or platform recommends today, security guidance for each delicate mechanism, versions, maintenance, limits and prices; and whatever is newer than the modules' lists. Write source and "verified on <date>". A version published in the last 7 days: prefer the one before.
   - A solved problem gets a well-known, maintained solution (C8). The simplest option that meets the spec comes first; a pattern or an extra tool needs a requirement behind it.
   - **Ask in one message** only the choices with a real alternative and a cost, an account, a lasting effect or something users will see: 2-3 options, your recommendation, what each means for the product. Everything else: decide, one line with the reason. In Guided, technical choices are said by their effect.
   - Record as a decision (context, options, decision, consequences) only what was asked or is hard to change later (C10).
   - **Security, for every mechanism:** the checklists of the active modules.
   - State the version rule for development tools (for example: patch and minor updates allowed to fix a known vulnerability).
3. **Write `plan.md`** from the template, **at most 1,200 words**; going over needs a reason in the box. Cite the spec by ID, never restate it.
   - Tests: each criterion has a level; say more only when its test needs more than the criterion's own example.
   - Browser or device tests: one configuration at each step, all of them at the end. Logic tests are never reduced.
4. **Write the steps** (template, last section), at most ten:
   - **Each step is a result:** something that can be seen, tried or proven on its own, not a file or a layer. Join pieces that make sense only together; split only results that can fail separately.
   - Order: what later steps need first (set-up in one step, with the single quality command, a first test that runs, and Section 5 of the profile); then the smallest slice that proves the design; delicate logic before screens; if existing tests cover what changes, updating them comes first.
   - Each cites the criteria it covers. "Test first" for logic on data, money or security.
   - **Stop here** marks the few steps after which the human should look before the work goes on: usually the first one that can be tried and the one on the most delicate point. The others run on.
   - **Human action** (accounts, consoles, secrets) is a line of its own before the step that needs it.
5. **Check it as a stranger would,** and fix what you find before showing it:
   - every active requirement and criterion → a mechanism → a step → a test that would fail without it;
   - no contradiction between spec and plan, or between two criteria that mention the same number, limit or word;
   - every security point of the spec has a mechanism and a test that tries to get through;
   - each step uses only what earlier ones built; nothing is there without a source in the spec;
   - C1-C15: only exceptions are written.
   What you cannot settle is a question or a change request, never a guess.
6. **Stop.** Show the box, the questions if any, the change requests, and ask for approval; one yes covers plan and steps. Offer `/nf-check` in a new chat before building when the feature takes money or moves stored data: a second reading by someone who did not write it. Then the next step is `/nf-build`.

## Revising a plan
Edit in place; what the change does not mention stays identical; update every sentence and step that quotes what changed; show the changes and your readings; add a line to the change log.
**A feature begun before kit 0.13.0** with a separate `tasks.md`: keep it, it holds the steps; revise it there.
