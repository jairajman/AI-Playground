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
