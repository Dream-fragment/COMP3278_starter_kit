CREATE TABLE Customer (
    customer_id   INTEGER PRIMARY KEY,
    name          TEXT    NOT NULL,
    phone         TEXT    NOT NULL
);

CREATE TABLE Restaurant (
    restaurant_name TEXT PRIMARY KEY,
    location        TEXT NOT NULL,
    cuisine_type    TEXT NOT NULL
);

-- "Table" is a reserved word in SQL, so we quote it with double quotes.
CREATE TABLE "Table" (
    restaurant_name TEXT    NOT NULL,
    table_no        INTEGER NOT NULL,
    capacity        INTEGER NOT NULL,
    PRIMARY KEY (restaurant_name, table_no),
    FOREIGN KEY (restaurant_name) REFERENCES Restaurant (restaurant_name)
);

CREATE TABLE Dish (
    restaurant_name TEXT    NOT NULL,
    dish_name       TEXT    NOT NULL,
    price           REAL    NOT NULL,
    PRIMARY KEY (restaurant_name, dish_name),
    FOREIGN KEY (restaurant_name) REFERENCES Restaurant (restaurant_name)
);

CREATE TABLE Booking (
    booking_id      INTEGER PRIMARY KEY,
    booking_date    DATE    NOT NULL,
    start_time      TEXT    NOT NULL,
    end_time        TEXT    NOT NULL,
    customer_id     INTEGER NOT NULL,
    restaurant_name TEXT    NOT NULL,
    table_no        INTEGER NOT NULL,
    FOREIGN KEY (customer_id)               REFERENCES Customer (customer_id),
    FOREIGN KEY (restaurant_name, table_no) REFERENCES "Table" (restaurant_name, table_no)
);

CREATE TABLE Review (
    review_id       INTEGER PRIMARY KEY,
    rating          INTEGER NOT NULL,
    customer_id     INTEGER NOT NULL,
    restaurant_name TEXT    NOT NULL,
    FOREIGN KEY (customer_id)       REFERENCES Customer (customer_id),
    FOREIGN KEY (restaurant_name)   REFERENCES Restaurant (restaurant_name)
);
