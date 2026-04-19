# Project 17 — Human in the Loop

## What this project teaches
- What human in the loop means architecturally
- How to pause an agent at a specific step
- When human approval is required in finance

## What is in this folder
- agent.py — agent with approval checkpoint
- approver.py — human approval interface

## Approval flow
Agent reaches checkpoint → pauses → prints draft answer
Human types APPROVE or REJECT
If APPROVE → deliver answer
If REJECT → agent revises and asks again

## Why this matters for finance
No AI output should reach leadership without human review.
The checkpoint is the trust mechanism, not a weakness.

## What comes next
Project 18 adds LangGraph for branching workflows
