# Project 19 — Classic RAG (Document Retrieval)

## Track 6 — Retrieval and Knowledge

## What this project teaches
- How vector embeddings work
- How to chunk and embed documents correctly
- How cosine similarity retrieval works
- When RAG is correct vs WRONG

## Critical distinction — enforce strictly
RAG is RIGHT for:
  "What does our headcount policy say about contractors?"
  "Find the CFO commentary from last quarter"
  "What are the budget variance rules?"

RAG is WRONG for:
  "What is headcount for Technology?" → use governed tool
  "What is the average salary?" → use governed tool
  Any number that needs to be auditable → use governed tool

## What is in this folder
- retriever.py — embeds documents from MySQL, retrieves by cosine similarity
- chat.py — agent that answers policy questions using retrieval

## Document source
Uses the documents table in MySQL (added in setup.sql).
5 policy and guideline documents seeded.

## What comes next
Project 20 combines RAG with governed tools in one hybrid agent
