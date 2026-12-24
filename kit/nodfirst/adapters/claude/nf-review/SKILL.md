---
name: nf-review
description: "NodFirst – Full lane: independent check of the finished code against the spec (new chat); or close the feature."
argument-hint: "optional feature number, or 'close' and the findings you accept"
disable-model-invocation: true
---

Follow `nodfirst/playbooks/verify.md` exactly, from its "Context to read" to its "Stop".
If the lane is another one (`AGENTS.md`), say so and follow its playbook. Nothing is built before the human's yes.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
