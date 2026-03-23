## Anomaly Analysis

### Insert Anomaly
We cannot add a new Sales Representative to the database (e.g., adding "Rahul Kumar" to the sales_rep_name column) without assigning them to a specific order_id i.e unless he make any sales. His details such as sales_rep_name, sales_rep_email, and office_address cannot be stored without an order_id. This creates a dependency on order data and prevents independent insertion of sales representative information. This is because the table is designed to store orders, not employees.

### Update Anomaly
In the orders_flat table, customer (say  Priya Sharma, C002) information such as customer_city (Delhi) is repeated across multiple rows for every order placed by the same customer. If a customer changes their city, the update must be made in all rows where that customer appears, otherwise inconsistent data may occur. For example, if customer_city is updated in one row but not others, the same customer may appear to belong to multiple cities.

### Delete Anomaly
In the orders_flat table, deleting a row can lead to loss of important information. For example,Product P008 (Webcam) only appears once in the entire file, in Row 12 (ORD1185). If we delete this order (for example, if the customer cancels), we lose all information about the Webcam (its name and price) from our system entirely.


## Normalization Justification
While a single table appears simpler, it creates "technical debt" that leads to data corruption. Normalizing this dataset into Third Normal Form (3NF) is not over-engineering; it is a necessary safeguard for data integrity.

First, the flat structure creates a major Insert Anomaly. We cannot add a new Sales Representative, like S001 (Raj Mehta), until they make a sale. Because their details are tied to an order_id, we cannot store their contact info in advance, preventing independent staff management.

Second, we face an Update Anomaly. Priya Verma (C004) has her city, Bangalore, repeated in every order row. If she moves, we must update every historical entry. Missing just one row creates conflicting "truths" in our data, making shipping and marketing unreliable.

Third, there is a Delete Anomaly risking our catalog. Product P008 (Webcam) might only appear in one order. If that order is canceled and deleted, the Webcam name and price vanish from our system entirely.

Finally, the flat structure is inflexible. It cannot handle an order with multiple products without repeating the entire header for every item. Normalization "untangles" these entities, allowing the business to scale and run complex analytics such as total revenue by city or top-performing reps with simple, high-performance queries. Far from over-engineering, 3NF is the foundation of a professional, scalable business system.