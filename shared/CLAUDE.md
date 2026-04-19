# Shared Layer

## What lives here
- db.py — the ONLY place MySQL connection logic lives
  Import this in every project. Never copy it.
- setup.sql — run this once to create the database and sample data

## Rules
- Never modify db.py without updating all projects that use it
- Never duplicate database connection logic in project files
- Always import: from shared.db import get_connection

## Database
- Database name: ai_learning
- Tables: employees, departments
- Connection reads from environment variables

## How to import from project folders
import sys, os
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from shared.db import get_connection
