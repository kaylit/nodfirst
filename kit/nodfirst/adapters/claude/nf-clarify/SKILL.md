---
name: nf-clarify
description: "NodFirst – Remove doubts from the active page or spec."
argument-hint: "optional feature number"
disable-model-invocation: true
---

Follow `nodfirst/playbooks/clarify.md` exactly, from its "Context to read" to its "Stop".
If the lane is another one (`AGENTS.md`), say so and follow its playbook. Nothing is built before the human's yes.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
