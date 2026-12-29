---
name: checkpoint
description: 'Distill the current session state — upcoming tasks, key files, decisions, gotchas — into a checkpoint file and generate tailored /compact instructions, so compaction does not lose the working context. Use when the user says "checkpoint", "/checkpoint", "prepare to compact", "save state before compacting", mentions the context getting full, or lists things they want to do next and wants them preserved across compaction.'
license: MIT
allowed-tools: Read, Write, Edit, Bash, Glob, Grep
---

# Checkpoint

## Overview

Compaction summarizes the conversation, and summaries lose things: exact file paths,
the *reason* a decision went one way, the dead ends already ruled out, the precise
next step. This skill front-runs that loss.

When invoked, do two things:

1. **Write a checkpoint file** to `.claude/checkpoint.md` in the project — files on
   disk always survive compaction and can be re-read afterwards.
2. **Generate a `/compact` command with custom instructions** for the user to run —
   `/compact` accepts freeform instructions that steer what the summarizer
   prioritizes and preserves.

The pairing matters: the compact instructions keep the summary pointed at the right
things, and the checkpoint file is the lossless fallback the post-compaction agent
reads to recover full detail.

## Hard constraints (verified against Claude Code docs)

- **The agent cannot run `/compact` itself.** Built-in slash commands are
  user-invocable only in an interactive session. The skill ends by handing the user
  a ready-to-paste command — never claim to have compacted.
- **A PreCompact hook cannot inject or modify compaction instructions.** It can only
  block compaction or add context for the agent. Do not design around it.
- **A SessionStart hook with the `compact` matcher** fires after compaction and CAN
  inject context (e.g. cat the checkpoint file back in). Optional setup, see below.
- **What survives compaction on its own:** project-root `CLAUDE.md` (re-read from
  disk), auto-memory `MEMORY.md`, environment info. Nested `CLAUDE.md` files and
  `.claude/rules/*.md` are NOT re-injected.

## The one hard rule: write from context only

This skill runs when the context window is nearly full — the worst possible moment
to spend tokens. Write the checkpoint from what is already in the conversation.

- Do **not** re-read files that were already read.
- Do **not** run `git diff` / `git log` to reconstruct what changed.
- Do **not** explore the codebase to make the checkpoint "complete".

If a detail is not in context, write `(not captured)`. The only acceptable command
is the cheap mechanical one: `ls .claude/` to check whether a checkpoint already
exists (overwrite it — a checkpoint is always about the *current* state).

## Workflow

### 1. Establish the mission

If the user stated upcoming work ("these are the things I want to do next"), that
list is the mission and it decides everything else: context earns its place in the
checkpoint only if one of those tasks needs it. If no upcoming work was stated,
infer the mission from the in-flight task and say so in the checkpoint.

### 2. Write `.claude/checkpoint.md`

Overwrite any existing checkpoint. Format:

````markdown
# Session checkpoint — <one-line mission>

Updated: <YYYY-MM-DD HH:MM>. Read this file FIRST after compaction, before acting.

## Next steps (in order)
1. <concrete step — specific enough to start without asking>
2. ...

## State
- Done: <what is finished and verified>
- In progress: <what is half-done, and exactly where it stopped>
- Not started: <what remains>

## Key files
- `src/path/file.ts` — <why it matters to the next steps>
- ...

## Decisions
- <decision> — because <the reason; this is what summaries drop>

## Gotchas / dead ends
- <thing that will bite again, or approach already ruled out and why>

## Verification
- `<command>` — <what passing looks like>
````

Rules for the content:

- **Repo-relative paths only.** Absolute paths and line numbers rot; paths are what
  the post-compaction agent greps.
- **Decisions carry their why.** "Chose X" is useless after compaction; "Chose X
  because Y failed with Z" prevents relitigating it.
- **Next steps must be executable cold.** Written for an agent with no memory of
  this conversation — no "continue where we left off", no pronouns without
  referents.
- Include verbatim error text or identifiers in backticks when the next steps
  depend on matching them exactly.
- Sections with nothing real in them are dropped, not filled with "N/A".

`.claude/checkpoint.md` is session state, not documentation — if the project
gitignores `.claude/` (or the user prefers it), that is fine; do not commit it
unasked.

### 3. Hand the user the /compact command

Output a fenced block the user can copy verbatim. Build the instructions from the
checkpoint — name the specific things, do not say "important context":

```text
/compact Preserve verbatim: the next steps (<step 1 short name>, <step 2 short name>, ...),
the file paths <the actual paths>, the decision to <decision> and its reason,
and the gotcha about <gotcha>. State that .claude/checkpoint.md holds the full
session state and must be read before doing anything else.
```

Then tell the user, in one line each:

- Run the command above when ready (or it will hold until auto-compact, which the
  checkpoint file also covers).
- After compaction, the first action should be reading `.claude/checkpoint.md` —
  the compact instructions say so, but the user can also just ask for it.

### 4. Report

Two lines: the checkpoint path written, and the /compact block. Do not paste the
checkpoint content back — it is on disk.

## Optional: automatic re-injection after auto-compact

Manual `/compact` is covered by the generated instructions. Auto-compaction is not —
it fires without instructions. If the user wants the checkpoint injected back
automatically, offer (once, one sentence) to add a SessionStart hook with the
`compact` matcher to the project's `.claude/settings.json`:

```json
{
  "hooks": {
    "SessionStart": [
      {
        "matcher": "compact",
        "hooks": [
          {
            "type": "command",
            "command": "test -f .claude/checkpoint.md && cat .claude/checkpoint.md || true"
          }
        ]
      }
    ]
  }
}
```

The hook's stdout is injected as context when a session resumes after compaction,
so the full checkpoint — not a summary of it — lands back in the window. Set this
up only with the user's explicit yes; merging into existing settings, not
overwriting them.

## When NOT to use

- Context is nowhere near full and no compaction is planned — the checkpoint would
  be stale by the time it matters.
- The session is exploratory chat with no durable state — nothing to preserve.
- The user wants a handoff for a *different* agent or a fresh session — that wants
  richer narrative framing than a checkpoint's terse resume-state.
