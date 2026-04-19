# Project 08 — MCP Server via stdio

**Theme: Expose tools via the MCP protocol over stdio.**

## What you learn
- What stdio transport means
- How Cursor and Claude Desktop use MCP locally
- How tools become discoverable via tools/list

## How to run
```
python -m project_08_mcp_stdio.client
```
Client spawns server automatically.

## Expected output
Client discovers tools via tools/list, calls one, prints result.
