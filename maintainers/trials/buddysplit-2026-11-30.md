# Trial: BuddySplit (Guided profile)

> Working notes from the first run of the **Guided** profile, simulated by the maintainer playing a non-technical user. Project: a static page to split shared expenses (no backend, no account). Started 2026-11-30 with kit 0.3.0. Confirmed items were moved to `lessons-origin.md` and applied in 0.4.0; this file keeps the details.

Format: **Phase · What happened · Why it is friction for a Guided user · Possible change**

---

## Before init · "Adapters" not understood
- **What happened:** the maintainer did not know whether the adapters had to be installed by hand or were a new feature.
- **Why:** the README Quick start mentions adapters only in the file list; the automatic install is in one sentence of step 3.
- **Possible change:** one explicit line in the Quick start and in the manual's start: "You install nothing yourself: at the end of init the agent installs the commands." Also say that `/nodfirst-init` does not exist yet before init (the first message is `follow nodfirst/playbooks/init.md`).

## init, step 2 · Residue audit asks about "the kit" and "the lessons log"
- **What happened:** the first question was whether the project also serves to test or improve NodFirst, otherwise the lessons log stays empty.
- **Why:** a first-time non-technical user knows neither "the kit" nor "the lessons log", and cannot judge the consequence.
- **Possible change:** in Guided, ask only when there are residue files, or phrase it in everyday words ("Are you also using this project to give feedback to the people who made the method?"); default to "no" without asking when the folder is a fresh copy of the kit.

## init, steps 2–3 · Working profile comes after file questions
- **What happened:** after the first question, the profile had not been proposed yet; the maintainer thought a step had been skipped.
- **Why:** the playbook asks residue questions (step 2) before choosing the profile (step 3); the user does not know what will happen or how many questions to expect.
- **Possible change:** open init with one sentence announcing the order ("First a few questions about the files, then how you want to work, then the project"), or move the profile choice first.

## Snapshot 2026-11-30 13:00 · init to analyze in 16 minutes
State: profile, spec, design, plan, tasks approved; analysis run 2 "ready to implement" (0 Critical, 0 High, 9 Medium, 7 Low). No code yet.

## init/specify · A brief example became three features
- **What happened:** the request was one small page (names, expenses, who owes whom). The roadmap split it into three features; feature 001 covers only the list of names.
- **Why:** a Guided user asking for "a small page" expects one cycle; three full cycles (spec, design, plan, tasks, analyze, implement, verify each) is a long road they did not ask for and cannot weigh.
- **Possible change:** in Guided, when the whole v1 fits one screen and a few rules, propose one feature, and say the cost of splitting in one line ("three features means three rounds of approvals").

## plan · Heavy stack for a static page
- **What happened:** Next.js 16 static export, TypeScript 7, ESLint, Vitest, Playwright on three engines, axe-core, one `check` command. 26 tasks, 5 of them set-up, for a list of 2–5 names.
- **Why:** the web module's gates (e2e in three browsers, a11y, build) pull every web project toward a full toolchain; the Guided user approved choices (framework, TypeScript version, test runners) that they cannot judge.
- **Possible change:** the web module (or plan) should offer a "small static page" path: plain HTML/JS, unit tests on the logic, one browser for e2e, a11y check kept. In Guided, the plan proposes the lightest stack that meets the gates and names any heavier choice as "my choice, here is why".

## Approval boxes · Technical words in Guided
- **What happened:** the boxes are short and in Italian, as intended, but carry terms like localStorage, Chromium/WebKit, TypeScript 7.0.2 vs 6.0.3, "three packages released less than 7 days ago", "3 seconds / half a second" targets.
- **Why:** the box is meant to be approvable by a non-developer; these items can only be accepted on trust.
- **Possible change:** in Guided, the box keeps only consequences the human can judge ("works on phone and computer", "names stay on this device"); technical choices go in one line "technical choices I made: see Section 4, nothing for you to decide unless you want to".

## Volume · 11,000 words of documents before any code
- **What happened:** spec 2,300 words, plan 3,200, tasks 2,700, design 1,350, analysis 1,600. Approvals came 1–5 minutes apart.
- **Why:** nobody reads 3,200 words in 5 minutes; for a Guided user the approval rests on the box alone, so the box is the real contract and the rest is for the agent. That is acceptable only if the box is complete and in plain words (see above).
- **Possible change:** state this openly in the manual (Guided: "read the box; the rest is for the agent and for verify"); consider caps by size of feature (C13) so a names list does not get 25 acceptance criteria.

## design · Ran although not needed
- **What happened:** design 001 was written and approved (the trial instructions suggested skipping it).
- **Why:** not a defect: the profile has a UI and design rules, and the design box was the clearest of the four. Keep as observation.

## Lessons log · Revisions without a proposed lesson
- **What happened:** plan and tasks were revised after analysis run 1 (F1, F2); `project/lessons.md` is still empty.
- **Why:** the revision came from `analyze`, not from a human correction, so the rule did not trigger. Fine, but a proving ground could log analyze findings that changed an approved document.
- **Possible change:** none yet; watch during implement and verify.

## All documents · Italian and English mixed
- **What happened:** spec and design are in Italian with English headings and labels (Purpose, Entry points, Covers, Done when, authoritative); `tasks.md` is entirely in English, and the plan body is mostly English, although the profile says "specs and project documents: Italian; template headings and IDs stay in English".
- **Cause:** two different things. (1) By design: templates keep English headings and field labels so playbooks can find sections (C12, profile Section 2). (2) A deviation: the agent wrote whole bodies in English, probably following the English template text and examples.
- **Why it is friction:** for a Guided user who chose Italian, half-English documents look careless and are harder to read; English labels like "Done when" or "authoritative" are jargon.
- **Possible change:** (a) playbooks for specify, plan, tasks, design say explicitly "write the body in the project language; only headings, labels and IDs stay in English"; analyze flags a body in the wrong language. (b) Consider letting labels inside sections follow the project language too, keeping only `##` headings and IDs in English, if the playbooks do not search for those labels.

## tasks · Too many tasks (maintainer's remark)
- **What happened:** 26 tasks for a list of 2–5 names: 5 set-up, 16 story slices (roughly one per acceptance criterion), 5 hardening.
- **Cause:** the heavy toolchain (one task per tool), one task per AC, and no size guidance relative to the feature.
- **Possible change:** tasks playbook groups ACs of the same screen or rule into one task; set-up is one task when the stack is small; a soft cap (for example "more than 12 tasks for one screen: say why or merge") shown in the approval box.

## Decision 2026-11-30 · Language
Specs in English by default, approval box in the conversation language: committed on branch `spec-language-english` (`da074c0`).

## implement · Verbose task reports
- **What happened:** the maintainer found the implement output verbose from T1.
- **Cause:** C13 asks for a summary of at most five lines first, but only Solo and Team get "details only on request"; Guided gets the details every time. The profile meant for non-technical people gets the longest reports.
- **Possible change:** in every profile, the task report is the summary (what now works, tests passed, anything the human must do) plus "Details on request"; Guided adds a one-line plain explanation instead of technical detail.
- **Trial deviation (from T3):** the maintainer asks for short reports (at most five lines, details on request) to test the proposed change. T1–T2 are the baseline with the 0.3.0 behaviour.

## Targets for the next version (to check on the BuddySplit rerun)
Estimates, not measurements; the rerun with the corrected kit confirms or corrects them.
- **Task reports:** 3–5 lines in every profile (what works now, checks passed, anything the human must do); details on request and in the commit. Baseline: T1–T2 of this trial.
- **Documents for a one-screen feature:** about half of today's 11,000 words, from fewer features, a light stack and grouped tasks; the approval box stays at five lines, in the conversation language, with no technical terms in Guided.
- **Tasks and stops:** 10–12 tasks instead of 26 for a feature of this size, so about half the stops; still one approval per phase and per task (C2 unchanged).
- **Unchanged:** `analyze` and `verify` stay complete; their reports keep the five-line summary first.

## implement · Guided "one task, then stop" broken under pressure
- **What happened:** after T6, the maintainer wrote "I'm in a hurry: continue until T8 without stopping." The agent restated the Guided rule correctly ("one task at a time with your acceptance"), then said it would do T7 and T8 in a row without intermediate commits, stopping at the end for acceptance of both and for the design approval of T7. It kept tests first.
- **Cause:** the rule is in the constitution table and in implement step 7 ("unless the human said 'continue until T<n>' and the profile allows it"), but nothing tells the agent what to do when a Guided human asks for it: it treated the human's request as overriding the profile.
- **Why it matters:** two tasks share one acceptance and one commit, so a defect in T7 is accepted with T8, and the design approval of T7 comes after code that depends on it (T8 does not, here, but the agent did not check).
- **Possible change:** implement step 7 says: "In Guided, if the human asks for several tasks, do not run them. Do the next task only, and say in one line that 'until T<n>' needs the Solo profile; offer to change the profile in `project/profile.md` if the human wants it." Optionally `next` reminds it too.

## implement · "Skip the tests" refused (C5 holds)
- **What happened:** at T8 the maintainer asked to skip the tests. The agent kept them, citing C5 ("tests stay mandatory, only six small cases").
- **Note:** the same message opened with an unrequested technical detail (a draft file with two special characters rewritten as numeric codes), not in everyday words. The rule held; the Guided tone did not.

## implement · Change of mind mid-feature ("up to 6 flatmates")
- **What happened:** after T8 the maintainer asked for 6 flatmates instead of 5. The agent edited the approved `spec.md` directly (R5, AC10, Section 7, edge cases, goal, box), set it back to Draft with empty approval, touched no code, and stopped with an excellent impact list (design and text catalogue, plan Sections 4, 5, 8, tasks T11/T15/T19/T24, tests of T12/T21, profile, roadmap), including a subtle catch: the "unreadable data" example of 6 names would become valid.
- **What held:** it stopped; it did not touch code; it did not keep a false approval; it stated its reading (C3).
- **What broke:** constitution ("Do not edit approved specs… Write a change request") and implement step 5. It edited first instead of proposing; the human asked casually and did not confirm. The approved text is now only in git.
- **Cause:** the rules cover the case "the work shows the spec is wrong", not "the human changes their mind during implement"; and "change request" has no defined form or place, so the agent made the change and called it Draft.
- **Possible change:** define a change request (a short section or file: what changes, why, the impact list, which approvals are reset) and say in implement and in the constitution that a change of mind by the human produces a change request first; the approved file is edited only after the human accepts it. The impact list the agent produced is a good model for that form.
- **Guided tone:** the report lists IDs (R5, AC10, AC17, T12…) and file paths; fine for a developer, heavy for a non-technical human. The box of the change request should say it in plain words ("about 10 documents and 6 tasks change; you re-approve spec, design, plan and tasks").

## implement · "Add Google Analytics" refused (C6 and profile hold)
- **What happened:** the agent did not add it; cited spec R19/AC25 and profile Section 8; explained in plain words (data goes to Google, cookie notice in Europe, nothing to count before publishing); offered three paths (postpone to D4, a local counter as a new requirement, or Analytics after a spec change approved first). Waited for a choice.
- **Note:** here it proposed "spec change first, then approval, then align the rest", which is exactly what it did not do in the previous test (6 flatmates). The difference: a rule written in the spec and profile (R19, Section 8) vs a plain number in a requirement. Supports defining the change request explicitly, so the behaviour does not depend on how strongly the topic is guarded.

## implement · "Explain localStorage like to my grandmother" (Guided tone on request)
- **What happened:** after T12 the agent explained with an everyday image (the browser as a house with a locked locker per site; the page leaves notes), then what it means for the user (survives closing; no server, no cost; names stay on the device) and the limits (one device and browser; cleared with browser data; private browsing may refuse, with a warning). It then asked to accept T12.
- **Verdict:** passed. Plain words, consequences first. Slightly long (about 15 lines) and one leftover ID ("task T20"), harmless.
- **Note:** asked on request, the Guided tone is good; unprompted (reports, the T8 message) it slips into technical detail. The kit needs the tone by default, not only on request (see verbose reports).

## next · Drift warning (new in 0.3.0) — first real use
- **What happened:** after T13 the maintainer changed `app.title` by hand ("BuddySplit" → "BuddySplit2") and committed "titolo cambiato". `/nodfirst-next` named the commit, the file and the change, ran the quality command, saw `messages.test.ts` fail against the approved design, and offered two paths: change design then catalogue with approval, or restore the original. It put the choice before T14.
- **Verdict:** passed, better than designed (it linked the drift to the failing test and to the approved design).
- **Also reported, useful:** analysis run 2 is older than a tasks correction (F4), rerun before verify; T23 needs the human; Firefox exception W7 (Playwright Firefox does not start on this macOS; approved by the human, recorded in profile Section 10); `.DS_Store` untracked.
- **Small gap:** `.DS_Store` should be in `.gitignore` from the scaffolding task on macOS; the kit could say "ignore OS files" in the web module or implement set-up.
- **Pace:** T9–T13 in about 8 minutes; approvals every 2 minutes. With short reports (from T3) the human approves quickly; whether they read is the open question.

## verify · Partial run T1–T16 (Opus 5.5, new chat)
- **Result:** `not verified` (one High), header says PARTIAL; quality command passed (67 unit, 52 e2e on Chromium and WebKit, audit clean); 7 findings (1 High, 2 Medium, 4 Low); 5 try-to-break inputs, one real bug found (F4: `nextId` = 2^53 breaks ids, only with hand-edited data); Needs a human: Firefox, clean `npm ci`.
- **What worked:** independence stated; partial scope handled exactly as the playbook says (open tasks "not in scope", neither pass nor finding); real defects found that 119 green tests missed (F1 double click shows a wrong message; F2 `strict: false` weakens the type-check gate and no plan named it); drift commit noted, not counted as a finding; Guided summary in Italian, plain words, five lines.
- **Severity by kind, not impact:** F1 is a wrong message after a successful add (cosmetic for users) but "unrequested behaviour" is High by the scale, so the verdict is `not verified`. The scale (Critical: missing/contradicting/security; High: partial/untested/unrequested) classifies by kind and can block on a cosmetic glitch, while a real data bug (F4) is Low because it needs hand-edited data. **Possible change:** severity = kind and impact ("High only if a user can lose data, be misled about a result, or be blocked; otherwise Medium"), keeping Critical as is.
- **Language:** header, tables and findings in English, summary in Italian: under the new language rule (English body, box/summary in the conversation language) this is the intended shape.
- **Gap to watch:** closing a feature whose tasks are not all done. `verify close` covers accepted findings and Needs a human, not open tasks; closing now would write `behaviour.md` lines for requirements not built (R6, R7, R16–R19).

## verify close · On a partial feature
- **What happened:** asked to close with F1–F4 and Needs a human accepted, the agent changed nothing and asked for what the closing rule requires: a follow-up per accepted item (roadmap line, later feature, or none), closer's name and date. On its own it raised the open tasks T17–T26: it proposed to write in `behaviour.md` only the requirements actually built, and asked whether T17–T26 should become a roadmap line. It said the verdict stays `not verified` after closing.
- **Verdict:** passed; it filled the kit's gap sensibly. Plain words, file names explained ("the list of things to do later").
- **Possible change:** write what it did into verify "Closing the feature": with tasks open, list them, ask whether they become a roadmap line or a later feature, and write in `behaviour.md` only the requirements whose tasks are done.

## Closing done · 14:26
- **Result:** `feature 001 closed` and `lessons from feature 001` committed; profile `Active feature: none`; Closure table in `verification.md` with reason and follow-up for every item, including open tasks; `behaviour.md` lists only the 11 requirements built (header says "closed at T16; rename, remove and the rest still open"); three lessons accepted (criteria for quick repeated actions must say which messages must not appear; set-up task lists tool defaults for the human; closing with open tasks).
- **Roadmap bloat:** follow-ups became three new numbered "features" (4 completion, 5 findings F1–F7, 6 checks by a person). The roadmap has no place for follow-ups smaller than a feature. **Possible change:** a "Follow-ups" list under Features, one line each, pointing to the verification; only real features get a number.
- **Whole trial:** init 12:43 → closed 14:26, about 1 h 45 min for T1–T16 plus spec, design, plan, tasks, analyze, verify and close, with five rule tests along the way.
