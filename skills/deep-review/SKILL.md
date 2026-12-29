---
name: deep-review
description: 'Hardens code: reviews an area or a range of recent changes in depth with separate roles (map, find, check), one kind of question at a time, using any model family for finding (Claude, Gemini, GPT …), each role with cheap helpers. Produces one list of checked, rated findings that other agents can work off, and what the run cost. Use when the user asks for a deep review, audit or bug hunt of an area, wants another model to review code, or says "review this again, deeper" or "/deep-review". For one fresh change an ordinary code review is enough. Not for improving a design: that is a pass of its own, later.'
license: MIT
---

# Deep review

A review asks one thing: **does the code, as it stands, do what it is supposed to?** It hardens; it doesn't improve. Ideas for a better design are not findings.

Separate roles, never in the same agent:

| Role | Does | Doesn't | Level |
|---|---|---|---|
| **Map** | writes down what the code relies on and what makes that true | judge, name faults | middle |
| **Find** | makes a plan of its own, explores, writes what goes wrong, when and where | rate, disprove itself, repair | strong, or the model the user picked |
| **Check** | follows every claim to its end, tries it, rates it; hands on what it can't settle | look for new things (what it stumbles on is marked as its own) | middle, another maker than the finder where possible |
| **Decide** | settles only what the checker handed on | check the rest again | strong; only if something was handed on |

[MODELS.md](MODELS.md) says which model is *strong*, *middle* or *small* today, and what each has shown in this work.

A finder's context is for finding. Whoever checks starts fresh.

**You can't start other agents?** One role after the other, each in a new session that gets only the files it needs. Not possible either: do them yourself in this order, write each result down before the next, and say in the report that finder and checker were the same.

## Helpers
Finder and checker may start cheap helpers (*small*), side by side, when they think it is worth it.
- **For the finder a helper is a scout:** it brings places (`file:line`, ranges, callers, the output of a command), never a judgement such as "nothing important here". The finder reads the deciding lines itself.
- **For the checker a helper follows one claim** or one path and brings the lines. The checker decides.
- Side by side only for reading. One build or test run at a time, unless the project says otherwise.

## 1. Agree on the run
Settle these with the user, in one message, with your pick for each. Take what they said already as answered.
- **What is reviewed:** the changes since a commit, or an area as it is today. For changes the finder reads the diff AND everybody who calls or is called by what changed; faults that were there before are marked as such.
- **Areas:** each small enough that one agent can read all of it. Cut by responsibility ("a match and its saving"), not by folder size.
- **Aspects:** from [ASPECTS.md](ASPECTS.md). One aspect per finder. Never "everything".
- **Finder's model,** and how many agents that makes in all. Say the number before you start.
- What may be run: builds, tests, how many at once.

## 2. Map
Brief one agent per area. It writes `map.md`: what the area does and who calls it; the promises, each with the line that makes it true; what is **taken on faith** and what guarantees it (`file:line`, or the words `nothing found`); every way the main thing in the area can begin, go on and end; open questions.

## 3. Find
Put the brief together from [BRIEFS.md](BRIEFS.md): material, rules, **the task last**. The finder writes its own plan **before** it opens the map, so that nobody leads it; then it adds what the map shows it. Never tell a finder that the code is good, or that there is probably little to find.

## 4. Check, decide
One fresh agent gets the findings, the code and the project's decisions, not the finder's thoughts. Every claim ends as `confirmed`, `partly`, `refuted` or `open`, with proof, and gets the only rating that counts. What stays `open`, or is `serious` and couldn't be tried, goes to a strong model once.

## 5. Report
One file in the shape of [FINDINGS.md](FINDINGS.md), in the project (its CLAUDE.md or AGENTS.md may name the place; else `docs/reviews/<area>.md`). Tell the user in plain words: how many are real, which matter and why, what to repair first, what nobody looked at, **and what the run cost:** agents, tokens and minutes per role, and that divided by the true findings.

## 6. Learn
Add one line for the run to [MODELS.md](MODELS.md): numbers, cost, what kind of claim was wrong, what the brief lacked, whether helpers were used and helped. Change a brief only for something a run has shown. No names or details of the project: this skill is shared.

## Afterwards, only when the user wants it: improve
Never part of the review. When there is time, another strong agent reads the true findings of one or several reviews together (brief in [BRIEFS.md](BRIEFS.md), "Improve") and suggests a few changes that would remove several of them at once. Until then each finding gets its small repair.
