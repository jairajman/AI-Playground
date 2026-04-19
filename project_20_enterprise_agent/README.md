# Project 20 — Hybrid Agent (RAG + Governed Tools)

**Track 6 — Retrieval and Knowledge**

## What you learn
- How one agent uses both retrieval and computation
- How SKILL.md enforces the boundary between tool types
- How to prevent hallucination by routing correctly

## How to run
```
python -m project_20_enterprise_agent.agent
```

## Test questions
- "How many people in Technology and what does contractor policy say?" → both tools
- "What is average salary in Finance?" → governed tool only
- "What are the attrition guidelines?" → RAG only
