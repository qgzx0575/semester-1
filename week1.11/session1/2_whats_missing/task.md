# What's Missing

The Leeds Eats operations manager has sent the team more questions. This time, every answer involves rows that don't have a match. Work through the emails alone or with in a pair. You can pick the difficulty level to start with!

For each email:

1. Write a query in `missing.sql` that answers the question.
2. Run it on `leeds_eats.db`.
3. Under the query, write a one-sentence reply to the manager as a comment (`-- ...`).

Emails marked **Count it** need to show zeros. Check which `COUNT` you used.

Keep your answers. After the break, you'll solve two of them a second way.

---

## Easy

### Email 1

**From:** Ops Manager, Leeds Eats
**Subject:** Dishes nobody orders

Hi team,

Restaurants want to trim their menus. Which menu items have never been ordered, even once? Please include the restaurant_id so I know who to tell.

Thanks!

---

### Email 2

**From:** Ops Manager, Leeds Eats
**Subject:** Review reminders

Hi team,

We want to send a "How was your food?" reminder. Which orders don't have a review yet? The order ID and customer ID are enough.

Thanks!

---

### Email 3

**From:** Marketing Manager, Leeds Eats
**Subject:** Eat Points invitations

Hi team,

Which customers haven't opened an Eat Points account? I'd like their names and email addresses so we can invite them.

Thanks!

---

## Medium

### Email 4 · Count it

**From:** Ops Manager, Leeds Eats
**Subject:** Orders per restaurant

Hi team,

How many orders has each restaurant had? Please include restaurants with no orders at all, showing 0, and put the busiest first.

Thanks!

---

### Email 5 · Count it

**From:** Ops Manager, Leeds Eats
**Subject:** Empty menus, again

Hi team,

Last week you checked whether every restaurant has at least one menu item. Can you show me every restaurant with its number of menu items, smallest first? A restaurant with no items should show 0.

Thanks!

---

### Email 6

**From:** Customer Relations Manager, Leeds Eats
**Subject:** Who referred whom?

Hi team,

Please list every customer next to the name of the customer who referred them. Customers nobody referred should still be on the list, with an empty space.

*Hint: you'll need the `customers` table twice, with two aliases.*

Thanks!

---

## Harder

### Email 7 · Count it

**From:** HR Manager, Leeds Eats
**Subject:** Quiet drivers

Hi team,

How many **delivered** orders has each driver completed? Every driver must appear, including drivers with none, and put the lowest first.

Thanks!

---

### Email 8 · Count it

**From:** Ops Manager, Leeds Eats
**Subject:** Restaurants nobody has reviewed

Hi team,

Which restaurants have no reviews at all? That includes restaurants with no orders.

Thanks!

---

### Email 9 · Count it

**From:** Customer Relations Manager, Leeds Eats
**Subject:** Unused gold rewards

Hi team,

Which gold-tier customers have never used a single reward? I'd like their names so we can remind them about their benefits.

Thanks!

---
