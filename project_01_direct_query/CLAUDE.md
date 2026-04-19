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
