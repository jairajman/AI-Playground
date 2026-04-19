# Project 25 — Agent Evaluation Framework

## Track 8 — Evaluation and Governance

## What this project teaches
- Why evaluation is not optional for enterprise AI
- How to build test cases for agent behavior
- How to close the three validation gaps
- How to measure correctness, consistency, and citation accuracy

## What is in this folder
- eval_runner.py — AgentEvaluator class that runs all test cases
- test_cases.py — known-answer test cases for all agents

## Three validation layers
VALIDATION 1 — Data correctness
Does the tool return the right number?
Test: known input → expected output → compare

VALIDATION 2 — Reasoning correctness
Does the agent pick the right tool with the right arguments?
Test: question → expected tool call → compare

VALIDATION 3 — Narrative correctness
Does the final answer correctly reflect tool output?
Are all cited numbers from tool results?
Test: tool output → final answer → verify numbers match

## What comes next
Project 26 adds prompt injection detection and defense
