# Project 09b — MCP Tool with Dynamic SQL Builder

## Track 2 — MCP Implementations

## What this project teaches
- How to build SQL dynamically inside a tool function
- Why parameterized SQL is safe — LLM never writes SQL
- How a column whitelist prevents SQL injection and data leaks
- The difference between parameterized tools and free SQL execution

## What is in this folder
- server.py — FastAPI MCP server with run_filtered_query tool added
- client.py — client testing the dynamic query tool

## The governance boundary
LLM passes parameters (table, filters, columns).
Tool validates everything against approved whitelists.
Tool builds the SQL. LLM never sees or writes SQL.

## Approved whitelists — enforce strictly
APPROVED_TABLES = ["employees", "departments"]
APPROVED_COLUMNS = ["name", "department", "role", "location",
                    "salary", "hire_date", "is_active"]

## What comes next
Project 10 adds conversation memory
