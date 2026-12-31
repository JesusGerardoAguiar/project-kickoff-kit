---
name: project-kickoff
description: Start a new client project with a consistent, reusable process. Collect the SOW, timeline and contacts, set up project memory, then run the actor catalog, estimate check, C4 diagrams, ADRs and brief skills in order.
---

# Project kickoff

Use this skill on the first day of a new project, in a Claude project or in a repo opened in Claude Code or Cursor. The skill makes one standard set of kickoff outputs. Each output has its own skill. This skill gives the order and the shared rules.

## 1. Collect the inputs

Ask for the inputs that are missing. Do not start an output before you have its inputs.

| Input | Used by | Typical source |
|---|---|---|
| SOW or estimate with the hour buckets | estimate-check | Drive folder, PDF, Google Sheet |
| Timeline or launch plan | estimate-check, architecture-brief | Google Slides, PMO sheet |
| Discovery notes and kickoff notes | all | Meeting notes, Notion, Jira |
| Client and partner contacts, with roles | actor catalog, brief | Kickoff call |
| Current site and target platform | actor catalog, C4 | Live site, scoping packet |
| Team standards (for example your team's DevOps standard) | estimate-check | Team docs, issue tracker, `standards/devops.md` |
| FigJam board for diagrams | c4-figjam-diagrams | Figma |
| Repo for ADRs | adr-records | GitHub |

Read every source before you write. Record the source of each fact. If two sources do not agree, write both values and add an open item.

## 2. Set up project memory

In a Claude project, write one memory file for the project facts. In a repo, fill in `CLAUDE.md` from `templates/project-memory.md`. Record:
- Client, product, target platform, and what is out of scope.
- Links: SOW, timeline, board, repo, docs.
- The people and their roles. Who owns each system (our team, the client, a partner).
- The decisions that are already made, with the date and the person.
- The working rules of the person you work for (for example "hours are sold, never cut a line").

## 3. Run the outputs in this order

1. **Actor catalog** (`project-actor-catalog`). It names every person, team and system. All later outputs use these names.
2. **Estimate check** (`estimate-check`). It splits the sold hours across design, development, QA and DevOps, and flags the gaps.
3. **C4 diagrams** (`c4-figjam-diagrams`). L1 and L2 first. Mark the owner on each section.
4. **ADRs** (`adr-records`). Record 1 is the format. Then one record for each decision that the discovery made. All records start as Proposed.
5. **Architecture brief** (`architecture-brief`). Only when a client or partner team must build or approve part of the system.
6. **Partner question replies** (`partner-question-reply`). When a partner sends a list of questions.

Do the steps in order, but you can skip a step that the person does not need. Tell the person which steps you skipped.

## 4. Where outputs go

| Output | In a Claude project | In a repo (Claude Code, Cursor) |
|---|---|---|
| Actor catalog | Claude Doc | `docs/actors.md` |
| Estimate check | Claude Doc | `docs/estimate/estimate-check.md` |
| C4 diagrams | FigJam board + `.mmd` source in project files | FigJam board + `docs/c4/*.mmd` |
| ADRs | Markdown in project files, then a PR | `docs/architecture/NNNN-title.md` |
| Brief | Claude Doc | `docs/briefs/<audience>-brief.md` |
| Partner replies | Claude Doc | `docs/partners/<partner>-<date>.md` |

The templates in `templates/` give the structure of each output.

## 5. Shared rules

- Write architecture outputs in ASD-STE100 (Simplified Technical English): sentences of 20 words or less, active voice, one fact in each sentence, one word for one thing. Product names stay as they are.
- Use the same names for actors and systems in all outputs.
- Mark each decision that is not made as an open item (O-1, O-2, ...). Keep one open-item list for the project and reuse the IDs.
- Ask before you create a repo, change a shared board, or change a doc that the client or a partner reads.
- Save each new link and decision to project memory in the same turn.

## 6. Reply

Give one line for each output, with its link. Then list the open items that need the client.
