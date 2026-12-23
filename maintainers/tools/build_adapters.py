#!/usr/bin/env python3
"""Regenerate kit/nodfirst/adapters/ from the list of playbooks below.

Run from the repository root:  python3 maintainers/tools/build_adapters.py
Standard library only. Re-run after adding, renaming or describing a playbook.
"""
import json, pathlib, shutil

COMMANDS = {
    "init":          ("Set up NodFirst in a new project: goal, business risks, profile, way of working, Git, commands.", "a few lines about the project, or 'update'"),
    "adopt":         ("Set up NodFirst in a project that already has code.", "a few lines about the project"),
    "specify":       ("Write or revise a feature (what and why): standard spec, small feature or sketch.", "the idea, the change requests, your material, or 'from sketch NNN'"),
    "clarify":       ("Remove ambiguity from the active spec, one question at a time.", "optional feature number"),
    "design-system": ("Create or revise the project's design system.", "visual direction and material"),
    "design":        ("Describe screens, flows, states and texts of the active feature.", "screens to cover and material"),
    "plan":          ("Turn the approved spec into a technical plan, one decision at a time (standard size).", "optional feature number"),
    "tasks":         ("Break the approved plan into small, ordered, verifiable tasks (standard size).", "optional feature number"),
    "analyze":       ("Read-only consistency check of spec, plan and tasks (standard size).", "optional feature number"),
    "implement":     ("Carry out the next task (or a named one), or all the steps of a small feature: tests first, then code.", "optional task, e.g. T5"),
    "verify":        ("Independent check of the finished code against the spec (new chat); or close the feature.", "optional feature number, or 'close' and the findings you accept"),
    "fix":           ("Light track: a bug fix or a small change to one behaviour.", "what is wrong or what should change"),
    "next":          ("Where are we and what is the next step? Offers it as a choice; changes nothing until you choose.", ""),
}

# Command name for each playbook (0.10.0): plain words, prefix "nf"; `next` is "nf" alone.
CMD = {"init": "nf-start", "adopt": "nf-adopt", "specify": "nf-idea", "clarify": "nf-clarify",
       "design-system": "nf-style", "design": "nf-screens", "plan": "nf-plan", "tasks": "nf-steps",
       "analyze": "nf-check", "implement": "nf-build", "verify": "nf-review", "fix": "nf-fix", "next": "nf"}

ROOT = pathlib.Path(__file__).resolve().parents[2]
OUT = ROOT / "kit" / "nodfirst" / "adapters"

# The question tool each tool offers, checked on 2026-12-04 (Claude Code: AskUserQuestion;
# VS Code Copilot: askQuestions; Codex: request_user_input,
# by default only in Plan mode). Re-check these names when a tool changes.
# Grok Build (formerly Cursor; key and folder names stay "cursor"): its AskQuestion card can hide the text the
# agent wrote before it. Seen on 2026-12-23 in a real project; reported at
# https://forum.cursor.com/t/160652 (last report 2026-12-03). Name the tool again only after checking it is fixed.
ASK = {
    "claude":  "Ask every question with options, approvals included, with the AskUserQuestion tool.",
    "codex":   "Ask every question with options, approvals included, with the request_user_input tool when it is available (by default only in Plan mode); otherwise as AGENTS.md says.",
    "cursor":  "Ask every question, approvals included, as text in the chat with numbered options, as AGENTS.md says. Do not use the AskQuestion tool: Grok Build can hide the text written before it, so the human would answer without seeing what they are asked about.",
    "copilot": "Ask every question with options, approvals included, with the askQuestions tool when it is available; otherwise as AGENTS.md says.",
}

# Permission rules for Claude Code, merged into the project's .claude/settings.json (adapters/README.md):
# the tool itself asks the human before the approvals record changes and before a push (docs checked on 2026-12-22).
CLAUDE_SETTINGS = {"permissions": {"ask": ["Edit(/project/approvals.md)", "Bash(git push *)"]}}

def body(name, args_line, tool):
    return (f"Follow `nodfirst/playbooks/{name}.md` exactly, from its \"Context to read\" to its \"Stop\".\n"
            f"Do not start any other phase unless the human chooses it: NodFirst waits for the human's approval after every phase.\n"
            f"{ASK[tool]}\n"
            f"{args_line}\n")

def main():
    for sub in ("claude", "codex", "cursor", "copilot"):
        shutil.rmtree(OUT / sub, ignore_errors=True)
    for name, (desc, hint) in COMMANDS.items():
        cmd = CMD[name]
        # Claude Code: .claude/skills/<cmd>/SKILL.md
        d = OUT / "claude" / cmd; d.mkdir(parents=True)
        (d / "SKILL.md").write_text(
            f"---\nname: {cmd}\ndescription: NodFirst – {desc}\n"
            + (f"argument-hint: {hint}\n" if hint else "")
            + "disable-model-invocation: true\n---\n\n"
            + body(name, "The human's input, if any: $ARGUMENTS", "claude"))
        # Codex: .agents/skills/<cmd>/SKILL.md
        d = OUT / "codex" / cmd; d.mkdir(parents=True)
        (d / "SKILL.md").write_text(
            f"---\nname: {cmd}\ndescription: NodFirst – {desc} Use only when the user explicitly invokes {cmd}.\n---\n\n"
            + body(name, "The human's input is the rest of their message.", "codex"))
        # Grok Build (formerly Cursor): .cursor/commands/<cmd>.md (plain Markdown, no front matter)
        d = OUT / "cursor"; d.mkdir(parents=True, exist_ok=True)
        (d / f"{cmd}.md").write_text(f"# {cmd}\n\n{desc}\n\n" + body(name, "The human's input is the rest of their message.", "cursor"))
        # GitHub Copilot: .github/prompts/<cmd>.prompt.md
        d = OUT / "copilot"; d.mkdir(parents=True, exist_ok=True)
        (d / f"{cmd}.prompt.md").write_text(
            f"---\ndescription: NodFirst – {desc}\nagent: agent\n---\n\n"
            + body(name, "The human's input is the rest of their message.", "copilot"))
    (OUT / "claude" / "settings.json").write_text(json.dumps(CLAUDE_SETTINGS, indent=2) + "\n")
    print(f"{len(COMMANDS)} commands written to {OUT.relative_to(ROOT)}")

if __name__ == "__main__":
    main()
