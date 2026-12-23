---
name: nf-check
description: NodFirst – Read-only consistency check of spec, plan and tasks (standard size). Use only when the user explicitly invokes nf-check.
---

Follow `nodfirst/playbooks/analyze.md` exactly, from its "Context to read" to its "Stop".
Do not start any other phase unless the human chooses it: NodFirst waits for the human's approval after every phase.
Ask every question with options, approvals included, with the request_user_input tool when it is available (by default only in Plan mode); otherwise as AGENTS.md says.
The human's input is the rest of their message.
