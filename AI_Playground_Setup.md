# AI Playground — Folder Structure & Claude Code Setup
## Instructions for GitHub Copilot or Claude Code

---

## ABOUT THE YOUTUBE VIDEO — IS IT TRUE?

Yes. 100% correct and important.

The key point: **Claude Code uses your folder structure as a map.**
Every CLAUDE.md file is a waypoint on that map.
Clean structure = Claude knows exactly where to look.
Messy structure = Claude gets lost, wastes tokens, gives wrong answers.

The principle:
- More random files = more surface area to break
- Right folder structure = Claude knows when and how to use each piece
- Every folder separated by intent = predictable, fast, accurate responses

---

## INSTRUCTION FOR CLAUDE CODE OR GITHUB COPILOT

Paste this into Claude Code or GitHub Copilot to set up your AI Playground:

---

> "I am setting up a learning workspace called AI Playground.
> Create the exact folder structure shown below.
> Create every CLAUDE.md file with the exact content shown.
> Create every README.md file.
> Do not create any Python files yet — just the structure and documentation files.
> After creating all folders and files, print a confirmation list of everything created."

---

## COMPLETE FOLDER STRUCTURE

```
AI_Playground/
│
├── CLAUDE.md                          ← ROOT: tells Claude what this entire workspace is
├── README.md                          ← human-readable overview
├── PROGRESS.md                        ← track which projects are complete
├── .env.example                       ← template for environment variables
│
├── shared/                            ← shared code used by ALL projects
│   ├── CLAUDE.md                      ← tells Claude what shared/ contains
│   ├── db.py                          ← MySQL connection (never duplicated)
│   └── setup.sql                      ← database setup script
│
├── project_01_direct_query/
│   ├── CLAUDE.md
│   ├── query.py
│   └── README.md
│
├── project_02_tool_functions/
│   ├── CLAUDE.md
│   ├── tools.py
│   ├── main.py
│   └── README.md
│
├── project_03_structured_output/
│   ├── CLAUDE.md
│   ├── schemas.py
│   ├── token_counter.py
│   ├── payload_builder.py
│   └── README.md
│
├── project_04_first_llm_call/
│   ├── CLAUDE.md
│   ├── call.py
│   └── README.md
│
├── project_05_tool_calling/
│   ├── CLAUDE.md
│   ├── one_tool.py
│   └── README.md
│
├── project_06_agent_loop/
│   ├── CLAUDE.md
│   ├── agent.py
│   └── README.md
│
├── project_07_skill_file/
│   ├── CLAUDE.md
│   ├── SKILL.md
│   ├── agent.py
│   └── README.md
│
├── project_08_mcp_stdio/
│   ├── CLAUDE.md
│   ├── server.py
│   ├── client.py
│   └── README.md
│
├── project_09_mcp_fastapi/
│   ├── CLAUDE.md
│   ├── server.py
│   ├── client.py
│   └── README.md
│
├── project_10_conversation_memory/
│   ├── CLAUDE.md
│   ├── chat.py
│   └── README.md
│
├── project_11_summary_memory/
│   ├── CLAUDE.md
│   ├── memory.py
│   ├── chat.py
│   └── README.md
│
├── project_12_langchain_basic/
│   ├── CLAUDE.md
│   ├── agent.py
│   └── README.md
│
├── project_13_langchain_mcp_tools/
│   ├── CLAUDE.md
│   ├── tool_fetcher.py
│   ├── agent.py
│   └── README.md
│
├── project_14_langchain_memory/
│   ├── CLAUDE.md
│   ├── chat.py
│   └── README.md
│
├── project_15_skill_plus_mcp/
│   ├── CLAUDE.md
│   ├── SKILL.md
│   ├── startup.py
│   ├── agent.py
│   ├── chat.py
│   └── README.md
│
├── project_16_multi_tool_agent/
│   ├── CLAUDE.md
│   ├── agent.py
│   └── README.md
│
├── project_17_human_in_loop/
│   ├── CLAUDE.md
│   ├── agent.py
│   ├── approver.py
│   └── README.md
│
├── project_18_langgraph/
│   ├── CLAUDE.md
│   ├── graph.py
│   └── README.md
│
├── project_19_finance_assistant/
│   ├── CLAUDE.md
│   ├── SKILL.md
│   ├── mcp_server/
│   │   ├── server.py
│   │   └── tools.py
│   ├── agent/
│   │   ├── startup.py
│   │   ├── agent.py
│   │   └── memory.py
│   ├── chat.py
│   └── README.md
│
└── project_20_enterprise_agent/
    ├── CLAUDE.md
    ├── SKILL.md
    ├── mcp_server/
    │   ├── server.py
    │   ├── tools.py
    │   ├── auth.py
    │   ├── logger.py
    │   └── rate_limiter.py
    ├── agent/
    │   ├── agent.py
    │   └── error_handler.py
    ├── audit_log.jsonl
    └── README.md
```

---

## CLAUDE.md FILE CONTENTS

Create each CLAUDE.md file with exactly this content:

---

### ROOT — AI_Playground/CLAUDE.md

```markdown
# AI Playground — Root Workspace

## What this workspace is
A progressive 20-project AI learning curriculum.
Each project builds on the previous one.
All projects use the same MySQL database (ai_learning).
Only the pattern and complexity changes between projects.

## How this workspace is organized
- shared/ — database connection and SQL setup used by ALL projects
- project_01 through project_20 — one folder per learning project
- Each project folder has its own CLAUDE.md explaining what it teaches
- PROGRESS.md tracks which projects are complete

## Rules for this workspace
1. Always read the project folder's CLAUDE.md before working on it
2. Always import database connection from shared/db.py — never duplicate it
3. Build one project at a time — never skip ahead
4. Every file must have comments explaining WHY, not just what
5. Keep files under 150 lines — split if needed
6. Run and test before marking a project complete

## Environment variables needed
Copy .env.example to .env and fill in your values:
- DB_HOST, DB_USER, DB_PASSWORD, DB_NAME
- ANTHROPIC_API_KEY

## Current status
Check PROGRESS.md for which projects are complete.
Start with the first incomplete project.
```

---

### shared/CLAUDE.md

```markdown
# Shared Layer

## What lives here
- db.py — the ONLY place MySQL connection logic lives
  Import this in every project. Never copy it.
- setup.sql — run this once to create the database and sample data

## Rules
- Never modify db.py without updating all projects that use it
- Never duplicate database connection logic in project files
- Always import: from shared.db import get_connection

## Database
- Database name: ai_learning
- Tables: employees, departments
- Connection reads from environment variables

## How to import from project folders
import sys, os
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from shared.db import get_connection
```

---

### project_01_direct_query/CLAUDE.md

```markdown
# Project 01 — Direct Database Query

## What this project teaches
- How Python connects to MySQL
- How SQL results become Python dictionaries
- Why db connection and query logic must be separated

## What is in this folder
- query.py — connects to database, runs queries, prints results

## What this project does NOT have
- No LLM. No AI. No tools. No agents.
- Just pure Python talking to MySQL.

## Success criteria
- Runs without error
- Prints employee list for Technology, Finance, and Risk
- Returns list of dicts, not raw SQL rows

## Key rule
Always import db connection from shared/db.py
Never write connection logic here

## What comes next
Project 02 wraps these queries in governed tool functions
```

---

### project_02_tool_functions/CLAUDE.md

```markdown
# Project 02 — Tool Functions

## What this project teaches
- What a tool function actually is
- Why every tool returns the same standard shape
- Why filters and results are separated in output

## What is in this folder
- tools.py — 5 tool functions with standard output shape
- main.py — calls every tool and prints JSON output

## Standard output shape — enforce strictly
Every function must return:
{
  "tool": "function_name",
  "filters_applied": {...},
  "result": {...},
  "row_count": N,
  "source": "ai_learning.employees"
}

## What this project does NOT have
- No LLM. No server. No HTTP.
- Just deterministic Python functions.

## What comes next
Project 03 inspects what would be sent to an LLM
```

---

### project_03_structured_output/CLAUDE.md

```markdown
# Project 03 — Structured Output and Token Counting

## What this project teaches
- What a token is and how to count them
- How to build tool schemas in Anthropic format
- How to inspect the full API payload before making any call

## What is in this folder
- schemas.py — tool definitions in Anthropic JSON format
- token_counter.py — counts tokens in each payload section
- payload_builder.py — assembles and prints the full API payload

## Important
No actual API call is made in this project.
The goal is to SEE the payload before spending money.

## What comes next
Project 04 makes the first real LLM call
```

---

### project_04_first_llm_call/CLAUDE.md

```markdown
# Project 04 — First LLM Call

## What this project teaches
- How to authenticate with Anthropic API
- How to send system prompt and user message
- What the response object looks like
- Why LLM guesses without tools (and why that is dangerous)

## What is in this folder
- call.py — makes one real API call, prints everything including raw response

## Requires
- ANTHROPIC_API_KEY in environment

## Key demonstration
LLM answers questions about employees but GUESSES.
No database access. No tools.
This proves why tools are necessary.

## What comes next
Project 05 adds the first real tool
```

---

### project_05_tool_calling/CLAUDE.md

```markdown
# Project 05 — First Tool Call

## What this project teaches
- How to define a tool schema for the Anthropic API
- How the LLM requests a tool (it does NOT execute it)
- How the App executes the tool
- How the result returns to the LLM

## What is in this folder
- one_tool.py — complete tool calling loop with ONE tool

## Key rule
Every step is printed so you can see exactly what is happening:
[STEP 1] Question sent to LLM
[STEP 2] LLM response type
[STEP 3] LLM requested tool + arguments
[STEP 4] App called tool function
[STEP 5] Result sent back to LLM
[STEP 6] Final answer

## What comes next
Project 06 adds all 5 tools and builds the full agent loop
```

---

### project_06_agent_loop/CLAUDE.md

```markdown
# Project 06 — Agent Loop

## What this project teaches
- What a real agent loop looks like
- How the LLM picks between multiple tools
- How to build the while loop that drives the agent
- How to handle multiple tool calls in sequence

## What is in this folder
- agent.py — full agent loop with all 5 tools

## The while loop
This is the most important file in the curriculum.
The while loop IS the agentic workflow.
LangChain, LangGraph, Nova — all run a version of this loop.

## Exit conditions
- stop_reason == "end_turn" → LLM is done, exit loop
- Add a max_turns limit to prevent infinite loops

## What comes next
Project 07 moves the system prompt out of code into SKILL.md
```

---

### project_07_skill_file/CLAUDE.md

```markdown
# Project 07 — Skill File

## What this project teaches
- Why hardcoded prompts are a governance problem
- How SKILL.md becomes the single source of truth for behavior
- How to separate stable instructions from dynamic code

## What is in this folder
- SKILL.md — role, rules, workflow, tool references
- agent.py — loads SKILL.md, runs agent, zero hardcoded prompts

## Critical rule
agent.py must contain ZERO business logic.
All behavior comes from SKILL.md.
If SKILL.md is missing, agent must fail with clear error message.
Never fall back to a default prompt.

## What comes next
Project 08 exposes tools as an MCP server via stdio
```

---

### project_08_mcp_stdio/CLAUDE.md

```markdown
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
```

---

### project_09_mcp_fastapi/CLAUDE.md

```markdown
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
```

---

### project_10_conversation_memory/CLAUDE.md

```markdown
# Project 10 — Conversation Memory

## What this project teaches
- What conversation history is and why it matters
- How to append turns correctly
- Why every API call needs full history
- How to build an interactive terminal chat loop

## What is in this folder
- chat.py — interactive terminal chat with growing history

## Key rule
The LLM has NO memory between API calls.
Your app holds the memory.
You rebuild full context every single time.

## Test this
Ask: "How many people in Technology?"
Then ask: "What about Finance?"
The second question should work because history is sent.

## What comes next
Project 11 adds automatic compression when history gets too long
```

---

### project_11_summary_memory/CLAUDE.md

```markdown
# Project 11 — Summary Memory

## What this project teaches
- When context window overflow happens
- How to count tokens programmatically
- How to compress old turns using LLM
- How ConversationMemory class works

## What is in this folder
- memory.py — ConversationMemory class with auto-summarization
- chat.py — chat app using the memory class

## How summarization works
1. Count tokens in current history
2. If over threshold, take oldest turns
3. Send to LLM with instruction: "summarize keeping key facts"
4. Replace old turns with summary paragraph
5. Continue conversation seamlessly

## This is what LangChain's ConversationSummaryBufferMemory does
You built it yourself first so you understand it completely.

## What comes next
Project 12 replaces your manual loop with LangChain
```

---

### project_12_langchain_basic/CLAUDE.md

```markdown
# Project 12 — LangChain Basic

## What this project teaches
- What LangChain actually is under the hood
- How it replaces the while loop from Project 06
- Why you understand it — because you built it first

## What is in this folder
- agent.py — LangChain agent with same tools as before

## Key point
verbose=True shows exactly the same steps you printed manually.
LangChain is not magic. It is your loop with more features.

## What LangChain saves you from writing
- The while loop
- Tool routing logic
- Message formatting
- Error handling

## What comes next
Project 13 fetches tools from MCP server dynamically
```

---

### project_13_langchain_mcp_tools/CLAUDE.md

```markdown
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
```

---

### project_14_langchain_memory/CLAUDE.md

```markdown
# Project 14 — LangChain Memory

## What this project teaches
- LangChain memory classes and when to use each
- Why ConversationSummaryBufferMemory is best for production

## What is in this folder
- chat.py — LangChain agent with built-in memory

## Three memory types
- BufferMemory: keeps everything, overflows eventually
- SummaryMemory: always summarizes, loses recent detail
- SummaryBufferMemory: best of both — use this in production

## You understand this because you built it in Project 11.

## What comes next
Project 15 combines SKILL.md + MCP + LangChain into one system
```

---

### project_15_skill_plus_mcp/CLAUDE.md

```markdown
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
```

---

### project_16_multi_tool_agent/CLAUDE.md

```markdown
# Project 16 — Multi-Tool Agent

## What this project teaches
- How agents chain multiple tool calls
- How results from one tool inform the next
- How to handle tool call order and dependencies

## What is in this folder
- agent.py — agent handling questions requiring 3+ tools

## Test question
"Compare Technology and Finance by headcount and salary,
 identify which department is over budget"
This requires at least 3 tool calls in sequence.

## What comes next
Project 17 adds human approval checkpoint
```

---

### project_17_human_in_loop/CLAUDE.md

```markdown
# Project 17 — Human in the Loop

## What this project teaches
- What human in the loop means architecturally
- How to pause an agent at a specific step
- When human approval is required in finance

## What is in this folder
- agent.py — agent with approval checkpoint
- approver.py — human approval interface

## Approval flow
Agent reaches checkpoint → pauses → prints draft answer
Human types APPROVE or REJECT
If APPROVE → deliver answer
If REJECT → agent revises and asks again

## Why this matters for finance
No AI output should reach leadership without human review.
The checkpoint is the trust mechanism, not a weakness.

## What comes next
Project 18 adds LangGraph for branching workflows
```

---

### project_18_langgraph/CLAUDE.md

```markdown
# Project 18 — LangGraph

## What this project teaches
- What LangGraph adds over LangChain
- How to define nodes and edges in a graph
- When LangGraph is worth the complexity

## What is in this folder
- graph.py — LangGraph workflow with branching

## Graph nodes
- classify_intent → routes to headcount or salary branch
- headcount_tools → tools for headcount questions
- salary_tools → tools for salary questions
- human_review → approval checkpoint
- compose_answer → final narrative

## When to use LangGraph vs LangChain
LangChain: single linear loop, one type of question
LangGraph: multiple paths, branching decisions, parallel work

## What comes next
Project 19 rebuilds your real headcount system clean
```

---

### project_19_finance_assistant/CLAUDE.md

```markdown
# Project 19 — Finance Assistant

## What this project teaches
- How to apply all 18 projects to a real finance use case
- How to structure a production-ready finance AI system

## What this builds
A headcount walk assistant for CIO Office reporting.
This is your actual headcount system rebuilt clean.

## What is in this folder
- SKILL.md — headcount walk behavior contract
- mcp_server/ — FastAPI MCP server with headcount tools
- agent/ — LangChain agent with skill + MCP + memory
- chat.py — terminal chat interface

## This is your portfolio piece
This is what you demo to your manager.
This is what you put on LinkedIn.

## What comes next
Project 20 adds production-grade patterns
```

---

### project_20_enterprise_agent/CLAUDE.md

```markdown
# Project 20 — Enterprise Agent

## What this project teaches
- How to add authentication to MCP server
- How to log every tool call for audit
- How to handle errors gracefully
- How to add rate limiting

## What is in this folder
- SKILL.md — behavior contract
- mcp_server/ — FastAPI server with auth, logging, rate limiting
- agent/ — agent with error handling
- audit_log.jsonl — append-only audit trail

## Production patterns added
- auth.py — API key validation on every tool call
- logger.py — structured JSON logging with timestamp, user, result
- rate_limiter.py — prevents abuse
- error_handler.py — structured error responses, never crashes

## This is the curriculum complete
After this project you can build, explain, and govern
enterprise AI systems from database to LLM.
```

---

## .env.example CONTENT

```
# Database
DB_HOST=localhost
DB_USER=your_mysql_username
DB_PASSWORD=your_mysql_password
DB_NAME=ai_learning

# Anthropic API
ANTHROPIC_API_KEY=your_key_here

# MCP Server
MCP_SERVER_URL=http://localhost:8000
```

---

## PROGRESS.md INITIAL CONTENT

```markdown
# AI Learning Progress

| Project | Name | Status | Completed | Key Insight |
|---------|------|--------|-----------|-------------|
| 01 | Direct Query | ⬜ Not started | | |
| 02 | Tool Functions | ⬜ Not started | | |
| 03 | Token Counting | ⬜ Not started | | |
| 04 | First LLM Call | ⬜ Not started | | |
| 05 | Tool Calling | ⬜ Not started | | |
| 06 | Agent Loop | ⬜ Not started | | |
| 07 | Skill File | ⬜ Not started | | |
| 08 | MCP stdio | ⬜ Not started | | |
| 09 | MCP FastAPI | ⬜ Not started | | |
| 10 | Buffer Memory | ⬜ Not started | | |
| 11 | Summary Memory | ⬜ Not started | | |
| 12 | LangChain Basic | ⬜ Not started | | |
| 13 | LangChain + MCP | ⬜ Not started | | |
| 14 | LangChain Memory | ⬜ Not started | | |
| 15 | Full Stack | ⬜ Not started | | |
| 16 | Multi-Tool | ⬜ Not started | | |
| 17 | Human in Loop | ⬜ Not started | | |
| 18 | LangGraph | ⬜ Not started | | |
| 19 | Finance Assistant | ⬜ Not started | | |
| 20 | Enterprise Agent | ⬜ Not started | | |

Status legend: ⬜ Not started | 🔄 In progress | ✅ Complete
```

---

## HOW TO GIVE THIS TO CLAUDE CODE OR GITHUB COPILOT

### For Claude Code:
1. Open VS Code
2. Navigate to your AI_Playground folder
3. Open Claude Code terminal
4. Paste this exact message:

> "Read the file AI_Playground_Setup.md completely.
> Create the complete folder structure exactly as shown.
> Create every CLAUDE.md file with the exact content shown.
> Create the .env.example file.
> Create the PROGRESS.md file.
> Create empty README.md files in every project folder.
> Do NOT create any Python files yet.
> When done, list every file and folder you created."

### For GitHub Copilot:
1. Open VS Code
2. Open GitHub Copilot Chat (Ctrl+Shift+I)
3. Paste the same message above

---

## WHY THIS STRUCTURE WORKS

```
Each folder = one clear intent
Each CLAUDE.md = a waypoint telling Claude:
  - What lives here
  - What rules apply
  - What NOT to do
  - What comes before and after

Result:
- Claude never gets confused about context
- Fewer tokens wasted reading irrelevant files
- Faster more accurate answers
- New plugins and skills inherit the map automatically
- Every project builds cleanly on the previous one
```

---

## WHAT TO DO AFTER SETUP

Once structure is created:

1. Copy your MySQL credentials into .env
2. Add your ANTHROPIC_API_KEY to .env
3. Tell Claude Code:

> "The folder structure is set up.
> Read AI_Playground/CLAUDE.md and PROGRESS.md.
> Then read project_01_direct_query/CLAUDE.md.
> Then implement Project 01 completely.
> Run it. Show the output.
> Print the lesson complete message.
> Ask me the question.
> Wait for my answer before moving to Project 02."
```
