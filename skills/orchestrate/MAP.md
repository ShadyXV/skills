# The map: `CODEMAP.md`

One file in the project's root: which part does what, and what to build on. Whoever plans, briefs, builds or reviews reads its index and one entry. It is plain text and works without any script.

- **Index:** a table, one line per part, ending with a line `---`: short key | the words people use for it | the file to start in | in how many ways the project does it today (`1`, `several`, `?`: nobody looked).
- **Entry,** `### key`, 15 to 45 lines, for a part with several ways or a trap. **Does; Call** (what new code uses, `path#name`); **Files; Rules; Other ways** in use today; **Read by** (who uses what it makes); **Tests; See it; Decided; Went wrong.** Only what is true now: no plans, no history, no line numbers.
- **Reading:** `sed '/^---$/q' CODEMAP.md` for the index, `sed -n '/^### KEY$/,/^### /p' CODEMAP.md` for one entry.
- **None yet:** the five questions in [BRIEFS.md](BRIEFS.md), part 1, take its place; what they bring becomes the first lines. Under about 30 source files a list "What to build on" in CLAUDE.md or AGENTS.md is enough, under about 100 the index.
- **Keeping it true:** whoever makes, moves or replaces something an entry names changes the entry in the same commit. If the two differ, the code wins.
- **Is it true?** Search for every path and name in the entry, and look for new files that no entry names. If the project has a script `codemap.mjs`, it does this: `check`, `ways`, `uses KEY`, `touched BASE`.
