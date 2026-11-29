| Table Name | Attributes | Primary Key | Foreign Keys |
| :--- | :--- | :--- | :--- |
| **Customer** | `customer_id`, `name`, `phone` | `customer_id` | — |
| **Restaurant** | `restaurant_name`, `location`, `cuisine_type` | `restaurant_name` | — |
| **Table** | `restaurant_name`, `table_no`, `capacity` | `restaurant_name`, `table_no` | `restaurant_name` -> `Restaurant(restaurant_name)` |
| **Dish** | `restaurant_name`, `dish_name`, `price` | `restaurant_name`, `dish_name` | `restaurant_name` -> `Restaurant(restaurant_name)` |
| **Booking** | `booking_id`, `booking_date`, `start_time`, `end_time`, `customer_id`, `restaurant_name`, `table_no` | `booking_id` | `customer_id` -> `Customer(customer_id)`<br>(`restaurant_name`, `table_no`) -> `Table(restaurant_name, table_no)` |
| **Review** | `review_id`, `rating`, `customer_id`, `restaurant_name` | `review_id` | `customer_id` -> `Customer(customer_id)`<br>`restaurant_name` -> `Restaurant(restaurant_name)` |

### Schema Mapping Notes
* **Weak Entities (`Table`, `Dish`):** Identified by double rectangles and double diamonds (`has_table`, `offers`). Their partial keys (`table_no`, `dish_name`, denoted by dashed underlines) are combined with the owner entity's primary key (`restaurant_name`) to form composite primary keys.
* **Many-to-One Relationships with Total Participation (`writes`, `about`, `places`, `on`):** Represented by double lines on the many-side and arrows pointing to the one-side. These are merged directly into the referencing tables (`Booking` and `Review`) as `NOT NULL` foreign keys rather than separate junction tables.