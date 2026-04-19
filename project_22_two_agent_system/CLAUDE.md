# Project 22 — Two-Agent System (Supervisor + Worker)

## Track 7 — Multi-Agent Systems

## What this project teaches
- How multi-agent architecture works
- How supervisor routes to worker specialists
- How workers return results to supervisor atomically
- How to call one agent from inside another agent

## What is in this folder
- supervisor.py — routes questions to the right specialist agent
- headcount_agent.py — headcount specialist
- salary_agent.py — salary specialist

## Architecture
SUPERVISOR: Understands request. Routes to specialist.
Tools: call_headcount_agent(), call_salary_agent()

HEADCOUNT WORKER: Headcount analysis only.
Tools: get_employee_count, get_employees_by_department

SALARY WORKER: Salary analysis only.
Tools: get_average_salary, get_top_earners

## Key rule — agents are atomic
Each worker agent: input goes in, answer comes out.
Supervisor never sees internal tool calls.

## What comes next
Project 23 adds agent handoff (passing state mid-workflow)
