# Project 29 — Finance Assistant (Your Portfolio Piece)

**Track 9 — Production Patterns**

## What this builds
A complete headcount walk assistant for CIO Office reporting.
Every pattern from all 28 projects applied correctly in one system.

## How to run
```
# Terminal 1 — enterprise MCP server
uvicorn project_29_finance_assistant.mcp_server.server:app --port 8003

# Terminal 2 — chat interface
python -m project_29_finance_assistant.chat
```

## What is demonstrated
- SKILL.md governs all behavior
- MCP server with auth, logging, rate limiting
- LangChain agent with conversation memory
- Human approval checkpoint before every answer
- Number lineage validation — no hallucinations
- Evaluation test suite passing

## This is your portfolio piece
Demo this to your manager. Present to the CFO. Put it on LinkedIn.
