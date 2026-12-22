# nf-review

Independent check of the finished code against the spec (new chat); or close the feature.

Follow `nodfirst/playbooks/verify.md` exactly, from its "Context to read" to its "Stop".
Do not start any other phase unless the human chooses it: NodFirst waits for the human's approval after every phase.
Ask every question, approvals included, as text in the chat with numbered options, as AGENTS.md says. Do not use the AskQuestion tool: Grok Build can hide the text written before it, so the human would answer without seeing what they are asked about.
The human's input is the rest of their message.
