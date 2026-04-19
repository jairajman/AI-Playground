# Project 09 — MCP Server via FastAPI HTTP

## What this project teaches
- Why HTTP is better than stdio for enterprise
- How FastAPI exposes tools as endpoints
- How multiple callers can share one tool server

## What is in this folder
- server.py — FastAPI MCP server, always running on port 8000
- client.py — HTTP client calling the server

## How to run
Terminal 1: uvicorn project_09_mcp_fastapi.server:app --port 8000 --reload
Terminal 2: python -m project_09_mcp_fastapi.client

## Endpoints
GET  /health        — server status
GET  /tools         — tool inventory with schemas
POST /tools/{name}  — execute a specific tool

## This is the enterprise pattern
This is equivalent to your headcount system's mcp_server.py

## What comes next
Project 10 adds conversation memory
