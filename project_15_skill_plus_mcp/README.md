# Project 15 — Full Stack Combined

**Theme: SKILL.md + MCP + LangChain + Memory in one complete system.**

## What you learn
- How all layers connect together
- The complete enterprise pattern from behavior contract to tool execution

## Requires
MCP server from Project 09 must be running:
```
uvicorn project_09_mcp_fastapi.server:app --port 8000
```

## How to run
```
python -m project_15_skill_plus_mcp.chat
```

## Success test
1. Edit SKILL.md → behavior changes without touching code
2. Add a tool to MCP server → agent picks it up on next startup
