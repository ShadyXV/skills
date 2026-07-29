# Orchestration patterns

Four shapes that cover most real jobs. Each shows the track cut, the model per track,
and at least one brief written out in full. Read the one that matches; ignore the rest.

---

## 1. Feature build — plan once, fan out, review

**Shape:** Opus plans → Sonnet builds 2–4 disjoint tracks in parallel → you integrate
→ Opus reviews.

**Job:** add rate limiting to a public API.

**Track cut** (file-disjoint, each independently verifiable):

| Track            | Model  | Owns                                        | Done when                          |
| ---------------- | ------ | ------------------------------------------- | ---------------------------------- |
| A — core limiter | Sonnet | `src/ratelimit/*` (new)                     | unit tests for the token bucket pass |
| B — middleware   | Sonnet | `src/middleware/rateLimit.ts`, route wiring | integration test returns 429        |
| C — config + docs| Sonnet | `config/limits.ts`, `docs/api/limits.md`    | config loads, docs describe the real defaults |

Track B depends on A's interface — so **do not** dispatch B blind. Either freeze the
interface in the plan and put it in both briefs (preferred, keeps them parallel), or
run A first. Freezing the interface is almost always cheaper than serialising.

**Brief for track B:**

```markdown
## Goal
Every route under /api/v1 rejects over-limit requests with 429 and a Retry-After header.

## Context you need
- Track A is building the limiter in parallel. Its interface is FROZEN — code against
  it, do not modify it, do not wait for it:
    `check(key: string, cost = 1): Promise<{ ok: boolean; retryAfterMs: number }>`
    exported from `src/ratelimit/index.ts`
- Routes are registered in `src/routes/index.ts:40-120`, all through `registerRoute()`.
- We already decided: limit by API key, falling back to IP for unauthenticated routes.
  Do not add per-user limiting — that was considered and rejected for this pass.
- Existing error envelope shape: `src/http/errors.ts:12`. Match it exactly.

## Scope
May edit: src/middleware/rateLimit.ts (new), src/routes/index.ts
May read:  src/ratelimit/index.ts, src/http/errors.ts, test/integration/api.test.ts
Out of scope: the limiter internals, config defaults, docs. Other agents own those.

## Approach
Wrap registerRoute() so the middleware applies to every v1 route by default, with an
opt-out flag for /health. Do not add the middleware route-by-route.

## Done when
- `npm test -- test/integration/api.test.ts` passes with a new case asserting 429 +
  Retry-After after N+1 requests
- /health is never limited

## Return — exactly this format, nothing else
STATUS: done | partial | blocked
CHANGED: file:line, one line per change
DECISIONS: the opt-out mechanism you chose, one sentence; any other judgment calls
FLAGS: anything in the routing layer that surprised you; "none" if none
VERIFIED: exact command run and its result
No file contents. No narration.
```

Then: run the full suite yourself, read `git diff`, and send an Opus reviewer the
requirements plus the diff — not the briefs.

---

## 2. Bug hunt — parallel hypotheses, cheap to be wrong

**Shape:** Opus forms hypotheses → one Sonnet agent investigates each, read-only → you
pick the survivor → fix it yourself or in one track.

Investigation agents are **read-only**. Do not let a hypothesis agent also fix the bug:
it becomes invested in its own hypothesis, and you get a fix for the wrong cause.

**Job:** intermittent 500s on checkout, only in production.

| Agent | Model  | Hypothesis                                    |
| ----- | ------ | --------------------------------------------- |
| 1     | Sonnet | Connection pool exhaustion under concurrency  |
| 2     | Sonnet | Stale cache entry after the pricing deploy    |
| 3     | Sonnet | Upstream payment provider timeout not handled |

Each brief ends with the same instruction, which is what makes the pattern work:

```markdown
## Return — exactly this format, nothing else
STATUS: done
FOUND: VERDICT: SUPPORTED / REFUTED / INCONCLUSIVE — then the specific evidence,
       file:line or log line. If REFUTED, say what rules it out.
FLAGS: anything unrelated to the hypothesis that looked wrong; "none" if none
Default to REFUTED when the evidence is ambiguous. Do not argue for the hypothesis.
```

Without that last line every agent comes back "possible", and you've bought nothing.
Two agents returning REFUTED is a real result — it's most of the search space closed.

If all three are refuted, that's information: the cause is somewhere you didn't look.
Re-form hypotheses; don't re-run the same three.

---

## 3. Wide mechanical refactor — Haiku or Sonnet, many small tracks

**Shape:** you specify the transform exactly and prove it on one file → batch the rest
across cheap agents → verify with a command, not by reading.

**Job:** migrate 60 files from `logger.info(msg, ctx)` to `log.info({ ...ctx }, msg)`.

1. **Do the first file yourself.** The exact before/after is the specification. If you
   can't write it precisely, no agent can apply it consistently.
2. **Batch by directory** — 10–15 files per agent is a sane default, tune to taste —
   file sets strictly disjoint.
3. Tier: **cheapest (Haiku)** if the transform is purely syntactic; **mid (Sonnet)** the moment
   judgment is involved (call sites where `ctx` is built inline, or the message is a
   template literal).
4. Include the worked example verbatim in every brief:

```markdown
## Approach
Apply exactly this transform. Example, from src/checkout/pay.ts:44:

  before: logger.info("payment captured", { orderId, amount })
  after:  log.info({ orderId, amount }, "payment captured")

Import: `import { log } from "src/log"` — replace the old logger import entirely.

Cases NOT covered by this transform (leave untouched, list them in your return):
- calls where the second argument is not an object literal
- logger.child(...) call sites

## Done when
`npx tsc --noEmit` is clean and `rg "logger\.(info|warn|error)" <your files>` returns nothing.
```

5. **Verify with the command across the whole repo**, not by reading 60 diffs. Then
   read only the files that landed in the "not covered" lists.

Cheap models are fine here precisely because verification is mechanical. That's the
trade: the more exact the check, the cheaper the model can be.

---

## 4. Research sweep — breadth in, conclusions out

**Shape:** Sonnet agents each take one angle → you synthesise. No implementation.

The whole risk is context flooding. Bound every return:

```markdown
## Return
Maximum 300 words. Conclusions with file:line citations.
No file contents, no code blocks over 10 lines, no narration of what you searched.
If you found nothing, say "nothing found" and stop.
```

Give each agent a genuinely different **angle**, not a different folder — different
folders find the same thing three times:

- by data flow — "trace where a Subscription is mutated between webhook and DB"
- by entity — "every place `trial_ends_at` is read or written"
- by history — "what did `git log -S trial_ends_at` change in the last 6 months, and why"
- by contract — "what do the tests assert about trial expiry"

Then synthesise **yourself**. Do not dispatch a synthesis agent over other agents'
summaries — synthesis is a judgment call, and the orchestrator's one rule is that
judgment never gets delegated. (It would also sit three lossy hops from the code,
where the citations are the only thing left worth trusting.)

---

## Choosing between them

| The job is…                             | Pattern |
| --------------------------------------- | ------- |
| Known outcome, separable parts          | 1 — feature build |
| Unknown cause, several suspects         | 2 — bug hunt |
| Known transform, many sites             | 3 — refactor |
| Unknown territory, no code to write yet | 4 — research sweep |

Most real work is 4 → 1 → review. Run them as separate turns with the user in between,
not as one giant automated chain: the value of orchestrating is that you stay in the
loop at every seam.
