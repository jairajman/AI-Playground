# WHY: This is the ONLY place in the entire workspace where MySQL connection
# logic lives. Every project imports from here. Never copy this code.
# If the connection changes (host, port, SSL), you fix it in ONE place.

import os
import mysql.connector
from dotenv import load_dotenv

# WHY: Load .env file so credentials never appear in code.
# .env is gitignored — credentials stay off GitHub.
load_dotenv()


def get_connection():
    """
    Returns a live MySQL connection using credentials from environment variables.

    WHY return a connection object instead of running queries here?
    Because different callers need different things — some run one query,
    some run many queries in a transaction. Let the caller decide.
    """
    return mysql.connector.connect(
        host=os.getenv("DB_HOST", "localhost"),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        database=os.getenv("DB_NAME", "ai_learning")
    )
