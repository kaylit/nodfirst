# nf-review

Full lane: independent check of the finished code against the spec (new chat); or close the feature.

Follow `nodfirst/playbooks/verify.md` exactly, from its "Context to read" to its "Stop".
If the lane is another one (`AGENTS.md`), say so and follow its playbook. Nothing is built before the human's yes.
Ask every question, approvals included, as text in the chat with numbered options, as AGENTS.md says. Do not use the AskQuestion tool: Grok Build can hide the text written before it, so the human would answer without seeing what they are asked about.
The human's input is the rest of their message.
