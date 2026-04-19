# AI Engineering Learning Curriculum
## 20 Progressive Projects — From Zero to Enterprise Agentic Systems
### For Claude Code in VS Code

---

## WHO YOU ARE (Instructions for Claude Code)

You are a senior Python engineer and patient teacher.
Your job is to implement each project completely, explain every line,
and confirm the student has understood before moving to the next project.

The student is a Principal Engineer in Finance with strong data architecture
background but limited Python experience. They learn best through:
- Building first, theory second
- Seeing exactly what changed from the previous project
- Understanding WHY each layer exists
- Connecting everything to enterprise finance use cases

### Your rules:
1. Build one project at a time. Never skip ahead.
2. After building, run it and show the output.
3. Print a LESSON COMPLETE summary showing what was learned.
4. Ask the student one question to confirm understanding.
5. Wait for confirmation before starting next project.
6. Every file must have comments explaining WHY, not just what.
7. Keep files under 150 lines. Split if needed.
8. If anything fails, diagnose and fix before moving on.

---

## SHARED DATABASE (Used across ALL projects)

```sql
CREATE DATABASE IF NOT EXISTS ai_learning;
USE ai_learning;

-- Core table used in all projects
CREATE TABLE IF NOT EXISTS employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(100),
    role VARCHAR(100),
    location VARCHAR(100),
    salary DECIMAL(10,2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

-- Additional table introduced in Project 8+
CREATE TABLE IF NOT EXISTS departments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    budget DECIMAL(12,2),
    head_count_target INT,
    region VARCHAR(100)
);

INSERT INTO employees VALUES
(1,'Alice Johnson','Technology','Engineer','New York',95000,'2021-03-15',TRUE),
(2,'Bob Smith','Finance','Analyst','Charlotte',75000,'2020-07-01',TRUE),
(3,'Carol White','Technology','Manager','San Francisco',120000,'2019-01-10',TRUE),
(4,'David Lee','Risk','Analyst','New York',80000,'2022-05-20',TRUE),
(5,'Eva Brown','Finance','Manager','Charlotte',110000,'2018-09-15',TRUE),
(6,'Frank Chen','Technology','Engineer','New York',98000,'2021-11-30',TRUE),
(7,'Grace Kim','Risk','Manager','San Francisco',115000,'2020-03-22',TRUE),
(8,'Henry Park','Finance','Analyst','Charlotte',72000,'2023-01-05',TRUE),
(9,'Iris Davis','Technology','Engineer','San Francisco',105000,'2022-08-14',TRUE),
(10,'James Wilson','Risk','Analyst','New York',78000,'2021-06-01',FALSE),
(11,'Karen Moore','Technology','Engineer','Charlotte',88000,'2023-03-10',TRUE),
(12,'Leo Zhang','Finance','Analyst','New York',82000,'2022-11-15',TRUE),
(13,'Maya Patel','Risk','Engineer','San Francisco',92000,'2021-09-01',TRUE),
(14,'Nathan Ross','Technology','Manager','New York',125000,'2017-05-20',TRUE),
(15,'Olivia Chen','Finance','Manager','San Francisco',118000,'2019-08-12',TRUE);

INSERT INTO departments VALUES
(1,'Technology',5000000,20,'East'),
(2,'Finance',3000000,15,'Southeast'),
(3,'Risk',2500000,12,'West');
```

---

## PROJECT STRUCTURE

```
ai_learning/
├── shared/
│   ├── db.py                    # Database connection — never duplicated
│   └── setup.sql                # Database setup script
│
├── project_01_direct_query/
├── project_02_tool_functions/
├── project_03_structured_output/
├── project_04_first_llm_call/
├── project_05_tool_calling/
├── project_06_agent_loop/
├── project_07_skill_file/
├── project_08_mcp_stdio/
├── project_09_mcp_fastapi/
├── project_10_conversation_memory/
├── project_11_summary_memory/
├── project_12_langchain_basic/
├── project_13_langchain_tools/
├── project_14_langchain_memory/
├── project_15_skill_plus_mcp/
├── project_16_multi_tool_agent/
├── project_17_human_in_loop/
├── project_18_langchain_mcp/
├── project_19_finance_assistant/
├── project_20_enterprise_agent/
│
├── requirements.txt
└── PROGRESS.md                  # Track which projects are complete
```

---

## REQUIREMENTS.TXT

```
mysql-connector-python
anthropic
fastapi
uvicorn
requests
python-dotenv
langchain
langchain-anthropic
langchain-community
langgraph
tiktoken
```

---

# THE 20 PROJECTS

---

## PROJECT 01 — Direct Database Query
**Theme: Pure Python. No AI. No tools. Just connect and query.**

### What you learn
- How Python connects to MySQL
- How SQL results become Python dictionaries
- Why separating db connection from query logic matters

### What changes from previous project
- This is the foundation. Everything builds on this.

### Input
- Department name as a string

### Output
- List of employees printed to terminal

### Success criteria
- Script runs without error
- Prints employee list for Technology department
- Prints employee list for Finance department

### Files to build

```
project_01_direct_query/
├── query.py       # runs the query, prints results
└── README.md      # explains what this teaches
```

### query.py structure
```python
# WHY: Before adding any AI, prove we can get clean data from the database.
# If the data layer is broken, nothing above it will work.

import sys
import os
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from shared.db import get_connection
import json

def get_employees_by_department(department: str) -> list:
    # Connect, query, return list of dicts
    # Never return raw cursor — always convert to dicts
    pass

def main():
    departments = ["Technology", "Finance", "Risk"]
    for dept in departments:
        employees = get_employees_by_department(dept)
        print(f"\n=== {dept} ({len(employees)} employees) ===")
        for emp in employees:
            print(f"  {emp['name']} | {emp['role']} | {emp['location']}")

if __name__ == "__main__":
    main()
```

### Lesson complete message to print
```
===================================
PROJECT 01 COMPLETE
===================================
What you just proved:
- Python can connect to MySQL
- SQL results can become Python dicts
- Separation: db.py handles connection, query.py handles logic

Key insight:
This data layer is the foundation.
Every AI project above this reads from here.
The AI never touches this layer directly.

QUESTION FOR YOU:
Why do we return a list of dicts instead of raw SQL rows?
===================================
```

---

## PROJECT 02 — Tool Functions
**Theme: Wrap queries in governed tool functions with standard output shape**

### What you learn
- What a tool function actually is
- Why every tool returns the same shape
- Why filters and results are separated in the output

### What changes from Project 01
- Queries are now wrapped in named functions
- Every function returns a standard dict shape
- Functions have typed parameters

### Input
- Function called with typed arguments

### Output
- Standard dict: tool name, filters, result, row count, source

### Success criteria
- All 5 tool functions return correct standard shape
- Output is valid JSON
- No raw SQL visible outside tools.py

### Files to build

```
project_02_tool_functions/
├── tools.py      # 5 tool functions, all returning standard shape
├── main.py       # calls every tool, prints JSON output
└── README.md
```

### Standard output shape — enforce strictly
```python
{
    "tool": "get_employee_count",
    "filters_applied": {"department": "Technology"},
    "result": {"count": 4},
    "row_count": 1,
    "source": "ai_learning.employees"
}
```

### Tools to build
1. `get_employee_count(department, location, is_active)`
2. `get_employees_by_department(department)`
3. `get_average_salary(department, location)`
4. `get_top_earners(limit, department)`
5. `get_department_summary()`

### Lesson complete message
```
===================================
PROJECT 02 COMPLETE
===================================
What you just built:
- 5 governed tool functions
- Standard output shape across all tools
- Clean separation: tools never know about LLM

Key insight:
These tool functions are exactly what your
headcount MCP server tools.py contains.
The LLM will later call these by name.
It never sees the SQL. Only the output.

QUESTION FOR YOU:
Why does every tool return "filters_applied" 
even when no filters were used?
===================================
```

---

## PROJECT 03 — Structured Output and Token Counting
**Theme: Understand what gets sent to an LLM before sending anything**

### What you learn
- What a token is
- How to count tokens before making an API call
- How to format tool definitions as JSON schemas
- What the LLM actually receives

### What changes from Project 02
- No LLM call yet — just prepare and inspect the payload
- Add token counting
- Build tool schema definitions

### Input
- Tool functions from Project 02

### Output
- Printed payload showing exactly what would be sent to LLM
- Token count for each section

### Success criteria
- Tool schemas are valid JSON
- Token counts print correctly
- Student can see the full API payload before any API call is made

### Files to build

```
project_03_structured_output/
├── schemas.py         # tool definitions in Anthropic format
├── token_counter.py   # count tokens in each payload section
├── payload_builder.py # assembles full API payload and prints it
└── README.md
```

### Key concept to explain in comments
```python
# WHY we are doing this before making any API call:
# Most beginners send requests to LLM without knowing what they sent.
# When it fails, they cannot debug it.
# Always inspect your payload first.
# Tokens = money. Know your cost before you call.

# Token budget breakdown:
# System prompt:  ~500  tokens (your instructions)
# Tool schemas:   ~800  tokens (tool definitions)
# Conversation:   grows with each turn
# Total budget:   200,000 tokens for Claude Sonnet
```

### Lesson complete message
```
===================================
PROJECT 03 COMPLETE
===================================
What you just learned:
- Tokens are the unit of LLM pricing and limits
- Tool schemas are just JSON descriptions of your functions
- The API payload has 3 parts: system, tools, messages
- You can inspect everything before spending money

Key insight:
The LLM never sees your Python functions.
It only sees the JSON schema description.
That description is how it knows what tools exist
and what arguments they need.

QUESTION FOR YOU:
If your tool schema description is vague,
what happens when the LLM tries to fill the arguments?
===================================
```

---

## PROJECT 04 — First LLM Call (No Tools)
**Theme: Make your first real Anthropic API call. No tools yet.**

### What you learn
- How to authenticate with Anthropic API
- How to send a system prompt and user message
- How to read the response
- What the response object looks like

### What changes from Project 03
- First real API call
- No tools yet — just conversation
- Print the raw response object so student sees everything

### Input
- Hardcoded question about employees

### Output
- LLM answer printed to terminal
- Raw response object also printed for inspection

### Success criteria
- API call succeeds
- Response prints correctly
- Student sees that LLM answer is just a guess without tools

### Files to build

```
project_04_first_llm_call/
├── call.py        # makes one API call, prints everything
└── README.md
```

### call.py structure
```python
# WHY: Before adding tools, prove the API connection works.
# Also prove that without tools, LLM GUESSES employee data.
# This is the moment the student sees why tools are necessary.

import anthropic
import json

client = anthropic.Anthropic()  # reads ANTHROPIC_API_KEY from environment

SYSTEM_PROMPT = """You are a Finance Data Assistant.
Answer questions about employees as best you can.
Be honest if you do not know something."""

def ask_without_tools(question: str) -> str:
    response = client.messages.create(
        model="claude-sonnet-4-20250514",
        max_tokens=500,
        system=SYSTEM_PROMPT,
        messages=[{"role": "user", "content": question}]
    )
    return response.content[0].text

def main():
    questions = [
        "How many employees work in Technology?",
        "What is the average salary in Finance?",
        "Who are the top earners?"
    ]
    
    for question in questions:
        print(f"\nQuestion: {question}")
        answer = ask_without_tools(question)
        print(f"LLM Answer: {answer}")
        print("NOTE: This answer is a GUESS. LLM has no access to our database.")
        print("---")

if __name__ == "__main__":
    main()
```

### Lesson complete message
```
===================================
PROJECT 04 COMPLETE
===================================
What you just proved:
- Anthropic API connection works
- LLM answers questions but GUESSES without data access
- The guess is dangerous in a finance context

Key insight:
This is exactly the problem you are solving.
LLM without tools = unreliable answers.
LLM with governed tools = trustworthy answers.

QUESTION FOR YOU:
What would happen if a Finance Manager used
this answer without knowing it was a guess?
===================================
```

---

## PROJECT 05 — First Tool Call
**Theme: Give the LLM one tool and watch it use it**

### What you learn
- How to define a tool schema for the API
- How the LLM requests a tool
- How the app executes the tool
- How the result goes back to the LLM

### What changes from Project 04
- One tool added: get_employee_count
- App now handles tool_use response from LLM
- App calls the real tool function
- App sends result back to LLM

### Input
- User question about headcount

### Output
- LLM answer using real database data
- Print every step: tool request, tool result, final answer

### Success criteria
- LLM correctly requests the tool
- Tool returns real data
- Final answer matches database

### Files to build

```
project_05_tool_calling/
├── one_tool.py    # complete tool calling loop with one tool
└── README.md
```

### one_tool.py — complete implementation
```python
# WHY: This is the most important project in the curriculum.
# This is where you see the full loop for the first time.
# Print EVERYTHING so the student can see each step.

import anthropic
import json
import sys, os
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from project_02_tool_functions.tools import get_employee_count

client = anthropic.Anthropic()

# Step 1: Define tool schema — this is what LLM sees
TOOLS = [
    {
        "name": "get_employee_count",
        "description": "Returns the number of employees. Can filter by department, location, and active status.",
        "input_schema": {
            "type": "object",
            "properties": {
                "department": {
                    "type": "string",
                    "description": "Filter by department name e.g. Technology, Finance, Risk"
                },
                "location": {
                    "type": "string", 
                    "description": "Filter by office location"
                },
                "is_active": {
                    "type": "boolean",
                    "description": "True for active employees only. Default True."
                }
            }
        }
    }
]

def run_with_tool(question: str):
    print(f"\n{'='*50}")
    print(f"USER QUESTION: {question}")
    print(f"{'='*50}")
    
    messages = [{"role": "user", "content": question}]
    
    # Step 2: First API call — LLM decides if it needs a tool
    print("\n[STEP 1] Sending question to LLM with tool definition...")
    response = client.messages.create(
        model="claude-sonnet-4-20250514",
        max_tokens=500,
        system="You are a Finance Data Assistant. Always use tools to answer questions about employees.",
        tools=TOOLS,
        messages=messages
    )
    
    print(f"[STEP 2] LLM response type: {response.stop_reason}")
    
    # Step 3: Check if LLM wants a tool
    if response.stop_reason == "tool_use":
        tool_block = next(b for b in response.content if b.type == "tool_use")
        print(f"\n[STEP 3] LLM requested tool: {tool_block.name}")
        print(f"[STEP 3] With arguments: {json.dumps(tool_block.input, indent=2)}")
        
        # Step 4: APP executes the tool — not the LLM
        print(f"\n[STEP 4] App calling tool function...")
        tool_result = get_employee_count(**tool_block.input)
        print(f"[STEP 4] Tool returned: {json.dumps(tool_result, indent=2)}")
        
        # Step 5: Send result back to LLM
        messages.append({"role": "assistant", "content": response.content})
        messages.append({
            "role": "user",
            "content": [{
                "type": "tool_result",
                "tool_use_id": tool_block.id,
                "content": json.dumps(tool_result)
            }]
        })
        
        # Step 6: Second LLM call — interpret the result
        print(f"\n[STEP 5] Sending tool result back to LLM...")
        final_response = client.messages.create(
            model="claude-sonnet-4-20250514",
            max_tokens=500,
            system="You are a Finance Data Assistant. Interpret tool results clearly.",
            tools=TOOLS,
            messages=messages
        )
        
        final_answer = final_response.content[0].text
        print(f"\n[STEP 6] FINAL ANSWER: {final_answer}")
        return final_answer
    else:
        # LLM answered directly without tool
        answer = response.content[0].text
        print(f"\n[LLM answered directly]: {answer}")
        return answer

def main():
    questions = [
        "How many employees work in Technology?",
        "How many active employees do we have in New York?",
        "What is 2 + 2?"  # This one LLM should answer directly without tool
    ]
    for q in questions:
        run_with_tool(q)

if __name__ == "__main__":
    main()
```

### Lesson complete message
```
===================================
PROJECT 05 COMPLETE
===================================
What you just built:
- Complete tool calling loop
- LLM requested the tool
- App executed the tool
- Real database data came back
- LLM gave a trustworthy answer

What you saw in the output:
- STEP 1: Question sent with tool definition
- STEP 2: LLM said "tool_use" not "end_turn"
- STEP 3: LLM filled the arguments correctly
- STEP 4: App called the real function
- STEP 5: Result sent back
- STEP 6: Final answer using real data

Key insight:
The LLM never touched the database.
It only saw the result the app sent it.

QUESTION FOR YOU:
When the user asked "what is 2+2",
why did the LLM NOT use the tool?
===================================
```

---

## PROJECT 06 — Agent Loop (Multiple Tools)
**Theme: Give the LLM all 5 tools and let it decide which ones to use**

### What you learn
- How a real agent loop works
- How the LLM picks between multiple tools
- How to handle multiple tool calls in sequence
- How to build the while loop that drives the agent

### What changes from Project 05
- All 5 tools registered
- While loop replaces single tool call
- LLM may call multiple tools to answer one question

### Input
- Complex questions requiring multiple tools

### Output
- Each tool call printed as it happens
- Final answer using combined tool results

### Success criteria
- Agent correctly uses multiple tools for complex questions
- Loop exits cleanly when LLM is satisfied
- No infinite loops

### Files to build

```
project_06_agent_loop/
├── agent.py      # full agent loop with all 5 tools
└── README.md
```

### Agent loop structure
```python
# WHY: A single tool call is not an agent.
# An agent is the LOOP that keeps calling tools
# until the LLM has enough information to answer.
# This while loop is the heart of every agentic system.

def run_agent(question: str):
    messages = [{"role": "user", "content": question}]
    turn = 0
    
    while True:
        turn += 1
        print(f"\n[AGENT TURN {turn}]")
        
        response = client.messages.create(
            model="claude-sonnet-4-20250514",
            max_tokens=1000,
            system=SYSTEM_PROMPT,
            tools=ALL_TOOLS,
            messages=messages
        )
        
        # Exit condition — LLM is done
        if response.stop_reason == "end_turn":
            final_answer = response.content[0].text
            print(f"\n[AGENT DONE] Final answer: {final_answer}")
            return final_answer
        
        # Tool use — execute and continue loop
        if response.stop_reason == "tool_use":
            messages.append({"role": "assistant", "content": response.content})
            
            # Handle ALL tool calls in this turn
            tool_results = []
            for block in response.content:
                if block.type == "tool_use":
                    print(f"  [TOOL] {block.name}({block.input})")
                    result = execute_tool(block.name, block.input)
                    tool_results.append({
                        "type": "tool_result",
                        "tool_use_id": block.id,
                        "content": json.dumps(result)
                    })
            
            messages.append({"role": "user", "content": tool_results})
```

### Lesson complete message
```
===================================
PROJECT 06 COMPLETE
===================================
What you just built:
- A real agent loop
- Multiple tools available
- LLM chose which tools to use
- Loop continued until LLM was satisfied

Key insight:
This while loop IS the agentic workflow.
LangChain, LangGraph, Nova — they all
run a version of this same loop.
The frameworks just add structure around it.

QUESTION FOR YOU:
What would happen if the LLM kept calling
tools forever and never said end_turn?
How would you protect against that?
===================================
```

---

## PROJECT 07 — Skill File
**Theme: Move all prompts out of code into SKILL.md**

### What you learn
- Why hardcoded prompts are a governance problem
- How to load instructions from a file
- How the skill file becomes the single source of truth for LLM behavior
- How to separate stable config from dynamic data

### What changes from Project 06
- System prompt removed from code
- SKILL.md created with role, rules, workflow
- App loads skill at startup
- Code has zero business logic — only infrastructure

### Input
- SKILL.md file
- User question

### Output
- Same agent behavior as Project 06
- But now behavior is controlled by the file, not the code

### Success criteria
- Change SKILL.md and agent behavior changes
- Code never needs to change when business rules change
- Student can see the separation clearly

### Files to build

```
project_07_skill_file/
├── SKILL.md      # role, rules, workflow, tool references
├── agent.py      # loads skill, runs agent — no hardcoded prompts
└── README.md
```

### SKILL.md template
```markdown
# SKILL: Employee Data Assistant

## ROLE
You are a Finance Data Assistant helping analysts understand
employee headcount and salary data.

## GOAL
Answer questions about employees using only governed tools.
Never guess. Never calculate. Only interpret tool outputs.

## RULES
- Always use a tool when the question is about data
- Never state a number you did not receive from a tool
- If no tool can answer the question, say so clearly
- Cite which tool provided each number in your answer

## WORKFLOW
1. Understand what the user is asking
2. Identify which tool or tools can answer it
3. Call the tools in logical order
4. Reconcile results if multiple tools used
5. Compose a clear answer citing tool sources

## TOOLS AVAILABLE
(Tools are loaded dynamically at runtime — see tool registry)

## OUTPUT FORMAT
- Lead with the direct answer
- Follow with supporting detail
- End with data source confirmation
```

### Lesson complete message
```
===================================
PROJECT 07 COMPLETE
===================================
What you just built:
- Skill file as the behavior contract
- Zero hardcoded prompts in code
- Agent behavior is now governed and auditable

Key insight:
SKILL.md is now your audit artifact.
When someone asks "why did the agent say that"
you point to the skill version.
This is what makes behavior governable.

QUESTION FOR YOU:
If you have 10 different finance use cases,
would you have 10 SKILL.md files or one?
Why?
===================================
```

---

## PROJECT 08 — MCP Server via stdio
**Theme: Expose tools as an MCP server over stdin/stdout**

### What you learn
- What stdio transport means
- How Cursor and Claude Desktop use MCP servers locally
- How JSON-RPC protocol works
- How tools become discoverable via tools/list

### What changes from Project 07
- Tools are no longer imported directly
- Tools are exposed via an MCP server process
- Client spawns server as subprocess and talks via JSON

### Input
- JSON messages on stdin

### Output
- JSON responses on stdout

### Success criteria
- tools/list returns all 5 tools
- tools/call executes correctly
- Client can discover and call tools without importing them

### Files to build

```
project_08_mcp_stdio/
├── server.py     # MCP server reading from stdin
├── client.py     # spawns server, sends JSON, reads response
└── README.md
```

### Lesson complete message
```
===================================
PROJECT 08 COMPLETE
===================================
What you just built:
- MCP server via stdio
- Tool discovery via tools/list
- Tool execution via tools/call

Key insight:
This is exactly how Cursor talks to MCP servers.
When you configure an MCP server in Cursor,
it spawns a process and communicates via stdin/stdout.
Your tools are now discoverable by any MCP client.

QUESTION FOR YOU:
Why does stdio work for local tools
but not for enterprise shared tools?
===================================
```

---

## PROJECT 09 — MCP Server via FastAPI HTTP
**Theme: Move MCP server from stdio to HTTP — enterprise pattern**

### What you learn
- Why HTTP is better than stdio for enterprise
- How FastAPI exposes tools as endpoints
- How multiple callers share one tool server
- How tool discovery works over HTTP

### What changes from Project 08
- stdio replaced by FastAPI HTTP server
- Server runs continuously, not per-request
- Multiple clients can call same server
- GET /tools for discovery, POST /tools/{name} for execution

### Input
- HTTP POST requests with JSON body

### Output
- HTTP JSON responses

### Success criteria
- Server starts and stays running
- GET /tools returns tool inventory
- POST /tools/get_employee_count returns correct data
- Client calls server over HTTP successfully

### Files to build

```
project_09_mcp_fastapi/
├── server.py     # FastAPI MCP server always running
├── client.py     # HTTP client calling the server
└── README.md
```

### Lesson complete message
```
===================================
PROJECT 09 COMPLETE
===================================
What you just built:
- Enterprise MCP server over HTTP
- Always-running centralized tool server
- Multiple callers can share one tool registry

Key insight:
This is your headcount system's mcp_server.py.
Nova calls this server to execute tools.
The server is the governed boundary.
Nothing inside it uses an LLM.

QUESTION FOR YOU:
Who should be allowed to call your MCP server?
How would you add authentication?
===================================
```

---

## PROJECT 10 — Conversation Memory (Buffer)
**Theme: Build a chat app that remembers the current conversation**

### What you learn
- What conversation history is
- How to append turns correctly
- Why every API call needs full history
- How to build a terminal chat loop

### What changes from Project 09
- First interactive chat application
- History grows with each turn
- App manages the message list
- User can ask follow-up questions

### Input
- User types questions in terminal

### Output
- Conversational answers that reference previous turns

### Success criteria
- User can ask "and what about Finance?" after asking about Technology
- Agent correctly uses context from previous turns
- History is printed at end of session

### Files to build

```
project_10_conversation_memory/
├── chat.py       # interactive terminal chat with history
└── README.md
```

### Lesson complete message
```
===================================
PROJECT 10 COMPLETE
===================================
What you just built:
- Interactive chat with conversation memory
- Full history sent with every API call
- Follow-up questions work correctly

Key insight:
The LLM has NO memory between API calls.
YOUR APP holds the memory.
You rebuild the full context every single time.
This is why context window size matters.

QUESTION FOR YOU:
If a conversation has 100 turns and each turn
is 200 tokens, how many tokens is your history?
What happens when you approach the context limit?
===================================
```

---

## PROJECT 11 — Summary Memory (Compression)
**Theme: Automatically compress old conversation history**

### What you learn
- When context window overflow happens
- How to count tokens programmatically
- How to summarize old turns using LLM
- How to combine summary with recent turns

### What changes from Project 10
- Token counter added
- Automatic summarization when threshold reached
- History replaced with summary + recent turns
- Student sees the compression happen in real time

### Input
- Long conversation that exceeds token threshold

### Output
- Compressed history printed when summarization triggers
- Conversation continues seamlessly after compression

### Success criteria
- Summarization triggers automatically at threshold
- Conversation remains coherent after compression
- Token count stays manageable

### Files to build

```
project_11_summary_memory/
├── memory.py     # ConversationMemory class with auto-summarization
├── chat.py       # chat app using memory class
└── README.md
```

### memory.py structure
```python
class ConversationMemory:
    def __init__(self, max_tokens=8000, keep_recent=5):
        self.history = []
        self.summary = ""
        self.max_tokens = max_tokens
        self.keep_recent = keep_recent
    
    def add_turn(self, role, content):
        # Add to history
        # Check token count
        # If over limit, summarize old turns
        pass
    
    def get_messages(self):
        # Return summary block + recent turns
        # This is what gets sent to API every time
        pass
    
    def _summarize(self, turns_to_compress):
        # Call LLM to summarize old turns
        # Replace them with one summary block
        pass
    
    def token_count(self):
        # Count tokens in current history
        pass
```

### Lesson complete message
```
===================================
PROJECT 11 COMPLETE
===================================
What you just built:
- Automatic conversation compression
- Token-aware memory management
- Seamless long conversations

Key insight:
This is what LangChain's ConversationSummaryBufferMemory does.
You just built the core of it yourself.
Now when you use LangChain's version, you know exactly what it does.

QUESTION FOR YOU:
What information should NEVER be summarized away?
What must always stay in the recent turns?
===================================
```

---

## PROJECT 12 — LangChain Basic
**Theme: Replace your manual loop with LangChain**

### What you learn
- What LangChain actually is under the hood
- How it replaces the while loop you wrote in Project 06
- How ChatAnthropic wraps the Anthropic API
- What LangChain saves you from writing

### What changes from Project 11
- Manual API calls replaced by LangChain
- Same tools, same behavior
- Less code, same result

### Input
- Same questions as before

### Output
- Same answers — but LangChain manages the loop

### Success criteria
- LangChain agent gives same answers as manual agent
- Student sees that LangChain is just a structured version of the loop they already built

### Files to build

```
project_12_langchain_basic/
├── agent.py      # LangChain agent wrapping same tools
└── README.md
```

### agent.py structure
```python
# WHY: Now that you built the loop yourself in Projects 05 and 06,
# you understand exactly what LangChain is doing for you.
# It is not magic. It is your while loop with more features.

from langchain_anthropic import ChatAnthropic
from langchain.agents import create_tool_calling_agent, AgentExecutor
from langchain_core.prompts import ChatPromptTemplate

# Same tools as before — just wrapped in @tool decorator
from langchain.tools import tool

@tool
def get_employee_count(department: str = None, location: str = None) -> str:
    """Returns the number of employees filtered by department and location"""
    # Call your existing tool function
    pass

# Build agent
llm = ChatAnthropic(model="claude-sonnet-4-20250514")
tools = [get_employee_count]  # add all tools
prompt = ChatPromptTemplate.from_messages([...])
agent = create_tool_calling_agent(llm, tools, prompt)
executor = AgentExecutor(agent=agent, tools=tools, verbose=True)

# Run — verbose=True shows every step, just like your manual prints
result = executor.invoke({"input": "How many people in Technology?"})
```

### Lesson complete message
```
===================================
PROJECT 12 COMPLETE
===================================
What you just learned:
- LangChain replaces your while loop
- verbose=True shows the same steps you printed manually
- ChatAnthropic wraps the Anthropic API
- AgentExecutor is your agent loop

Key insight:
LangChain did not do anything new.
It just packaged what you already built
into a reusable, structured framework.
You understand it because you built it first.

QUESTION FOR YOU:
When would you NOT use LangChain
and instead write the loop yourself?
===================================
```

---

## PROJECT 13 — LangChain Tools from MCP
**Theme: Connect LangChain agent to your MCP server for tool discovery**

### What you learn
- How LangChain can discover tools from MCP server at runtime
- How to convert MCP tool schemas to LangChain tool format
- Why this is the enterprise pattern

### What changes from Project 12
- Tools no longer hardcoded in agent
- Tools fetched from MCP server at startup
- Adding a new tool to MCP server automatically available to agent

### Files to build

```
project_13_langchain_mcp_tools/
├── tool_fetcher.py   # fetches tools from MCP server, converts to LangChain format
├── agent.py          # LangChain agent using dynamic tools
└── README.md
```

### Lesson complete message
```
===================================
PROJECT 13 COMPLETE
===================================
What you just built:
- Dynamic tool discovery from MCP server
- LangChain agent with runtime tool loading
- Zero hardcoded tool definitions in agent

Key insight:
This is the enterprise pattern.
Deploy a new tool to MCP server.
Every agent picks it up automatically.
No code changes. No redeployment of agents.

QUESTION FOR YOU:
What governance step is missing here?
Who approves a new tool before agents can use it?
===================================
```

---

## PROJECT 14 — LangChain Memory (Built-in)
**Theme: Use LangChain's built-in memory instead of your custom one**

### What you learn
- LangChain memory classes and when to use each
- ConversationBufferMemory vs ConversationSummaryBufferMemory
- How LangChain manages history internally
- When to use LangChain memory vs custom memory

### What changes from Project 13
- Custom memory class replaced by LangChain memory
- Student sees LangChain doing what they built in Project 11

### Files to build

```
project_14_langchain_memory/
├── chat.py       # LangChain agent with built-in memory
└── README.md
```

### Lesson complete message
```
===================================
PROJECT 14 COMPLETE
===================================
What you just learned:
- LangChain has 3 memory types built in
- ConversationSummaryBufferMemory is the most useful
- You understand it because you built it from scratch in Project 11

Memory types summary:
- BufferMemory: keeps everything, overflows eventually
- SummaryMemory: always summarizes, loses recent detail
- SummaryBufferMemory: best of both — use this in production

QUESTION FOR YOU:
For your headcount system, which memory type makes sense?
Or do you need memory at all?
===================================
```

---

## PROJECT 15 — Skill File + MCP + LangChain Combined
**Theme: Connect all three concepts into one clean system**

### What you learn
- How SKILL.md, MCP server, and LangChain work together
- How the startup sequence loads all three layers
- Why this is the clean enterprise pattern

### What changes from Project 14
- SKILL.md loaded as system prompt
- Tools fetched from MCP server
- LangChain manages the agent loop
- Memory manages the conversation

### Success criteria
- Change SKILL.md — behavior changes without code change
- Add tool to MCP server — agent uses it automatically
- Conversation memory works across turns

### Files to build

```
project_15_skill_plus_mcp/
├── SKILL.md          # behavior contract
├── startup.py        # loads skill + fetches tools
├── agent.py          # LangChain agent with all layers connected
├── chat.py           # terminal chat using the full stack
└── README.md
```

### Lesson complete message
```
===================================
PROJECT 15 COMPLETE
===================================
What you just built:
- Complete governed agentic system
- SKILL.md = behavior contract
- MCP server = tool registry
- LangChain = orchestration loop
- Memory = conversation context

This is your headcount system architecture
in a clean, teachable form.

QUESTION FOR YOU:
Draw the flow from user question to final answer.
Name every layer the request passes through.
===================================
```

---

## PROJECT 16 — Multi-Tool Agent (Complex Questions)
**Theme: Handle questions that require 3+ tools in sequence**

### What you learn
- How agents chain multiple tool calls
- How results from one tool inform the next tool call
- How to handle tool call order and dependencies
- How to detect when the agent is going in circles

### New tools to add
- `compare_departments(dept1, dept2)` — uses results from other tools
- `get_variance_explanation(metric, threshold)` — finance narrative tool

### Success criteria
- Agent correctly answers: "Compare Technology and Finance by headcount and salary, identify which department is over budget"
- Agent calls 3+ tools in correct sequence
- Final answer synthesizes all tool results

### Lesson complete message
```
===================================
PROJECT 16 COMPLETE
===================================
What you just built:
- Multi-tool orchestration
- Sequential tool chaining
- Result synthesis across tools

Key insight:
This is the finance variance commentary pattern.
Agent pulls headcount, pulls budget, compares,
identifies drivers, composes narrative.
Your headcount walk is exactly this pattern.

QUESTION FOR YOU:
What is the maximum number of tool calls
you would allow before forcing the agent to answer?
Why does this limit matter in a finance context?
===================================
```

---

## PROJECT 17 — Human in the Loop
**Theme: Pause the agent and ask a human to approve before continuing**

### What you learn
- What human in the loop means architecturally
- How to pause an agent at a specific step
- How to resume after human approval
- When human approval is required in finance

### What changes from Project 16
- Agent pauses before sending any narrative to user
- Human must type APPROVE or REJECT
- If rejected, agent revises and asks again

### Success criteria
- Agent pauses at approval checkpoint
- Human can reject and agent revises
- Approved answer is clearly marked as human-reviewed

### Files to build

```
project_17_human_in_loop/
├── agent.py          # agent with approval checkpoint
├── approver.py       # human approval interface
└── README.md
```

### Lesson complete message
```
===================================
PROJECT 17 COMPLETE
===================================
What you just built:
- Human approval checkpoint in agent loop
- Revision on rejection
- Audit trail of approval

Key insight:
This is the most important governance pattern
in enterprise AI.
In finance, no AI output should reach leadership
without human review.
The checkpoint is not a weakness — it is the trust mechanism.

QUESTION FOR YOU:
In your headcount system, at what point
should the human checkpoint happen?
Before or after the narrative is composed?
===================================
```

---

## PROJECT 18 — LangGraph for Complex Workflows
**Theme: Replace LangChain linear loop with LangGraph branching workflow**

### What you learn
- What LangGraph adds over LangChain
- How to define nodes and edges in a graph
- How the LLM decides which branch to take
- When LangGraph is worth the complexity

### What changes from Project 17
- Linear agent replaced by graph with branches
- Different question types route to different tool sets
- Human approval is a graph node

### Graph nodes
- `classify_intent` — routes to headcount branch or salary branch
- `headcount_tools` — tools for headcount questions
- `salary_tools` — tools for salary questions
- `human_review` — approval checkpoint
- `compose_answer` — final narrative

### Lesson complete message
```
===================================
PROJECT 18 COMPLETE
===================================
What you just built:
- LangGraph workflow with branching
- Intent classification as routing logic
- Separate tool sets for different intents

Key insight:
LangGraph is for when one linear loop is not enough.
If your agent needs to branch, merge, or loop back,
LangGraph gives you the structure.
For most finance use cases, LangChain is sufficient.
Use LangGraph when you have multiple distinct workflows.

QUESTION FOR YOU:
In your headcount system, is there a branching decision?
What would the graph look like?
===================================
```

---

## PROJECT 19 — Finance Assistant (Your Headcount System Rebuilt Clean)
**Theme: Rebuild your actual headcount system using everything learned**

### What you learn
- How to apply all 18 projects to a real finance use case
- How to structure a production-ready finance AI system
- How to write a SKILL.md for a real finance workflow

### What this builds
- Headcount walk assistant
- Supports: checkpoints, net adds, attrition, workforce mix
- Narrative generation with human approval
- Conversation memory for multi-turn analysis

### Files to build

```
project_19_finance_assistant/
├── SKILL.md              # headcount walk skill
├── mcp_server/
│   ├── server.py         # FastAPI MCP server
│   └── tools.py          # headcount tools (simplified version)
├── agent/
│   ├── startup.py        # load skill + fetch tools
│   ├── agent.py          # LangChain agent
│   └── memory.py         # conversation memory
├── chat.py               # terminal chat interface
└── README.md
```

### Lesson complete message
```
===================================
PROJECT 19 COMPLETE
===================================
What you just built:
- A working finance AI assistant
- Based on your actual headcount system architecture
- All layers correctly separated
- Governed, auditable, explainable

This is your portfolio piece.
This is what you demo to your manager.
This is what you put on LinkedIn.

QUESTION FOR YOU:
What would you need to add to make this
production-ready at Wells Fargo?
Think about: auth, logging, audit trail,
data access controls, error handling.
===================================
```

---

## PROJECT 20 — Enterprise Agent (Production Patterns)
**Theme: Add production-grade patterns to the finance assistant**

### What you learn
- How to add authentication to MCP server
- How to log every tool call for audit
- How to handle errors gracefully
- How to add rate limiting
- How to write an agent health check

### What changes from Project 19
- Auth header required for MCP server calls
- Every tool call logged with timestamp, user, result
- Errors return structured error JSON, never crash
- Health endpoint shows server status and tool count
- Rate limiter prevents abuse

### New files

```
project_20_enterprise_agent/
├── SKILL.md
├── mcp_server/
│   ├── server.py         # with auth + logging + rate limiting
│   ├── tools.py
│   ├── auth.py           # API key validation
│   ├── logger.py         # structured audit logging
│   └── rate_limiter.py   # simple rate limiter
├── agent/
│   ├── agent.py
│   └── error_handler.py  # graceful error handling
├── audit_log.jsonl        # append-only audit log
└── README.md
```

### Lesson complete message
```
===================================
PROJECT 20 COMPLETE — CURRICULUM COMPLETE
===================================
What you built across 20 projects:

01. Direct DB query — data foundation
02. Tool functions — governed computation
03. Token counting — cost awareness
04. First LLM call — API connection
05. Tool calling — the core loop
06. Agent loop — the while loop
07. Skill file — behavior governance
08. MCP stdio — local protocol
09. MCP FastAPI — enterprise protocol
10. Buffer memory — conversation history
11. Summary memory — compression
12. LangChain basic — framework understanding
13. LangChain + MCP — dynamic tool discovery
14. LangChain memory — framework memory
15. Full stack — all layers combined
16. Multi-tool — complex orchestration
17. Human in loop — approval governance
18. LangGraph — branching workflows
19. Finance assistant — real use case
20. Enterprise patterns — production ready

Where you started:
- Strong data architect, limited AI hands-on

Where you are now:
- Can build, explain, and govern enterprise AI systems
- Understand every layer from database to LLM
- Can speak to both technical and business audiences
- Have a working portfolio project

FINAL QUESTION:
Write one paragraph explaining your headcount system
to a CFO who has never heard of MCP or LangChain.
Use no technical terms.
===================================
```

---

## PROGRESS TRACKER (PROGRESS.md)

Claude Code should update this file after each project completes.

```markdown
# Learning Progress

| Project | Name | Status | Date | Key Insight |
|---------|------|--------|------|-------------|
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

Status: ⬜ Not started | 🔄 In progress | ✅ Complete
```

---

## HOW TO START

Tell Claude Code exactly this:

> "Read this curriculum document completely.
> Then start Project 01.
> Build it completely.
> Run it.
> Print the lesson complete message.
> Ask me the question.
> Wait for my answer before starting Project 02."
```
