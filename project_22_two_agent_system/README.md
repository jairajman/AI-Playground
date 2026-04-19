# Project 22 — Two-Agent System (Supervisor + Worker)

**Track 7 — Multi-Agent Systems**

## What you learn
- How supervisor routes to worker specialists
- How worker agents are atomic (input in, answer out)
- When multi-agent beats a single agent with many tools

## How to run
```
python -m project_22_two_agent_system.supervisor
```

## Test questions
- "How many people in Technology?" → routes to headcount agent
- "What is average salary in Finance?" → routes to salary agent
- "Compare headcount and salary in Risk?" → routes to both
