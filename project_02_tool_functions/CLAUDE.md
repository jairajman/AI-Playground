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
