# Agent Skills

A collection of personal AI coding agent skills following the [agentskills.io](https://agentskills.io) open format. They name model levels (strong, middle, small) instead of models, and work without the other skills they mention.

## Available Skills

- **[`checkpoint`](skills/checkpoint/SKILL.md)**: Distill session state — next steps, key files, decisions — into `.claude/checkpoint.md` and generate tailored `/compact` instructions so compaction doesn't lose the working context. For Claude Code.
- **[`deep-review`](skills/deep-review/SKILL.md)**: Review an area or recent changes in depth with separate roles (map, find, check), one question at a time, with any maker's model as finder. Ends in one list of checked, rated findings.
- **[`git-commit`](skills/git-commit/SKILL.md)**: Conventional Commit message generation, diff analysis, and intelligent staging rules.
- **[`log-learning`](skills/log-learning/SKILL.md)**: Capture a solved bug, learning, or decision as a tagged entry in the project's `docs/learnings/`, written from conversation context only.
- **[`orchestrate`](skills/orchestrate/SKILL.md)**: What happens for which request, in which order, and who does it: features, bugs, architecture reviews, looks, research, releases. With the rules for [writing a brief](skills/orchestrate/BRIEFS.md), the [models per level](skills/orchestrate/MODELS.md) and eight [helper roles](skills/orchestrate/roles).

### About `orchestrate`
- **Roles:** the skill works without installing them; a brief then points to the file. In Claude Code they can be agents: `mkdir -p ~/.claude/agents && cp -n <path to orchestrate>/roles/*.md ~/.claude/agents/` (`-n` leaves your own files alone).
- **[`LOCAL.md`](skills/orchestrate/LOCAL.md)** is one person's set-up, kept as an example. Skip it.
- **The workflow "A project takes up the standards"** needs a repository of your own with shared rules and a skill that brings them in; without one, leave it out.
- **`CODEMAP.md`,** which it relies on, is a plain text file in your project: [what it holds](skills/orchestrate/MAP.md).

### Skills by others that it can use
None is needed; the text says what to do without each. They aren't copied here.

| Skill | From | Name there in December 2026 |
|---|---|---|
| `grill-with-docs`, `prototype`, `improve-codebase-architecture`, `handoff` | [mattpocock/skills](https://github.com/mattpocock/skills) | the same |
| `diagnose` | the same | `diagnosing-bugs` |
| `design-an-interface` | the same | part of `codebase-design` |
| `review` (not the same as `deep-review`) | the same | `code-review` |
| `frontend-design` | Claude Code plugin `frontend-design@claude-plugins-official` | the same |

`screen-snaps`, `code-standard` and `feature-video` are private and not published.

## Installation (Recommended)

Install any skill directly into your AI coding agent (Cursor, Claude Code, Gemini CLI, etc.) using the `skills` CLI:

```bash
# Install all skills from this repository
npx skills add ShadyXV/skills

# Install a specific skill (e.g. git-commit)
npx skills add ShadyXV/skills@git-commit

# Install a certain version (tags are in CHANGELOG.md)
npx skills add ShadyXV/skills#v2.0.0
```

### Manual Installation
If you prefer to clone the repository locally:
```bash
git clone git@github.com:ShadyXV/skills.git ~/.agent-skills
cd ~/.agent-skills
./install.sh                       # links into Gemini's folder
./install.sh -a claude             # Claude Code
./install.sh -d ~/.agents/skills   # Codex, Gemini CLI and others that read this folder
```

## Updating Skills

- **CLI Installed**: Re-run `npx skills add ShadyXV/skills` to pull the latest version from GitHub.
- **Manual Installed**: Run `git pull` inside `~/.agent-skills`. For new skills, or if you installed with `-m copy`, run `./install.sh` again.
- What was renamed or removed is in [CHANGELOG.md](CHANGELOG.md). An update replaces a skill's folder, with whatever you changed in it, such as your own lines in `deep-review/MODELS.md`.

*(No build or compilation step is required).*

## Versions

One number for the whole repository, as a git tag (`v2.0.0`) and a section in [CHANGELOG.md](CHANGELOG.md). The first number goes up when a skill or file is renamed, removed or works differently, the second for something new, the third for corrections.
