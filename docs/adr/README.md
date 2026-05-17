# Architecture Decision Records

One file per decision. Append-only — to change a decision, write a new ADR that supersedes the old one and update the old one's status.

## Naming

`NNNN-short-slug.md`, zero-padded, monotonically increasing. Example: `0007-prometheus-remote-write-to-amp.md`.

## Template (Nygard)

```markdown
# NNNN. Title

Date: YYYY-MM-DD
Status: Proposed | Accepted | Deprecated | Superseded by [NNNN](NNNN-...md)

## Context
What problem are we facing? What constraints apply?

## Decision
What did we decide? Be specific.

## Consequences
What changes because of this? Both good and bad.
```
