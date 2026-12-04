---
name: nodfirst-clarify
description: NodFirst – Remove ambiguity from the active spec, one question at a time.
argument-hint: optional feature number
disable-model-invocation: true
---

Follow `nodfirst/playbooks/clarify.md` exactly, from its "Context to read" to its "Stop".
Do not start any other phase unless the human chooses it: NodFirst waits for the human's approval after every phase.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
