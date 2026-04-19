# Project 09 — MCP Server via FastAPI HTTP

**Theme: Move from stdio to HTTP — the enterprise-grade transport.**

## What you learn
- Why HTTP is better than stdio for enterprise
- How FastAPI exposes tools as endpoints
- How multiple callers can share one tool server

## How to run
```
# Terminal 1
uvicorn project_09_mcp_fastapi.server:app --port 8000 --reload

# Terminal 2
python -m project_09_mcp_fastapi.client
```

## Endpoints
- `GET /health` — server status
- `GET /tools` — tool inventory with schemas
- `POST /tools/{name}` — execute a specific tool
