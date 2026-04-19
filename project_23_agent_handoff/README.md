# Project 23 — Agent Handoff Pattern

**Track 7 — Multi-Agent Systems**

## What you learn
- What agent handoff means vs supervisor pattern
- How to pass full state between agents mid-workflow
- When to use handoff vs supervisor

## How to run
```
python -m project_23_agent_handoff.handoff
```

## Handoff flow
1. Data Agent analyzes headcount data
2. Passes full context to Narrative Agent
3. Narrative Agent writes executive summary
4. User receives finished narrative
