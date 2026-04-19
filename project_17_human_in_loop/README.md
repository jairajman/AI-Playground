# Project 17 — Human in the Loop

**Theme: Pause the agent and require human approval before delivering output.**

## What you learn
- What human in the loop means architecturally
- How to pause an agent at a specific step
- Why this is a trust mechanism, not a weakness

## How to run
```
python -m project_17_human_in_loop.agent
```

## Approval flow
1. Agent builds draft answer
2. Agent pauses and prints draft
3. Human types `APPROVE` or `REJECT`
4. If APPROVE → answer delivered
5. If REJECT → agent revises and repeats
