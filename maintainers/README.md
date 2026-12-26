# Maintainers' notes

Files here are about **evolving NodFirst**. They are not copied into user projects.

## How we work
- Work on short branches merged into `main`. Versions `0.x`, tagged `v0.1.0`, `v0.2.0`, …
- Small changes: edit the file, add a line under `[Unreleased]` in `CHANGELOG.md` naming the files (paths inside `kit/`).
- A lesson from a project (something an agent got wrong, a rule that was vague) becomes: (1) a line in that project's own rules; (2) if general, a change to the kit here; (3) a line in `CHANGELOG.md`; (4) the playbook's `Version` bumped.
- To release: move `[Unreleased]` entries under a new version with the date, update `kit/nodfirst/VERSION`, `kit/nodfirst/CHANGES.md` (what a project must replace, profile changes, effect on work in progress), the version badge and status in `README.md`, the version in `INSTALL.md` (four places) and the manual's version line (`build_site.py` fails if one is missed), write `releases/vX.Y.Z.md`, then `git tag vX.Y.Z`. Push the tag together with `main`: `INSTALL.md` on `main` downloads that tag, so installing fails until it is online.
- Next steps live in `ROADMAP.md`.

## Rules for editing the kit
- **Small is the feature.** In 0.15.0 everything an agent can read, manual and `CHANGES.md` apart, is 5316 words, and what it always reads (`AGENTS.md`) 470; 0.16.0 adds `duties.md` (about 300), read only when asked. An addition is paid for by something removed, or its reason is in the changelog. The cost comes first from the number of calls and the length of the chat, then from the words (Codex writes both in `~/.codex/sessions`).
- **An agent tries it before it goes out:** the birthday list from start to end (`trials/`), by an agent that did not write the change.
- **Going back** to an earlier version for new installations: `git revert` the release commit and push `main`, so that `INSTALL.md`, `VERSION` and the manual agree again; tags are never moved or deleted. A project that already updated: replace `nodfirst/` and the NodFirst block of `AGENTS.md` with those of the earlier tag, and its command files.
- No language, framework or platform is assumed: the agent looks up the project's own technology.
- What must happen every time goes in `tools/check.sh`, not in a rule. A new check comes with its tests, and with a way to say "not here" in the commit message.
- Anything that belongs to a user's project goes in `kit/project/` (empty forms only); anything in `kit/nodfirst/` must be replaceable as a whole on update.
- When a playbook is added, renamed or its purpose changes: update `COMMANDS` in `tools/build_adapters.py` and `LABELS` in `tools/build_site.py`, run both, update the manual ("Commands") and, for a removed command, the list in `adapters/README.md`.
- When a file of `kit/project/` changes form, say in `CHANGES.md` what happens to the old form: it must keep working.
- A rule is added only with the defect that justified it (see `lessons-origin.md` for the format).
- Say what has never been used on real work: version line of the playbook, and the manual's "Status of the kit" (the only overview; do not copy it).
- The manual (`kit/nodfirst/manual.md`) must stay readable by non-technical people: plain words, an example per concept.

## Releasing an update to users
Tell users which files changed (the changelog lists them). They paste the installation sentence (`INSTALL.md`), or replace `nodfirst/` and the NodFirst block of `AGENTS.md` by hand, keep `project/` and `specs/`, and run `/nf-start update`.

## Files
- `CONTEXT.md`: what NodFirst is, decisions taken with the author, how it was built, and a starting prompt for a new agent.
- `lessons-origin.md`: lessons from the two proving projects that shaped the rules.
- `tools/build_adapters.py`: regenerates `kit/nodfirst/adapters/` (standard library only).
- `tools/test_check.sh`: tests of `kit/nodfirst/tools/check.sh`; run it after every change to that script (`sh maintainers/tools/test_check.sh`); `.github/workflows/check.yml` runs it at every push, on Linux and macOS.
- `tools/build_site.py`: generates the documentation site (`.site-build/`) from README, manual, kit, examples and project files; run by `.github/workflows/pages.yml` on every push to `main`. The site's configuration and colours are in `site/`. It fails if a page links to a site page that does not exist.
- `releases/`: release notes, one file per version, to paste into the GitHub release.
- `trials/`: notes of trial runs (a maintainer playing a user); confirmed items move to `lessons-origin.md`.
