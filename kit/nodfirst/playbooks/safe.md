# Playbook: Safe (who can do what they should not)

**Version:** 0.6 (found real faults in a practice app and in small prototypes; the changes of 0.6 not yet tried)
**Purpose:** test the access rules of the human's own product, on a local copy with invented data: can an outsider, or a curious user, see or do something they should not? It is the security test that every product needs before people use it; it touches nobody else's system.
**Prompt:** `/nf-safe` for the whole product, `/nf-safe NNN` for one page of `specs/`; or, in any project, even without NodFirst: "Check if my app is safe: read <address of this file> and follow it."
**Output:** a report in everyday words, and the attempts as tests that run again by themselves. No change to the product until the human says yes.

## Context to read
The code. If they exist: `project/profile.md`, `project/behaviour.md`, the last report `project/safety.md`. **One page only:** the page, its difference, its tests, and the doors it touches; one round of web search; an answer of at most 150 words.

## Limits
- **Only the human's own product, only on a copy** running on this computer or in a test environment, with invented data. Never the live address, never someone else's service. If starting the copy would use a real database or send real messages or payments, stop and ask for test settings; read variable names, never their values.
- **Reading is not testing. Using the product as intended is not testing either.** An attempt is something the screens would never send. The project's own tests show what their author thought of: they are not this check. If the tool blocks starting the copy, ask the human once for the permission.
- It cannot run, or you will not make some attempts: say it in the **first line** of the report ("Read only: nothing was tried", or "Partly: ... was not tried"). Without attempt 1 below, that line says: nobody checked whether one person reaches another's things. The check stays open until it is done, here or with another tool, or the human accepts it by name.
- Never print a secret you find: say the file, the line and what kind it is.
- Never say the product "is safe". Say what was tried, what held, what did not, and what was not looked at.

## 1. List the doors
Search the code for **every** way in, and count them: addresses and API routes (each method on its own), server actions, database tables or files that the browser reaches directly with their access rules, uploads, links that others call (payments, webhooks), messages on a live connection (WebSocket and the like), scheduled jobs and admin pages. For each: who should be able to use it, what it reads or changes, and where the code checks who is asking. A door with no check in the code goes first. The rule must be on the server or in the database: hiding a button is not a check, and an identifier that others can see does not show who is asking. A product with no server (everything in one browser) has few doors: what is kept there, and what it shows, are the doors.

**Then search the web** for what is known today about these parts: serious faults published for the frameworks, libraries and services in use, at their versions; the current security guidance of each one and the current OWASP lists; the mistakes most often found lately in products built this way. Add to the attempts below what they do not cover. If you cannot search, say so in the report: the attempts below are the least, and they age.

## 2. Try them
Start the copy. Make two ordinary users, A and B, each with their own data, and an administrator if there is one. If visitors without an account have things of their own (a message, a booking), make two of those too. **Write the attempts as tests**, with the project's own test tool, or as one script run by one command if it has none, in this order:
1. **A on B's things:** read, list, search, export, change and delete B's data, and write in B's name, by changing the identifier in the address, in the question and in the content.
2. **Not signed in:** call every door that should be closed. Also with a false, expired or altered pass.
3. **An ordinary user as administrator:** call the admin doors; send extra fields at sign-up or on one's own profile (role, owner, price, balance, verified).
4. **Signing in:** many wrong passwords in a row; whether an answer, or the time it takes, reveals that an account exists; reset links (guessable, reusable, never expiring); whether signing out really ends access; how passwords are stored.
5. **What people type:** text that becomes a command for the database, the system or a file path; text shown to others that runs as a script, also when it is changed where it is kept (the browser's storage, a file, the database); a file of another kind or size; an address that makes the server call its own network; an address or a request that makes the product say "done" when nothing was done.
6. **Money and amounts:** a price, quantity or discount changed by the browser, negative or huge; a payment message invented, or sent twice.
7. **What leaks:** secrets in the code, in the content of its past commits, or in what the browser downloads; answers with more fields than the screen shows; errors that show the inside; personal data in logs; files, backups or a database reachable by address.
8. **Settings and parts:** test or debug mode on; other sites allowed to call with the user's session; methods and addresses the product does not use; packages with known serious faults (the project's own audit command).
9. **Losing data:** what one click, or one repeated call, can delete, and whether it can be recovered.

Each point that applies gets at least one hostile attempt; one that does not apply is skipped, and said. **A refusal proves nothing unless it comes for the right reason:** just before each attempt, check that the same call works for the person who is allowed (a pass that expired, a user already blocked or a badly written request also get refused).

## 3. Report
Order by harm to people. For each fault, three lines in everyday words: **what someone could do** ("anyone signed in can read every customer's orders by changing a number in the address"), **how it was seen** (tried, or read), **the fix**. Mark it *serious* (data, money or accounts of others; a secret exposed) or *to improve*. Then:
- **Held:** what was tried and refused, in one line.
- **Doors:** how many there are, tried, only read, not looked at (named).
- **Searched:** the sources used, with the date; or "not searched".
- **Not covered here:** the hosting, the accounts of the services used, people being tricked. For a product with payments, health data or many users, recommend a professional check before going online. Whole product, for real people: give the words for a new chat on its legal duties, "Follow `nodfirst/playbooks/duties.md`".

**Where it goes.** One page: a line on it, `Safety check: <date>, <model>, tried <n> of <n> doors, <nothing serious, or what is left>`. Whole product with NodFirst: `project/safety.md`, replacing the last one (Git keeps its history); **if the code is public, or may become so, save only the counts until the faults are fixed.** Without NodFirst: in the chat, and offer to save it.

## 4. Fix, and keep the tests
**Stop** and offer: fix the serious ones now, fix everything, choose, or nothing. One yes is enough. For each fault: the attempt as a test that gets in; the smallest fix, on the server or in the database, for every door with the same fault; the test now refuses; everyone allowed still gets in, from every screen that calls that door (search for the callers). A secret that was exposed must be changed where it was issued, not only removed: say so, it is the human's to do. A fix that changes who may do what, or stored data, is asked first. Then run all the attempts again once, each from a fresh start: fixes bring faults of their own.

**The attempts that hold stay in the project** and join its check command, so that each later change is tried against them at no cost (without NodFirst: offer it). With the commit checks on and a new command: `sh nodfirst/tools/check.sh install . "<command>"`. One for a fault the human leaves open stays out, and the fault goes under "Before real people use it" in the profile.

Delete the users and data made here, stop what was started. **Save the report and the tests in a commit even when nothing was fixed;** update `project/behaviour.md` if what the product does has changed, otherwise end the commit message with `Behaviour: unchanged`. For one page: when the human has answered its lines to try, ask once to bring the branch into the main line on this computer and remove it, if the project works so.
