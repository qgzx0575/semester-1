"""HR: looking after Leeds Eats' drivers.

Main tables: drivers, orders.
"""
# You can use this in the form: ask_int("Please enter the customer id: ") and it will gather the user input safely for you
from db import ask_int


def list_drivers(conn):
    """List every driver.

    Shows each driver's ID, name, vehicle and phone number, sorted by name.
    """
    print("Not written yet.")


def driver_workload(conn):
    """Show how many orders each driver has delivered.

    Every driver appears, including drivers with no deliveries, who show 0.
    Lowest first, so HR can spot who isn't getting work.
    """
    print("Not written yet.")


def add_driver(conn):
    """Add a new driver.

    Asks for the driver's name, vehicle and phone number. Adds them, saves
    the change and shows the driver ID they've been given.
    """
    print("Not written yet.")


def update_driver_phone(conn):
    """Change a driver's phone number.

    Asks for a driver ID and the new number, updates it and saves the change.
    If no driver has that ID, tells the user nothing was changed.
    """
    print("Not written yet.")


MENU = [
    ("List all drivers", list_drivers),
    ("Driver workload", driver_workload),
    ("Add a new driver", add_driver),
    ("Update a driver's phone number", update_driver_phone),
]
