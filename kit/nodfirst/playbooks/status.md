# Playbook: Status (where are we?)

**Version:** 1.0 (0.15.0; replaces `next`)
**Prompt:** `/nf`, or "where are we?". It changes nothing. Words after `/nf` that ask for a change: follow `AGENTS.md`.

Read `project/profile.md`; the names in `specs/`, and only the pages not finished; with Git, the current branch, unsaved changes and the last ten commits. In a project older than kit 0.15.0, also `project/roadmap.md` if it exists. Then answer in at most eight lines:
1. **Where we are:** what works, what is half done.
2. **What waits for the human:** a page to agree, something to try, a decision.
3. **The next step,** as a choice, with the words for a new chat if one is better.
4. **Warnings, only if true:**
   - the profile still has empty lines (`start.md`);
   - real people use the product, or are about to, and something is open under "Before real people use it";
   - a page is built and has no `Safety check` line, or one that says "read only" or "partly";
   - code changed after the last safety check in an area it covered;
   - commits changed code but neither `project/behaviour.md` nor the message says anything about behaviour (offer `document.md`);
   - the commit checks are off on this computer: a new copy of a project does not bring them (`sh nodfirst/tools/check.sh setup` says it).
