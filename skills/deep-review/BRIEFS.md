# Briefs

Fill in the angle brackets. Material first, task last.

## Finder
```
MATERIAL
- The code: <where>. You know nothing about it yet, and that is wanted.
- The map of the area: <map.md>. DON'T open it before your own plan is written (see TASK). By somebody who judged nothing; it may be wrong.
- Already decided, don't argue with it, but say where the code breaks it: <list>
- Known already, don't report again: <one line each, with the place>

RULES
- Explore and write findings, nothing else. Don't rate them, don't try to disprove them, don't propose repairs: others do that after you.
- <what may be run; what must never be touched; no pushes, no other agents>
- Write each finding down as soon as you have it, in this shape: <FINDINGS.md, "From the finder">
- What you suspect and can't follow to its end goes under "Suspicions", with what you would need to know. Don't dress it up as a finding.
- There is no limit on findings and no prize for few.
- Helpers: <which tool, which small model, how many at once, read-only>. Use them as scouts, when you want: "which places call X", "every place that writes Y, with lines", "run this and bring the output". They bring places, not opinions; the deciding lines you read yourself.

TASK
Aspect: <question from ASPECTS.md>
1. PLAN, before the map: look over the area and write into your report what must never happen here (your own promises, exact: "A move that a player has been shown is still there after any crash."), where you would expect it to break, and in which order you will look.
2. Open the map. Add what you hadn't thought of; its `nothing found` lines are good places to begin. <Promises the project cares about most, if you want to add some: at most three.>
3. For each promise: list every way through the code on which it must hold, then take them one after the other: two things at the same moment, an end in the middle, a repeat, a late answer, a failure of what lies below. Follow the calls; don't trust a name.
Change the plan when the code teaches you something. Go on until every way on your list is ticked off. End with that list: looked at, not looked at.
Report to: <file>. Last message: at most 8 lines: number of findings, ways not looked at, how many helpers and for what.
```

## Check
```
Somebody else, of another company, reports these faults: <file>. They may be right, half right or made up. You are neither their friend nor their enemy. A wrong "confirmed" costs days, a wrong "refuted" hides a fault.
For EVERY claim: say it again in your own words; if that isn't possible, it is `open`. Open the place and everybody who calls it, follow the events step by step, look for what prevents it. Where a small try settles it, try it: <how>; the project's code stays as it is. Every claim you would rate medium or higher is tried once, or you say why that can't be done.
Then fill in "From the checker" (<FINDINGS.md>). The rating is yours alone. Can it happen in what runs today, or only in a case nobody reaches? Say so.
Helpers: <tool, small model, how many at once>: give each one claim or one path; it brings the lines, you decide.
What you can't settle, or hold for serious and couldn't try: don't guess, list it under "To be decided by a stronger one" with what you have tried and what speaks for each side.
What you stumble on yourself: add it, marked as yours.
Last message: numbers per verdict, the three that matter most in plain words, the file.
```

## Decide
```
A checker couldn't settle these: <list with what was tried>. Settle these and nothing else: verdict, weight, proof in the same shape.
```

## Improve (a pass of its own, later, only when the user wants it)
```
Here are the true findings of a review: <file>. Load a skill for architecture if you have one; it works without. Read them together and look for what lies behind several of them: a thing remembered in two places, a rule that every caller must know, a state nobody owns. Suggest at most five changes: what changes, which findings it removes, what it takes away from the code, size, risk, how to see that it worked. Beside each, the sum of the small repairs: if that is cheaper and as good, say so. Report no new faults, change no code.
```
