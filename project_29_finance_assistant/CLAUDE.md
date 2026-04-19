# Project 29 — Finance Assistant (Headcount System Rebuilt)

## Track 9 — Production Patterns

## What this project teaches
- How to apply all 28 projects to a real finance use case
- How to structure a production-ready finance AI system correctly
- Every pattern from every track applied in one place

## What this builds
A complete headcount walk assistant for CIO Office reporting.
Based directly on a real Wells Fargo headcount system.
All patterns applied correctly.

## What is in this folder
- SKILL.md — headcount walk behavior contract
- mcp_server/ — governed FastAPI MCP server (from Project 28)
- agent/ — LangChain agent with skill + MCP + memory + eval + audit
- chat.py — terminal chat interface with approval checkpoint

## Architecture layers
SKILL.md → behavior contract
mcp_server/ → governed tool exposure
agent/startup.py → loads skill + fetches tools from MCP
agent/agent.py → LangChain agent loop
agent/memory.py → conversation memory
agent/evaluator.py → validation and eval
agent/audit.py → lineage tracking
chat.py → terminal UI with human-in-loop

## Test questions
"What is headcount walk for CIO Smith in Q1 Actual?"
"Show net adds and attrition for Technology this quarter"
"What does policy say about contractor ratios?" ← uses RAG

## This is your portfolio piece
Demo to your manager. Present to the CFO. Put on LinkedIn.
