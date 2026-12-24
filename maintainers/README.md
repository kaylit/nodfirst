# Maintainers' notes

Files here are about **evolving NodFirst**. They are not copied into user projects.

## How we work
- Work on short branches merged into `main`. Versions `0.x`, tagged `v0.1.0`, `v0.2.0`, …
- Small changes: edit the file, add a line under `[Unreleased]` in `CHANGELOG.md` naming the files (paths inside `kit/`).
- A lesson from a project (something an agent got wrong, a rule that was vague) becomes: (1) a line in that project's `project/lessons.md`; (2) if general, a change to a playbook, template, module or the constitution here; (3) a line in `CHANGELOG.md`; (4) the playbook's `Version` bumped.
- To release: move `[Unreleased]` entries under a new version with the date, update `kit/nodfirst/VERSION`, `kit/nodfirst/CHANGES.md` (what a project must replace, profile changes, effect on work in progress), the version badge and status in `README.md`, the version in `INSTALL.md` (four places) and the manual's version line (`build_site.py` fails if one is missed), write `releases/vX.Y.Z.md`, then `git tag vX.Y.Z`. Push the tag together with `main`: `INSTALL.md` on `main` downloads that tag, so installing fails until it is online.
- Next steps live in `ROADMAP.md`.

## Rules for editing the kit
- Keep what each step reads short: an addition is paid for by a repetition removed, or its reason is in the changelog. `AGENTS.md`, constitution and playbooks together: 17,108 words in 0.14.1 (16,860 in 0.14.0, 15,950 in 0.13.0, 20,791 before). What one lane reads: Quick 1,377, a page 2,325, its safety check and closing 3,510. `AGENTS.md` stays within 950: it is read in every chat. **Words are the small part of the cost.** Measured on 0.13.0: each model call processes the whole chat again, so count the calls and the length of the chat first (Codex writes both in `~/.codex/sessions`).
- **Going back** to an earlier version for new installations: `git revert` the release commit and push `main`, so that `INSTALL.md`, `VERSION` and the manual agree again; tags are never moved or deleted. A project that already updated: replace `nodfirst/` and the NodFirst block of `AGENTS.md` with those of the earlier tag, and its command files.
- No language, framework or platform is assumed: rules use neutral words, and the agent looks up the project's own technology.
- A playbook may send the agent to a second file for a rare case (`close.md`, `specify-modes.md`): no command of its own, listed in `PARTS` of `build_site.py`.
- Keep playbooks short and one-line-prompt friendly: rules in the playbook, not in the prompt.
- Keep the constitution free of stack or project-kind specifics; those belong in modules.
- Anything that belongs to a user's project goes in `kit/project/` (skeletons only); anything in `kit/nodfirst/` must be replaceable as a whole on update.
- When a playbook is added, renamed or its purpose changes: update `COMMANDS` in `tools/build_adapters.py` and run `python3 maintainers/tools/build_adapters.py`; update the manual (the "Commands" pages), `next` if the phase order changed, and the README.
- When the profile skeleton (`kit/project/profile.md`) changes, describe the change in the changelog so `init update` can propose it to existing projects; never rename or renumber existing sections without a MAJOR change.
- A rule is added only with the defect that justified it (see `lessons-origin.md` for the format).
- Mark anything never used on a real project as "not yet proven" (playbook version line, module `State` line and banner). The only overview table is the manual's "Status of the kit" page: README and `modules/README.md` point to it; do not copy it.
- The manual (`kit/nodfirst/manual.md`) must stay readable by non-technical people: plain words, an example per concept.

## Releasing an update to users
Tell users which files changed (the changelog lists them). They paste the installation sentence (`INSTALL.md`), or replace `nodfirst/` and the NodFirst block of `AGENTS.md` by hand, keep `project/`, `specs/` and `docs/`, and run `/nf-start update`.

## Files
- `CONTEXT.md`: what NodFirst is, decisions taken with the author, how it was built, and a starting prompt for a new agent.
- `lessons-origin.md`: lessons from the two proving projects that shaped the rules.
- `tools/build_adapters.py`: regenerates `kit/nodfirst/adapters/` (standard library only).
- `tools/test_check.sh`: tests of `kit/nodfirst/tools/check.sh`; run it after every change to that script (`sh maintainers/tools/test_check.sh`).
- `tools/build_site.py`: generates the documentation site (`.site-build/`) from README, manual, kit, examples and project files; run by `.github/workflows/pages.yml` on every push to `main`. The site's configuration and colours are in `site/`. It fails if a page links to a site page that does not exist.
- `releases/`: release notes, one file per version, to paste into the GitHub release.
- `trials/`: notes of trial runs (a maintainer playing a user); confirmed items move to `lessons-origin.md`.
