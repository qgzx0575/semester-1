# The Leeds Eats management tool

Leeds Eats wants one program that four departments can use instead of emailing you questions. The menus work already. Your job is to make each option do what it says, then make the tool your own.

There's no single finish line. Do as much as you can, in any order, and keep going after the session if you want to.

---

## Getting started

1. Run:
   ```
   python main.py
   ```
2. Choose **Operations -> Restaurants with no orders**. It works already.
3. Open `ops.py` and read `restaurants_with_no_orders()`. It's the model for every other option.
4. Navigate to \example -> Run `python example.py` and read through it. It shows every pattern you'll need: fetching rows, `?` placeholders, saving changes and catching errors.

Note that example.py changes the db so it's in its own folder to avoid causing problems in here!

## How to work

- **Pick a department.** In a pair, you can each take one, or work through one together.
- **The docstring is your spec.** Each unfinished function starts with a description of what it should ask for, what it should show, and what to do when something goes wrong.
- **Write the SQL first.** Get the query working in `sqlite3 leeds_eats.db`, then copy it into Python.
- **Test the awkward cases.** Try an ID that doesn't exist, an empty answer and a typo. The program should tell the user what went wrong, not crash.

---

## The departments

### Operations: `ops.py`

Keeping orders moving between restaurants, drivers and customers.

| Option | What you'll need |
|---|---|
| Restaurants with no orders | Finished: the example! |
| Busiest restaurants | JOIN, GROUP BY, ORDER BY, LIMIT |
| Orders waiting for a driver | IS NULL, JOIN |
| Assign a driver to an order | UPDATE with `?`, commit, catching errors |
| Mark an order as delivered | UPDATE, checking a row was changed |
| Add a menu item | INSERT, `lastrowid`, catching errors |

### HR: `hr.py`

Looking after the drivers.

| Option | What you'll need |
|---|---|
| List all drivers | SELECT, ORDER BY |
| Driver workload | LEFT JOIN, the right COUNT |
| Add a new driver | INSERT, `lastrowid` |
| Update a driver's phone number | UPDATE, checking a row was changed |

### Customer relations: `customers.py`

Answering customer queries and following up on reviews.

| Option | What you'll need |
|---|---|
| Find a customer by email | `?` with text, `fetchone()` |
| Customer order history | JOIN, `?`, ORDER BY |
| Bad reviews to follow up | Joining three or four tables |
| Average rating per restaurant | LEFT JOIN, AVG, ROUND |
| Delete a customer account | DELETE, then work out why the database refuses |

### Marketing: `marketing.py`

Running Eat Points and promotions.

| Option | What you'll need |
|---|---|
| Customers without Eat Points | LEFT JOIN or NOT IN |
| Reward usage | LEFT JOIN, the right COUNT |
| Top referrers | A self-join on `customers` |
| Add a new reward | INSERT, catching a CHECK constraint |
| Chart: orders by cuisine | JOIN, GROUP BY, matplotlib |

**Tip:** to check whether an UPDATE or DELETE changed anything, look at `cursor.rowcount` after running it. It's 0 if no row matched.

---

## Make it your own

Finished the stubs, or want something different? Add a function to a department file and a line to its `MENU`. Some ideas:

**Operations**
- How many orders are at each status?
- Restaurants with a hygiene rating of 2 or below that still had orders this month.
- Cancel an order, but only if it hasn't been delivered.

**HR**
- Driver of the month: who delivered the most orders in a month the user chooses?
- Remove a driver who has left. What happens to their orders?

**Customer relations**
- Customers who signed up but have never ordered.
- Update a customer's email. What if someone else already uses it?
- The 5 most recent reviews for a restaurant the user chooses.

**Marketing**
- The most-ordered dish at each restaurant.
- How many vegetarian options does each restaurant have, including restaurants with none?
- A line chart of orders per month.

## Stretch and challenge

- **Eat Points balance.** Every order placed on or after an account was created earns 50 points. Show each account's points earned, points spent and balance in **one** query. *Hint: use a subquery in the FROM clause for each total, then join them.*
- **A new department.** Add `finance.py` with its own MENU, then add it to `DEPARTMENTS` in `main.py`. Ideas: delivery fee income per restaurant, and the average order value (you'll need `order_items` and `menu_items`).
- **Tidy the code.** Lots of functions print rows in the same way. Write a helper that prints any query's results as a table, and use it everywhere.
- **Bullet-proof input.** Every option should cope with any input without crashing: empty input, letters where a number should be, IDs that don't exist.

---

## Stuck?

| Problem | Try this |
|---|---|
| `Can't find ... leeds_eats.db` | Run `python main.py` from the folder that contains `leeds_eats.db`. |
| `no such table` | Check the table name against the database: `.tables` in sqlite3. |
| `Incorrect number of bindings` | You have a different number of `?`s and values. One value needs a comma: `(x,)`. |
| Changes disappear | You forgot `conn.commit()`. |
| A zero row is missing | You need a LEFT JOIN, and COUNT a column from the right-hand table. |
| `NOT IN` returns nothing | The subquery's column contains NULLs. Add `WHERE ... IS NOT NULL`. |
| `IntegrityError` | You broke a constraint (FOREIGN KEY, UNIQUE, NOT NULL or CHECK). Catch it and tell the user. |
| Anything else | Find the function in `example.py` that does something similar. |
