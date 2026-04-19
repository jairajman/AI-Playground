# Project 18 — LangGraph

**Theme: Add branching workflows when a linear loop is no longer enough.**

## What you learn
- What LangGraph adds over LangChain
- How to define nodes and edges in a graph
- When LangGraph is worth the added complexity

## How to run
```
python -m project_18_langgraph.graph
```

## Graph nodes
| Node | Purpose |
|------|---------|
| classify_intent | Routes question to headcount or salary branch |
| headcount_tools | Tools for headcount questions |
| salary_tools | Tools for salary questions |
| human_review | Approval checkpoint |
| compose_answer | Final narrative |
