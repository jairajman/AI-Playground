# Project 30 — Context Window Optimization and Token Governance

## Track 9 — Production Patterns

## What this project teaches
- How to measure token usage per API call by component
- How to identify bloat in your tool inventory
- How to filter tools by relevance per question
- How context compression keeps costs down
- Why 13 scoped tools beats 500 unscoped tools

## What is in this folder
- analyzer.py — breaks down token usage by component (system prompt, tools, history)
- tool_filter.py — filters tool inventory to only relevant tools per question
- optimizer.py — combines both into a governed token budget manager

## Token budget breakdown
For each API call, measure and log:
- system_prompt_tokens
- tool_definitions_tokens
- conversation_history_tokens
- total_tokens
- percentage breakdown per component
- recommendations for reduction

## Tool relevance filtering
Instead of sending all tools every call:
1. Embed the user question
2. Score each tool by relevance to the question
3. Send only top_k most relevant tools
Result: fewer tokens, better LLM reasoning, lower cost

## This completes the curriculum
After Project 30 you can build, explain, evaluate, secure, and govern
enterprise AI systems from database layer to production deployment.
