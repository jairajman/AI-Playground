# Project 04 — First LLM Call

**Theme: Make the first real API call and see the LLM guess without data.**

## What you learn
- How to authenticate with Anthropic API
- How to send system prompt and user message
- What the response object looks like
- Why LLM guesses without tools (dangerous in finance)

## Requires
- `ANTHROPIC_API_KEY` set in `.env`

## How to run
```
python -m project_04_first_llm_call.call
```

## Expected output
LLM response to an employee question — with no database access, it will guess.
