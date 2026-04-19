# Project 27 — Tool Call Audit and Lineage

## Track 8 — Evaluation and Governance

## What this project teaches
- How to log every tool call with full context
- How to trace any output number back to its data source
- How to build a lineage chain for AI-generated answers
- Why this is required for regulatory AI in banking

## What is in this folder
- audit.py — AuditLogger that writes every tool call to audit_log.jsonl
- lineage.py — LineageValidator that checks every number in the answer against tool results
- agent.py — agent with both audit and lineage wired in

## Lineage rule — enforce strictly
Every number that appears in the final answer MUST come from a tool result.
Any number NOT from a tool = LINEAGE FAILURE = possible hallucination.
Log lineage failures as critical events.

## Audit record includes
- Timestamp, session_id, user question
- Tool called, arguments passed, result returned
- Final answer, numbers extracted, numbers matched
- Human approval status

## What comes next
Project 28 packages all governance layers into enterprise-ready MCP server
