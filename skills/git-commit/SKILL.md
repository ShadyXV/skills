---
name: git-commit
description: 'Execute git commit with conventional commit message analysis, intelligent staging, and message generation. Use when user asks to commit changes, create a git commit, or mentions "/commit". Supports: (1) Auto-detecting type and scope from changes, (2) Generating conventional commit messages from diff, (3) Interactive commit with optional type/scope/description overrides, (4) Intelligent file staging for logical grouping'
license: MIT
allowed-tools: Bash
---

# Git Commit with Conventional Commits

## Overview

Create standardized, semantic git commits using the Conventional Commits specification. Analyze the actual diff to determine appropriate type, scope, and message.

## Conventional Commit Format

```
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

## Commit Types

| Type       | Purpose                        |
| ---------- | ------------------------------ |
| `feat`     | New feature                    |
| `fix`      | Bug fix                        |
| `docs`     | Documentation only             |
| `style`    | Formatting/style (no logic)    |
| `refactor` | Code refactor (no feature/fix) |
| `perf`     | Performance improvement        |
| `test`     | Add/update tests               |
| `build`    | Build system/dependencies      |
| `ci`       | CI/config changes              |
| `chore`    | Maintenance/misc               |
| `revert`   | Revert commit                  |

## Breaking Changes

```
# Exclamation mark after type/scope
feat!: remove deprecated endpoint

# BREAKING CHANGE footer
feat: allow config to extend other configs

BREAKING CHANGE: `extends` key behavior changed
```

## Workflow

### 1. Analyze Diff

```bash
# If files are staged, use staged diff
git diff --staged

# If nothing staged, use working tree diff
git diff

# Also check status
git status --porcelain
```

### 2. Stage Files (if needed)

**Default assumption: split into multiple commits.** Before staging anything, output the proposed commit sequence, including each commit's functional intent and exact files. Do not stage until this classification is complete.

List the distinct logical groups in the diff (for example, "CI fixes", "removed documentation", "new operating manual", or separate plan units). One combined commit is the exception, not the default. It is correct only when every changed file is actually part of the same independently reviewable and revertible change, such as a rename and its call sites or a single feature with its tests and documentation.

A shared bug report, conversation, branch, release, or working session does not make changes atomic. Touching many files is not itself a reason to combine them. A diff spanning independent fixes, features, policies, documentation, phases, modules, or subprojects must be split, even when it was produced in one working session. When unsure whether two groups are one change or two, split them.

Group commits by functional intent and feature context, not directory boundaries. Combine files across directories when they implement, test, or document the same behavior. Do not group files merely because they share a directory or file type. Tests should normally accompany the behavior they verify, and feature-specific documentation or learning notes may accompany the feature they document.

Order sequential commits so each commit leaves the repository coherent and reviewable. Put foundational changes before changes that depend on them.

**NEVER run a blanket `git add .` or `git add -A`, including with a `--` pathspec filter such as `git add -A -- plan/ docs/`.** This is still an unreviewed blanket addition of everything under those paths. Always name the specific files belonging to the current logical group.

After staging each group, inspect `git diff --staged` and confirm that it contains only that commit's intended change before committing.

```bash
# Stage specific files for a logical section
git add path/to/file1 path/to/file2

# Stage by pattern
git add *.test.*
git add src/components/*

# Interactive staging
git add -p
```

**Never commit secrets** (.env, credentials.json, private keys).

### 3. Generate Commit Message

Analyze the diff to determine:

- **Type**: What kind of change is this?
- **Scope**: What area/module is affected?
- **Description**: One-line summary of what changed (present tense, imperative mood, <72 chars)

### 4. Execute Commit

Default to a plain, short one-liner via the `git` CLI:

```bash
git commit -m "<type>[scope]: <description>"
```

Do not add a body, footer, or trailer (no `Co-Authored-By`, no signing-attribution lines, no
bullet list restating the diff) unless the user explicitly asks for one. A short body is only
warranted when the commit itself genuinely bundles several distinct changes or milestones — even
then, keep it to a couple of terse lines, not a write-up:

```bash
git commit -m "$(cat <<'EOF'
<type>[scope]: <description>

<one or two terse lines, only if the commit bundles multiple things>
EOF
)"
```

## Best Practices

- One logical change per commit
- Present tense: "add" not "added"
- Imperative mood: "fix bug" not "fixes bug"
- Reference issues: `Closes #123`, `Refs #456`
- Keep description under 72 characters
- NEVER run a blanket `git add .` or `git add -A`; stage only the specific files relevant to the active logical change.

## Git Safety Protocol

- NEVER update git config
- NEVER run destructive commands (--force, hard reset) without explicit request
- NEVER skip hooks (--no-verify) unless user asks
- NEVER force push to main/master
- If commit fails due to hooks, fix and create NEW commit (don't amend)

