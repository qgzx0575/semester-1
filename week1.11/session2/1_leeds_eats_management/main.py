"""The Leeds Eats management tool.

Run with: python main.py

Each department has its own file and MENU list. To add an option, write a
function in that file and add it to its MENU. To add a department, make a new
file with a MENU and add it to DEPARTMENTS.
"""

import ops
import hr
import customers
import marketing
from db import get_connection

DEPARTMENTS = [
    ("Operations", ops.MENU),
    ("HR", hr.MENU),
    ("Customer relations", customers.MENU),
    ("Marketing", marketing.MENU),
]


def choose(options, title, back_label):
    """Show a numbered menu and return the item the user picks.

    options is a list of (label, value) pairs. Option 0 is shown as
    back_label and returns None. Invalid input asks again.
    """
    while True:
        print(f"\n=== {title} ===")
        for number, (label, _) in enumerate(options, start=1):
            print(f"{number:>2}. {label}")
        print(f" 0. {back_label}")

        choice = input("Choose an option: ").strip()
        if choice == "0":
            return None
        if choice.isdigit() and 1 <= int(choice) <= len(options):
            return options[int(choice) - 1]
        print("Please type one of the numbers above.")


def main():
    """Run the department menu, then the chosen department's menu, until Quit.

    The connection is opened once and closed when the program ends, even if
    a function crashes.
    """
    conn = get_connection()
    try:
        while True:
            department = choose(DEPARTMENTS, "Leeds Eats management tool", "Quit")
            if department is None:
                break
            dept_name, menu = department

            while True:
                option = choose(menu, dept_name, "Back")
                if option is None:
                    break
                label, function = option
                print(f"\n--- {label} ---")
                function(conn)
    finally:
        conn.close()
        print("Goodbye!")


if __name__ == "__main__":
    main()
