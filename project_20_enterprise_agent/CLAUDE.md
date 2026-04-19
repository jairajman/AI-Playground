# Project 20 — Hybrid Agent (RAG + Governed Tools)

## Track 6 — Retrieval and Knowledge

## What this project teaches
- How to give one agent both retrieval and computation tools
- How LLM decides which type of tool to use
- How to prevent LLM from using RAG for numbers
- How SKILL.md enforces the RAG vs tool boundary

## What is in this folder
- agent.py — agent with both retrieval tool and governed tools

## SKILL.md tool selection rules (critical)
- For NUMBERS (headcount, salary, budget): ALWAYS use governed tool. NEVER use RAG.
- For POLICY or PROCEDURE or NARRATIVE: use document retrieval.
- If question needs BOTH: call governed tool first, then retrieval. Never infer numbers from policy.

## What comes next
Project 21 adds self-correcting retrieval (agentic RAG)
