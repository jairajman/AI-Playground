# Project 21 — Agentic RAG (Self-Correcting Retrieval)

## Track 6 — Retrieval and Knowledge

## What this project teaches
- What agentic RAG is vs classic RAG
- How to build a self-evaluation loop
- How to detect when retrieved content is insufficient
- When to expand the search vs give up

## What is in this folder
- retriever.py — retrieval with quality evaluation
- agent.py — agentic loop that retries if retrieval quality is poor

## Self-evaluation loop
1. Retrieve top_k documents
2. Evaluate: are these sufficient to answer the question?
3. If sufficient → compose and return answer
4. If insufficient → expand top_k and retry
5. After max_attempts → return "cannot find sufficient information"

## Key difference from Project 19
Project 19: retrieve and answer — no quality check.
Project 21: retrieve → evaluate → retry if poor → answer.

## What comes next
Project 22 introduces two-agent systems (supervisor + worker)
