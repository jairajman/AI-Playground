# Project 28 — Enterprise MCP with Full Governance

**Track 9 — Production Patterns**

## What you learn
- API key auth per caller
- Structured JSON audit logging
- Rate limiting per caller
- Error handling that never exposes internals

## How to run
```
uvicorn project_28_enterprise_mcp.mcp_server.server:app --port 8002 --reload
```

## Governance layers
| Layer | File | Purpose |
|-------|------|---------|
| Auth | auth.py | API key required on every call |
| Logging | logger.py | Structured JSON log per tool call |
| Rate limiting | rate_limiter.py | Max calls per caller per minute |
| Error handling | error_handler.py | Safe responses, no stack traces |
