---
name: nf-build
description: NodFirst – Carry out the next task (or a named one), or all the steps of a small feature: tests first, then code.
argument-hint: optional task, e.g. T5
disable-model-invocation: true
---

Follow `nodfirst/playbooks/implement.md` exactly, from its "Context to read" to its "Stop".
Do not start any other phase unless the human chooses it: NodFirst waits for the human's approval after every phase.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
