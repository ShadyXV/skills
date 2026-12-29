# Changelog

One version for all skills; each has a git tag. How the numbers work: [README.md](README.md), "Versions".

## 2.0.0 (2026-12-29)

**Changed**
- `orchestrate` is a new skill under the old name: a workflow per kind of request, rules for briefs (`BRIEFS.md`), models by level (`MODELS.md`), what a code map is (`MAP.md`), eight helper roles (`roles/`), one person's set-up as an example (`LOCAL.md`).
- `log-learning` is much shorter. The form of an entry is the same; it first asks whether a check could do the job.

**Removed**
- `orchestrate/references/patterns.md`. Its four patterns: feature and research are workflows now, competing guesses for a bug stand under "Bug", the same change in many files under "The same change in many places" in `BRIEFS.md`.
- The fixed answer block of `orchestrate` (`STATUS`, `CHANGED`, `DECISIONS`, `FLAGS`, `VERIFIED`). `BRIEFS.md`, part 3, says what a report holds.

**New**
- `deep-review`, with a table of models by level.
- `checkpoint`.

**Corrected**
- The example in `install.sh --help` named a skill that doesn't exist.

## Before 2.0.0

Not tagged. The last state is commit `e5c7810`: `git-commit`, `log-learning` and the first `orchestrate`.
