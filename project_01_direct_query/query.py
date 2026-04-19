# WHY: Before adding any AI, prove we can get clean data from the database.
# If the data layer is broken, nothing above it will work.
# This is the foundation every project in this curriculum stands on.

import sys
import os

# WHY: We add the workspace root to sys.path so Python can find shared/.
# Without this, "from shared.db import get_connection" would fail because
# Python only looks in the current folder by default.
sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from shared.db import get_connection


def get_employees_by_department(department: str) -> list:
    """
    Query all active employees in a given department.

    WHY return a list of dicts instead of raw cursor rows?
    - Dicts are self-documenting: row["name"] beats row[0]
    - Dicts are JSON-serializable — ready for APIs, LLMs, logs
    - Callers don't need to know column order or cursor internals
    - This is the contract every project above relies on

    Returns: list of dicts, one per employee
    """
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)  # WHY dictionary=True: returns dicts not tuples

    cursor.execute(
        "SELECT id, name, role, location, salary, hire_date, is_active "
        "FROM employees "
        "WHERE department = %s AND is_active = TRUE "
        "ORDER BY name",
        (department,)                      # WHY tuple: prevents SQL injection
    )

    rows = cursor.fetchall()

    cursor.close()
    conn.close()                           # WHY close: return connection to the pool

    return rows


def main():
    """
    Run queries for the three departments in our database.
    This proves the data layer works before we add any AI on top.
    """
    departments = ["Technology", "Finance", "Risk"]

    for dept in departments:
        employees = get_employees_by_department(dept)

        print(f"\n=== {dept} ({len(employees)} employees) ===")
        for emp in employees:
            print(f"  {emp['name']:<20} | {emp['role']:<10} | {emp['location']}")

    # Lesson complete banner
    print("""
===================================
PROJECT 01 COMPLETE
===================================
What you just proved:
- Python can connect to MySQL
- SQL results can become Python dicts
- Separation: db.py handles connection, query.py handles logic

Key insight:
This data layer is the foundation.
Every AI project above this reads from here.
The AI never touches this layer directly.

QUESTION FOR YOU:
Why do we return a list of dicts instead of raw SQL rows?
===================================""")


if __name__ == "__main__":
    main()
