# Install or update NodFirst

Instructions for the coding agent: the human asked you to follow this file. (People: paste the sentence in the [README](README.md#quick-start) into your coding tool.)

**Limits.** Work only in the open project folder. Never overwrite, rewrite or delete a file of the human, except as written below. Install no program. Speak the human's language, in plain words.

1. **Look first.** List the project folder, hidden files included. Say in one line what it is: an empty folder, a project with code, or a project that already uses NodFirst (there is a `nodfirst/` folder: this is an update).
   If `project/` exists and is not NodFirst's (no `nodfirst/` folder beside it), stop: NodFirst needs that name, and this version cannot use another.
2. **Say what you will do** in at most four lines (what is added, what stays as it is) and wait for a yes.
3. **Download** version **0.14.0** (tag `v0.14.0`) of `https://github.com/kaylit/nodfirst` into a new temporary folder outside the project, with git or with the system's own download and unzip commands. If you cannot, give the human the link `https://github.com/kaylit/nodfirst/archive/refs/tags/v0.14.0.zip`, ask them to unzip it and tell you where it is, and wait.
4. **Copy from its `kit/` folder:**
   - `nodfirst/`: copy it. On an update, first move the old folder to the temporary folder, so that no old file stays behind.
   - `AGENTS.md`: missing, copy it. Present, touch only NodFirst's part, the block from `<!-- BEGIN:nodfirst -->` to `<!-- END:nodfirst -->`: replace it with the new block, or add the block at the end if there is none. A NodFirst older than 0.11.0 has no such lines: its part starts at "This project uses **NodFirst**" (with the title above it) and ends with the list "Where things live"; replace that part and keep everything else.
   - `CLAUDE.md`: missing, copy it. Present, add the line `@AGENTS.md` at the end if it is not there.
   - `project/`, `specs/`, `docs/decisions/`: add only the files and folders that are missing. The kit's own files are copied, never written again from memory.
5. **Check:** run `sh nodfirst/tools/check.sh setup` in the project folder (on Windows, Git brings `sh` with it): it names what is missing. If it cannot run, list the folder, not from memory: `AGENTS.md`, `CLAUDE.md`, `nodfirst/`, `project/`, `specs/` and `docs/decisions/` are all there, the last four with the files that `kit/` has in them; if one is missing, copy it first. `nodfirst/VERSION` says 0.14.0; `AGENTS.md` holds one NodFirst block; every file the human had is still there and unchanged, apart from the lines above. Report in at most five lines, with anything you could not do.
6. **Offer the next step** as a choice and start it when chosen: `nodfirst/playbooks/init.md` for a new project; `nodfirst/playbooks/adopt.md` for a project with code; `nodfirst/playbooks/init.md`, "After a kit update", for an update.
