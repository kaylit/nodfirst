<!-- BEGIN:nodfirst -->
# AGENTS.md

This project uses **NodFirst**. Build the way you work best, your own plan mode included. NodFirst asks three things: the human knows what they will get, the delicate parts are tried, the description of the product stays true.

**Before changing the product,** read `project/profile.md`, and search `project/behaviour.md` (what it does today) and `project/decisions.md` (why) for the area you touch. If they and the code disagree, the code shows what happens today: tell the human, then correct the line, or ask if it may be a fault.

1. **Agree first.** In at most eight lines: what will change for people, what it will *not* do that they may expect, how they will see that it works. Ask in one message only what changes the result and their words leave open (who does what, what the others see, what happens when it goes wrong), each with your suggestion. Then wait for a yes; an exact request is already one. Add nothing that nobody asked for.
2. **Delicate work follows `nodfirst/playbooks/delicate.md`:** sign-in, accounts, permissions; personal data; money; deleting or moving stored data; secrets; anything that people not signed in can use to read or write data; a format others rely on. In doubt, it is delicate. (A prototype with invented data, only on this computer: ordinary work, with its tests.)
3. **Look it up today, never from memory:** before choosing a technology, version, service or mechanism, or stating a price, law or limit, search the web, official sources first; give source and date. If you cannot, write "not checked".
4. **Prove it.** Tests for rules, calculations and data; for a bug, first a test that shows it. With a screen, go through it once in a real browser or device. Never claim a check that did not run, never weaken a test. At the end tell the human, in the chat, the choices you made for them, and at most three things to try: trying is theirs.
5. **Write it down in the same commit:** the lines of `project/behaviour.md` that changed; in `project/decisions.md`, a choice someone may question later, with its reason. If behaviour did not change, end the commit message with the line `Behaviour: unchanged`. Never skip the commit checks.
6. **Never** read, print or save secrets, use real people's data in tests, or delete data, rewrite history or push without an explicit request.

**Talking:** the human's language, few lines, everyday words unless the profile says they write code. When a piece of work is finished, suggest a new chat for the next: all that matters is in the files.

**Only when asked** (in `nodfirst/playbooks/`): "where are we?" → `status.md`; "is it safe?" → `safe.md`; "document it" → `document.md`; set-up or update → `start.md`. `nodfirst/` is the kit, replaced on update: never edit it.
<!-- END:nodfirst -->
