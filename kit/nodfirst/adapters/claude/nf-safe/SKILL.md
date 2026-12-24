---
name: nf-safe
description: "NodFirst – Security test of your own product, on a local copy with invented data: who can see or do what they should not, in everyday words."
argument-hint: "nothing for the whole product, or a feature number"
disable-model-invocation: true
---

Follow `nodfirst/playbooks/safe.md` exactly, from its "Context to read" to its "Stop".
If the lane is another one (`AGENTS.md`), say so and follow its playbook. Nothing is built before the human's yes.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
