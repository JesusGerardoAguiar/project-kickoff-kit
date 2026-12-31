---
name: adr-records
description: Write and maintain architecture decision records (ADRs) in the LADR/Nygard format and ASD-STE100, kept in the repo under docs/architecture with an index. New records start as Proposed.
---

# Architecture decision records

One ADR records one architecture decision and its reason. The format comes from Michael Nygard, as described in https://github.com/peter-evans/lightweight-architecture-decision-records.

## 1. Where the records live

- In the project repo, folder `docs/architecture/`. One Markdown file for each record: `NNNN-short-title.md` (for example `0002-use-the-pim-as-product-source-of-truth.md`).
- `docs/architecture/README.md` is the index: `No. | Title | Status`.
- In a Claude project without repo access, write the drafts in the project files and push them later with a PR.

## 2. Record 1 is the format

Start each project with `0001-record-architecture-decisions.md` from `templates/adr-0001-record-architecture-decisions.md`. Change only the project name and the date.

## 3. The sections of each record

```
# N. Title in the imperative (Use X for Y)

Date: YYYY-MM-DD

Updated: YYYY-MM-DD (what changed, refer to record M)   <- only when updated

## Status

Proposed

## Context

## Decision

## Consequences
```

- **Context**: the facts and forces. Name the sources (meeting, POC, client contact) and the date.
- **Decision**: what the team does. Use numbered steps for a flow. Refer to other records as "record N".
- **Consequences**: what becomes easier, what becomes harder, what the client must do, and the open items.

## 4. Status

The status is one of: Proposed, Accepted, Deprecated, Superseded.
- Every new record is **Proposed**. Change to Accepted only when the person says the decision is confirmed.
- To replace a record, do not delete it. Set its status to "Superseded by record N" and add the link. Add "Supersedes record M" to the new record.
- A small change to a record that is still Proposed: update it in place and add an `Updated:` line.
- Do not reuse a number. If a number is taken in another branch or PR, skip it and note it in the index.

## 5. Writing rules (ASD-STE100)

- Sentences of 20 words or less. Active voice.
- One fact or one instruction in each sentence.
- One word for one thing. Use the names from the actor catalog.
- Product and system names are technical names. Use them as they are.
- When a decision is not made, say so: "The client has not decided this yet."

## 6. When to write a record

Write a record when a choice is hard to change later, affects more than one team, or a person will ask "why" later. Examples: source of truth for data, sync model, integration platform, hosting and routing, environments, release strategy, what an outside team owns.

Do not write a record for a choice that the person says is not confirmed yet, unless they ask for a draft.

## 7. Process

1. Read the existing records and the index first.
2. Write the new or changed records on a branch. Update the index.
3. Open a PR. The team reviews the record in the PR.
4. If the C4 diagrams or the brief must change because of the record, say which ones.
5. When you share records with a partner, share only the records that apply to them. Ask the person which ones.

## 8. Reply

Give the PR link, the records you added or changed (number and title), and the open items in them.
