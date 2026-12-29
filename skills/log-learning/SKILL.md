---
name: log-learning
description: 'Capture a just-solved bug, hard-won learning, or technical decision as a tagged Markdown entry in the project''s docs/learnings/ folder. Use when the user says "log this", "log this learning", "/log-learning", "document what we learned", "write this up", or asks to record a bug fix, dead end, or decision for future reference. Also use to offer logging after resolving a bug that involved real dead ends.'
license: MIT
allowed-tools: Read, Write, Edit, Bash, Glob, Grep
---

# Log a learning

**First ask: could a check hold this?** Then suggest the check (a type, a lint rule, a test) and write
no learning. Write one only if it will still be true in six months and would change what the next agent does.

**Write from this conversation only.** Don't re-read files, re-run checks or look through git to complete it; write
`(not captured)` for a gap. After a bug with real dead ends you may offer it once, in one sentence. Never write one unasked,
unless the project or the user says so.

1. **One file per root cause**, not per session. Several symptoms of one cause stay together; link others with `related`.
2. `ls docs/learnings/`: extend an entry that already covers it.
3. Write `docs/learnings/YYYY-MM-DD-slug.md`: the day it was solved, 3 to 6 words naming the problem, not the fix.
4. Report the path, one line each.

```markdown
---
title: Physical Apple Watch install fails with "Could not install at this time"
date: 2026-07-09
type: bug            # bug | learning | decision | gotcha
domains: [ios, watchos]
tags: [codesigning, xcode]
project: watch-app
status: resolved     # resolved | workaround | open
symptom: "in the words you would search for next time"
dead_ends:
  - "what was tried and why it failed"
related: []
---

# Same as the title

Two to four sentences that stand alone: what broke, what it turned out to be, what fixed it.
```

After that only sections with real content. Bug or gotcha: What it looked like (exact error text), What we tried (and why each
failed), Root cause (not the symptom again), Fix, Verification, Rule going forward. Decision: Context, Options, Decision,
Consequences. The dead ends and the surprise are what nobody can find elsewhere: never leave them out.

- Domains: ios, watchos, macos, android, react-native, expo, swift, web, frontend, backend, api, database, auth, devops, ci, build,
  deployment, infra, testing, performance, security, tooling, git, dependencies, native-modules, navigation, state, networking,
  storage, notifications, audio, ui. Add one only when none fits.
- Repo-relative paths; no device ids, account ids or personal data.
- Search old ones only with a reason: `grep -ri "<symptom>" <folder of your projects>/*/docs/learnings/`. More examples:
  `references/examples.md`.
