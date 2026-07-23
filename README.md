# Agent Skills

A collection of personal AI coding agent skills following the [agentskills.io](https://agentskills.io) open format.

## Available Skills

- **[`git-commit`](skills/git-commit/SKILL.md)**: Conventional Commit message generation, diff analysis, and intelligent staging rules.

## Installation (Recommended)

Install any skill directly into your AI coding agent (Cursor, Claude Code, Gemini CLI, etc.) using the `skills` CLI:

```bash
# Install all skills from this repository
npx skills add ShadyXV/skills

# Install a specific skill (e.g. git-commit)
npx skills add ShadyXV/skills@git-commit
```

### Manual Installation
If you prefer to clone the repository locally:
```bash
git clone git@github.com:ShadyXV/skills.git ~/.agent-skills
cd ~/.agent-skills
./install.sh
```

## Updating Skills

- **CLI Installed**: Re-run `npx skills add ShadyXV/skills` to pull the latest version from GitHub.
- **Manual Installed**: Run `git pull` inside `~/.agent-skills`.

*(No build or compilation step is required).*
