# Project 06 — Agent Loop

## What this project teaches
- What a real agent loop looks like
- How the LLM picks between multiple tools
- How to build the while loop that drives the agent
- How to handle multiple tool calls in sequence

## What is in this folder
- agent.py — full agent loop with all 5 tools

## The while loop
This is the most important file in the curriculum.
The while loop IS the agentic workflow.
LangChain, LangGraph, Nova — all run a version of this loop.

## Exit conditions
- stop_reason == "end_turn" → LLM is done, exit loop
- Add a max_turns limit to prevent infinite loops

## What comes next
Project 07 moves the system prompt out of code into SKILL.md
