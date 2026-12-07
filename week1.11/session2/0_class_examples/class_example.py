"""
Note that the update DOES change the db!

You can use conn.rollback() if you prefer not to commit the change.
"""

import sqlite3

conn = sqlite3.connect("leeds_eats.db")

query = "SELECT name FROM restaurants WHERE cuisine = ?;"
rows = conn.execute(query, ("Thai",)).fetchall() # note the , which makes it into a tuple!

for (name,) in rows:
    print(name)

update = "UPDATE orders SET status = ? WHERE order_id = ?;"
conn.execute(update, ("delivered", 1050)) # the the ?s are filled in order
conn.commit()

# we have to close our connection at the end! The main.py already does this for you.
conn.close()
