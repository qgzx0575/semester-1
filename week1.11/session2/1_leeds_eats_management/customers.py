"""Customer relations: answering customer queries and following up on reviews.

Main tables: customers, orders, reviews, restaurants.
"""

# You can use this in the form: ask_int("Please enter the customer id: ") and it will gather the user input safely for you
from db import ask_int


def find_customer(conn):
    """Look up a customer by email address.

    Asks for an email and shows that customer's ID, name, postcode, phone
    and the date they joined. If nobody has that email, says so.
    """
    print("Not written yet.")


def customer_order_history(conn):
    """Show every order a customer has placed.

    Asks for a customer ID. Shows the customer's name, then each order's ID,
    restaurant name, time and status, newest first. If the customer has no
    orders, says so.
    """
    print("Not written yet.")


def bad_reviews(conn):
    """List every 1- or 2-star review so the team can follow up.

    Shows the customer's name, the restaurant's name, the rating and the
    comment. Some comments are empty.
    """
    print("Not written yet.")


def average_rating_per_restaurant(conn):
    """Show each restaurant's average review rating.

    Rounds to 1 decimal place, highest first. Restaurants with no reviews
    still appear, marked as having no reviews.
    """
    print("Not written yet.")


def delete_customer_account(conn):
    """Delete a customer who has asked for their account to be removed.

    Asks for a customer ID and confirms before deleting. Try it on a customer
    with orders: what does the database do, and why? The function should
    explain the problem to the user rather than crash.
    """
    print("Not written yet.")


MENU = [
    ("Find a customer by email", find_customer),
    ("Customer order history", customer_order_history),
    ("Bad reviews to follow up", bad_reviews),
    ("Average rating per restaurant", average_rating_per_restaurant),
    ("Delete a customer account", delete_customer_account),
]
