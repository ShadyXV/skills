# Agent Skills

A collection of personal AI coding agent skills following the [agentskills.io](https://agentskills.io) open format.

## Available Skills

- **[`git-commit`](skills/git-commit/SKILL.md)**: Conventional Commit message generation, diff analysis, and intelligent staging rules.

## Supported Coding Agents

Works with any AI agent that reads local skill folders or `SKILL.md` specifications:
- **Antigravity / Gemini CLI** (`~/.gemini/config/skills/`)
- **Claude Code** (`~/.claude/skills/`)
- **Cursor / Custom Agents** (via local or project skills directory)

## Installation

Symlink or copy a skill folder into your coding agent's skills directory:

```bash
# Example: Symlink git-commit for Gemini / Antigravity
ln -s "$(pwd)/skills/git-commit" ~/.gemini/config/skills/git-commit

# Example: Symlink git-commit for Claude Code
ln -s "$(pwd)/skills/git-commit" ~/.claude/skills/git-commit
```

*(Optional: Run `./install.sh` to automatically symlink skills).*

## Updating Skills

Skills are plain Markdown files—**no build or compilation step is required**.

If you installed using symlinks, simply pull updates:
```bash
git pull
```
Your agents will instantly use the updated skill instructions.
