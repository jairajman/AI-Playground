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
