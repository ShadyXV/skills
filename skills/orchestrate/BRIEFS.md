# Briefs

A helper knows only what the brief says, and it rarely tells you what is missing. What to build on is decided by whoever writes the brief.
**Each time, read parts 1 to 3 and the part for the role** (`sed -n '/^## Builder$/,/^## /p' BRIEFS.md`, in this folder), then the questions in "Before you send". The examples once, for the form.

## 1. Find out
1. **The map first.** `CODEMAP.md` in the project's root (what it holds: [MAP.md](MAP.md)): its index, then only the entry you need. Then open the entry point itself. If the two differ, the code is right about what exists; correct the entry.
2. **No map, no entry:** answer these five. They are also the brief for an `explorer`, one per area, at most two.
   - **What does this already, or nearly?** The entry point, and every other way to the same thing that is still in use.
   - **Who calls it, and who reads what it makes?** These places can break.
   - **What was decided about it?** Decision records, the project's rules, the owner's words, open bugs.
   - **What went wrong here before?** The last repairs in these files and their causes.
   - **How can it be seen working?** The screen, command or data, and how to start it.
   Ask for places with lines and for "not found, searched for these words", never for an opinion.
3. **What kind of code base?** Ask one thing more, where second ways and broken readers hide:

   | It has | Also ask |
   |---|---|
   | an app with screens | which other screens show the same thing, the same menu, the same wait or failure? |
   | a server or database | who else writes this table or reads this answer: old app versions, jobs, exports? |
   | several languages or platforms | where does the same rule stand a second time, and which one leads? |
   | a library others use | what is promised to the outside, and who relies on it? |
   | old and new versions side by side | on purpose, or left over? Which one stays? |
   | no order you can see (first visit) | how is it started and tested, and what are its ten main parts? Write these into the map's index first |
4. **Look at two things yourself:** the entry point, and every "nothing does this yet". A cheap helper finds places well and misses things quietly; a wrong "nothing" makes a second way. Search once more with other words, by what the code does.
5. **Stop** when the five have an answer with a place, or when a second search brings the same places again. More reading only costs.
6. **Not in the code?** Go through the whole chat once: what the owner asked for or ruled out and why, what was tried and failed. The rest, what it should do, for whom, what may change: the owner, all questions in one message with your pick. No answer to be had: decide, and mark it as yours in the brief.
7. **Put what was found into the map,** so nobody pays for the search twice.

## 2. Decide what to build on
Take the first that fits. This is your decision, not the helper's.
1. **Use it** as it is.
2. **Extend it:** one more option, and today's callers notice nothing.
3. **Change it:** its shape doesn't fit any more. All callers move in the same job. That makes it large: architecture review.
4. **Add something new:** only when nothing does this kind of thing. Say what was looked at and why it doesn't fit.

A second way beside the first is never a choice. If two exist, the brief says which one stays. Special cases have mostly been thought of in the old code; whoever goes around it loses them.
Two jobs side by side: no question may be open in both. Answer it (a shared signature stands word for word in both briefs), or give it to one of them.

## 3. What every brief holds
1. **What it is for:** who does what with the result. One or two sentences, at the top.
2. **The owner's words,** quoted. Your own additions are marked as yours.
3. **Where to start:** folder, branch, the commit that must be there. What is running, who else works beside it, on which files.
4. **What is there and what to build on:** names with places, one line on what each does, the choice from part 2 and why. A short list, no pasted code. Then: "Search for more before you write something new; this list may not be complete."
5. **What to read,** in order, and which source wins. "Where this brief or a document differs from the code about what exists, the code is right. Tell me."
6. **The order:** one theme; what must be true at the end, not how to get there. Exact where you have decided (names, values, words on the screen, what stays the same). Steps only where their order matters: moving data, a release, driving a device. Large work is cut beforehand; inside a job, a point after each part where it can stop.
7. **What must stay as it is,** and what isn't theirs. Hold each "always" and "never" of yours against this list: does one break the other?
8. **Done** = something that passes or fails, and the command or screen that shows it.
9. **If it doesn't work out:** "Something is missing or in the way: do the rest, and say what you left and why. A result that follows this brief but is wrong for the user goes in the first line of your report. If it would do lasting harm, stop there."
10. **The report:** for someone who saw none of the work. Its first line; what changed; what was assumed, failed or not tried. Say how long: a lookup a few lines, research, reviews and judgements in full, never raw logs. Tell it: "What you found and leave out is lost."

**How to write it.** Plain, direct sentences: "Keep the old column." Not "if you touch the table, then …", not "never … without …". The purpose stands at the top, not behind every order. No capitals for weight. "Never" only for what has no exception. A number is taken as a quota: say limit or guess.
One word for one thing. Nothing from this chat that the helper can't see, and no history of earlier jobs. Leave out what its own files say; where they aren't loaded, name them as the first thing to read.
Over 1,100 words: something belongs in a file, or in a second job.

**A wrong start would be dear** (a shared part, stored data, a new kind of helper)? "Look at the places first. Before you change anything, send me ten lines: what you will build on, what you will change, what this brief doesn't answer." Not for small jobs: it costs a round.

## Architecture reviewer
- The map's entry with **every** way in use, their callers, and the next features the owner has planned for it.
- "List the special cases each way handles. The one way covers them all, or you say which is dropped and why."
- "Give the few functions, components or types callers need, with their signatures. Show it on three real callers, the most awkward one among them, and on the planned feature. A caller mustn't need to know what happens inside."
- "Prefer the best of today's ways, extended. Name what goes out: files, tests, docs, old data paths."
- "What only looks the same and should stay apart?" Two things that change for different reasons stay two.
- "Which tests and screens hold today's behaviour, and where is none although it matters?"
- "Cut it into steps that can each be merged: shared part, callers in groups, removal."
- A plan holds decisions: files, names, signatures, values, the check that proves each step. No code. What isn't sure is marked as open, not guessed: a wrong detail is carried into everything after it.
- Done = a builder who never saw this chat can start; the owner gets shape, cost and risk in plain words.

## Builder
- **Cases, each with the right result,** as a table: situation, what must come out. This is the part that pays most. Go through these six and write down what applies:
  - every other way in, and everybody else who reads what changes;
  - two of the rules at the same time;
  - a value that is empty, unknown, or older than this change;
  - late, twice, cancelled, interrupted, failing halfway, two devices or windows;
  - what leaves the product: who may see it, before and now;
  - the special cases the old way handles.
- On a strong model add: "Then name a case that isn't in this list, and try it." Not on a middle one: there the list has to come from you.
- "Before any code, open the entry point and its callers. If there is a better place, or if it doesn't fit, say so in your report's first line and take the smallest step that keeps one way."
- "The smallest change that does all of this. Anything else that would help: suggest it, don't do it."
- "The report names what you built on, and for everything new what you looked at and why it didn't fit."
- Beside others: who owns what lies between the parts (one queue, one format, one rule)?
- Moving code: say whether old findings in it are to be repaired.

## The same change in many places
- Do the first one yourself. Before and after, exact, are the order; if you can't write them down, no helper can apply them evenly.
- Batches by folder, no file in two of them. A small model if it is pure form, a middle one as soon as a place needs judgement.
- "Leave alone and list: every place this pattern doesn't fit."
- Done = a search for the old form over the whole project finds nothing but that list, and the check passes. Read the list, not every change.

## Repairer
- **A way to see it fail,** which you have run: a command, a test, or taps with what comes out and what should. This is worth more than the place; give both.
- "Repair it where the cause is, in the shared part. A guard at one caller is a second way."
- "See each one fail on today's code before you repair it. If it isn't real, say why."
- What the first change was for, and what was right about it and must stay.
- Decide open questions before sending. A repair that needs a new rule needs its cases too.
- "Look for the same cause next to it."

## Reviewer
- **The order the builder got,** whole, and the change. The order can be wrong too. Not the builder's story and not "all tests pass".
- What it promises, as sentences that can be false. What it was told to build on.
- "Look for yourself first, then at my list." At most three places, the most harmful first: what is lost, what gets out, what is counted wrongly. What the builder doubted or decided alone goes here too.
- "Does this do something the project already does? Search by what the code does. Name both places, and the special cases the shared part handles and this doesn't."
- "Report everything that is wrong, also small or unsure, each with how bad and how sure. No style, no repairs, nothing invented to fill the list. Nothing found is a good answer."
- What is decided, with its place: "say where the code breaks it, don't argue with it". Never what to skip or how bad something is.
- A sure way to run something: where, with what, and that the slot is free.

## Flow tester
- **Try the set-up yourself first:** it opens, it runs the new code and the helper can see that it does, the login works, the device or browser is free.
- What was built, for whom, and what is right on the screen. Not the steps.
- In order of importance, with a time limit, and what others have tested already.
- The borders: which devices, which data, what mustn't be touched, and that the owner's screen stays theirs. Ask the owner about scope before the run.
- "At the first miss stop the chain and look where you are." "Say what you didn't get to."

## Screen reviewer
- Finished pictures with what each one shows; no driving of its own if it can be avoided.
- What it should look like: spec, reference picture, and what in the picture doesn't count. What the owner has decided already.
- How to sort: broken, unpolished, only an idea.

## Designer
- The owner's words about the look, whole, also what they liked. No taste words of your own; if you have none from them, ask.
- What they rejected before, and why. What is agreed and stays, what is open.
- What to look at first: today's screen and the parts in use. If something in use is wanted, name the exact file.
- For whom, with which real content, at which size.
- First round small: rough directions, not finished ones.

## Researcher and explorer
- One question, and what will be decided with the answer.
- Where to begin, what is known or ruled out, and what the helper next door is looking at.
- The form of the answer: places with lines, a table, a verdict.
- Several side by side: each another angle (where it is written, where it is read, its history, what the tests promise), not another folder. You put the answers together yourself.
- "Proof for every claim; say what you didn't check, and where you searched for what you didn't find." If a check is the point, ask to see it.
- Don't tell what you expect to hear.

## For which model?
Its maker's row in [MODELS.md](MODELS.md) says what changes in the brief. Another tool or maker may not load the project's rules, and never the role's file: name both as the first thing to read.

## Before you send
1. Would somebody who knows nothing of this chat know where to start and what is true there now?
2. Do I name what it builds on, with the place, and why that and not something new? Did I look myself?
3. Which cases are missing, and does each one say what is right?
4. Can "done" fail, and have I seen what I say is running?
5. Which "always" or "never" breaks something on the "must stay" list?
6. Which words are the owner's, which are mine, and do they know what I left out?

You can't judge your own brief well: what seems said often isn't. If it is dear, use the ten lines from part 3.

## When it comes back
1. First line: did the order hold? Then what it was built on. Something new without a reason goes back.
2. A report is a claim: look at the commit and at one proof yourself. "Done" without a run is "not checked".
3. Findings: you decide which are repaired, not the reviewer and not the builder.
4. The entry in `CODEMAP.md` changes in the same commit; the old way goes out with its tests and docs.

## Two examples
**A builder** (invented: the lending desk of a town library)
```
WHAT FOR. Readers forget to bring books back and pay fines. They get a reminder the evening before. The desk staff will use this from Monday.
OWNER: "One message, not one per book. And not if they already renewed it." Mine: the hour, 18:00.
START. Branch reminders, from main at 4c1e or later. The server runs with `make dev`. Somebody else is changing the fines page (web/fines); stay out of it.
BUILD ON. `sendNotice(reader, text)` in server/notices.py: sends by mail or text message as the reader chose, and drops a double. Five callers. Extend it with a kind
  "due"; don't write a second sender. `dueOn(loan)` in server/loans.py: the date with holidays counted in. The export has its own date sum: that one goes later, not now.
  Search for more before you write something new. Where this brief differs from the code about what exists, the code is right; tell me.
TASK. Every day at 18:00 each reader with something due tomorrow gets one message that lists it.
  | Case | Right result |
  | three books due tomorrow | one message, three titles |
  | renewed at 17:59 | not listed; nothing left to list: no message |
  | tomorrow is a holiday | nothing today: dueOn gives the next open day |
  | the job runs twice | one message |
  | reader has no address | nothing sent, one line in the log |
  | a loan from before 2019 without a date | left out, counted in the log |
STAYS. The five callers and their texts. Who can see which loans. The smallest change that does all of this; suggest the rest.
DONE. `make test` passes as before. `make due-today DAY=...` prints the messages for the sample readers: run it once per row and paste what came out.
IF NOT. Something missing or in the way: do the rest, say what you left. Follows this brief but wrong for a reader: first line of your report. Would really send to someone: stop.
REPORT. That first line, if any. What you built on, what is new and why. What changed, with places. What you assumed or didn't try. Under 40 lines.
```
**A reviewer** of that change
```
WHAT FOR. This goes to 9,000 readers on Monday. I decide with your list what is repaired first.
MATERIAL. The order the builder got: notes/reminders-brief.md, whole; it may be wrong too. The change: git diff 4c1e...reminders. Decided: one message a day (docs/decisions/12). Say where the code breaks it.
PROMISES. No reader gets two messages for one day. Nobody is told about another reader's loan. A renewed book isn't listed. The five old notices are sent as before.
TASK. Find where one of these is false, or something else is. Look for yourself first. Then at my list: the job stopping halfway and starting again; families who share one address; the builder wasn't sure about loans without a date.
  Does this do something the project already does? Search by what it does, and name both places.
RUN. `make dev` and `make due-today DAY=...` are free for you, on sample data. Your scripts go in /tmp/review; the checkout stays as it is.
REPORT. Everything that is wrong, also small or unsure: what happens in order, the place, how bad, how sure, what you ran. No style, no repairs. Nothing found is a good answer. Last: what you didn't look at.
```
