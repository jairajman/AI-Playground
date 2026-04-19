# Project 13 — LangChain with MCP Tools

**Theme: Agent discovers tools from MCP server at runtime — no hardcoded tool list.**

## What you learn
- How LangChain discovers tools from MCP server at runtime
- How to convert MCP schemas to LangChain tool format
- Why this is the enterprise pattern

## Requires
MCP server from Project 09 must be running:
```
uvicorn project_09_mcp_fastapi.server:app --port 8000
```

## How to run
```
python -m project_13_langchain_mcp_tools.agent
```
