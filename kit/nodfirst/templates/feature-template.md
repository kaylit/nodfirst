<!--
FEATURE TEMPLATE (small size) v0.1 — copy to specs/NNN-feature-name/feature.md
Rules (constitution, Section 1 "Three sizes", C4, C13):
- Part 1 (what and why) is written by `specify` and approved first. Part 2 (how, and the steps) is written by `plan` and approved second; it can be rewritten without touching Part 1.
- The criteria are the requirements: one series of IDs (AC1, AC2…), stable, never renumbered; a removed one stays as "Withdrawn" with the reason. Each criterion can fail if the behaviour is missing.
- Limits: Part 1 at most 1,000 words, Part 2 at most 1,200. Each box ends, after its five lines, with the length, for example "Length: 840 words (limit 1,000)". Going over needs a reason in the box.
- No technology in Part 1. A section that does not apply keeps its heading and "N/A – reason".
- Remove all <!-- comments --> when done.
-->

# Feature NNN: <Feature name>

- **Size:** Small
- **Last updated:** YYYY-MM-DD

## Part 1 — What and why
- **Status:** Draft | Approved · **Approved by:** · **Date:**

### What you are approving
<!-- At most five lines, in the language of the conversation (C12, C13): what changes for the people who use the product; what was decided on their behalf; what is left out; risks. After the five lines, the length. -->

### Goal
<!-- 2-3 sentences: the problem, for whom, and how the human will know it worked (`project/business.md`). -->

### Criteria
<!-- Given …, when …, then …. Text rules say what counts as a character, including invisible characters inside the text, not only alone. For an action that can be repeated quickly, say what happens and which messages must not appear. -->
| ID | Criterion | Why |
|----|-----------|-----|
| AC1 | Given …, when …, then … | |

### Screens and states
<!-- One line per screen or view: what people see and do; its empty, loading and error states. N/A without an interface. -->

### Security, privacy and business items
<!-- Items of `project/business.md` this feature touches, and decisions on data, input limits and what is never logged (C6). -->

### Out of scope
- 

### Open questions
<!-- None may remain when Part 1 is proposed for approval. -->

## Part 2 — How, and the steps
- **Status:** Draft | Approved · **Approved by:** · **Date:**

### What you are approving
<!-- As in Part 1: costs, accounts, what the human must do, risks; technical choices in one line, by their effect. After the five lines, the length. -->

### Choices
<!-- One line each: choice and reason; for anything current, the source and "verified on <date>". A decision record only for a choice with real alternatives, a cost, an account or a lasting effect (C10). Tools and runtimes needed, each with its version command, and the version rule for development tools (`plan`, step 2). -->

### Data and where it lives
<!-- Where state lives, its shape, how it is validated when read back. -->

### Tests
<!-- Each criterion with its level, grouped by level (unit, integration, end to end, manual with a reason). Which configuration runs at each step, and which configurations at the end of the feature (`plan`, "Checks by size"). -->

### Steps
<!-- Default for every step: its tests pass and the quality command is green. Write more only when needed. -->
- [ ] **T1** <Short imperative title> · Covers: AC1 · Test first: yes | with the code · Weight: light | normal | heavy

## Interpretations
<!-- Every reading of an ambiguous instruction. -->

## Change log
- 
