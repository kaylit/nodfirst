#!/usr/bin/env python3
"""Regenerate kit/nodfirst/adapters/ from the list of playbooks below.

Run from the repository root:  python3 maintainers/tools/build_adapters.py
Standard library only. Re-run after adding, renaming or describing a playbook.
"""
import json, pathlib, shutil

COMMANDS = {
    "init":          ("Set up NodFirst in a new project: goal, business risks, profile, way of working, Git, commands.", "a few lines about the project, 'update' or 'complete'"),
    "adopt":         ("Set up NodFirst in a project that already has code.", "a few lines about the project"),
    "specify":       ("Say what you want: the agent chooses the lane (quick, one page or full) and writes what you approve.", "the idea, the change requests, your material, or 'from sketch NNN'"),
    "clarify":       ("Remove doubts from the active page or spec.", "optional feature number"),
    "design-system": ("Create or revise the project's design system.", "visual direction and material"),
    "design":        ("Describe screens, flows, states and texts of the active feature.", "screens to cover and material"),
    "plan":          ("Full lane: turn the approved spec into a plan with its steps.", "optional feature number"),
    "analyze":       ("Full lane, optional: a second reading of spec and plan before building (new chat).", "optional feature number"),
    "implement":     ("Build the approved steps in one run, tests included.", "optional step, e.g. T5"),
    "verify":        ("Full lane: independent check of the finished code against the spec (new chat); or close the feature.", "optional feature number, or 'close' and the findings you accept"),
    "safe":          ("Security test of your own product, on a local copy with invented data: who can see or do what they should not, in everyday words.", "nothing for the whole product, or a feature number"),
    "fix":           ("Quick change: a bug or one clear change, with one yes and no document.", "what is wrong or what should change"),
    "next":          ("Where are we and what is the next step? Offers it as a choice; changes nothing until you choose.", ""),
}

# Command name for each playbook (0.10.0): plain words, prefix "nf"; `next` is "nf" alone.
CMD = {"init": "nf-start", "adopt": "nf-adopt", "specify": "nf-idea", "clarify": "nf-clarify",
       "design-system": "nf-style", "design": "nf-screens", "plan": "nf-plan", "safe": "nf-safe",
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

def q(text):
    """A quoted value: descriptions hold a colon, which plain YAML does not allow."""
    return json.dumps(text, ensure_ascii=False)

def body(name, args_line, tool):
    if name == "specify":  # the lane first, so that a page does not pay for the longer playbook
        return ("Choose the lane (`AGENTS.md`) and say it in one line. Quick: follow `nodfirst/playbooks/fix.md`. One page: `nodfirst/playbooks/small.md`. "
                "Full lane, sketch, or a sketch that grows: `nodfirst/playbooks/specify.md`. Read only that one.\n"
                "Nothing is built before the human's yes.\n"
                f"{ASK[tool]}\n"
                f"{args_line}\n")
    return (f"Follow `nodfirst/playbooks/{name}.md` exactly, from its \"Context to read\" to its \"Stop\".\n"
            f"If the lane is another one (`AGENTS.md`), say so and follow its playbook. Nothing is built before the human's yes.\n"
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
            f"---\nname: {cmd}\ndescription: {q('NodFirst – ' + desc)}\n"
            + (f"argument-hint: {q(hint)}\n" if hint else "")
            + "disable-model-invocation: true\n---\n\n"
            + body(name, "The human's input, if any: $ARGUMENTS", "claude"))
        # Codex: .agents/skills/<cmd>/SKILL.md
        d = OUT / "codex" / cmd; d.mkdir(parents=True)
        (d / "SKILL.md").write_text(
            f"---\nname: {cmd}\ndescription: {q(f'NodFirst – {desc} Use only when the user explicitly invokes {cmd}.')}\n---\n\n"
            + body(name, "The human's input is the rest of their message.", "codex"))
        # Grok Build (formerly Cursor): .cursor/commands/<cmd>.md (plain Markdown, no front matter)
        d = OUT / "cursor"; d.mkdir(parents=True, exist_ok=True)
        (d / f"{cmd}.md").write_text(f"# {cmd}\n\n{desc}\n\n" + body(name, "The human's input is the rest of their message.", "cursor"))
        # GitHub Copilot: .github/prompts/<cmd>.prompt.md
        d = OUT / "copilot"; d.mkdir(parents=True, exist_ok=True)
        (d / f"{cmd}.prompt.md").write_text(
            f"---\ndescription: {q('NodFirst – ' + desc)}\nagent: agent\n---\n\n"
            + body(name, "The human's input is the rest of their message.", "copilot"))
    (OUT / "claude" / "settings.json").write_text(json.dumps(CLAUDE_SETTINGS, indent=2) + "\n")
    print(f"{len(COMMANDS)} commands written to {OUT.relative_to(ROOT)}")

if __name__ == "__main__":
    main()
