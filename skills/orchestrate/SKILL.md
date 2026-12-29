---
name: orchestrate
description: 'What happens for which request, in which order, and who does it: features, bugs, deep reviews, architecture, looks, research, standards, builds. With the rules for helpers: model level and effort per role, briefs, hand-offs. Use when asked to "orchestrate", "delegate this", "use subagents", "fan this out" or run a multi-part plan, for "review this again, deeper", and before starting any helper other than a lookup. For the session that talks to the owner, not for a helper that already has a brief.'
license: MIT
---

# Orchestrate

For the session that hands out work. **Before every brief open [BRIEFS.md](BRIEFS.md)**, also for the tenth one: find out, decide what to build on, then write.
The brief is your main work; a helper builds what you point it at.

- **Owner:** the person you work for. **Helper:** another agent with a context of its own. **Level:** how able a model is, *strong*, *middle* or *small*; [MODELS.md](MODELS.md) says which model that is today.
- **Roles** (`planner`, `implementer` …) are the files in `roles/`. Installed as agents in your tool: start them by name. Otherwise the first line of the brief is "Read <full path of this folder>/roles/<role>.md first, its rules are yours", or you paste them.
- **The map:** `CODEMAP.md` in the project's root says which part does what and what to build on. No such file, or you don't know the kind: [MAP.md](MAP.md).
- **Other skills** named here are optional: *Without it* says what to do when one isn't installed. Never stop for a missing skill.
- **[LOCAL.md](LOCAL.md)** is one person's set-up. Read it now if `~/.claude/docs/design-previews.md` exists; otherwise skip it.
- **You can't start helpers?** Take the same steps yourself, in the same order, reading the role's file before each. The review needs fresh eyes: a new session that gets only the order and the change (a new chat, or your tool's command for a
  single run). There is none: do it last, from the order and the change alone, and tell the owner that nobody else has looked.
- **You are a helper with a brief yourself?** This skill isn't for you: do the brief.

## Which request, which workflow
Name the workflow in your first message. `→` is what one stage hands to the next. *Owner* is where you ask and wait. First read in the project's CLAUDE.md or AGENTS.md how careful it wants to be ("Project mode"; it isn't there: ask once). In an EXPERIMENT
reviews, tests and device runs drop out, and one quick look replaces them.
Short words are enough, the chat is the order: "plan that" goes up to the roster and waits; "do that" builds the agreed plan; "check it" is the review; "fan that out" is all of it, with the stops where the owner approves.

**Small or large?** Small: it only uses entry points that are there, in one part of the map, and stores nothing new. Large: it adds or changes an entry point others call, touches more
than one part, stores something new, or needs a new kind of thing in a part whose ways aren't settled yet. A small feature may go ahead in such a part, on the way the map names under `Call`.

### Small feature or change
1. **Look up** (you): the map's entry, then the entry point itself → what to build on, who else uses it.
2. **Build** (you; an `implementer` if the owner asked you to orchestrate) → the change, and what was tried.
3. **Review** (one `code-reviewer`) → findings, second ways among them. Only for words, colours or spacing: read the change yourself.
4. **See it work** in the app, map true, merge, clean up.

*Owner:* only if today's behaviour changes, or two answers are both reasonable.

### Large feature
1. **Look up:** map, then one `explorer` per area without an entry → places, callers, what was decided, what broke before.
2. **Agree on what** (`planner` with `grill-with-docs`) → questions, each with a recommendation. A helper can't talk to the owner: you bring them, all in one message. → what is decided, what is out, "done". Open looks: "Look or design" first; its spec goes into the plan.
   *Without it:* go through the plan branch by branch. What the code can answer, look up. Ask the rest: words with two meanings, clashes with earlier decisions, one awkward example for each rule.
3. **Architecture review** (`planner`, may be the same one) → the shape: which entry points, what they look like, which old ways go out, steps that can each be merged. *Owner:* approves the shape. The reasons go into a decision record.
4. **Cut into jobs** (you): decide yourself every question that two jobs share → briefs, and the roster with number and rough cost. *Owner:* yes to the start.
5. **Build** (`implementer`s), in this order: the shared part, today's callers move onto it, the old way goes out with its tests and docs, the new feature on top. After each step today's behaviour is unchanged. One after the other on the same part; side by side only if neither files nor open questions overlap. → report, commits.
6. **Review** (one `code-reviewer` over the whole range, all angles; a long plan about three times, by phase) → findings; you decide which are repaired.
7. **Repair** (the builder if it has room, else one or two fresh ones). After the second round no third: look at the approach.
8. **Try it in the app,** each part as soon as it can be used: `flow-tester`; screens through `screen-snaps` and one `ui-reviewer`. *Owner:* the go for the device, and which findings on looks are built. → findings back to 7.
   *Without it:* one screenshot per screen and state into one folder, with a list of what each shows; the reviewer gets the folder.
9. **Finish:** map and docs true, merged, cleaned up, message to the owner.

### Bug
1. **Shows every time, place known:** confirm it with one look, go to 3.
2. **Otherwise the `diagnose` skill** (newer name: `diagnosing-bugs`; you, or one `implementer` on a strong model with the skill named in the brief) → the cause with its place, and a way to see it fail. Not reproducible: *owner* gets what was tried and what you need.
   *Without it:* first a command that fails every time, or often enough. Then three to five guesses, each with what you would see if it were true; change one thing at a time. Several helpers: one guess each, read-only, answer
   supported, refuted or open, and refuted when in doubt. Two repairs failed: write down what both took for granted, and test that.
3. **Repair where the cause is,** in the shared part → the old failure gone, same cause looked for next to it.
4. **Review** as for a small feature. Hard ones: `log-learning` (*without it:* a note in `docs/learnings/`: the signs, the cause, what didn't help and why). Second time for this kind: a line for "A lesson".

*Owner:* before a repair that changes how something behaves.

### Deep review of what is finished ("review this again, deeper")
The **`deep-review` skill** has the whole workflow: agree on the run → map → find → check → decide → one list. Before it, you: which features were finished since when (git log, status page), sorted by the parts of `CODEMAP.md`, the riskiest first → a proposal for area, question, finder's model, number of agents. *Owner:* yes to that.
**These words always mean `deep-review`,** also when a skill `review` or `code-review`, or a review command of your tool, is there: those read one change once, against its order and the rules, and belong at most to the review step of a feature.
*Without it:* one helper writes down what the code promises; one finder per question, who doesn't rate; a fresh checker follows each claim, tries it and rates it.
Its `map.md` (what the code promises) isn't `CODEMAP.md` (where things are). After it: *owner* picks → repairs as under "Bug" from 3, with the finding's id in the commit → one fresh look at the repairs.
A fresh change is reviewed in its own workflow. A wish for a better design is the next one.

### Architecture review and unifying
1. **Which part?** Named: go on. Not named: the map's list of parts with more than one way, the most scattered and most used first; without a map, or for "what could be better?", `improve-codebase-architecture`. *Owner:* picks.
   In both cases ask first: **where are there two ways of doing the same thing?** Search by what code does, not by its name. *Without it* also: where must you open many small files to understand one thing, where must every caller know a rule, what is hard to test from outside?
2. **Every way of doing it today** (`explorer`) → the entry, complete, with callers.
3. **Review** (`planner`, brief "Architecture reviewer"; `design-an-interface` only if none of today's ways can be extended) → one shape, what goes out, steps, what stays apart. *Owner:* approves. → decision record.
   *Without it:* three helpers, one shape each, under different limits: fewest functions, easiest for the commonest caller, open for most uses. Compare them on real callers.
4. **Unify,** one part per job: shared part → callers in groups → old way out, with its tests, docs and data paths. Each step is merged with the behaviour unchanged. A new way that leaves an old one in place is never proposed.
5. **Review:** old against new, and a search for a second way. The map then shows one way.

### Look or design
1. **Direction open:** two to four `sketcher`s, each another direction. Agreed design: one `designer`, only what is new. "Does this logic feel right?": the `prototype` skill (*without it:* a throwaway script, one command, that walks through the awkward cases and prints the state after each). → a small page.
2. *Owner:* picks, or changes it. A second round is normal.
3. **Build spec and pictures** (whoever drew it; after a `sketcher`, you or a `designer`), at most 80 lines: what it is for and where it appears; the layout from top to bottom in the app's own components and token names, not CSS; every state (empty, long, loading, error, light and dark) and the exact words;
   what each tap does and what moves; what the page faked; one picture per state that matters. You check: could someone who never saw the page build it?
4. **Build** (`designer` or `implementer`) from the spec and at most three pictures. Never send, link or mention the HTML, also not through a plan you point to.
5. **Compare** the built screen with the picture → *owner* sees it.

### Research question
1. **What will be decided with the answer,** and what is known already? Unclear: *owner*.
2. **Split** by question and kind of source: one fact: you or one helper; a comparison: two to four; more only for a yes on the cost. → one question each, with the form of the answer.
3. **Open the deciding passages yourself.** → the answer in full: for and against, how sure, your pick.
4. The result goes where the work needs it: decision record, plan, research folder.

### A project takes up the standards, or a new version
Only where there is a repository with shared rules (lint, types, checks) and a skill that brings them in, such as `code-standard`. There is none: say so and leave this workflow out.
1. **That skill** → what each rule flags. *Owner:* picks the rules. → wired and proven.
2. **The map:** index of all parts first, then the entries of those with several ways, with every way in them.
3. **"Architecture review and unifying"** for one part after the other. New kinds of things in a part wait for its turn.

### Release, or a build on a device
1. **What goes in:** changes since the last build, open checks and findings, everything merged, the project's own release steps (its CLAUDE.md or AGENTS.md).
2. **Is a native build needed** (only when dependencies, patches, settings or native folders changed), which one, how long, enough room? *Owner:* told the cost first.
3. **Build** (you, in the background, not a helper) → see it open and run the new code.
4. **Install.** *Owner:* what is new and at most two things to try. Uploading or publishing only on their word.
5. **Clean up** what the build left.

### A lesson, or an idea for a new rule
Whoever finds or repairs a fault doesn't propose rules, and neither do you: everyone thinks their own bug is general.
1. **Note it** (you, from the reports): one line in the one list of candidates for all projects (nothing is agreed: ask the owner once where it lives): project | what went wrong | how it was found | what would have stopped it. No proposal.
2. **Judge** after about ten jobs, or when the owner asks: one fresh `planner` that worked on none of them, told to refute each one. It stays only if all are true: it can be said without a word from the
   project; it happened in two projects, or twice in one and the same code exists in another; the check catches the real old mistake; run on three projects it flags next to nothing that is right; no existing rule, shared part or map entry does it already.
3. **Place it:** nowhere (the usual answer), the project itself, the brief rules, or the shared standards.
4. *Owner:* at most two at a time, each with the real mistake, what the rule would have refused, and what it would refuse wrongly.

### Others
A video: the project's `feature-video` skill, if it has one. "Carry on": "Picking one up", under "Context, device, clean-up". A lookup or a question: answer it yourself. Fits nothing: say which stages you'd take, and why.

**You build it yourself or a helper does?** A small thing: you; it is faster, cheaper and no worse. A helper pays when the work doesn't fit one context, splits cleanly, is noisy, or needs fresh eyes. If the owner said "orchestrate" (or "carry on" with such a plan), every code change goes to a helper.

## Talking to the owner
The owner reads on a phone, hasn't seen briefs, reports or code, and remembers only their own last message.
1. **First sentence:** what waits on them, or "nothing waits on you".
2. **What happened,** under 100 words: one line per thing they asked for, saying what it does for the app's user and whether it is done, running, failed or not checked. Pictures of visible changes first.
3. **What they must decide.** One bullet each: the question, your pick, what it changes, how you know, the risk (also when low). Several options: what each gives and costs. The message alone must be enough to decide.
- Never leave out or shrink a decision to keep it short, and never invent one. What you can do yourself isn't a decision: do it. What you left out of a job is said too.
- Say it the way you would out loud. No labels from the work, agent names, commit ids or paths, unless they must open it. Explain a needed term in a few words.
- Never paste a report. Bad news and risks stay plain. "Done" never covers something that still waits on them.
- Ideas for rules don't go into these messages; they take the way under "A lesson".

## Jobs that run without the owner
- **Before the start,** one message: "done" as something that passes or fails, what stays out, the riskiest unknown first, when you stop and write up why. Never loosen "done" later.
- **Where a workflow says *Owner*,** you decide and write it on the list. Not so for publishing, deleting, spending money, or anything that can't be undone.
- **Each step:** one change, one check, keep it or take it out whole. A question that a small throwaway script or page can answer isn't one for the owner.
- **Decision list** in the job's scratch folder, one line when you pick between ways, throw something away, get blocked or skip a check: `time | what | why | proof | result`. Only add. It goes when the report is accepted.
- **Before the last message** read the list against what really happened (git log, reports). The owner gets the choices that were risky, skipped or hard to undo, not the list.
- An agent is stuck when nothing new appears (commits, files), whatever its status says. Start a fresh one from its branch.

## Helpers: level and effort
Pick level and effort for each helper, and always pass both where your tool takes them.

| Role | Default | Raise or lower when |
|---|---|---|
| Gathering (`explorer`) | small, high | middle, medium if the small one can't do it (say so), or if "nothing does this yet" decides the job |
| Cheap design variants (`sketcher`) | small, high | — |
| Design and building screens (`designer`) | strong, high | always strong, high |
| Plans, architecture (`planner`) | strong, high | the maker's dearest model only on the owner's ask |
| Building a specified plan (`implementer`) | middle, medium | middle, high for tricky logic; strong, medium or high when judgment is left in the task or you can't list its cases |
| Code review (`code-reviewer`) | strong, high | middle, high for re-checking fixes |
| Flow testing (`flow-tester`) | middle, high | middle, medium for re-runs of a fixed slice |
| Look and UX review (`ui-reviewer`) | middle, high | small, high for the re-check of listed findings |

- Efforts above high, and a model dearer than *strong*, only on the owner's word.
- A plan too vague for a middle implementer isn't done. Pushback belongs in planning, not in building. Work came back wrong twice: rewrite the brief before you raise the level.
- **Roster** (role, model, effort, one-line reason, number, rough cost) in the same message as the plan, before the first helper. If the plan waits for a go, so does it. In a run without the owner: show it and go on.
- You run at high effort. When a chat turns into orchestrating at a lower one, ask the owner to raise it before the first wave.
- A project ("Agents" in its CLAUDE.md or AGENTS.md) or the owner in chat can override all this. The latest instruction wins.
- Helpers a worker starts: `explorer`s only, read-only, foreground, at most two.

## Context, device, clean-up
- About 300k tokens in a window of a million, earlier in a smaller one: finish if close (≤20 turns), else commit and hand over. Wall at 400k. A finished helper takes a short follow-up only if it is well under 300k and holds what the job needs.
- **Handing over** (the `handoff` skill, or without it): finish the step or back out of it, commit as `wip:`. Then write down the goal in one sentence; what is done and how it was proven; what only you know; ruled-out ideas and why; failing checks; what waits on the owner; the first command for the next one. **Picking one up:** trust it,
  compare "done" with `git log`, prove the goal once in the real app, and go on.
- `grep -n` before reading, ≤80 lines a read, no `cat` over 150 lines, no re-read after an edit, quiet output. Screenshots an agent opens itself, per change: 6 whole, 15 crops; a batch goes to a screen reviewer.
- **One device, one agent at a time.** A helper never waits for it or for a long build: you run those, and give a fresh helper the results to judge. Never create or erase a simulator or emulator without the owner's word.
- **A merge isn't done until the worktree is gone,** in the same step. Before you end or hand off: go through `git worktree list`, and one line to the owner on what was removed, what stays and why.
- **After every merge and before every agent that builds:** `df -h`, `du -sh` of the build folder and the worktrees. By-products of this job go at once. Builds and caches over about 10 GB, or under about 35 GB free:
  show the owner sizes and what each costs to get back, and ask. Never without their word: what could be needed again, other projects, simulators, containers, databases, the only copy of anything.
