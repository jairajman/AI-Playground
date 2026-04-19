# AI Playground — Root Workspace

## What this workspace is
A progressive 30-project AI engineering mastery curriculum (v2).
Each project builds on the previous one, organized into 9 tracks.
All projects use the same MySQL database (ai_learning).
Only the pattern and complexity changes between projects.

## Nine tracks
- Track 1 (01-07)   — Foundations: Pure Python, data layer, agent loop, skill file
- Track 2 (08-09b)  — MCP: stdio, FastAPI HTTP, governed SQL builder
- Track 3 (10-11)   — Memory: buffer memory, summary compression
- Track 4 (12-15)   — LangChain: basic, MCP tools, memory, full stack
- Track 5 (16-18)   — Advanced Agents: multi-tool, human-in-loop, LangGraph
- Track 6 (19-21)   — Retrieval: classic RAG, hybrid agent, agentic RAG
- Track 7 (22-24)   — Multi-Agent: supervisor/worker, handoff, LangGraph orchestration
- Track 8 (25-27)   — Evaluation & Governance: eval framework, injection defense, audit
- Track 9 (28-30)   — Production: enterprise MCP, finance assistant, token optimization

## How this workspace is organized
- shared/ — database connection and SQL setup used by ALL projects
- project_01 through project_30 — one folder per learning project
- Each project folder has its own CLAUDE.md explaining what it teaches
- PROGRESS.md tracks which projects are complete

## Rules for this workspace
1. Always read the project folder's CLAUDE.md before working on it
2. Always import database connection from shared/db.py — never duplicate it
3. Build one project at a time — never skip ahead
4. Every file must have comments explaining WHY, not just what
5. Keep files under 150 lines — split if needed
6. Run and test before marking a project complete
7. Always connect the lesson to enterprise finance use cases
8. Always show what changed from the previous project

## Environment variables needed
Copy .env.example to .env and fill in your values:
- DB_HOST, DB_USER, DB_PASSWORD, DB_NAME
- ANTHROPIC_API_KEY

## Current status
Check PROGRESS.md for which projects are complete.
Start with the first incomplete project.
