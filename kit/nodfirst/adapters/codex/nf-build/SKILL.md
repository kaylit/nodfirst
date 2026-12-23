---
name: nf-build
description: NodFirst – Carry out the next task (or a named one), or all the steps of a small feature: tests first, then code. Use only when the user explicitly invokes nf-build.
---

Follow `nodfirst/playbooks/implement.md` exactly, from its "Context to read" to its "Stop".
Do not start any other phase unless the human chooses it: NodFirst waits for the human's approval after every phase.
Ask every question with options, approvals included, with the request_user_input tool when it is available (by default only in Plan mode); otherwise as AGENTS.md says.
The human's input is the rest of their message.
