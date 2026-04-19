# Project 07 — Skill File

## What this project teaches
- Why hardcoded prompts are a governance problem
- How SKILL.md becomes the single source of truth for behavior
- How to separate stable instructions from dynamic code

## What is in this folder
- SKILL.md — role, rules, workflow, tool references
- agent.py — loads SKILL.md, runs agent, zero hardcoded prompts

## Critical rule
agent.py must contain ZERO business logic.
All behavior comes from SKILL.md.
If SKILL.md is missing, agent must fail with clear error message.
Never fall back to a default prompt.

## What comes next
Project 08 exposes tools as an MCP server via stdio
