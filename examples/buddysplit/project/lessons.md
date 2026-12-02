# Lessons log

Defects found in review, and the rule each one produced. No playbook needs this file to run.
The agent proposes an entry whenever you correct it or a document for a reason that could happen again, and up to three when a feature is closed; it writes only the entries you accept. If the lesson is general, it can also improve the kit: see the manual, "Keeping the kit healthy".

## Entry format
- **Date / phase:** …
- **What happened:** …
- **Cause:** …
- **Rule added or changed:** … (playbook, template, module or constitution; or "none")

## Entries
- **Date / phase:** 2026-12-02 / verify 001
- **What happened:** "visible character" was vague, so two fixes let different blank-looking names through (F2, then F4).
- **Cause:** the spec did not say which characters count as visible.
- **Rule added or changed:** the spec states which characters count as visible when a length or emptiness rule depends on it.

- **Date / phase:** 2026-12-02 / verify 001
- **What happened:** while the unreadable-data notice blocks the page, empty states still invite actions that are hidden (F5).
- **Cause:** the design did not say what the empty parts show while a blocking notice is active.
- **Rule added or changed:** for every notice that blocks the page, the design also says what the empty states show.

- **Date / phase:** 2026-12-02 / verify 001
- **What happened:** feature 001 has no `analysis.md`; the document check before code was skipped.
- **Cause:** nothing stopped `implement` from starting without it.
- **Rule added or changed:** `analyze` always runs before `implement`.
