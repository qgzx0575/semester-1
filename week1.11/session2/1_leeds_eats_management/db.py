"""Shared database helpers for every department."""

import sqlite3
from pathlib import Path

DB_PATH = Path("leeds_eats.db")


def get_connection():
    """Open leeds_eats.db with foreign keys turned on, and return the connection.

    Stops with a clear message if the file is missing: otherwise sqlite3.connect()
    would quietly create a new, empty database. SQLite turns foreign keys off
    for every new connection, so this runs the PRAGMA each time.
    """
    if not DB_PATH.exists():
        raise SystemExit(f"Can't find {DB_PATH.resolve()}. Run this from the folder that contains leeds_eats.db.")
    conn = sqlite3.connect(DB_PATH)
    conn.execute("PRAGMA foreign_keys = ON;")
    return conn


def ask_int(prompt):
    """Show the prompt and keep asking until the user types a whole number.

    Returns the number as an int.
    """
    while True:
        text = input(prompt).strip()
        if text.isdigit():
            return int(text)
        print("Please type a whole number.")
