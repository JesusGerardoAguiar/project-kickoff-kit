# 1. Record architecture decisions

Date: YYYY-MM-DD

## Status

Proposed

## Context

The <Product> project has many architecture choices. The team discusses these choices in calls, chat threads and documents. These sources are not in one place. A new team member cannot find the reason for a choice.

## Decision

The team records each architecture choice in this folder. Each record is one Markdown file. The file name has a sequence number and a short title, for example `0002-use-x-as-source-of-truth.md`.

Each record has these sections: Title, Date, Status, Context, Decision, Consequences. This format comes from Michael Nygard, as described in [lightweight-architecture-decision-records](https://github.com/peter-evans/lightweight-architecture-decision-records).

The status is one of these values: Proposed, Accepted, Deprecated, Superseded.

The records use the writing rules of ASD-STE100 (Simplified Technical English):

- Write short sentences. A sentence has a maximum of 20 words.
- Use the active voice.
- Write one fact or one instruction in each sentence.
- Use the same word for the same thing.
- Product names and system names are technical names. You can use them as they are.

The team reviews each record in a pull request. The team changes the status to Accepted after the review.

## Consequences

The reasons for each choice stay with the code.

A new record replaces an old record. The team does not delete the old record. The team changes its status to Superseded and adds a link to the new record.

The team must write a record for each new architecture choice.
