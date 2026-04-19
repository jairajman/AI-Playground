# Project 08 — MCP Server via stdio

## What this project teaches
- What stdio transport means
- How Cursor and Claude Desktop use MCP locally
- How tools become discoverable via tools/list

## What is in this folder
- server.py — MCP server reading JSON from stdin, writing to stdout
- client.py — spawns server as subprocess, sends JSON, reads response

## How to test
Run: python project_08_mcp_stdio/client.py
Client spawns server automatically.

## Key difference from Project 06
Tools are no longer imported directly.
They are exposed via a protocol.
Client discovers them via tools/list.

## What comes next
Project 09 moves from stdio to FastAPI HTTP
