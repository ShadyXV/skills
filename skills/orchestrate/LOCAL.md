# One person's set-up

Claude Code on a Mac, with the T3 app and a private repository of shared rules ("the standards"). It adds to [SKILL.md](SKILL.md) and wins over it. If it isn't yours, skip it; your own additions belong in your global
CLAUDE.md or AGENTS.md under "Agents", where an update of this skill doesn't overwrite them.

## Models
- Agent files are in `~/.claude/agents/` and carry the defaults. Pass `model` and `effort` on every call: this is the owner's standing instruction.
- Haiku, Sonnet and Opus run at `medium` or `high`; `xhigh` and `max` only on the owner's word. Fable only when the owner asks for it by name. Gemini: at most two, one after the other.
- When a chat turns into orchestrating, ask the owner for `/effort high`.
- One role more: Blender (`blender-worker`), Opus high; Sonnet high for re-runs of finished scripts.

## Cache time
| Role | Cache time |
|---|---|
| `flow-tester`, `blender-worker` | **1 h** |
| `implementer` that waits for long builds again and again, `ui-reviewer` that drives a device | 1 h |
| everybody else | 5 min |

- One hour costs 2x instead of 1.25x for everything new, so it pays only for an agent that waits over 5 minutes several times. With the Agent tool it is 5 minutes, unless the agent file says `experimental: cacheTtl: 1h`.
- **T3 (`delegate_task`)** loads no agent files and gives everybody one hour, so the brief says: "Read `~/.claude/agents/<role>.md` first, its rules are yours", and for a 5-minute agent in a worktree of its own, as its first step:
  `mkdir -p .claude && [ ! -e .claude/settings.local.json ] && printf '{"promptCacheTtl":"5m"}\n' > .claude/settings.local.json`. Git must ignore that file. Never in a shared checkout.
- At each clean-up round: is the cache time really used (`ephemeral_5m_input_tokens` against `ephemeral_1h_input_tokens` in the transcripts under `~/.claude/projects/`)?

## Read when the work gets there
Paste what a helper needs into its brief.
- `~/.claude/docs/design-previews.md`: before a build spec.
- `~/.claude/docs/testing.md`: device queue, long waits, testers.
- `~/.claude/docs/builds-and-cleanup.md`: before a native build, and for cleaning up.

## The standards
- "A project takes up the standards": the `code-standard` skill. "A lesson": the list is `wip/candidates.md` in the standards. Research results go into their research folder.
- The map's list of parts with more than one way: `node .standards/codemap/codemap.mjs ways`.
