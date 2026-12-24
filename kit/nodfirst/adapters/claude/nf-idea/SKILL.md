---
name: nf-idea
description: "NodFirst – Say what you want: the agent chooses the lane (quick, one page or full) and writes what you approve."
argument-hint: "the idea, the change requests, your material, or 'from sketch NNN'"
disable-model-invocation: true
---

Choose the lane (`AGENTS.md`) and say it in one line. Quick: follow `nodfirst/playbooks/fix.md`. One page: `nodfirst/playbooks/small.md`. Full lane, sketch, or a sketch that grows: `nodfirst/playbooks/specify.md`. Read only that one.
Nothing is built before the human's yes.
Ask every question with options, approvals included, with the AskUserQuestion tool.
The human's input, if any: $ARGUMENTS
