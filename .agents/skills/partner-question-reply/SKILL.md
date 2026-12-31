---
name: partner-question-reply
description: Draft a reply to a client or partner question list, marking each answer Confirmed, Corrected or Open with its source, and leaving blanks only the person can fill. Optionally draft the matching Jira comment.
---

# Partner question reply

Use this skill when a client or partner team sends a list of questions (for example an integration vendor asks about leads, product sync and delivery). The output is a draft reply that the person checks before it goes out.

## 1. Read first

- The questions, with their original numbers. Keep the numbers (1.1, 1.2, 2.1 ...).
- The architecture brief, ADRs, actor catalog, meeting notes and project memory.
- The decisions that the person made after those docs were written.

## 2. Status for each answer

| Status | Meaning |
|---|---|
| **Confirmed** | The docs already answer the question, and nothing changed. Give the answer and the source (ADR N, brief section, requirement ID). |
| **Corrected** | The question assumes something that is wrong or old. Give the correct fact and the source. |
| **Open** | Nobody has decided. Name the owner and link the open item (O-n). Add a new open item if there is none. |

If you are not sure, mark the answer **Open** and add a blank for the person: `[Lead: confirm X]`. Do not guess a decision.

## 3. Structure

1. Short intro: what this reply covers and the date.
2. One section for each question group, in the partner's order. Each answer: `No. | Question (short) | Status | Answer | Source`.
3. Summary: counts of Confirmed, Corrected and Open. List the Open items with owners.
4. Changes this reply makes to our docs (brief, ADRs, open items). Do not change those docs until the person approves the reply.

Write in ASD-STE100. Use the partner's terms in the question, and our terms in the answer, with the mapping when they differ.

## 4. Jira or ticket updates (optional)

If the reply closes or changes a ticket, draft the comment for each ticket: the ticket key, one line with the result, and the link to the reply. Post it only when the person says so.

## 5. Reply

Give the doc link, the counts by status, and the blanks that the person must fill before the reply goes out. Do not send anything to the partner yourself.
