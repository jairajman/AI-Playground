# Project 05 — First Tool Call

## What this project teaches
- How to define a tool schema for the Anthropic API
- How the LLM requests a tool (it does NOT execute it)
- How the App executes the tool
- How the result returns to the LLM

## What is in this folder
- one_tool.py — complete tool calling loop with ONE tool

## Key rule
Every step is printed so you can see exactly what is happening:
[STEP 1] Question sent to LLM
[STEP 2] LLM response type
[STEP 3] LLM requested tool + arguments
[STEP 4] App called tool function
[STEP 5] Result sent back to LLM
[STEP 6] Final answer

## What comes next
Project 06 adds all 5 tools and builds the full agent loop
