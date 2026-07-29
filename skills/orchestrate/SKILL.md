---
name: orchestrate
description: 'Run a task as a tiered pipeline across models — a strong orchestrator plans and reviews, cheaper executors work and research in parallel. Defines the context-handoff protocol: what goes down to each subagent, what comes back, in as few tokens as possible. Use when the user says "orchestrate", "/orchestrate", "delegate this", "use subagents", "fan this out", or when a task is too large for one single-model session. Once active, terse follow-ups drive the pipeline: "plan that" scopes and plans, "do that" / "build it" dispatches the approved plan, "check it" runs integration and review — never make the user restate context the conversation already holds.'
license: MIT
---

# Orchestrate

## Overview

Run the work as a **tiered pipeline** instead of one long single-model session.
Think in **roles, not model names** — map each role to whatever is current:

| Role             | Default tier                     | Job                                                    |
| ---------------- | -------------------------------- | ------------------------------------------------------ |
| **Orchestrator** | strongest (Opus / Fable) — the main loop, never delegated | scope, plan, cut tracks, integrate, triage review |
| **Executor**     | mid (Sonnet)                     | implement and research against a good brief             |
| **Mechanical**   | cheapest (Haiku)                 | exact transforms with a mechanical verification command |
| **Reviewer**     | strong tier, **fresh context**   | adversarial review of the diff                          |

If the session is already running on a mid-tier model, don't try to promote
yourself — escalate the *plan* and the *review* to strong-tier subagents instead.
Integration stays in the main loop regardless: only the main loop has seen every track.

The orchestrator gives away **the typing and the reading**. It never gives away the
thinking, and it never delegates a decision that hasn't been made.

Dispatch syntax in this file is Claude Code's `Agent` tool. On another harness, keep
the protocol — roles, briefs, return contract — and adapt the call.

### Why this skill exists

A subagent inherits **none** of the conversation. It gets the prompt and nothing else
— not the file just read, not the constraint the user stated twenty turns ago, not
the approach already ruled out. Strong models write decent briefs when they think of
it; what they don't do by default is (a) sweep the *entire* conversation for context
before dispatching, and (b) bound what comes back. This skill is the protocol for
both directions. Every line of brief costs ~10 tokens and replaces hundreds-to-
thousands of tokens of an agent rediscovering it; every unbounded return floods the
main context with prose. The economics of orchestration live in this handoff.

## Terse commands

The user should never have to type the long version. When the conversation already
holds the task, these expand as follows — do not ask the user to elaborate; the
conversation **is** the spec, and compressing it into briefs is the orchestrator's
job. Ask only when genuinely ambiguous readings would produce materially different
work.

| User says                          | Expand to                                                        |
| ---------------------------------- | ---------------------------------------------------------------- |
| "plan that" / "plan with that"     | Steps 1–3: recon, plan, track cut, briefs drafted. Stop for approval. |
| "do that" / "build it" / "go"      | Steps 4–6: dispatch the approved plan, integrate, verify.        |
| "check it" / "review it"           | Step 7: fresh-context review, then your triage of its findings.  |
| "fan that out"                     | The whole pipeline, pausing only at plan approval.               |

## When to use

Orchestrate when at least two hold: the work splits into tracks that don't need each
other's reasoning; recon spans more files than the main context should hold; the same
mechanical change repeats across many sites; the task would outlive one context.

**Do not orchestrate** a single-file edit, a question one function answers, or
anything where writing the brief costs more than doing the work. Dispatch overhead is
real. One careful edit beats a fan-out — the skill must never get in the way of small
work. And never fan out on a plan the user hasn't approved.

## Workflow

### 1. Scope (orchestrator, main loop)

Do the cheap recon yourself — `git status`, the entry point, the one file you know
matters. Delegate recon only when it's broader than that: executor-tier `Explore`
agents, one per question, dispatched in a single message so they run concurrently.

Ask explore agents for *conclusions*, not file dumps:

> Where is checkout retry logic implemented, which module owns the backoff constants,
> and is there an existing retry helper? Return file:line for each plus the current
> backoff values. Do not paste whole files.

Then produce the plan: tracks, files each touches, acceptance criteria, what you are
deliberately not doing. Get it approved before dispatching anything.

### 2. Cut the tracks

A good track is **file-disjoint** from its siblings (the one hard requirement for
parallelism), **independently verifiable** (a command proves it done), and
**self-contained in one context** (needs its own sub-planning → it's a phase, not a
track).

Shared files are the failure mode. If two tracks both edit `types.ts`: give one track
ownership and sequence it first, freeze the shared interface in both briefs (see
`references/patterns.md`), or use worktree isolation and merge yourself.

### 3. Write the briefs — the downlink

**Before writing, sweep the whole conversation**, not just recent turns, for what the
agent cannot rediscover cheaply:

- constraints the user stated at any point
- decisions made, and alternatives rejected **with why** — an agent that doesn't know
  why an approach was rejected will re-propose it
- file:line pointers already found — never make an agent re-find what you know
- anything already tried that failed

Anything costing an agent more than a line of brief to rediscover goes in. Then:

```markdown
## Goal
One sentence. The outcome, not the steps.

## Context you need
The 2–5 facts from this session the agent can't discover cheaply, plus file:line
pointers already in hand.

## Scope
May edit: <explicit file list>
May read: <list>
Out of scope: <the adjacent thing they'll be tempted to fix>

## Approach
The path already decided. Deviate only if it's wrong — and flag it if you do.

## Done when
- <verifiable condition>
- `<the exact command that proves it>` passes

## Return
Use the return contract below. No prose outside it, no file contents.
```

Skipping "Out of scope" is how a one-file fix comes back as a fourteen-file refactor.

### 4. Dispatch — with the return contract

Independent tracks go out in **one message, multiple tool calls**, so they run
concurrently. Serial dispatch of independent work is pure waste. Default ~3–5
concurrent implementation agents (a heuristic, not a law — tune it); beyond that,
integration cost eats the parallelism win. Prefer background dispatch for long
tracks and keep working; never predict what a pending agent will return.

Every brief ends with the same uplink format:

```markdown
## Return — exactly this format, nothing else
STATUS: done | partial | blocked
CHANGED: <file:line — one line per change; omit if read-only>
DECISIONS: <judgment calls you made that weren't in the brief; "none" if none>
FLAGS: <surprises, risks, things I didn't ask about; "none" if none>
VERIFIED: <exact command run and its result>
No file contents. No narration of what you searched or considered.
```

This is what makes the communication layer cheap in both directions: integration
becomes scanning five structured blocks instead of five essays, and **relaying
between agents costs almost nothing** — when track B needs track A's outcome, forward
A's `CHANGED`/`DECISIONS`/`FLAGS` lines verbatim. Never forward a transcript, and
never summarize a summary.

Research and recon agents swap `CHANGED` for `FOUND:` (conclusions with file:line
citations, bounded — e.g. "max 300 words").

### 5. Escalate deliberately

Executor tier is the default. Move for cause:

| Move to             | When                                                                 |
| ------------------- | -------------------------------------------------------------------- |
| **Strong tier**     | Concurrency, auth, money, migrations, anything irreversible — or a track that's come back wrong twice. |
| **Cheap tier**      | Purely mechanical, fully specified, mechanically verifiable.          |
| **Back to yourself**| The brief keeps growing as you write it — the decision isn't made yet, and no model can execute an undecided plan. |

When a track fails twice, **rewrite the brief before upgrading the model**. The
ambiguity is usually yours.

### 6. Integrate (orchestrator, main loop)

Every `STATUS: done` is a **claim**. Run the build and tests yourself; read the
actual `git diff`, not the agent's account of it; resolve cross-track conflicts and
convention drift yourself — only you saw all the briefs. Do **not** re-read every
touched file: read the diff, spot-check risky hunks, move on.

### 7. Review (strong tier, fresh context)

For anything non-trivial, dispatch a reviewer that did not write the code and doesn't
know the reasoning. Its blindness is the point. Fresh context means it also doesn't
know the base ref — hand it the exact command:

```
Agent(
  subagent_type: "general-purpose",
  model: "opus",
  description: "Review checkout retry changes",
  prompt: "Run `git diff main...HEAD` and review it against these requirements:
           <requirements>.
           Report only defects you can point at with file:line, each with a concrete
           failure scenario: inputs or state → wrong behaviour. Rank most severe
           first. If you find nothing real, say so — do not manufacture findings."
)
```

Never tell the reviewer what you already verified or think is fine, and never pass
along the implementer's justifications — both anchor it into agreeing. Requirements
and diff only. Then **you** triage: a finding is a hypothesis until confirmed against
the code.

### 8. Report

What landed, per track; what you verified and how; what was left out. If a track was
dropped or partial, say so explicitly — a fan-out must never quietly narrow scope.

## Anti-patterns

| Anti-pattern                     | What happens                                                        |
| -------------------------------- | ------------------------------------------------------------------- |
| **Delegating the decision**      | "Figure out the best approach and implement it" — you get an approach you'd have rejected, already built. |
| **Overlapping file scopes**      | Two agents edit the same file; last write wins; the loss is silent.  |
| **Forwarding transcripts**       | Agent-to-agent handoff via raw output — the context bloat you fanned out to avoid, reimported. |
| **Fan-out as procrastination**   | Spawning agents to avoid a hard decision. The ambiguity returns, multiplied. |
| **Reviewing your own reasoning** | A reviewer given the implementer's rationale confirms it.            |
| **Orchestrating a two-line change** | Overhead exceeds the work. Just make the edit.                    |

## Cost

The tiering is the cost control: judgment stays in one place, breadth is parallel and
disposable. The handoff protocol is the other half — pointers down, contracts back.
For an unusually large fan-out, say roughly what it will cost before launching, and
let the user scale it down.

## References

- `references/patterns.md` — worked orchestrations (feature build, bug hunt, wide
  refactor, research sweep) with full briefs. Read when the shape of a specific job
  is unclear; not needed for a normal run.
