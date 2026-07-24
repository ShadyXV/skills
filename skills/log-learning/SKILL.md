---
name: log-learning
description: 'Capture a just-solved bug, hard-won learning, or technical decision as a tagged Markdown entry in the project''s docs/learnings/ folder. Use when the user says "log this", "log this learning", "/log-learning", "document what we learned", "write this up", or asks to record a bug fix, dead end, or decision for future reference. Also use to offer logging after resolving a bug that involved real dead ends.'
license: MIT
allowed-tools: Read, Write, Edit, Bash, Glob, Grep
---

# Log Learning

## Overview

Turn a problem that was just solved **in this conversation** into one or more atomic,
tagged Markdown files under `docs/learnings/` in the current project.

The point is not documentation for its own sake. It is capturing the two things that
never survive in a repo otherwise:

- **the dead ends** — what was tried that did not work, and why
- **the real root cause** — which is almost never what it looked like at the start

Anyone (human or agent) hitting the same symptom later should be able to skip the
entire investigation.

## The one hard rule: write from context only

**Write the entry from what is already in the conversation. Do not go gather more.**

When this skill is invoked, the debugging session is usually long and the context is
already expensive. Making the entry "complete" by re-reading the touched files,
re-running the verification commands, re-diffing, or exploring the codebase can cost
more tokens than the entire fix did.

So, while writing an entry:

- Do **not** re-read files that were already read — write from what was seen.
- Do **not** re-run verification commands to confirm their output.
- Do **not** run `git diff` / `git log` to reconstruct what changed.
- Do **not** explore for detail that was not part of the investigation.

If a detail is not in context, **omit it or write `(not captured)`**. An entry with a
gap is fine. An entry that cost 40k tokens to write is not.

The only commands worth running are the cheap mechanical ones:

```sh
ls docs/learnings/ 2>/dev/null          # check the folder + existing slugs
grep -rl "<symptom keyword>" docs/learnings/   # only if checking for a duplicate entry
```

Length is not the constraint — **effort is**. A long investigation deserves a long
entry, as long as writing it required no new tool calls.

## When to use

**On request.** The user says "log this", "log this learning", `/log-learning`,
"document what we found", or similar.

**As a one-line offer.** After resolving a bug that involved genuine dead ends —
wrong hypotheses, approaches that failed, non-obvious root cause — add a single
sentence at the end of the response:

> Worth logging to `docs/learnings/`?

One sentence. No pitch, no preview of the entry. If the user does not respond to it,
drop it — do not ask again. **Never write an entry unasked.**

Do not offer for: trivial fixes, typos, anything where the fix was the obvious first
guess, or work that produced no surprise.

## Workflow

### 1. Decide how many entries

**One file per problem.** A single session that fixed seven unrelated things produces
seven files, not one. Grouping them means the tags describe the session instead of the
knowledge, and the file becomes unsearchable — this is the failure mode this skill
exists to prevent.

Split when the problems have different root causes, even if they surfaced back to
back. Keep together only when several symptoms turned out to be **one** root cause.

Link the split entries with `related:` so the thread is still traceable.

### 2. Check for an existing entry

```sh
ls docs/learnings/
```

If an entry already covers this exact problem, **extend it** rather than adding a
near-duplicate. New information about an already-logged problem belongs in the
existing file.

### 3. Write the file

Path: `docs/learnings/YYYY-MM-DD-slug.md` relative to the project root.

- Date is the day the problem was solved.
- Slug is 3–6 words, hyphenated, describing the *problem* — not the fix, and not the
  feature it was found in. `watch-provisioning-physical-device`, not `fix-signing` or
  `watch-app`.

Create `docs/learnings/` if it does not exist. Learnings are committed with the code,
not gitignored.

### 4. Report

State the path(s) written, one line each. Do not paste the content back — the user
can open it.

## Entry format

````markdown
---
title: Physical Apple Watch install fails with "Could not install at this time"
date: 2026-07-09
type: bug
domains: [ios, watchos]
tags: [codesigning, provisioning, xcode]
project: meditation-app
status: resolved
symptom: "Watch app installs fine on simulator, fails to install on physical Apple Watch"
dead_ends:
  - "registering the Watch UDID on developer.apple.com (impossible on a free account)"
  - "renaming the watch target folder"
related:
  - 2026-07-09-watch-target-linker
---

# Physical Apple Watch install fails with "Could not install at this time"

Installing the Watch app from the iPhone Watch app spun and failed with a generic
message; the real error only appeared when running the Watch target directly against
the device — the provisioning profile did not include the physical Watch. Fixed by
building the Watch scheme with the physical Watch selected as the destination, which
makes Xcode register the device and regenerate the profile. A paid developer account
is not required for this.

## What it looked like

The generic `Could not install at this time` from the iPhone Watch app hides the
actual signing error. Running the Watch scheme directly against the device surfaced:

```text
Provisioning profile "iOS Team Provisioning Profile: com.shady.meditation.watch"
doesn't include the currently selected device "Shady's Apple Watch"
```

## What we tried

- **Registering the Watch UDID in the Apple Developer web portal** — dead end. That UI
  is only available to paid accounts; there is nowhere to do it on a free Apple ID.
- **Renaming the watch target folder** — irrelevant. Folder and display names do not
  affect Watch installation.

## Root cause

Xcode had never registered the physical Watch as a development device, so the
auto-generated provisioning profile for the Watch bundle id excluded it. The simulator
path worked because simulators do not enforce device provisioning.

## Fix

Build the Watch target directly with the physical Watch as the destination, so Xcode
registers it and regenerates the profile:

1. Connect the iPhone by USB; keep both devices unlocked and paired.
2. Enable Developer Mode on the iPhone and the Watch.
3. Select the Watch scheme and the physical Watch destination.
4. In the watch target's Signing & Capabilities tab, click `Register Device(s)`, then
   `Fix Issue` if a red signing error remains. Repeat until it clears.
5. Build the Watch scheme once, then rebuild the iPhone app scheme.

## Verification

```sh
xcodebuild -workspace ios/meditationapp.xcworkspace -scheme watch \
  -configuration Debug -destination id=<watch-device-id> build
```

Passes once the `doesn't include the currently selected device` error is gone.

## Rule going forward

For a free Apple ID account, all Watch device registration happens through Xcode.
Do not look for it in the developer web portal.
````

### Frontmatter fields

| Field       | Required | Notes                                                                     |
| ----------- | -------- | ------------------------------------------------------------------------- |
| `title`     | yes      | Full sentence describing the problem. Reads well out of context.           |
| `date`      | yes      | `YYYY-MM-DD`, the day it was solved. Matches the filename.                 |
| `type`      | yes      | One of `bug`, `learning`, `decision`, `gotcha`. See below.                 |
| `domains`   | yes      | From the controlled vocabulary below. Usually 1–2.                         |
| `tags`      | no       | Free-form, specific: tool, library, API, error class.                      |
| `project`   | yes      | Repo/project name, so entries stay identifiable once aggregated.           |
| `status`    | yes      | `resolved`, `workaround`, or `open`.                                       |
| `symptom`   | yes      | One line, in the words you'd use when it happens again. Grep target.       |
| `dead_ends` | no       | List of approaches that failed. The highest-value field — fill it in.      |
| `related`   | no       | Slugs of other entries (filename without date prefix is fine, or full).    |

`type` and `domains` are deliberately **orthogonal**. A DevOps decision and an iOS bug
are different on both axes; never collapse them into one tag list.

| `type`     | Use for                                                                    |
| ---------- | -------------------------------------------------------------------------- |
| `bug`      | Something was broken and got fixed.                                         |
| `learning` | How something actually works — no bug, just knowledge that took effort.     |
| `decision` | A choice between viable options, with consequences worth remembering.       |
| `gotcha`   | A trap that will bite again: a footgun, a silent failure, a misleading API. |

### Body structure

**The summary paragraph is mandatory and must stand alone.** 2–4 sentences: what
broke, what it turned out to be, what fixed it. Someone reading only the frontmatter
and this paragraph should know whether the rest is relevant to them. Never open with
background or a narrative build-up — lead with the answer.

Everything after it is optional depth. Include a section only when there is real
content for it; drop the rest. Do not write "N/A" headings.

For `bug` and `gotcha`:

- `## What it looked like` — the symptom, error text, how it presented
- `## What we tried` — failed approaches **and why each failed**
- `## Root cause` — what was actually wrong
- `## Fix` — what resolved it
- `## Verification` — how it was confirmed
- `## Rule going forward` — the durable "always/never do X" takeaway

For `decision`, use instead:

- `## Context` — what forced the choice
- `## Options considered` — each with its trade-off
- `## Decision` — what was chosen and why
- `## Consequences` — what this commits us to, what it rules out

For `learning`, the summary plus free-form sections is enough. No fixed shape.

## Domain vocabulary

Pick from this list so entries stay searchable across projects. Extend it only when
nothing fits — and when adding one, use the same style (lowercase, hyphenated,
singular).

```
ios · watchos · macos · android · react-native · expo · swift · web · frontend
backend · api · database · auth · devops · ci · build · deployment · infra
testing · performance · security · tooling · git · dependencies · native-modules
navigation · state · networking · storage · notifications · audio · ui
```

Prefer the specific one. A watchOS signing problem is `[ios, watchos]`, not
`[mobile, tooling]`.

## Quality bar

An entry earns its place if it would save a future reader real time. That means:

- **Dead ends are written down.** If three approaches failed, all three belong in the
  file with the reason each failed. This is the part that prevents repeated work and
  the part most logs omit.
- **The root cause is the actual cause**, not the symptom restated. "The pod wasn't
  linked" is a symptom; "CocoaPods generated iOS-flavored wiring because the target
  had no `platform :watchos` line" is a cause.
- **The surprise is called out.** If something behaved contrary to reasonable
  expectation, say so explicitly.

Do not pad. If the honest entry is fifteen lines, write fifteen lines.

## Portability

- Use **repo-relative paths**: `src/features/watch/useWatchConnectivity.ts`.
  Never absolute paths or `file:///Users/...` links — they die on any other machine.
- Include real error text verbatim in fenced blocks. It is what future greps match.
- Keep code snippets to the minimum that shows the point.
- Device ids, UUIDs, and container hashes are usually noise — include one only when
  the shape of it matters, and mark it as an example.

## Finding past learnings

There is no index file to maintain. The frontmatter is the index — grep it.

```sh
# by symptom, across every project in the workspace
grep -ri "could not install" ~/Workspace/projects/*/docs/learnings/

# by domain
grep -l "domains:.*watchos" ~/Workspace/projects/*/docs/learnings/*.md

# by type
grep -l "^type: decision" ~/Workspace/projects/*/docs/learnings/*.md

# what dead ends have already been ruled out
grep -A5 "^dead_ends:" ~/Workspace/projects/*/docs/learnings/*.md
```

Only search when there is a specific reason to think a problem has been seen before —
either the user says so, or the current symptom closely matches something known. Do
not sweep the learnings folder at the start of every debugging session; most problems
are new, and the search is not free.

## References

- `references/examples.md` — worked entries for each `type`, showing how much detail
  is enough. Read only when the format in this file leaves something genuinely
  unclear; it is not needed for a normal entry.
