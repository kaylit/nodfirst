# Playbook: Delicate work

**Version:** 1.0 (new in 0.15.0; its parts come from the page and the rules of earlier versions)
**When:** the change touches one of the areas in `AGENTS.md`, rule 2. It ends in a new chat, with `safe.md`.

## 1. One page, one yes
Read the code of the area first. Then search the web for what is recommended **today** for each mechanism involved, with this technology and version: official documentation and current security guidance (OWASP and the makers' own). A sign-in, encryption, a payment or a date calculation uses a well-known maintained component, never a home-made one.

Write `specs/NNN-short-name.md` (next free number), at most 300 words:

```
# NNN · <name>
Agreed: not yet
## What changes        at most five lines the human can judge: what people will see or lose, costs, accounts, the main risk
## Who may, who may not    for each action: who; and what the others get when they try
## When it goes wrong  repeated, interrupted, refused, wrong input; what the person sees
## How                 one line per choice, with source and date
## Proof               one line each: a test, or something to try. At least one attempt that must fail
```

Too big for a page: split it into parts that each leave the product working, one page at a time; the rest goes under "Next" in the profile. Ask, never decide alone, about security, people's data, costs and what cannot be undone.

**Stop.** Show "What changes" in the chat, link the page, ask for one yes. Then write who agreed and when. If the work later proves the page wrong, say so and ask again before changing it.

## 2. What must always hold
- **Each person reaches only their own things.** The rule is on the server or in the database, for every way in, at every call. Hiding a button is not a rule.
- **Nothing that comes from outside is trusted:** what people type, addresses, files, headers, messages from other services, answers of an AI model.
- **Doing it twice does no harm:** a double click, a retry, a payment message sent again.
- **"Done" is said only after it is done,** and what must happen together happens together or not at all.
- **Money** is counted exactly, never with approximate numbers; the price comes from the server.
- **Dates** carry their time zone.
- **Passwords** are stored only by a component made for it. Attempts are limited. Answers do not reveal whether an account exists.
- **Secrets** stay out of the code, its history, the logs and what the browser receives.
- **Errors and logs** show nothing internal and no personal data.
- **Moving or deleting stored data:** a copy first, tried on test data, with a way back; tell the human what cannot be recovered.
- **Only the data that is needed,** and a known moment when it is deleted.

## 3. Build
With Git, on a branch, or as the project does. First the tests of who may **not**, seen failing; then the code; then the whole check command. If the commit check stops a file that looks sensitive and is not, end the commit message with `Safety: <why>`.

## 4. Finish in a new chat
Whoever wrote it does not judge it alone. Give the human the lines to try, and the words for a new chat: `/nf-safe NNN` (in Codex `$nf-safe NNN`). Payments, health data or many users: say that a professional should look too.
