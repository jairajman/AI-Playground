# Project 24 — LangGraph Multi-Agent Orchestration

## Track 7 — Multi-Agent Systems

## What this project teaches
- How LangGraph coordinates multiple specialist agents
- How to define agent-to-agent communication as graph edges
- How parallel agent execution works
- How to handle agent failures in a graph

## What is in this folder
- graph.py — LangGraph graph with multiple agent nodes

## Graph nodes
- intent_classifier → determines which agents are needed
- headcount_agent → specialist (from Project 22)
- salary_agent → specialist (from Project 22)
- document_agent → RAG specialist (from Project 19)
- synthesis_agent → combines all results
- human_review → approval checkpoint (from Project 17)

## Graph edges
intent → headcount (headcount question)
intent → salary (salary question)
intent → document (policy question)
intent → [headcount, salary] (comparison — parallel)
all → synthesis → human_review → done

## What comes next
Project 25 builds the evaluation framework to test all agents
