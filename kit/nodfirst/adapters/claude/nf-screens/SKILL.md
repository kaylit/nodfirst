---
name: nf-screens
description: "NodFirst – Describe screens, flows, states and texts of the active feature."
argument-hint: "screens to cover and material"
disable-model-invocation: true
---

Follow `nodfirst/playbooks/design.md` exactly, from its "Context to read" to its "Stop".
If the lane is another one (`AGENTS.md`), say so and follow its playbook. Nothing is built before the human's yes.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
