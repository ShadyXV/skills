# Models

## Which model is which level
As of 2026-12-29, from the makers' own model pages. The skill's texts name levels only; when models change, change this table and its date.

| Level | For | Claude | GPT | Gemini |
|---|---|---|---|---|
| **strong** | planning, judging, reviewing, design | Opus 5.6 (`opus`) | GPT-6.3 Astra (`gpt-6.3-astra`) | Gemini Carbon (`gemini-4-carbon`) |
| **middle** | building a specified plan, testing, checking | Sonnet 5.6 (`sonnet`) | GPT-6.2 Sol (`gpt-6.2-sol`) | Gemini Neon (`gemini-4-neon`) |
| **small** | finding places, one exact question | Haiku 5.5 (`haiku`) | GPT-6 Luna (`gpt-6-luna`) | Gemini Helium (`gemini-helium`) |

- Effort (thinking level) is `low`, `medium` or `high`. What lies above, and models dearer than *strong* (Claude Fable), only when the user names them.
- The columns for GPT and Gemini follow what their makers say the models are for; apart from the results in this file nobody has compared them.
- A maker or tool not in the table: its best model for hard work is *strong*, its everyday model *middle*, its cheap fast one *small*. Only one model to be had: all roles run on it, still each in a context of its own.

## What the runs have shown

Seen means: in the runs below. Everything else is a guess and says so. The finder was Gemini Neon each time where one is named, a *middle* model in today's table; no *strong* one has been tried as finder yet.

| Run | Finder | Brief | Aspect | Claims | Confirmed | Partly | Refuted | Rated too high by the finder | Cost |
|---|---|---|---|---|---|---|---|---|---|
| 1 | Gemini Neon, high | general, whole area, no map, at most 12, rates itself | all at once | 44, four areas | 24 | 19 | 1 | 9 of 11 "serious" were not | find: 4 agents, 12 to 18 min each, 1.5 M new + 29 M cached tokens in, 0.45 M out; check: 2 Sonnet, 27 and 37 min, 0.8 M new + 23 M cached in, 0.11 M out |
| 2 | Gemini Neon, high | own plan, then the map, known faults named, no limit, no rating, 2 helpers | promises, one area seen in run 1 | 16 (13 findings, 3 suspicions) | 6 | 7 | 3 | not asked | map: Sonnet, 3 min, 0.25 M new in; find: 19 min, 0.45 M new in, 0.15 M out; check: Sonnet, 3 min, 0.11 M new in, 0.02 M out |
| 3 | Gemini Neon, high | as run 2, another area (a game's screen), map partly out of date | promises | 18 (11 findings, 7 suspicions) | 7 | 6 | 3 (all suspicions), 2 open | not asked | find: 22 min, 0.94 M new + 8.7 M cached in, 0.16 M out; check: Sonnet, 77 min with tries in the running program, 0.45 M new + 18 M cached in, 0.08 M out |
| 4 | Gemini Neon, high, 3 side by side | a day's changes cut in three, no map (the diff was the material), older version named to compare with | promises, on a change | 29 (21 findings, 8 suspicions) | 13 | 9 | 6, 1 open | not asked; 1 medium, the rest small or taste | find: 3 agents, 12 to 14 min; check: 1 Sonnet, 10 min with tries (real hooks on a real database), 0.33 M tokens |
| 5 | Gemini Neon, high, 2 one after the other | an area around a fresh change, then the fresh change itself with its repairs and the next planned work; own plan first, map, settled platform facts, known faults named | promises; the second also "what will go wrong next" | 58 (44 claims, 3 suspicions, 11 warnings) | 23 | 17 | 6, 1 open; all 11 warnings stood | not asked; 2 serious, about 9 medium | map: Sonnet, 5 min; find: 2 agents, about 15 and 17 min; check: 3 Sonnet, 6 to 8 min each with tries on the real functions, 4.1 M input units |

**Gemini (seen, 1 run):** nearly always right about what the code does (1 of 44 plainly wrong), far too high about how bad it is, and seldom says that nobody can get there. So: no rating by the finder, "Reach" by the checker. Google advises to put the task after the material when there is much to read.
**Run 2 against run 1, same area:** the wrong claims were nearly all marked as suspicions by the finder itself (2 of 3), so that heading works. But what it found was small: one medium, known before, against five medium ones in run 1. It may be that run 1 had taken the big ones, or that the area is sound: two runs can't tell. "Take your time" did not make it search longer. **Learn from real reviews as they come; don't hide faults in the code to measure a method (the user's decision):** such faults are too special to say anything about a prompt.
**Gemini's helpers (seen, 1 test):** `invoke_subagent` runs several side by side. The smallest model (`flash_lite`) gave 9 of 9 wrong line numbers for one question and 6 of 6 right ones for another: take `flash`, and let the finder open every line itself.
**Sonnet as checker (seen, 2 agents):** gave a verdict on all 44 and tried the doubtful ones; whether a stronger one would have judged differently hasn't been tried. In run 2 it only read (9 steps, no helper, no try): a brief that allows tries doesn't bring them; ask for them.
**Claude, GPT and others as finders:** no run yet with this method.

**Run 3, the best so far (seen):** all 11 findings held at least partly, three of them hit a user today. What differed from run 2: an area nobody had looked at closely, and a checker who was ordered to see each visible fault happen in the running program, not only to read. That took 77 minutes instead of 3 and settled what reading could not.
**Run 4 (seen):** what helped was naming the old version: the finders compared old and new state by state and saw two flickers that the author's own reading had passed. What cost most: three findings built on a wrong belief about the platform (that hidden screens re-run their effects), while another finder had already read that this is off. So: settle such a fact once, in the material, before the finders start.

**A trap:** tries in the running program may touch the user's real saved data; say in the brief where tries keep theirs.

**For all families (from others' reports, not tried here):** telling a reviewer that a change is fine makes them find much less; one small real try settles more than many opinions; a whole codebase must be cut into parts.

**Run 5 (seen):** the strongest result was in code repaired the same day after another family's review: the finder tried orders of events (a rough reading between two others) that neither the author nor the first reviewer had, and both faults that had to be fixed before the merge were in those repairs. So a second family is worth most on the youngest repairs. Three checkers with a one-file test each in a frozen copy settled 44 claims in under ten minutes a piece; each also found one or two real faults of their own.

**Run 6 (seen):** one finder of another family over a four-part rewrite finished the same evening, one aspect ("order and time"), a list of promises and of ways to tick off: 18 claims, 12 true, 5 half true, 1 wrong; none serious, because each builder had already run old against new code on a scripted day. So: where such a comparison exists, expect rare cases from the review, not disasters, and one finder is enough. Two checkers, one test file each, settled all of it in six minutes a piece (about 1.1 million input tokens each).
