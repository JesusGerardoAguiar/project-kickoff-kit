---
name: architecture-brief
description: Write an architecture brief for a client or partner team in ASD-STE100, keyed to the C4 diagrams, with requirement IDs per team and a numbered open-item list.
---

# Architecture brief

Use this skill when a client team or a partner (for example an integration vendor) must understand the architecture, build a part of it, or approve it. The brief explains the vision, walks through the C4 levels, and lists what the other team must do as numbered requirements.

## 1. Inputs

- The C4 diagrams and their board link (`c4-figjam-diagrams`).
- The ADRs (`adr-records`) and the actor catalog (`project-actor-catalog`).
- POC results, meeting notes, and the ownership split (who owns each system).
- The audience: who reads it, and what they must do after they read it.

## 2. Structure

Title: `<Product> Architecture Brief: <topic>`. Byline with date and author.

1. **Purpose and how to read this brief**: readers, a table `Brief section | Diagram | What it shows`, the color and line legend, a note that the brief uses STE, and the status of the ADRs.
2. **Architecture vision**: 3 to 7 principles, each with its ADR number. A table `Data | Source of truth | Copy on the site | How the copy gets there`. An ownership table `Owner | Owns | Does`. The main flows at a glance.
3. **Level 1: system context**: what the diagram shows, in short paragraphs.
4. **Level 2: containers**: each container and why it exists.
5. **One section for each L3 flow**: the flow step by step (numbered), why each safety part exists (queue, retry, DLQ), the fallback, and what the POC proved.
6. **What <team> must do**: one subsection for each process or part. Each requirement has an ID and one row: `ID | Requirement`. Then "Requirements for all processes" and "What we give <team>".
7. **Open items**: `ID | Item | Owner | Needed by`. Use the project's O-n numbers.
8. **References and terms**: links to the board, the ADRs, the POCs, and a glossary.

## 3. Requirement IDs

- Use a 2-letter prefix for the team and process, then a 2-digit number: `IL-01` (integration leads), `IP-03` (integration product sync), `IA-02` (all integration processes).
- Write each requirement as one testable instruction: "Send a 2xx response only after the CRM accepts the lead."
- Do not reuse an ID. If a requirement is removed, mark it "Removed".
- Tell the reader to use the IDs in estimates, tickets and test results.

## 4. Writing rules (ASD-STE100)

- Sentences of 20 words or less, active voice, one fact in each sentence.
- One word for one thing, with the names from the actor catalog and the diagrams.
- Say which owner does each step. Say clearly what is not decided.

## 5. Keep it current

- When an ADR or a diagram changes, update the brief and every requirement that it touches.
- Read the doc again before you edit, because the client and partners can comment.
- If a copy of the brief is on the FigJam board, tell the person which board sections are now out of date. Ask before you change the board.

## 6. Reply

Give the doc link, the number of requirements for each prefix, and the open items that need an answer before the other team can start.
