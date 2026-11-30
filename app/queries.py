from kit import Feature, Field

APP_NAME = "TableGo"
FEATURES = [
    Feature(
        title="All Restaurants",
        description="View every restaurant available in the app.",
        sql="""
            SELECT restaurant_name  AS "Restaurant",
                   location         AS "Location",
                   cuisine_type     AS "Cuisine"
            FROM Restaurant
            ORDER BY restaurant_name
        """,
    ),
    Feature(
        title="Search Restaurants",
        description="Filter restaurants by cuisine type or location (or both).",
        fields=[
            Field("cuisine_type", "Cuisine type",
                  options_sql="SELECT DISTINCT cuisine_type FROM Restaurant ORDER BY cuisine_type",
                  required=False),
            Field("location", "Location",
                  options_sql="SELECT DISTINCT location FROM Restaurant ORDER BY location",
                  required=False),
        ],
        button="Search",
        sql="""
            SELECT restaurant_name  AS "Restaurant",
                   location         AS "Location",
                   cuisine_type     AS "Cuisine"
            FROM Restaurant
            WHERE (:cuisine_type IS NULL OR cuisine_type = :cuisine_type)
              AND (:location IS NULL OR location = :location)
            ORDER BY restaurant_name
        """,
    ),
    Feature(
        title="Your Bookings",
        description="Check your bookings for today or tomorrow and plan your next meal.",
        fields=[
            Field("booking_date", "Date",
                  options_sql="SELECT DATE('now', 'localtime'), 'Today' UNION ALL SELECT DATE('now', 'localtime', '+1 day'), 'Tomorrow'"),
        ],
        button="Show",
        sql="""
            SELECT r.restaurant_name  AS "Restaurant",
                   b.booking_date     AS "Date",
                   b.start_time       AS "From",
                   b.end_time         AS "To",
                   b.table_no         AS "Table"
            FROM Booking AS b
            JOIN Restaurant AS r ON r.restaurant_name = b.restaurant_name
            WHERE b.customer_id = 1
              AND b.booking_date = :booking_date
            ORDER BY b.start_time
        """,
    ),
    Feature(
        title="Available Tables",
        description="Find which tables are free at a restaurant today or tomorrow.",
        fields=[
            Field("restaurant_name", "Restaurant",
                  options_sql="SELECT restaurant_name, restaurant_name || ' (' || cuisine_type || ')' FROM Restaurant ORDER BY restaurant_name"),
            Field("booking_date", "Date",
                  options_sql="SELECT DATE('now', 'localtime'), 'Today' UNION ALL SELECT DATE('now', 'localtime', '+1 day'), 'Tomorrow'"),
            Field("start_time", "Start time",
                  options_sql="SELECT '18:00', '18:00' UNION ALL SELECT '18:30', '18:30' UNION ALL SELECT '19:00', '19:00' UNION ALL SELECT '19:30', '19:30' UNION ALL SELECT '20:00', '20:00' UNION ALL SELECT '20:30', '20:30'"),
            Field("end_time", "End time",
                  options_sql="SELECT '18:00', '18:00' UNION ALL SELECT '18:30', '18:30' UNION ALL SELECT '19:00', '19:00' UNION ALL SELECT '19:30', '19:30' UNION ALL SELECT '20:00', '20:00' UNION ALL SELECT '20:30', '20:30'"),
        ],
        button="Check",
        sql="""
            SELECT t.table_no          AS "Table No",
                   t.capacity          AS "Capacity"
            FROM "Table" AS t
            WHERE t.restaurant_name = :restaurant_name
              AND t.table_no NOT IN (
                  SELECT b.table_no
                  FROM Booking AS b
                  WHERE b.restaurant_name = t.restaurant_name
                    AND b.booking_date = :booking_date
                    AND b.start_time < :end_time
                    AND b.end_time > :start_time
              )
            ORDER BY t.table_no
        """,
    ),
    Feature(
        title="Daily Bookings",
        description="See all bookings and customer details for a restaurant today or tomorrow.",
        fields=[
            Field("restaurant_name", "Restaurant",
                  options_sql="SELECT restaurant_name, restaurant_name || ' (' || cuisine_type || ')' FROM Restaurant ORDER BY restaurant_name"),
            Field("booking_date", "Date",
                  options_sql="SELECT DATE('now', 'localtime'), 'Today' UNION ALL SELECT DATE('now', 'localtime', '+1 day'), 'Tomorrow'"),
        ],
        button="Show",
        sql="""
            SELECT b.booking_id        AS "Booking ID",
                   c.name              AS "Customer",
                   c.phone             AS "Phone",
                   b.table_no          AS "Table",
                   b.start_time        AS "From",
                   b.end_time          AS "To"
            FROM Booking AS b
            JOIN Customer AS c ON c.customer_id = b.customer_id
            WHERE b.restaurant_name = :restaurant_name
              AND b.booking_date = :booking_date
            ORDER BY b.start_time
        """,
    ),
    Feature(
        title="Average Dish Price",
        description="Show the average price of dishes for each restaurant.",
        sql="""
            SELECT r.restaurant_name            AS "Restaurant",
                   ROUND(AVG(d.price), 2)       AS "Average Price ($)"
            FROM Restaurant AS r
            JOIN Dish AS d ON d.restaurant_name = r.restaurant_name
            GROUP BY r.restaurant_name
            ORDER BY AVG(d.price) DESC
        """,
    ),
    Feature(
        title="Top-Rated Restaurants",
        description="Restaurants whose average customer rating is higher than 4.5.",
        sql="""
            SELECT r.restaurant_name            AS "Restaurant",
                   ROUND(AVG(rv.rating), 1)     AS "Average Rating"
            FROM Restaurant AS r
            JOIN Review AS rv ON rv.restaurant_name = r.restaurant_name
            GROUP BY r.restaurant_name
            HAVING AVG(rv.rating) > 4.5
            ORDER BY AVG(rv.rating) DESC
        """,
    ),
    Feature(
        title="Restaurant Menu",
        description="Browse the full menu with prices for a specific restaurant.",
        fields=[
            Field("restaurant_name", "Restaurant",
                  options_sql="SELECT restaurant_name, restaurant_name || ' (' || cuisine_type || ')' FROM Restaurant ORDER BY restaurant_name"),
        ],
        button="Show menu",
        sql="""
            SELECT dish_name   AS "Dish",
                   price       AS "Price ($)"
            FROM Dish
            WHERE restaurant_name = :restaurant_name
            ORDER BY dish_name
        """,
    ),
]
