---
name: nf-steps
description: NodFirst – Break the approved plan into small, ordered, verifiable tasks (standard size).
argument-hint: optional feature number
disable-model-invocation: true
---

Follow `nodfirst/playbooks/tasks.md` exactly, from its "Context to read" to its "Stop".
Do not start any other phase unless the human chooses it: NodFirst waits for the human's approval after every phase.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
