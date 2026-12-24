# Playbook: Safe (who can do what they should not)

**Version:** 0.3 (0.1 found the nine listed faults of a public practice app, and six more; 0.2, used once on a small prototype, started the copy but mostly used it as intended: this version answers that, not yet proven)
**Purpose:** test the access rules of the human's own product, on a local copy with invented data: can an outsider, or a curious user, see or do something they should not? It is the security test that every product needs before people use it; it touches nobody else's system.
**Prompt:** `/nf-safe`, or, in any project, even without NodFirst: "Check if my app is safe: read <address of this file> and follow it."
**Output:** a report in everyday words; no change to the product until the human says yes.

## Context to read
The code. If they exist: `project/profile.md`, `project/business.md`, the last report `project/safety.md`. **Only one change** (the human names a feature, or the active feature is a page already built that waits for this check; say which you take): read its `feature.md`, its difference and its tests, not the profile or the business page. Do the steps below for its sensitive areas and its doors only, with one round of web search. Answer in at most 150 words, write **no `project/safety.md`**, and put one line on the page: `Safety check: <date>, <which model>, tried <n> of <n> doors, <nothing serious, or what is left>`. Then close it here: `small.md`, section 3, from step 3.

## Limits
- **Only the human's own product, only on a copy** running on this computer or in a test environment, with invented data. Never the live address, never someone else's service. If starting the copy would use a real database or send real messages or payments, stop and ask for test settings; read variable names, never their values.
- **Reading is not testing, and the project's own tests are not this check:** they show what their author thought of. Send your own requests to the running copy. If the tool blocks starting it, ask the human once for the permission.
- It still cannot run, or you will not make some attempts: say it in the **first line** of the report ("Read only: nothing was tried", or which points were not), and in the line on the page (`read only`). The check then stays open until it is done, here or with another tool, or the human accepts that by name.
- Never print a secret you find: say the file, the line and what kind it is.
- Never say the product "is safe". Say what was tried, what held, what did not, and what was not looked at.

## 1. List the doors
Search the code for **every** way in, and count them: addresses and API routes (each method on its own), server actions, database tables or files that the browser reaches directly with their access rules, uploads, links that others call (payments, webhooks), scheduled jobs and admin pages. For each: who should be able to use it, what it reads or changes, and where the code checks who is asking. A door with no check in the code goes first. The rule must be on the server or in the database: hiding a button is not a check.

**Then search the web** for what is known today about these parts: serious faults published for the frameworks, libraries and services in use, at their versions; the current security guidance of each one and the current OWASP lists; the mistakes most often found lately in products built this way. Add to the attempts below what they do not cover. If you cannot search, say so in the report: the attempts below are the least, and they age.

## 2. Test them
**Using the product as intended is not an attempt.** Each point below that applies gets at least one hostile one: a request the screen would never send, a value changed where it is kept (the browser's storage too), another method or address, hostile text where the screen reads it from, the content of past commits searched for secrets. A point not attempted is named in the first line of the report ("Limits").

Start the copy. Make two ordinary users, A and B, each with their own data, and an administrator if there is one. Write the attempts as one script or as tests, so that they can be run again with one command, in this order:
1. **Not signed in:** call every door that should be closed. Also with a false, expired or altered pass.
2. **A on B's things:** read, list, search, export, change and delete B's data by changing the identifier in the address, in the question and in the content.
3. **An ordinary user as administrator:** call the admin doors; send extra fields at sign-up or on one's own profile (role, owner, price, balance, verified).
4. **Signing in:** many wrong passwords in a row; whether an answer, or the time it takes, reveals that an account exists; reset links (guessable, reusable, never expiring); whether signing out really ends access; how passwords are stored.
5. **What people type:** text that becomes a command for the database, the system or a file path; text shown to others that runs as a script; a file of another kind or size; an address that makes the server call its own network; an address or a request that makes the product say "done" when nothing was done.
6. **Money and amounts:** a price, quantity or discount changed by the browser, negative or huge; a payment message invented, or sent twice.
7. **What leaks:** secrets in the code, in its history or in what the browser downloads; answers with more fields than the screen shows; errors that show the inside; personal data in logs; files, backups or a database reachable by address.
8. **Settings and parts:** test or debug mode on; other sites allowed to call with the user's session; packages with known serious faults (the project's own audit command).
9. **Losing data:** what one click, or one repeated call, can delete, and whether it can be recovered.
Skip a point only when the product has nothing of the kind, and say so. **A refusal proves nothing unless it comes for the right reason:** just before each attempt, check that the same call works for the person who is allowed (a pass that expired, a user already blocked or a badly written request also get refused).

## 3. Report
Order by harm to people. For each fault, three lines in everyday words: **what someone could do** ("anyone signed in can read every customer's orders by changing a number in the address"), **how it was seen** (tried, or read), **the fix**. Mark it *serious* (data, money or accounts of others; a secret exposed) or *to improve*. Then:
- **Held:** what was tried and refused, in one line.
- **Doors:** how many there are, tried, only read, not looked at (named).
- **Searched:** the sources used, with the date; or "not searched".
- **Not covered here:** the hosting, the accounts of the services used, people being tricked. For a product with payments, health data or many users, recommend a professional check before going online.

For the whole product, if the project uses NodFirst, save it as `project/safety.md`, replacing the last one (its history is in Git); **if the code is public, or may become so, save only the counts until the faults are fixed.** Otherwise leave it in the chat and offer to save it.

## 4. Fix, if the human wants
**Stop** and offer: fix the serious ones now, fix everything, choose, or nothing. The report stands for the page: one yes is enough. For each fault: a test that repeats the attempt and succeeds in getting in; the smallest fix, on the server or in the database, for every door with the same fault; the test now refuses; the allowed person still gets in. A secret that was exposed must be changed where it was issued, not only removed: say so, it is the human's to do. A fix that changes who may do what, or stored data, is asked first.
Make all the fixes, then run all the attempts again once, each from a fresh start: fixes bring faults of their own. Then delete the users and data made here, stop what was started, and update the report. The attempts stay in the project's tests if it has any. With Git, one commit for each fault, last line `NodFirst: safe` (for one change, the feature's own line); if what the product does has changed, update `project/behaviour.md`.
For one change: close it, `small.md`, section 3, from step 3.
