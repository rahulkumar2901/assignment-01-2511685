## Storage Systems

In this architecture, different storage systems are selected based on the type of data and the requirement of each task. For handling patient records, billing data, and other structured hospital data, a relational database (PostgreSQL) is used as the transactional system. This ensures data consistency, reliability, and supports day-to-day hospital operations.

For analytical purposes like generating monthly reports, a data warehouse (Snowflake) is used. It stores historical data in a structured format and allows fast querying using aggregation functions, which is required for reports like bed occupancy and department-wise costs.

For enabling natural language queries on patient history, a vector database (Pinecone) is used. Before storing data in the vector database, text data such as doctor notes goes through a preprocessing and embedding step. This converts the text into vector format so that semantic search can be performed. This helps doctors ask questions in plain English and still get relevant results.

For real-time ICU monitoring, a time-series database (InfluxDB) is used. ICU devices generate continuous data like heart rate and blood pressure, and InfluxDB is optimized for handling such high-frequency time-based data. It also supports real-time alerting.

## OLTP vs OLAP Boundary

In this system, the OLTP layer is represented by the PostgreSQL database, where real-time transactions like patient admissions, updates, and billing are stored. This layer is designed for fast inserts and updates.

The OLAP layer begins after the data is moved to the data warehouse (Snowflake). Here, data is used for analysis, reporting, and machine learning. The separation ensures that heavy analytical queries do not affect the performance of the transactional system. Additionally, the vector database and time-series database also act as specialized analytical systems for semantic search and real-time monitoring respectively.

## Trade-offs

One major trade-off in this design is increased system complexity. Multiple systems are used, such as PostgreSQL, Snowflake, Pinecone, and InfluxDB, which makes the architecture more difficult to manage and maintain. Data movement between these systems also requires proper pipelines and synchronization.

To handle this, proper ETL pipelines and streaming systems like Kafka are used to ensure smooth data flow. Monitoring tools can also be used to track system performance and data consistency. Although the system becomes complex, this approach improves scalability and performance, which is important for a hospital environment where both real-time and analytical processing are required.