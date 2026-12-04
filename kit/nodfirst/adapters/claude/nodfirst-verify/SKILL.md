---
name: nodfirst-verify
description: NodFirst – Independent check of the finished code against the spec (new chat); or close the feature.
argument-hint: optional feature number, or 'close' and the findings you accept
disable-model-invocation: true
---

Follow `nodfirst/playbooks/verify.md` exactly, from its "Context to read" to its "Stop".
Do not start any other phase unless the human chooses it: NodFirst waits for the human's approval after every phase.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
