# Project 24 — LangGraph Multi-Agent Orchestration

**Track 7 — Multi-Agent Systems**

## What you learn
- How LangGraph coordinates multiple specialist agents
- How parallel agent execution works in a graph
- How to add and remove agents without touching existing ones

## How to run
```
python -m project_24_langgraph_multi_agent.graph
```

## Graph nodes
| Node | Purpose |
|------|---------|
| intent_classifier | Routes to correct specialist(s) |
| headcount_agent | Headcount analysis |
| salary_agent | Salary analysis |
| document_agent | Policy document retrieval |
| synthesis_agent | Combines all agent results |
| human_review | Approval checkpoint |
