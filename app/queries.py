# =======================================================================
#  queries.py  —  ALL the SQL of your app lives in this file
# =======================================================================
#
#  Each Feature(...) below becomes one page of your app. A feature answers
#  one question a user has, with one SQL query (SELECT ...):
#
#      Feature(
#          title="A member's loans",               # name in the menu
#          description="Books one member borrowed",# one sentence (optional)
#          fields=[                                # boxes the user fills in (optional)
#              Field("member_id", "Member",
#                    options_sql="SELECT member_id, name FROM members"),
#          ],
#          button="Show loans",                    # text on the button (optional)
#          sql="""
#              SELECT b.title, l.loan_date
#              FROM loans AS l
#              JOIN books AS b ON b.book_id = l.book_id
#              WHERE l.member_id = :member_id
#          """,
#      ),
#
#  Rules
#    * One Feature = exactly ONE query. The app only reads data: it never
#      adds, changes or deletes rows (all data comes from seed.sql).
#    * Write :name in the SQL wherever a value typed by the user goes,
#      and add a Field("name", ...) with the same name.
#    * Field types: "text" (default), "number", "date", "textarea".
#      options_sql="SELECT value, label FROM ..." turns a box into a drop-down.
#      required=False lets the user leave a box empty (the SQL gets NULL).
#    * Save this file and refresh the browser: no restart needed.
#
# =======================================================================
from kit import Feature, Field

APP_NAME = "TableGo"   # the name shown at the top of every page
FEATURES = [

    # ------------------------------------------------------------------
    # Feature 1 — All available restaurants
    # ------------------------------------------------------------------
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

    # ------------------------------------------------------------------
    # Feature 2 — Filter restaurants by cuisine type or location
    # ------------------------------------------------------------------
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

    # ------------------------------------------------------------------
    # Feature 3 — Alice Wong's bookings for today or tomorrow
    # ------------------------------------------------------------------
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

    # ------------------------------------------------------------------
    # Feature 4 — Available tables with date/time picker (today/tomorrow)
    #             (advanced: NOT IN subquery with interval-overlap check)
    # ------------------------------------------------------------------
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

    # ------------------------------------------------------------------
    # Feature 5 — Restaurant's daily bookings for today or tomorrow
    #             (advanced: date-filtered JOIN)
    # ------------------------------------------------------------------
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

    # ------------------------------------------------------------------
    # Feature 6 — Average dish price per restaurant
    #             (advanced: GROUP BY with aggregate)
    # ------------------------------------------------------------------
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

    # ------------------------------------------------------------------
    # Feature 7 — Restaurants with average rating higher than 4.5
    #             (advanced: GROUP BY with HAVING)
    # ------------------------------------------------------------------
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

    # ------------------------------------------------------------------
    # Feature 8 — Full menu of a specific restaurant
    #             (advanced: JOIN with input parameter)
    # ------------------------------------------------------------------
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
