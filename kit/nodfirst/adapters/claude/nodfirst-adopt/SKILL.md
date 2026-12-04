---
name: nodfirst-adopt
description: NodFirst – Set up NodFirst in a project that already has code.
argument-hint: a few lines about the project
disable-model-invocation: true
---

Follow `nodfirst/playbooks/adopt.md` exactly, from its "Context to read" to its "Stop".
Do not start any other phase unless the human chooses it: NodFirst waits for the human's approval after every phase.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
