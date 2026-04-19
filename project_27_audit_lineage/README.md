# Project 27 — Tool Call Audit and Lineage

**Track 8 — Evaluation and Governance**

## What you learn
- How to log every tool call for regulatory audit
- How to validate that every number in the answer came from a tool
- Why lineage tracking is required for banking AI

## How to run
```
python -m project_27_audit_lineage.agent
```

## Outputs
- `audit_log.jsonl` — append-only audit trail for every tool call
- Lineage validation report: all numbers matched or LINEAGE FAILURE
