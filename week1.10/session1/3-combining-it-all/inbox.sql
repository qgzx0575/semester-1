-- Email 8
-- SELECT name, restaurant_id, COUNT(*) FROM menu_items GROUP BY name HAVING COUNT(*)>3;
/*
╭─────────────────────┬───────────────┬──────────╮
│        name         │ restaurant_id │ COUNT(*) │
╞═════════════════════╪═══════════════╪══════════╡
│ Calzone             │             1 │        4 │
│ Caprese salad       │             1 │        4 │
│ Chana masala        │             2 │        4 │
│ Chicken Milanese    │             1 │        4 │
│ Chicken jalfrezi    │             2 │        4 │
│ Lamb rogan josh     │             2 │        4 │
│ Margherita pizza    │             1 │        4 │
│ Masala dosa         │             2 │        4 │
│ Penne arrabbiata    │             1 │        4 │
│ Pepperoni pizza     │             1 │        4 │
│ Spaghetti carbonara │             1 │        4 │
│ Tarka dal           │             2 │        4 │
╰─────────────────────┴───────────────┴──────────╯
*/

-- Email 9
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
Every restaurant offers at least 8 items. Many restaurants serve the fewest items of 8.
*/

-- Email 10
SELECT name, COUNT(*) FROM customers GROUP BY name ORDER BY COUNT(*) DESC;
/*
╭───────────────────┬──────────╮
│       name        │ COUNT(*) │
╞═══════════════════╪══════════╡
│ Zara Iqbal        │        2 │ │
│ Sam Patel         │        2 │ │ These people have referred two new customers.
│ Poppy Fischer     │        2 │ │
│ Leah Fernandes    │        2 │ │
│ Freya Green       │        2 │ │
│ Ella Garcia       │        2 │ │
│ Zara Ali          │        1 │
│ Zain Shah         │        1 │
│ Zain Clarke       │        1 │
│ Yusuf Wilson      │        1 │
│ Yusuf Quinn       │        1 │
│ Yusuf Patel       │        1 │
│ Yasmin Singh      │        1 │
│ Xin Patel         │        1 │
│ Xin Kowalski      │        1 │
│ Wei Thompson      │        1 │
│ Wei Singh         │        1 │
│ Wei Nowak         │        1 │
│ Wei Khan          │        1 │
│ Victoria Xu       │        1 │
│ Victoria Wilson   │        1 │
│ Victoria Singh    │        1 │
│ Victoria Robinson │        1 │
│ Victoria Ibrahim  │        1 │
│ Usman Wright      │        1 │
│ Usman Walker      │        1 │
│ Usman Ueda        │        1 │
│ Usman Mensah      │        1 │
│ Uma Mensah        │        1 │
│ Uma Garcia        │        1 │
│ Uma Brown         │        1 │
│ Uma Ali           │        1 │
│ Tom Xu            │        1 │
│ Tom Wright        │        1 │
│ Tom Reid          │        1 │
│ Tom Jones         │        1 │
│ Tara Wilson       │        1 │
│ Tara Ibrahim      │        1 │
│ Tara Fischer      │        1 │
│ Sofia Ueda        │        1 │
│ Sofia Taylor      │        1 │
│ Sofia Mensah      │        1 │
│ Sofia Chen        │        1 │
│ Sofia Brown       │        1 │
│ Samuel Rahman     │        1 │
│ Samuel Nowak      │        1 │
│ Rosie Wright      │        1 │
│ Rosie Singh       │        1 │
│ Rosie Davies      │        1 │
│ Rosie Clarke      │        1 │
│ Ravi Nowak        │        1 │
│ Qasim Taylor      │        1 │
│ Qasim Fischer     │        1 │
│ Qasim Bennett     │        1 │
│ Qasim Ali         │        1 │
│ Priya Fischer     │        1 │
│ Poppy Xu          │        1 │
│ Poppy Wilson      │        1 │
│ Poppy Khan        │        1 │
│ Poppy Evans       │        1 │
│ Owen Quinn        │        1 │
│ Owen Ibrahim      │        1 │
│ Owen Evans        │        1 │
│ Oliver Edwards    │        1 │
│ Niamh Green       │        1 │
│ Nadia Brown       │        1 │
│ Mohammed Zhang    │        1 │
│ Mohammed Rahman   │        1 │
│ Mohammed Patel    │        1 │
│ Mohammed Mahmood  │        1 │
│ Mohammed Khan     │        1 │
│ Mohammed Fischer  │        1 │
│ Matteo Mensah     │        1 │
│ Matteo Fernandes  │        1 │
│ Lina Varga        │        1 │
│ Lina Ueda         │        1 │
│ Lina Rahman       │        1 │
│ Lina Green        │        1 │
│ Lina Brown        │        1 │
│ Li Wei            │        1 │
│ Leah Thompson     │        1 │
│ Leah Hughes       │        1 │
│ Leah Evans        │        1 │
│ Leah Clarke       │        1 │
│ Kiran Singh       │        1 │
│ Kai Kowalski      │        1 │
│ Joel Xu           │        1 │
│ Joel Wright       │        1 │
│ Joel Quinn        │        1 │
│ Joel Nowak        │        1 │
│ Joel Mensah       │        1 │
│ Joel Davies       │        1 │
│ Joel Bennett      │        1 │
│ Joel Ali          │        1 │
│ Jade Zhang        │        1 │
│ Jade O'Brien      │        1 │
│ Jade Jones        │        1 │
│ Jack Mensah       │        1 │
│ Jack Mahmood      │        1 │
│ Jack Evans        │        1 │
│ Isla Ueda         │        1 │
│ Isla Nowak        │        1 │
│ Isla Nguyen       │        1 │
│ Isla Green        │        1 │
│ Isla Fischer      │        1 │
│ Imogen Singh      │        1 │
│ Imogen Iqbal      │        1 │
│ Imogen Ibrahim    │        1 │
│ Imogen Fernandes  │        1 │
│ Ibrahim Patel     │        1 │
│ Ibrahim Dhillon   │        1 │
│ Ibrahim Clarke    │        1 │
│ Harry Zhang       │        1 │
│ Harry Patel       │        1 │
│ Harry Mahmood     │        1 │
│ Harry Hughes      │        1 │
│ Hannah Thompson   │        1 │
│ Hannah Dhillon    │        1 │
│ Hannah Clarke     │        1 │
│ Hannah Ahmed      │        1 │
│ Hamza Walker      │        1 │
│ Hamza Okafor      │        1 │
│ Grace Rahman      │        1 │
│ Grace Brown       │        1 │
│ George Zhang      │        1 │
│ George Thompson   │        1 │
│ George Park       │        1 │
│ George O'Brien    │        1 │
│ George Kowalski   │        1 │
│ George Hussain    │        1 │
│ George Ali        │        1 │
│ Freya Varga       │        1 │
│ Freya Kowalski    │        1 │
│ Fatima Shah       │        1 │
│ Fatima Green      │        1 │
│ Farah Chen        │        1 │
│ Ethan Ueda        │        1 │
│ Ethan Jones       │        1 │
│ Ethan Hussain     │        1 │
│ Ethan Garcia      │        1 │
│ Ethan Edwards     │        1 │
│ Ethan Bennett     │        1 │
│ Emeka Clarke      │        1 │
│ Ella Ahmed        │        1 │
│ Deepa Shah        │        1 │
│ Deepa Dhillon     │        1 │
│ Daniel Fernandes  │        1 │
│ Chloe Okafor      │        1 │
│ Chloe Kowalski    │        1 │
│ Chen Varga        │        1 │
│ Chen Rahman       │        1 │
│ Chen Okafor       │        1 │
│ Chen Nowak        │        1 │
│ Chen Ibrahim      │        1 │
│ Chen Ahmed        │        1 │
│ Callum Wilson     │        1 │
│ Callum Varga      │        1 │
│ Callum Rahman     │        1 │
│ Callum Hughes     │        1 │
│ Bethany Rahman    │        1 │
│ Bethany Evans     │        1 │
│ Bethany Brown     │        1 │
│ Ben Wright        │        1 │
│ Ben Patel         │        1 │
│ Ben Hughes        │        1 │
│ Ben Fischer       │        1 │
│ Ben Clarke        │        1 │
│ Amelia Varga      │        1 │
│ Amelia Patel      │        1 │
│ Amelia Garcia     │        1 │
│ Amara Okafor      │        1 │
│ Aisha Ibrahim     │        1 │
│ Adam O'Brien      │        1 │
│ Adam Fernandes    │        1 │
╰───────────────────┴──────────╯
*/