-- =====================================================================
--  seed.sql  —  fills your tables with sample data
-- =====================================================================
--  Replace this with realistic data for YOUR tables
--  (at least 10 rows in each table; small fixed lists may have fewer).
--
--  Order matters: insert the rows a FOREIGN KEY points to first.
-- =====================================================================

-- ------------------------------------------------------------------  Customer  (10 rows)
INSERT INTO Customer (customer_id, name, phone) VALUES
    (1, 'Alice Wong',   '6123-4567'),
    (2, 'Bob Chan',     '6234-5678'),
    (3, 'Carol Lee',    '6345-6789'),
    (4, 'David Cheung', '6456-7890'),
    (5, 'Eva Lau',      '6567-8901'),
    (6, 'Frank Hui',    '6678-9012'),
    (7, 'Grace Ma',     '6789-0123'),
    (8, 'Henry Tam',    '6890-1234'),
    (9, 'Ivy Ng',       '6901-2345'),
    (10, 'Jack Fung',   '6012-3456');

-- ------------------------------------------------------------------  Restaurant  (11 rows)
INSERT INTO Restaurant (restaurant_name, location, cuisine_type) VALUES
    ('Golden Dragon',  'Central',       'Chinese'),
    ('Sakura House',   'Causeway Bay',  'Japanese'),
    ('Pizza Paradise', 'Tsim Sha Tsui', 'Italian'),
    ('Spice Garden',   'Wan Chai',      'Indian'),
    ('Seoul Kitchen',  'Kowloon',       'Korean'),
    ('Le Bistro',      'Central',       'French'),
    ('Thai Orchid',    'Causeway Bay',  'Thai'),
    ('El Mariachi',    'Tsim Sha Tsui', 'Mexican'),
    ('Dragon Pearl',   'Wan Chai',      'Chinese'),
    ('Tokyo Ramen',    'Kowloon',       'Japanese'),
    ('Roma Garden',    'Central',       'Italian');

-- ------------------------------------------------------------------  Table  (27 rows, 2-4 per restaurant)
INSERT INTO "Table" (restaurant_name, table_no, capacity) VALUES
    ('Golden Dragon',  1, 2),
    ('Golden Dragon',  2, 4),
    ('Golden Dragon',  3, 6),
    ('Golden Dragon',  4, 8),
    ('Sakura House',   1, 2),
    ('Sakura House',   2, 4),
    ('Sakura House',   3, 4),
    ('Pizza Paradise', 1, 2),
    ('Pizza Paradise', 2, 4),
    ('Pizza Paradise', 3, 6),
    ('Spice Garden',   1, 4),
    ('Spice Garden',   2, 6),
    ('Seoul Kitchen',  1, 2),
    ('Seoul Kitchen',  2, 4),
    ('Le Bistro',      1, 2),
    ('Le Bistro',      2, 4),
    ('Le Bistro',      3, 6),
    ('Thai Orchid',    1, 4),
    ('Thai Orchid',    2, 6),
    ('El Mariachi',    1, 2),
    ('El Mariachi',    2, 4),
    ('Dragon Pearl',   1, 2),
    ('Dragon Pearl',   2, 4),
    ('Tokyo Ramen',    1, 2),
    ('Tokyo Ramen',    2, 4),
    ('Roma Garden',    1, 4),
    ('Roma Garden',    2, 6);

-- ------------------------------------------------------------------  Dish  (55 rows, 5 per restaurant)
INSERT INTO Dish (restaurant_name, dish_name, price) VALUES
    -- Golden Dragon
    ('Golden Dragon',  'Sweet and Sour Pork',  88.0),
    ('Golden Dragon',  'Dim Sum Platter',     128.0),
    ('Golden Dragon',  'Peking Duck',         188.0),
    ('Golden Dragon',  'Fried Rice',           68.0),
    ('Golden Dragon',  'Spring Rolls',         48.0),
    -- Sakura House
    ('Sakura House',   'Sashimi Set',         168.0),
    ('Sakura House',   'Tempura Platter',     128.0),
    ('Sakura House',   'Ramen',                98.0),
    ('Sakura House',   'California Roll',      78.0),
    ('Sakura House',   'Miso Soup',            48.0),
    -- Pizza Paradise
    ('Pizza Paradise', 'Margherita Pizza',     98.0),
    ('Pizza Paradise', 'Spaghetti Carbonara', 118.0),
    ('Pizza Paradise', 'Caesar Salad',         68.0),
    ('Pizza Paradise', 'Tiramisu',             58.0),
    ('Pizza Paradise', 'Garlic Bread',         38.0),
    -- Spice Garden
    ('Spice Garden',   'Chicken Curry',        88.0),
    ('Spice Garden',   'Naan Bread',           28.0),
    ('Spice Garden',   'Biryani Rice',        108.0),
    ('Spice Garden',   'Samosa (3 pcs)',       38.0),
    ('Spice Garden',   'Mango Lassi',          28.0),
    -- Seoul Kitchen
    ('Seoul Kitchen',  'Korean BBQ Set',      168.0),
    ('Seoul Kitchen',  'Kimchi Jjigae',        88.0),
    ('Seoul Kitchen',  'Bibimbap',             78.0),
    ('Seoul Kitchen',  'Japchae',              68.0),
    ('Seoul Kitchen',  'Tteokbokki',           48.0),
    -- Le Bistro
    ('Le Bistro',      'Steak Frites',        158.0),
    ('Le Bistro',      'Escargots',            98.0),
    ('Le Bistro',      'French Onion Soup',    68.0),
    ('Le Bistro',      'Crème Brûlée',         48.0),
    ('Le Bistro',      'Baguette',             18.0),
    -- Thai Orchid
    ('Thai Orchid',    'Pad Thai',             88.0),
    ('Thai Orchid',    'Green Curry',          98.0),
    ('Thai Orchid',    'Tom Yum Soup',         78.0),
    ('Thai Orchid',    'Spring Rolls',         48.0),
    ('Thai Orchid',    'Mango Sticky Rice',    38.0),
    -- El Mariachi
    ('El Mariachi',    'Tacos',                68.0),
    ('El Mariachi',    'Burrito',              88.0),
    ('El Mariachi',    'Nachos',               58.0),
    ('El Mariachi',    'Quesadilla',           78.0),
    ('El Mariachi',    'Churros',              38.0),
    -- Dragon Pearl
    ('Dragon Pearl',   'Dim Sum Platter',      108.0),
    ('Dragon Pearl',   'Peking Duck',          168.0),
    ('Dragon Pearl',   'Wonton Noodles',        68.0),
    ('Dragon Pearl',   'Char Siu BBQ',          88.0),
    ('Dragon Pearl',   'Egg Tart',              28.0),
    -- Tokyo Ramen
    ('Tokyo Ramen',    'Tonkotsu Ramen',        98.0),
    ('Tokyo Ramen',    'Miso Ramen',            88.0),
    ('Tokyo Ramen',    'Shoyu Ramen',           88.0),
    ('Tokyo Ramen',    'Gyoza',                 58.0),
    ('Tokyo Ramen',    'Edamame',               28.0),
    -- Roma Garden
    ('Roma Garden',    'Spaghetti Bolognese',  118.0),
    ('Roma Garden',    'Risotto',              128.0),
    ('Roma Garden',    'Bruschetta',            48.0),
    ('Roma Garden',    'Panna Cotta',           58.0),
    ('Roma Garden',    'Espresso',              28.0);

-- ------------------------------------------------------------------  Booking  (20 rows, all for today or tomorrow)
-- Using dynamic dates so the app always shows live data
INSERT INTO Booking (booking_id, booking_date, start_time, end_time, customer_id, restaurant_name, table_no) VALUES
    -- ── Today ──────────────────────────────────────────────────
    (1,  DATE('now', 'localtime'),       '18:00', '20:00', 1, 'Golden Dragon',  2),
    (2,  DATE('now', 'localtime'),       '18:30', '20:30', 2, 'Sakura House',   2),
    (3,  DATE('now', 'localtime'),       '19:00', '21:00', 3, 'Pizza Paradise', 3),
    (4,  DATE('now', 'localtime'),       '12:00', '13:30', 4, 'Golden Dragon',  1),
    (5,  DATE('now', 'localtime'),       '18:00', '20:00', 5, 'Spice Garden',   2),
    (6,  DATE('now', 'localtime'),       '19:00', '21:00', 6, 'Seoul Kitchen',  2),
    (7,  DATE('now', 'localtime'),       '18:00', '20:00', 4, 'Le Bistro',      2),
    (8,  DATE('now', 'localtime'),       '19:00', '21:00', 5, 'Thai Orchid',    1),
    (9,  DATE('now', 'localtime'),       '18:30', '20:30', 8, 'Tokyo Ramen',    1),
    (10, DATE('now', 'localtime'),       '12:00', '13:30', 10, 'Dragon Pearl',   2),
    -- ── Tomorrow ───────────────────────────────────────────────
    (11, DATE('now', 'localtime', '+1 day'), '12:00', '13:30', 7,  'Sakura House',   1),
    (12, DATE('now', 'localtime', '+1 day'), '18:00', '20:00', 8,  'Golden Dragon',  3),
    (13, DATE('now', 'localtime', '+1 day'), '18:30', '20:30', 9,  'Pizza Paradise', 1),
    (14, DATE('now', 'localtime', '+1 day'), '19:00', '21:00', 10, 'Spice Garden',   1),
    (15, DATE('now', 'localtime', '+1 day'), '18:00', '20:00', 1,  'Seoul Kitchen',  1),
    (16, DATE('now', 'localtime', '+1 day'), '19:00', '21:00', 3,  'Golden Dragon',  4),
    (17, DATE('now', 'localtime', '+1 day'), '12:00', '13:30', 6,  'El Mariachi',    1),
    (18, DATE('now', 'localtime', '+1 day'), '18:00', '20:00', 2,  'Pizza Paradise', 2),
    (19, DATE('now', 'localtime', '+1 day'), '18:00', '20:00', 7,  'Dragon Pearl',   1),
    (20, DATE('now', 'localtime', '+1 day'), '19:00', '21:00', 9,  'Roma Garden',    2);

-- ------------------------------------------------------------------  Review  (24 rows)
-- Ratings: Golden Dragon → avg 4.67, Sakura House → 4.67, Pizza Paradise → 4.0,
--          Spice Garden → 5.0, Seoul Kitchen → 4.5
INSERT INTO Review (review_id, rating, customer_id, restaurant_name) VALUES
    (1, 5, 1, 'Golden Dragon'),
    (2, 5, 2, 'Golden Dragon'),
    (3, 4, 3, 'Golden Dragon'),
    (4, 5, 4, 'Sakura House'),
    (5, 5, 5, 'Sakura House'),
    (6, 4, 6, 'Sakura House'),
    (7, 4, 7, 'Pizza Paradise'),
    (8, 4, 8, 'Pizza Paradise'),
    (9, 5, 9, 'Spice Garden'),
    (10, 5, 10, 'Spice Garden'),
    (11, 5, 1, 'Spice Garden'),
    (12, 5, 2, 'Seoul Kitchen'),
    (13, 4, 3, 'Seoul Kitchen'),
    (14, 5, 4, 'Le Bistro'),
    (15, 4, 5, 'Le Bistro'),
    (16, 5, 6, 'Thai Orchid'),
    (17, 4, 7, 'Thai Orchid'),
    (18, 5, 8, 'El Mariachi'),
    (19, 4, 9, 'Dragon Pearl'),
    (20, 5, 10, 'Dragon Pearl'),
    (21, 5, 1, 'Tokyo Ramen'),
    (22, 4, 2, 'Tokyo Ramen'),
    (23, 4, 3, 'Roma Garden'),
    (24, 4, 4, 'Roma Garden');
