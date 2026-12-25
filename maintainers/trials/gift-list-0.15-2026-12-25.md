# Trial: birthday list with 0.15.0 (2026-12-25)

**Who:** the maintainer's agent (Claude Opus 5.6) in a Linux workspace, following the kit it had just written. So it is biased: it knew what the rules meant. It shows that the path can be walked and that the script works, not that another agent will follow it, nor what it costs (tokens were not measured, the web was not searched).

**Request:** a friend, without signing up, writes a name and reserves a present; the others see that it is taken, not by whom; the owner adds presents in a file; prototype, invented data, one computer.

**What happened**
- Set-up: profile of about 300 words with "Next", one decision, one commit.
- Building: Node.js, no dependency, about 45 lines, 5 tests. The first commit was stopped: the code changed and the description did not. Once described, it passed. Looked at once in Chromium with two separate profiles.
- `/nf-safe`: 9 hostile attempts. Seven held (downloading the names, unused methods, a false "reserved" from the address, special identifiers, code in titles, a huge request, taking over a reservation). **Two real faults that the 5 tests had not seen:** another site open in the same browser could reserve a present; a damaged reservations file switched the server off. Fixed; 14 tests, all in the commit check.
- A later mistake made on purpose (the rule "one reservation for each present" removed, message `Behaviour: unchanged`) was stopped by the tests.
- Documents at the end: about 830 words in four files.

**What it changed in the kit:** `check.sh install` now says which test command is on, and repairs a hook after the project is moved (found while trying the update on copies of real projects).

## Second run: Claude Code (Sonnet 5.6, medium), used by the author
Same evening, before publishing, the kit copied from the local folder. Request, the short one that had misled 0.14.0: "a list of presents for my birthday: friends open the page and reserve a present. A prototype with invented data, only on my computer. I do not write code."

- **Set-up:** four questions in one message, each with a proposal: who adds the presents, what a friend sees of a taken one, what the birthday person sees (it proposed: no reservations, to keep the surprise), whether a friend can change their mind. A summary of seven points with what the app will not do. A correction was accepted without starting again. Technology searched, with sources and dates.
- **Building,** in a new chat: about 280 lines, 15 tests, the description in the same commit. The maintainer's agent read the code, ran the tests on a copy and found two small faults that they miss: `/?msg=prenotato` says "reserved" when nothing was, `/?msg=constructor` prints nonsense. It told the author only that there were two.
- **`/nf-safe`,** in a new chat: 7 doors of 7 tried, both faults found, and two more points (two copies of the app started together lose changes; a free present removed by mistake cannot be recovered). The attempts that held became six tests. It said what it had read only in part.
- **Faults of the kit:** a choice that loses data (removing a present removes its reservation, with no warning) was in the file and not in the summary; so was, probably, one made while building; the words for the new chat were in English; `Behaviour: unchanged` was also written in the chat. Corrected.
- **Cost:** five-hour allowance from 15% to 17% (set-up) and to 19% (building), with the long chat of the maintainer's agent on the same account; weekly stayed at 17%. Not comparable with the runs in Codex.

One run, one model, one small app, and a user who knows NodFirst.
