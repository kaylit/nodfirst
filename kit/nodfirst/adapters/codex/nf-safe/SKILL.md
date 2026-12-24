---
name: nf-safe
description: "NodFirst – Try to get into the product as an outsider would, on a copy, and say what was found in everyday words. Use only when the user explicitly invokes nf-safe."
---

Follow `nodfirst/playbooks/safe.md` exactly, from its "Context to read" to its "Stop".
If the lane is another one (`AGENTS.md`), say so and follow its playbook. Nothing is built before the human's yes.
Ask every question with options, approvals included, with the request_user_input tool when it is available (by default only in Plan mode); otherwise as AGENTS.md says.
The human's input is the rest of their message.
