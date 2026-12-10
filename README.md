# Design Career Skills

Portable agent skills that turn a designer's raw work into a portfolio, case studies, and the words around them. The unglamorous half of a design career — capturing the story, structuring it, writing it honestly, aiming it at a role, and pulling it apart before a hiring manager does — encoded as reusable leverage.

Each skill is one portable `SKILL.md` (YAML frontmatter + markdown body) — the format read by Claude Code, Codex, Copilot CLI, and Gemini CLI. Install once; the right skill activates when the task matches.

## Why

Most designers can do the work and can't sell it. The artifact (a case study, a portfolio) is downstream of a harder problem: getting the true story out of the designer's head, proving the numbers without inventing them, and writing in a voice that isn't LLM mush. These skills attack that hard part, not just the "write my case study" surface.

## The lifecycle

| Phase | Skill | What it does |
|---|---|---|
| **Capture** | `case-study-interviewer` | Asks the right questions to pull a case study out of the designer's head |
| | `case-study-extractor` | Mines old decks, files, repos, transcripts into structured case content |
| | `proof-finder` | Surfaces and verifies real metrics; flags anything fabricated |
| | `voice-extractor` | Learns the designer's writing voice from samples, so everything stays consistent |
| **Build** | `case-study-builder` | Structures a single case: problem → approach → decisions → outcome |
| | `portfolio-builder` | Structures the whole portfolio: IA, ordering, what to show and cut |
| **Write** | `case-study-writer` | Drafts the case prose in the designer's voice |
| | `portfolio-writer` | Drafts hero, about, and connective copy |
| **Tailor** | `portfolio-tailor` | Re-selects and reframes the work for a specific role / company / JD |
| **Critique** | `portfolio-auditor` | Reviews against a hiring-manager lens: would they call this person? |

## Principles (shared by every skill)

- **No fabricated metrics.** Every number traces to a source the designer can defend. When a number is missing, say so; never invent one.
- **The designer's voice, not the model's.** Learn it from samples; do not default to LLM register.
- **The story before the prose.** Capture and structure before any sentence gets written.
- **Honest about scope.** Name what is unverified, weak, or missing rather than papering over it.
- **One concrete next action,** never a vague "consider."

## Install

```bash
./install.sh           # symlink every skill into ~/.claude/skills/
./install.sh --copy    # copy instead of symlink
./install.sh --force   # overwrite a same-named skill that isn't ours
SKILLS_DIR=~/.codex/skills ./install.sh   # other agents
```

The installer never deletes a skill it didn't create. If a same-named skill already exists, it skips it with a warning (use `--force` to overwrite).

MIT.

## A task to try

Turn a project recap into a portfolio case study. Find which outcomes have supporting artifacts and which still need evidence.

Open [proof-finder](skills/proof-finder/SKILL.md).
