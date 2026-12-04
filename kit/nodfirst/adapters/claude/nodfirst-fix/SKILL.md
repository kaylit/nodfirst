---
name: nodfirst-fix
description: NodFirst – Light track: a bug fix or a small change to one behaviour.
argument-hint: what is wrong or what should change
disable-model-invocation: true
---

Follow `nodfirst/playbooks/fix.md` exactly, from its "Context to read" to its "Stop".
Do not start any other phase unless the human chooses it: NodFirst waits for the human's approval after every phase.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
