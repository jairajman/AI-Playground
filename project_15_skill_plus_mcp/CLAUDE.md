# Project 15 — Full Stack Combined

## What this project teaches
- How SKILL.md, MCP server, and LangChain work together
- The complete enterprise pattern in one system

## What is in this folder
- SKILL.md — behavior contract
- startup.py — loads skill + fetches tools from MCP server
- agent.py — LangChain agent with all layers connected
- chat.py — terminal chat using the full stack

## Startup sequence
1. Read SKILL.md as system prompt
2. Fetch tool inventory from MCP server
3. Create LangChain agent with both
4. Start chat loop

## Success criteria
Change SKILL.md → behavior changes without code change
Add tool to MCP → agent picks it up automatically

## What comes next
Project 16 handles complex multi-tool questions
