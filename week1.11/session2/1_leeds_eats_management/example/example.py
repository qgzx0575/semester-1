"""Using SQL from Python: a reference for the management tool.

Run it with: python example.py

Each function shows one pattern. When you're stuck, find the one that does
something similar to what you need.
"""

import sqlite3
from pathlib import Path

DB_PATH = Path("leeds_eats.db")

def get_connection():
    """Open leeds_eats.db and return the connection.

    Foreign keys are off by default in SQLite, for every new connection, so
    turn them on straight away.
    """
    conn = sqlite3.connect(DB_PATH)
    conn.execute("PRAGMA foreign_keys = ON;")
    return conn


def show_restaurants(conn):
    """Many rows: run a query, fetch every row with fetchall() and loop over them.

    Each row is a tuple, with the columns in the same order as the SELECT.
    """
    query = """
        SELECT name, cuisine, hygiene_rating
        FROM restaurants
        ORDER BY name;
    """
    rows = conn.execute(query).fetchall()

    print(f"{len(rows)} restaurants:")
    for name, cuisine, rating in rows:
        print(f"  {name:<25} {cuisine or '':<12} hygiene {rating}")


def show_average_price(conn):
    """One row: fetchone() returns a single tuple, or None if there are no rows.

    Even a single value comes back inside a tuple, so take item [0].
    """
    row = conn.execute("SELECT ROUND(AVG(price), 2) FROM menu_items;").fetchone()
    print(f"Average menu item price: £{row[0]:.2f}")


def show_restaurants_by_cuisine(conn, cuisine):
    """User input: each ? in the query is filled from a tuple, in order.

    A one-item tuple needs a trailing comma: (cuisine,) not (cuisine).
    """
    query = "SELECT name, postcode FROM restaurants WHERE cuisine = ?;"
    rows = conn.execute(query, (cuisine,)).fetchall()

    if not rows:
        print(f"No {cuisine} restaurants found.")
        return

    print(f"{cuisine} restaurants:")
    for name, postcode in rows:
        print(f"  {name} ({postcode})")


def count_orders(conn, customer_id, restaurant_id):
    """Two ?s need two values in the tuple, in the same order as the ?s."""
    query = """
        SELECT COUNT(*)
        FROM orders
        WHERE customer_id = ? AND restaurant_id = ?;
    """
    count = conn.execute(query, (customer_id, restaurant_id)).fetchone()[0]
    print(f"Customer {customer_id} has {count} order(s) from restaurant {restaurant_id}.")


def injection_demo(conn):
    """Why user input goes in through ?, never an f-string.

    With an f-string, the input "0 OR 1=1" becomes part of the SQL and the
    WHERE is always true, so every customer's email leaks. With ?, the whole
    input is treated as one value, and no customer has that ID.
    """
    user_input = "0 OR 1=1"

    unsafe = f"SELECT name, email FROM customers WHERE customer_id = {user_input};"
    leaked = conn.execute(unsafe).fetchall()
    print(f"f-string version returned {len(leaked)} customers: every email leaked.")

    safe = "SELECT name, email FROM customers WHERE customer_id = ?;"
    rows = conn.execute(safe, (user_input,)).fetchall()
    print(f"? version returned {len(rows)} customers.")


def change_data_demo(conn):
    """Changing data: INSERT, UPDATE and DELETE are only saved after commit().

    Adds a test dish, changes its price, commits, then deletes it again so
    running this file twice leaves the database as it was. lastrowid gives
    the ID of the row just inserted. conn.rollback() would undo everything
    since the last commit.
    """
    cursor = conn.execute(
        "INSERT INTO menu_items (restaurant_id, name, price, is_vegetarian) VALUES (?, ?, ?, ?);",
        (1, "Test dish", 4.50, 1),
    )
    new_id = cursor.lastrowid
    print(f"Inserted menu item {new_id}.")

    conn.execute("UPDATE menu_items SET price = ? WHERE item_id = ?;", (5.00, new_id))
    conn.commit()
    print("Committed: the change is saved.")

    conn.execute("DELETE FROM menu_items WHERE item_id = ?;", (new_id,))
    conn.commit()
    print(f"Deleted menu item {new_id} and committed again.")


def error_demo(conn):
    """Catching errors: the database refuses data that breaks a constraint.

    Restaurant 99999 doesn't exist, so the foreign key rejects the INSERT.
    sqlite3.IntegrityError covers FOREIGN KEY, UNIQUE, NOT NULL and CHECK.
    sqlite3.OperationalError is what you get for a typo in your SQL.
    Without try/except, the error would crash the program.
    """
    try:
        conn.execute(
            "INSERT INTO menu_items (restaurant_id, name, price) VALUES (?, ?, ?);",
            (99999, "Ghost dish", 3.00),
        )
        conn.commit()
    except sqlite3.IntegrityError as error:
        conn.rollback()
        print(f"The database refused it: {error}")


def chart_demo(conn):
    """A chart: turn query results into a matplotlib bar chart.

    matplotlib wants one list per axis, so zip(*rows) splits the list of
    (name, count) tuples into a tuple of names and a tuple of counts.
    """
    import matplotlib.pyplot as plt

    rows = conn.execute("""
        SELECT r.name, COUNT(m.item_id) AS items
        FROM restaurants r
        LEFT JOIN menu_items m ON r.restaurant_id = m.restaurant_id
        GROUP BY r.restaurant_id, r.name
        ORDER BY items DESC
        LIMIT 10;
    """).fetchall()
    names, counts = zip(*rows)

    plt.figure(figsize=(9, 5))
    plt.barh(names, counts)
    plt.gca().invert_yaxis()
    plt.xlabel("Menu items")
    plt.title("Restaurants with the biggest menus")
    plt.tight_layout()
    plt.show()


def main():
    """Run each example in turn, then close the connection, even after an error."""
    conn = get_connection()
    try:
        print("\n--- Many rows ---");      show_restaurants(conn)
        print("\n--- One row ---");        show_average_price(conn)
        print("\n--- ? placeholders ---")
        show_restaurants_by_cuisine(conn, "Italian")
        count_orders(conn, 1, 1)
        print("\n--- SQL injection ---");  injection_demo(conn)
        print("\n--- Changing data ---");  change_data_demo(conn)
        print("\n--- Catching errors ---"); error_demo(conn)
        print("\n--- A chart ---");        chart_demo(conn)
    finally:
        conn.close()


if __name__ == "__main__":
    main()
