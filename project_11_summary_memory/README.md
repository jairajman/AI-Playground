# Project 11 — Summary Memory

**Theme: Auto-compress conversation history before the context window overflows.**

## What you learn
- When context window overflow happens
- How to count tokens programmatically
- How to compress old turns using the LLM itself

## How to run
```
python -m project_11_summary_memory.chat
```

## Expected behavior
After enough turns, old conversation is automatically summarized. Chat continues seamlessly.
