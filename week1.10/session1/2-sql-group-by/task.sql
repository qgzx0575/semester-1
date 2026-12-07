

-- 1. How many restaurants are there of each cuisine?
-- SELECT name, COUNT(*) FROM menu_items GROUP BY name;
/*
╭────────────────────────┬──────────╮
│          name          │ COUNT(*) │
╞════════════════════════╪══════════╡
│ Ackee and saltfish     │        2 │
│ Adana kebab            │        2 │
│ Avocado maki           │        1 │
│ BBQ ribs               │        2 │
│ Baba ganoush           │        2 │
│ Baklava                │        2 │
│ Basil chicken          │        2 │
│ Bean burger            │        2 │
│ Bean burrito           │        2 │
│ Beef bulgogi           │        2 │
│ Beef patty             │        2 │
│ Beef pho               │        2 │
│ Beef tacos             │        2 │
│ Bibimbap               │        2 │
│ Brownie sundae         │        2 │
│ Buffalo wings          │        2 │
│ Bun cha                │        2 │
│ Callaloo               │        1 │
│ Calzone                │        4 │
│ Caprese salad          │        4 │
│ Caramel pork           │        2 │
│ Chana masala           │        4 │
│ Char siu pork          │        2 │
│ Chicken Milanese       │        4 │
│ Chicken banh mi        │        2 │
│ Chicken burger         │        1 │
│ Chicken burrito        │        2 │
│ Chicken jalfrezi       │        4 │
│ Chicken katsu curry    │        2 │
│ Chicken ramen          │        2 │
│ Chicken shawarma       │        2 │
│ Chicken shish          │        2 │
│ Chicken souvlaki       │        2 │
│ Chicken tikka masala   │        3 │
│ Chilli con carne       │        2 │
│ Churros                │        2 │
│ Classic cheeseburger   │        2 │
│ Crispy chilli beef     │        2 │
│ Crispy pancake         │        2 │
│ Curry goat             │        2 │
│ Edamame                │        2 │
│ Egg fried rice         │        2 │
│ Falafel plate          │        2 │
│ Falafel wrap           │        2 │
│ Fattoush salad         │        1 │
│ Festival dumplings     │        1 │
│ Fried plantain         │        1 │
│ Garlic bread           │        3 │
│ Garlic naan            │        3 │
│ Greek salad            │        2 │
│ Green curry with tofu  │        2 │
│ Grilled octopus        │        2 │
│ Guacamole and chips    │        2 │
│ Gyoza                  │        2 │
│ Halloumi plate         │        2 │
│ Halloumi souvlaki      │        2 │
│ Halloumi tacos         │        2 │
│ Halloumi wrap          │        2 │
│ Hot and sour soup      │        2 │
│ Hummus and pitta       │        2 │
│ Japchae                │        1 │
│ Jerk chicken           │        2 │
│ Kimchi fried rice      │        2 │
│ Kimchi stew            │        1 │
│ Korean fried chicken   │        2 │
│ Kunefe                 │        1 │
│ Kung pao chicken       │        2 │
│ Lahmacun               │        2 │
│ Lamb bhuna             │        2 │
│ Lamb doner             │        2 │
│ Lamb gyros             │        1 │
│ Lamb kofta             │        2 │
│ Lamb rogan josh        │        4 │
│ Lasagne                │        3 │
│ Lemongrass chicken     │        1 │
│ Lentil soup            │        2 │
│ Loaded fries           │        2 │
│ Loukoumades            │        2 │
│ Mac and cheese         │        2 │
│ Mapo tofu              │        2 │
│ Margherita pizza       │        4 │
│ Masala dosa            │        4 │
│ Massaman beef curry    │        2 │
│ Miso ramen             │        1 │
│ Mixed grill            │        2 │
│ Mixed meze             │        1 │
│ Mushroom risotto       │        3 │
│ Nachos                 │        2 │
│ Onion bhaji            │        3 │
│ Onion rings            │        2 │
│ Oxtail stew            │        1 │
│ Pad Thai with chicken  │        2 │
│ Pad see ew             │        2 │
│ Papaya salad           │        1 │
│ Penne arrabbiata       │        4 │
│ Pepperoni pizza        │        4 │
│ Pork belly bossam      │        2 │
│ Prawn tempura          │        2 │
│ Pulled pork sandwich   │        1 │
│ Pulled pork tacos      │        2 │
│ Quesadilla             │        2 │
│ Red curry with prawns  │        2 │
│ Rice and peas          │        2 │
│ Saag paneer            │        3 │
│ Salt and pepper squid  │        2 │
│ Seafood pancake        │        1 │
│ Spaghetti carbonara    │        4 │
│ Spanakopita            │        2 │
│ Sticky rice with mango │        1 │
│ Stuffed peppers        │        1 │
│ Stuffed vine leaves    │        2 │
│ Summer rolls           │        2 │
│ Sweet and sour chicken │        1 │
│ Tabbouleh              │        2 │
│ Tarka dal              │        4 │
│ Teriyaki salmon        │        2 │
│ Tiramisu               │        3 │
│ Tofu banh mi           │        2 │
│ Tofu pho               │        2 │
│ Tom yum soup           │        2 │
│ Tteokbokki             │        2 │
│ Tzatziki and pitta     │        2 │
│ Vegetable biryani      │        2 │
│ Vegetable chow mein    │        2 │
│ Vegetable dumplings    │        1 │
│ Vegetable katsu curry  │        2 │
│ Vegetable mandu        │        2 │
│ Vegetable patty        │        2 │
│ Vegetable spring rolls │        1 │
│ Vegetable vermicelli   │        2 │
╰────────────────────────┴──────────╯
*/

-- 2. How many menu items does each restaurant offer? Show the restaurant_id and the count.
-- SELECT restaurant_id, COUNT(*) FROM menu_items GROUP BY restaurant_id;
/* 
╭───────────────┬──────────╮
│ restaurant_id │ COUNT(*) │
╞═══════════════╪══════════╡
│             1 │       10 │
│             2 │        9 │
│             3 │        9 │
│             4 │       10 │
│             5 │        8 │
│             6 │        9 │
│             7 │       10 │
│             8 │       10 │
│             9 │        9 │
│            10 │        8 │
│            11 │        8 │
│            12 │        9 │
│            13 │        8 │
│            14 │        8 │
│            15 │        9 │
│            16 │        9 │
│            17 │        9 │
│            18 │        8 │
│            19 │       10 │
│            20 │        9 │
│            21 │        8 │
│            22 │        9 │
│            23 │        8 │
│            24 │       10 │
│            25 │       10 │
│            26 │        8 │
│            27 │        9 │
│            28 │       10 │
│            29 │        9 │
│            30 │       10 │
╰───────────────┴──────────╯

*/

-- 3. What is the average menu item price at each restaurant?
-- SELECT restaurant_id, ROUND(AVG(price), 2) FROM menu_items GROUP BY restaurant_id;
/*
╭───────────────┬──────────────────────╮
│ restaurant_id │ ROUND(AVG(price), 2) │
╞═══════════════╪══════════════════════╡
│             1 │                10.68 │
│             2 │                 8.32 │
│             3 │                 9.26 │
│             4 │                11.22 │
│             5 │                10.47 │
│             6 │                 8.64 │
│             7 │                 9.58 │
│             8 │                 7.73 │
│             9 │                 9.26 │
│            10 │                 9.36 │
│            11 │                 8.74 │
│            12 │                12.63 │
│            13 │                 8.71 │
│            14 │                 8.22 │
│            15 │                 11.7 │
│            16 │                  8.8 │
│            17 │                 9.92 │
│            18 │                  8.6 │
│            19 │                 8.93 │
│            20 │                11.81 │
│            21 │                 7.72 │
│            22 │                 8.19 │
│            23 │                 9.53 │
│            24 │                 9.45 │
│            25 │                 9.88 │
│            26 │                 9.86 │
│            27 │                 9.04 │
│            28 │                 9.38 │
│            29 │                 9.63 │
│            30 │                10.22 │
╰───────────────┴──────────────────────╯

*/
-- 4. Which restaurant offers the most menu items?
-- SELECT restaurant_id, COUNT(*) FROM menu_items GROUP BY restaurant_id ORDER BY COUNT(*) DESC; 
/*
╭───────────────┬──────────╮
│ restaurant_id │ COUNT(*) │
╞═══════════════╪══════════╡
│            30 │       10 │
│            28 │       10 │
│            25 │       10 │
│            24 │       10 │
│            19 │       10 │
│             8 │       10 │
│             7 │       10 │
│             4 │       10 │
│             1 │       10 │
│            29 │        9 │
│            27 │        9 │
│            22 │        9 │
│            20 │        9 │
│            17 │        9 │
│            16 │        9 │
│            15 │        9 │
│            12 │        9 │
│             9 │        9 │
│             6 │        9 │
│             3 │        9 │
│             2 │        9 │
│            26 │        8 │
│            23 │        8 │
│            21 │        8 │
│            18 │        8 │
│            14 │        8 │
│            13 │        8 │
│            11 │        8 │
│            10 │        8 │
│             5 │        8 │
╰───────────────┴──────────╯
*/
-- 5. How many orders are there of each status?
-- SELECT status, COUNT(*) FROM orders GROUP BY status;
/*
╭──────────────────┬──────────╮
│      status      │ COUNT(*) │
╞══════════════════╪══════════╡
│ cancelled        │       85 │
│ delivered        │     1196 │
│ out for delivery │        3 │
│ placed           │        9 │
│ preparing        │        7 │
╰──────────────────┴──────────╯
*/
-- 6. How many orders has each driver delivered? Look at the first row of the results: what does a NULL driver_id mean?
-- SELECT driver_id, COUNT(*) FROM orders GROUP BY driver_id;
/*
╭───────────┬──────────╮
│ driver_id │ COUNT(*) │
╞═══════════╪══════════╡
│ NULL      │       51 │ NULL means order is either still placed or has been cancelled. 
│         1 │       82 │
│         2 │       63 │
│         3 │       69 │
│         4 │       78 │
│         5 │       58 │
│         6 │       61 │
│         7 │       73 │
│         8 │       77 │
│         9 │       82 │
│        10 │       80 │
│        11 │       80 │
│        12 │       82 │
│        13 │       71 │
│        14 │       68 │
│        15 │       66 │
│        16 │       65 │
│        17 │       94 │
╰───────────┴──────────╯
*/
-- 7. SELECT restaurant_id, COUNT(*), COUNT(driver_id) FROM orders GROUP BY restaurant_id; What does the difference between the two counts tell you on each row?
-- SELECT restaurant_id, COUNT(*), COUNT(driver_id) FROM orders GROUP BY restaurant_id;
-- The more orders a restaurant has, the more drivers it will have.

-- 8. A colleague wants the number of restaurants per cuisine, with the restaurant names. They run SELECT cuisine, name, COUNT(*) FROM restaurants GROUP BY cuisine; It runs without an error, but the name column is misleading. Why? How could you make this work the way they want?
-- SELECT cuisine, name, COUNT(*) FROM restaurants GROUP BY cuisine; old prompt; does not list every restaurant
-- SELECT name, cuisine FROM restaurants ORDER BY cuisine; new prompt; lists every restaurant, sorted by cuisine