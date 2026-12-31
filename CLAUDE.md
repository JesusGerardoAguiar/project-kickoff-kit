# Project kickoff kit

This repo is the starting point for a new client project. Fork it (or use it as a template), then run the kickoff.

## Start a project

1. Fill in the project facts: copy `templates/project-memory.md` over this section of `CLAUDE.md`.
2. Ask Claude: "Run the project kickoff." The `project-kickoff` skill collects the inputs and runs the other skills in order.

## Skills (in `.agents/skills/`; `.claude/skills` is a symlink to it)

| Skill | Output |
|---|---|
| project-kickoff | Runs the steps below in order |
| project-actor-catalog | `docs/actors.md` or a Claude Doc |
| estimate-check | `docs/estimate/estimate-check.md` or a Claude Doc |
| c4-figjam-diagrams | FigJam board + `docs/c4/*.mmd` |
| adr-records | `docs/architecture/NNNN-*.md` + index |
| architecture-brief | `docs/briefs/*.md` or a Claude Doc |
| partner-question-reply | `docs/partners/*.md` or a Claude Doc |

## Rules

- Standards are in `standards/`: STE writing, estimating rules, DevOps standard (`standards/devops.md`), C4 and ownership.
- Hours are sold: never cut a line; move hours and flag both lines.
- ADRs start as Proposed.
- Ask before changing anything the client or a partner reads.
