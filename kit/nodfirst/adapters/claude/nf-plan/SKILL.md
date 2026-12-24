---
name: nf-plan
description: "NodFirst – Full lane: turn the approved spec into a plan with its steps."
argument-hint: "optional feature number"
disable-model-invocation: true
---

Follow `nodfirst/playbooks/plan.md` exactly, from its "Context to read" to its "Stop".
If the lane is another one (`AGENTS.md`), say so and follow its playbook. Nothing is built before the human's yes.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
