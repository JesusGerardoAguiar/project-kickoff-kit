# Project kickoff kit

A personal, reusable kit by Jesus Aguiar for starting client projects the same way every time, in Claude projects, Claude Code and Cursor.

It gives you seven agent skills, shared standards, and empty templates for each kickoff output. Use it for web projects or adapt it to other kinds of software work.

## Use it for a new project

1. Click **Use this template** (or fork) and name the repo after the project.
2. Open it in Cursor or Claude Code. The skills live in `.agents/skills/`, the open Agent Skills folder that Cursor and other agents read. `.claude/skills` is a symlink to the same folder, so Claude Code finds them too.
3. Fill in `CLAUDE.md` from `templates/project-memory.md`.
4. Add your team's DevOps standard to [`standards/devops.md`](standards/devops.md), or skip it and let the agent estimate those tasks as assumptions.
5. Ask: "Run the project kickoff." Give it the statement of work (SOW), the timeline and the discovery notes.

For Claude projects on claude.ai, run `bash scripts/install-skills.sh zip` and upload each zip under Settings > Capabilities > Skills. To have the skills in every local project, run `bash scripts/install-skills.sh personal`. That command replaces any personal skills with the same names.

## Skills

| Skill | Use it to |
|---|---|
| [project-kickoff](.agents/skills/project-kickoff/SKILL.md) | Collect the inputs, set up project memory, and run the other skills in order. |
| [project-actor-catalog](.agents/skills/project-actor-catalog/SKILL.md) | List every person, team and system that touches the product. Feeds the diagrams. |
| [estimate-check](.agents/skills/estimate-check/SKILL.md) | Split agreed SOW hours across design, development, QA and DevOps; check against your team's DevOps standard; flag moved hours. |
| [c4-figjam-diagrams](.agents/skills/c4-figjam-diagrams/SKILL.md) | Draw C4 L1/L2/L3 on FigJam with standard colors and owner marking. Needs a Figma connector. |
| [adr-records](.agents/skills/adr-records/SKILL.md) | Write architecture decision records (Nygard/LADR, simplified technical English) in `docs/architecture/`, starting as Proposed. |
| [architecture-brief](.agents/skills/architecture-brief/SKILL.md) | Brief a client or partner team, with requirement IDs and open items. |
| [partner-question-reply](.agents/skills/partner-question-reply/SKILL.md) | Answer a partner's question list as Confirmed, Corrected or Open. |

## Layout

```
.agents/skills/      the skills (source of truth, tool-agnostic)
.claude/skills       symlink to .agents/skills for Claude Code
standards/           technical writing, estimating rules, DevOps standard, C4 and ownership
templates/           empty outputs: estimate, brief, ADR 0001 + index, actor catalog, partner reply, project memory
docs/architecture/   ADRs (filled per project)
docs/c4/             Mermaid sources for the diagrams
docs/estimate/       estimate check
docs/briefs/         architecture briefs
docs/partners/       partner replies
scripts/             install-skills.sh
```

## Change a skill

Change it here, open a pull request, then run `install-skills.sh` again (and upload the new zip to claude.ai). Projects created from this kit can pull the change from this repo.

## Author

Jesus Aguiar ([JesusGerardoAguiar](https://github.com/JesusGerardoAguiar/))
