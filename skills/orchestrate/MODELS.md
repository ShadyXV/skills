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
- The session itself runs on a middle model: leave plan and review to strong helpers. Merging and deciding stay with the session, which alone has seen all parts.
- The header of the files in `roles/` is for Claude Code: `model` there is the Claude name for the level. Everybody else goes by the table in [SKILL.md](SKILL.md), "Helpers", and reads the text below the header.

## What changes in the brief
From the makers' guides and some studies, read in December 2026; only what is marked "seen" was tried with this skill.

| Model | What changes in the brief |
|---|---|
| Opus | Don't ask it to check again and again: "Run the tests for what you changed, once." Say what it may do without asking, and pass on another agent's warning as a guess, not as a rule. It uses its room up most often (seen): stopping points |
| Sonnet | Every order as a direct sentence, and to how many places it applies ("on all five screens"). All cases listed by you |
| Haiku | One question, exact places, the form of the answer. "Not found" is no proof (seen) |
| Fable | Does more than asked, and takes "never" without exception. "You own this code and its design" makes it merge doubled code, even against a limit on scope |
| GPT | Clean out clashing rules: it stops at them. Say when it may go on without asking. The result, not the steps |
| Gemini | Much material: material first, task last. Exact files and what to leave alone. A command to check with. Finds, but doesn't rate (seen) |

**"Name a case that isn't in this list"** (measured by others, once): Opus 5 and GPT-5.6 Sol found more; Sonnet 5 found less and did its real job worse. Hence only for strong models.
