# The shape of a finding

The same in every project, so that any agent can pick one and work on it.

```
### <AREA>-<n>. <One sentence that somebody understands who doesn't know the code>
From the finder
- Where: file:line (more, if it takes several)
- What happens: the events in order, with input or state
- Breaks: which promise
- Seen in: the 1 to 5 lines that show it
From the checker
- Verdict: confirmed (tried | read) | partly: <what is true> | refuted: <the line that prevents it> | open: <what is missing>
- Weight: serious | medium | small | taste
- Reach: today | after <event> | nobody gets there
- Smallest repair: <what, where>; size: minutes | hours | a sitting
- Done when: <the test or the thing to see that shows it is gone>
```

**Weight:** *serious:* harms a user, their data or their money in what runs today. *Medium:* will do so with something already planned. *Small:* wrong, hardly anybody notices. *Taste:* nothing is wrong.

**The file for the project:** on top a table (id, sentence, verdict, weight, reach, size), worst first; then the findings. Refuted ones stay as one line each, so nobody reports them again. Whoever repairs one takes its id into the commit message and deletes it from the file; git keeps it.
