# Playbook: Start (new project, existing code, or a new kit version)

**Version:** 1.0 (0.15.0; replaces `init` and `adopt`)
**Prompt:** `/nf-start` and a few words about the project; `/nf-start update` after a new version of the kit.
Look at the folder first. Code already there: section 2. A profile already filled in: section 3 if the kit is new, otherwise ask what to change.

## 1. New project
1. **One message.** Say in two sentences what you understood. Then ask, each with your suggestion, only what their words leave open:
   - **how it will be used:** who does what, what the others see afterwards, whether it is the same for everyone on their own devices or only here. Short requests seldom say it: never settle it alone;
   - **a prototype** with invented data on this computer, or something real people will use;
   - whether they write code; a technology they already want.
   Everything already said: ask nothing.
2. **Look up,** in one round: the simplest technology that does this today and that this machine can run (check with the version commands), still supported. **For real people:** also the legal duties and main risks of this kind of product in their country. For a prototype write "Not researched yet: prototype".
3. **Write** `project/profile.md`, every `<…>` replaced. "Next" holds the first version, with who does what, precise enough for a chat that has not read this one. The technology and its reason go in `project/decisions.md`.
4. **Stop for one yes,** in at most ten lines: what will be built first; **what you decided for them that can lose something or that they would not expect** ("removing a present also removes its reservation"): never only in the files; **what it will not do** that they may expect, as something they can picture ("a friend will not see what you reserved"); the technology by name, and what it means for them; costs and accounts; what is postponed; with Git, that a small check will run at every saved copy; that the commands arrive after the yes.
5. **After the yes,** in as few commands as you can: `git init` if they want saved copies (explain it in two sentences to someone who does not write code); the commands of their tool (`nodfirst/adapters/README.md`; say first that the tool may ask permission to write in hidden folders); `sh nodfirst/tools/check.sh install . "<test command>"` (the command later, if there is none yet: the first work that creates the tests adds it); `sh nodfirst/tools/check.sh setup`. One commit: `Set up the project with NodFirst`.
6. **End here.** Words for a new chat, in their language: "Build the first item under Next in project/profile.md."

## 2. Code already there
**Change no code.** Read how it is built, started and tested, its documents, its Git habits; not every file.
1. **One message:** what you think it does and for whom; then ask what they want to do next, whether real people use it, whether they write code, and what you could not tell.
2. **Write the profile** from what exists. Run a command only if it cannot touch real data; one not run is marked "not tried". Several repositories: say which one holds NodFirst's files, and put the checks in each.
3. **Describe the areas:** follow `document.md`, sections 1 and 2, only for the list of areas and for the one they will work on first, delicate parts included. The rest is described when work reaches it.
4. **Stop for one yes:** the summary, the doubtful points, and what is not described. Then steps 5 and 6 above. If real people use it and nobody has tried its access rules, the first thing to suggest is `/nf-safe`.

## 3. After a new version of the kit
`nodfirst/` and its part of `AGENTS.md` are already the new ones (`INSTALL.md`).
1. Read `nodfirst/CHANGES.md` from the version the project had (noted before replacing it; otherwise the Git history of `nodfirst/VERSION`) to the new one. In at most eight lines: what changes for them, what will be added or removed, what happens to work in progress.
2. **Stop for one yes.** Then do what it lists; install the commands again (`nodfirst/adapters/README.md`); `sh nodfirst/tools/check.sh setup`; one commit. Never rewrite or remove what the human or earlier work wrote in `project/` and `specs/`.
