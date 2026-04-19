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
