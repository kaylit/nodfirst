---
name: nf-build
description: "NodFirst – Build the approved steps in one run, tests included."
argument-hint: "optional step, e.g. T5"
disable-model-invocation: true
---

Follow `nodfirst/playbooks/implement.md` exactly, from its "Context to read" to its "Stop".
If the lane is another one (`AGENTS.md`), say so and follow its playbook. Nothing is built before the human's yes.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
