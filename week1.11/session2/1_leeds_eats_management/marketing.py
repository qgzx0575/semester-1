"""Marketing: Eat Points, rewards and promotions.

Main tables: loyalty_accounts, rewards, reward_transactions, customers,
orders, restaurants.
"""

# You can use this in the form: ask_int("Please enter the customer id: ") and it will gather the user input safely for you
from db import ask_int


def customers_without_eat_points(conn):
    """List customers who haven't opened an Eat Points account.

    Shows each customer's name and email, so marketing can invite them.
    """
    print("Not written yet.")


def reward_usage(conn):
    """Show how many times each reward has been used.

    Shows each reward's name and number of uses, most popular first.
    Rewards nobody has used still appear, showing 0.
    """
    print("Not written yet.")


def top_referrers(conn):
    """Show the 5 customers who have referred the most new customers.

    Shows each referrer's name and how many people they referred, highest
    first.
    """
    print("Not written yet.")


def add_reward(conn):
    """Add a new Eat Points reward.

    Asks for the reward's name, its points cost and the tier it needs
    (bronze, silver or gold). Adds it and saves the change. If the tier isn't
    one of the three, tells the user instead of crashing.
    """
    print("Not written yet.")


def orders_by_cuisine_chart(conn):
    """Draw a bar chart of the number of orders for each cuisine.

    One bar per cuisine, with a title and labelled axes. See section 8 of
    example.py.
    """
    print("Not written yet.")


MENU = [
    ("Customers without Eat Points", customers_without_eat_points),
    ("Reward usage", reward_usage),
    ("Top referrers", top_referrers),
    ("Add a new reward", add_reward),
    ("Chart: orders by cuisine", orders_by_cuisine_chart),
]
