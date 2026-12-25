# Playbook: Document (say what the product does, and why)

**Version:** 1.0 (new in 0.15.0, not yet proven)
**Prompt:** `/nf-docs` for what changed since the last time; `/nf-docs <area>` for one area; `/nf-docs handover` before someone else takes over.
**Output:** `project/behaviour.md` and `project/decisions.md`, true and short. No change to the code.

A wrong description is worse than none: people and agents follow it. So every line comes from something you looked at **now**.

## 1. Find what to describe
- **Since the last time:** with Git, the commits that touched code after the last change of `behaviour.md`. Without: the files newer than it.
- **An area never described:** list the ways in (screens, addresses, commands, jobs, messages), what is stored, the outside services. In a large product do one area per chat, the delicate ones first (sign-in, permissions, money, personal data); write the others as headings with "not described yet".

## 2. Write it
- One line per thing that someone can notice, in the words of the people who use it, failures included. How the code is arranged stays out: the code says it, and better.
- After each line, how we know: the test that proves it (open it: does it really prove this?), who tried it, or `seen in the code`, with the date.
- Remove what is no longer true. Join lines that say the same thing.
- **Something looks like a fault** (anyone can read it, a rule applied in one place and not in another): do not write it as if it were wanted. List it for the human: wanted, to fix, or to remove.
- **Reasons are never invented.** Look in the commits, comments and old documents; ask the human in one message, at most five questions; otherwise "reason not known".

## 3. Handover, only if asked
Follow the documents as a stranger would, on a clean copy: start the product and run its check with the commands of the profile. What does not work, or had to be guessed, is a fault of the documents: correct it. Add to the profile what a newcomer needs and cannot see: accounts and services, who holds the access (names of places, never the secrets), what to do when it breaks.

## 4. Stop
In at most six lines: what was added, corrected and removed; the doubtful points as choices; what is not described yet. After the answers, one commit.
