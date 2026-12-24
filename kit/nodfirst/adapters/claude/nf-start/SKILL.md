---
name: nf-start
description: "NodFirst – Set up NodFirst in a new project: goal, business risks, profile, way of working, Git, commands."
argument-hint: "a few lines about the project, 'update' or 'complete'"
disable-model-invocation: true
---

Follow `nodfirst/playbooks/init.md` exactly, from its "Context to read" to its "Stop".
If the lane is another one (`AGENTS.md`), say so and follow its playbook. Nothing is built before the human's yes.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
