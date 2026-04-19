# Project 21 — Agentic RAG (Self-Correcting Retrieval)

**Track 6 — Retrieval and Knowledge**

## What you learn
- How an agent evaluates its own retrieval quality
- How to build a retry loop when results are insufficient
- Why classic RAG (retrieve-and-answer) is not enough for production

## How to run
```
python -m project_21_agentic_rag.agent
```

## Expected behavior
Agent retrieves → evaluates quality → retries with wider search if needed → answers or admits it cannot.
