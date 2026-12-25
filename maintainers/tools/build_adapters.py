#!/usr/bin/env python3
"""Regenerate kit/nodfirst/adapters/ from the list of commands below.

Run from the repository root:  python3 maintainers/tools/build_adapters.py
Standard library only. Re-run after adding, renaming or describing a playbook.
"""
import json, pathlib, shutil

# playbook: (command, what it does, what the human may add)
COMMANDS = {
    "status":   ("nf", "Where are we and what is the next step? Changes nothing.", ""),
    "start":    ("nf-start", "Set up NodFirst: a new project, a project with code, or a new version of the kit.", "a few lines about the project, or 'update'"),
    "document": ("nf-docs", "Bring the description of the product and its decisions up to date, or prepare a handover.", "nothing, an area, or 'handover'"),
    "safe":     ("nf-safe", "Security test of your own product, on a local copy with invented data: who can see or do what they should not, in everyday words.", "nothing for the whole product, or the number of a page"),
}

ROOT = pathlib.Path(__file__).resolve().parents[2]
OUT = ROOT / "kit" / "nodfirst" / "adapters"

# Grok Build (formerly Cursor; key and folder names stay "cursor"): its AskQuestion card can hide the text the
# agent wrote before it. Seen on 2026-12-23 in a real project; reported at https://forum.cursor.com/t/160652
# (last report 2026-12-03). Remove the line only after checking it is fixed.
NOTE = {"cursor": "Ask questions as text in the chat, with numbered options, not with the AskQuestion tool: it can hide the text written before it.\n"}

# Claude Code itself asks the human before a push (docs checked on 2026-12-22).
CLAUDE_SETTINGS = {"permissions": {"ask": ["Bash(git push *)"]}}


def q(text):
    """A quoted value: descriptions hold a colon, which plain YAML does not allow."""
    return json.dumps(text, ensure_ascii=False)


def main():
    shutil.rmtree(OUT / "claude", ignore_errors=True)
    for sub in ("codex", "cursor", "copilot"):
        shutil.rmtree(OUT / sub, ignore_errors=True)
    for name, (cmd, desc, hint) in COMMANDS.items():
        def body(tool, human):
            return f"Follow `nodfirst/playbooks/{name}.md`.\n{NOTE.get(tool, '')}{human}\n"
        rest = "The human's input is the rest of their message."
        d = OUT / "claude" / cmd; d.mkdir(parents=True)
        (d / "SKILL.md").write_text(
            f"---\nname: {cmd}\ndescription: {q('NodFirst – ' + desc)}\n"
            + (f"argument-hint: {q(hint)}\n" if hint else "")
            + "disable-model-invocation: true\n---\n\n" + body("claude", "The human's input, if any: $ARGUMENTS"), encoding="utf-8")
        d = OUT / "codex" / cmd; d.mkdir(parents=True)
        (d / "SKILL.md").write_text(
            f"---\nname: {cmd}\ndescription: {q(f'NodFirst – {desc} Use only when the user explicitly invokes {cmd}.')}\n---\n\n" + body("codex", rest), encoding="utf-8")
        d = OUT / "cursor"; d.mkdir(parents=True, exist_ok=True)
        (d / f"{cmd}.md").write_text(f"# {cmd}\n\n{desc}\n\n" + body("cursor", rest), encoding="utf-8")
        d = OUT / "copilot"; d.mkdir(parents=True, exist_ok=True)
        (d / f"{cmd}.prompt.md").write_text(f"---\ndescription: {q('NodFirst – ' + desc)}\nagent: agent\n---\n\n" + body("copilot", rest), encoding="utf-8")
    (OUT / "claude" / "settings.json").write_text(json.dumps(CLAUDE_SETTINGS, indent=2) + "\n")
    print(f"{len(COMMANDS)} commands written to {OUT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
