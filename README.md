# AI Playground

A progressive 20-project AI engineering learning curriculum.
Starts with pure Python database queries and builds up to a production-grade enterprise AI agent.

## Setup

1. Copy `.env.example` to `.env` and fill in your credentials
2. Run `shared/setup.sql` against your MySQL instance to create the database
3. Install dependencies: `pip install -r requirements.txt`
4. Check `PROGRESS.md` for where to start

## Structure

Each `project_XX_*` folder is a self-contained learning project with its own `CLAUDE.md` and `README.md`.
The `shared/` folder contains database code used by all projects — never duplicate it.
