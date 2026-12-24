---
name: nf-fix
description: "NodFirst – Quick change: a bug or one clear change, with one yes and no document."
argument-hint: "what is wrong or what should change"
disable-model-invocation: true
---

Follow `nodfirst/playbooks/fix.md` exactly, from its "Context to read" to its "Stop".
If the lane is another one (`AGENTS.md`), say so and follow its playbook. Nothing is built before the human's yes.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
