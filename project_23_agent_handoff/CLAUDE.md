# Project 23 — Agent Handoff Pattern

## Track 7 — Multi-Agent Systems

## What this project teaches
- What agent handoff means architecturally
- How to pass full state between agents mid-workflow
- When handoff is better than supervisor pattern
- How to preserve conversation context across agents

## What is in this folder
- data_agent.py — pulls and analyzes data using tools
- narrative_agent.py — receives data context, writes executive summary
- handoff.py — state passing mechanism between agents

## Handoff scenario
User: "Analyze headcount and draft an executive summary."
1. Data Agent: pulls all data using tools, reaches narrative-writing stage
2. Handoff: passes {data, analysis, context} to Narrative Agent
3. Narrative Agent: receives full context, writes summary
4. Returns final answer to user

## Key distinction from supervisor pattern
Supervisor: delegates specific subtask, recombines
Handoff: complete mid-workflow state transfer — like a relay baton

## What comes next
Project 24 uses LangGraph to orchestrate multiple agents as graph nodes
