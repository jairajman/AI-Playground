# Project 09b — MCP Tool with Dynamic SQL Builder

**Track 2 — MCP Implementations**

## What you learn
- How to build governed SQL dynamically inside a tool
- Why the LLM never writes SQL — it passes parameters
- How a whitelist is the governance layer

## How to run
```
# Terminal 1
uvicorn project_09b_mcp_sql_builder.server:app --port 8001 --reload

# Terminal 2
python -m project_09b_mcp_sql_builder.client
```

## Test questions
- "Show me all Technology engineers in New York ordered by salary"
- "List Finance employees hired after 2022"
- "Show top 5 earners across all departments"
