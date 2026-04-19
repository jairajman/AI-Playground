# Project 14 — LangChain Memory

**Theme: Use LangChain's built-in memory — you already understand it from Project 11.**

## What you learn
- LangChain memory classes and when to use each
- Why ConversationSummaryBufferMemory is best for production

## How to run
```
python -m project_14_langchain_memory.chat
```

## Memory types compared
| Type | Keeps everything | Summarizes old | Best for |
|------|-----------------|----------------|----------|
| BufferMemory | Yes | No | Short sessions |
| SummaryMemory | No | Always | Very long sessions |
| SummaryBufferMemory | Recent only | Old turns | Production |
