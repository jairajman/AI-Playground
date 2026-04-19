# Project 13 — LangChain with MCP Tools

## What this project teaches
- How LangChain discovers tools from MCP server at runtime
- How to convert MCP schemas to LangChain tool format
- Why this is the enterprise pattern

## What is in this folder
- tool_fetcher.py — fetches tools from MCP, converts to LangChain format
- agent.py — LangChain agent using dynamic tools

## Requires
MCP server from Project 09 must be running on port 8000

## Key benefit
Add new tool to MCP server → agent picks it up automatically
No code change in agent needed

## What comes next
Project 14 adds LangChain built-in memory
