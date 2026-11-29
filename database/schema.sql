-- =====================================================================
--  schema.sql  —  creates every table in your database
-- =====================================================================
--  Replace this with the tables from YOUR ER diagram.
--
--  After you change this file, build the database again:
--      sqlite3 -bail :memory: ".read database/build.sql"
--  (see README.md, section 3).
--
--  SQLite is not MySQL: write a numbered key column as exactly
--      id INTEGER PRIMARY KEY
--  (no INT, no AUTO_INCREMENT). See the table in README.md, section 4.
--
--  Order matters: create a table BEFORE any table that refers to it
--  with a FOREIGN KEY.
-- =====================================================================

-- Entity set: Customer
CREATE TABLE Customer (
    customer_id   INTEGER PRIMARY KEY,
    name          TEXT    NOT NULL,
    phone         TEXT    NOT NULL
);

-- Entity set: Restaurant
CREATE TABLE Restaurant (
    restaurant_name TEXT PRIMARY KEY,
    location        TEXT NOT NULL,
    cuisine_type    TEXT NOT NULL
);

-- Weak entity set: Table (owned by Restaurant)
-- "Table" is a reserved word in SQL, so we quote it with double quotes.
CREATE TABLE "Table" (
    restaurant_name TEXT    NOT NULL,
    table_no        INTEGER NOT NULL,
    capacity        INTEGER NOT NULL,
    PRIMARY KEY (restaurant_name, table_no),
    FOREIGN KEY (restaurant_name) REFERENCES Restaurant (restaurant_name)
);

-- Weak entity set: Dish (owned by Restaurant)
CREATE TABLE Dish (
    restaurant_name TEXT    NOT NULL,
    dish_name       TEXT    NOT NULL,
    price           REAL    NOT NULL,
    PRIMARY KEY (restaurant_name, dish_name),
    FOREIGN KEY (restaurant_name) REFERENCES Restaurant (restaurant_name)
);

-- Relationship set: Booking (many-to-one Customer, many-to-one Table)
CREATE TABLE Booking (
    booking_id      INTEGER PRIMARY KEY,
    booking_date    DATE    NOT NULL,
    start_time      TEXT    NOT NULL,   -- e.g. '18:00'
    end_time        TEXT    NOT NULL,   -- e.g. '20:00'
    customer_id     INTEGER NOT NULL,
    restaurant_name TEXT    NOT NULL,
    table_no        INTEGER NOT NULL,
    FOREIGN KEY (customer_id)               REFERENCES Customer (customer_id),
    FOREIGN KEY (restaurant_name, table_no) REFERENCES "Table" (restaurant_name, table_no)
);

-- Relationship set: Review (many-to-one Customer, many-to-one Restaurant)
CREATE TABLE Review (
    review_id       INTEGER PRIMARY KEY,
    rating          INTEGER NOT NULL,   -- 1 to 5
    customer_id     INTEGER NOT NULL,
    restaurant_name TEXT    NOT NULL,
    FOREIGN KEY (customer_id)       REFERENCES Customer (customer_id),
    FOREIGN KEY (restaurant_name)   REFERENCES Restaurant (restaurant_name)
);
