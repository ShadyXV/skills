---
title: How Claude Code compaction actually works, and which mechanisms can preserve context across it
date: 2026-07-30
type: learning
domains: [tooling]
tags: [claude-code, compaction, hooks, precompact, sessionstart, claude-md, slash-commands]
project: skills
status: resolved
symptom: "After /compact or auto-compaction the agent loses file paths, decision reasons, and next steps"
dead_ends:
  - "using a PreCompact hook to inject 'preserve X, Y, Z' into the summarization prompt (hooks cannot modify compaction instructions)"
  - "having the agent/skill invoke /compact itself in an interactive session (built-in slash commands are user-only)"
---

# How Claude Code compaction actually works, and which mechanisms can preserve context across it

Researched while designing the `checkpoint` skill (verified against official Claude
Code docs, July 2026). The reliable recipe for surviving compaction is: write state
to a file on disk, steer the summary with `/compact <custom instructions>`, and
optionally re-inject the file automatically via a SessionStart hook with the
`compact` matcher. The two intuitive approaches — a PreCompact hook that rewrites
the summarization prompt, and the agent triggering `/compact` itself — are both
impossible in an interactive session.

## What works

- **`/compact [instructions]` accepts freeform custom instructions** that steer
  what the summarizer prioritizes (e.g. `/compact preserve the file paths and next
  steps verbatim`). This is the only way to influence the summary's content — and
  only the user can trigger it interactively.
- **SessionStart hook, `matcher: "compact"`** fires when a session resumes after
  compaction (manual or auto). Its stdout / `additionalContext` is injected into
  the fresh context — so `cat`-ing a state file here restores full detail, not a
  summary. This is the only mechanism that also covers **auto**-compaction, which
  fires with no custom instructions at all. SessionStart supports only
  `type: "command"` and `type: "mcp_tool"` hooks.
- **Files on disk always survive** and can be re-read. The compact instructions
  should tell the post-compaction agent which file to read first.
- **Programmatic `/compact` exists only in the Agent SDK**
  (`query({ prompt: "/compact ..." })`); the stream emits a `SystemMessage` with
  `subtype: "compact_boundary"` when it completes.

## What does NOT work

- **PreCompact hooks cannot modify or inject compaction instructions.** They fire
  on both `manual` and `auto` matchers and receive `custom_instructions` in their
  input, but their output can only *block* compaction (`decision: "block"`) or add
  context for the agent — never change how the summary is written.
- **The agent cannot run `/compact`** (or any built-in slash command) in an
  interactive session. A skill can at most output a ready-to-paste command.

## What survives compaction on its own

- Project-root `CLAUDE.md` — re-read from disk and re-injected.
- Auto-memory `MEMORY.md` — first 200 lines or 25KB reloaded.
- Environment info (platform, git status) — reloaded.
- **NOT re-injected:** nested `CLAUDE.md` files and `.claude/rules/*.md` — these
  only reload on the next matching file access. Don't rely on them for
  post-compaction state.
- Skill descriptions are dropped (`noSurviveCompact`); only actively-invoked
  skills persist.

## Related knobs

- Auto-compaction can be disabled with `autoCompactEnabled: false` in settings or
  `DISABLE_AUTO_COMPACT=1`. The exact context-percentage threshold that triggers
  it is not documented.

## Rule going forward

To make state survive compaction: put it in a file, reference that file in the
`/compact` custom instructions, and for auto-compaction coverage add a
SessionStart `compact`-matcher hook that cats the file. Never design around
PreCompact modifying the summary — it can't.
