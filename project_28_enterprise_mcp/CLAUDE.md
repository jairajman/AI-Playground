# Project 28 — Enterprise MCP with Full Governance

## Track 9 — Production Patterns

## What this project teaches
- API key authentication for every tool call
- Structured JSON audit logging
- Rate limiting to prevent abuse and token bloat
- Health check with tool count and server status
- Error handling that never exposes internals

## What is in this folder
- mcp_server/server.py — FastAPI with all governance layers
- mcp_server/auth.py — API key validation middleware
- mcp_server/logger.py — structured audit logger
- mcp_server/rate_limiter.py — per-caller rate limiting
- mcp_server/error_handler.py — safe error responses

## Production patterns
auth.py: API key per caller (nova-headcount-agent, test-harness)
logger.py: JSON log with timestamp, caller, tool, result, latency
rate_limiter.py: max N calls per caller per minute
error_handler.py: structured errors — never expose stack traces or SQL

## How to run
```
uvicorn project_28_enterprise_mcp.mcp_server.server:app --port 8002
```

## What comes next
Project 29 applies everything to the real finance assistant use case
