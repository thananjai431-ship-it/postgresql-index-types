PostgreSQL Index Types

Project Overview

This project demonstrates three important PostgreSQL index types: B-tree, GIN, and Partial Indexes with practical examples.

Technologies Used

- PostgreSQL 19
- pgAdmin 4
- SQL

Index Types

1. B-tree Index

Used for equality searches and range queries.

Use Case: Searching users by email address.

2. GIN Index

Used for searching JSONB data efficiently.

Use Case: Finding users based on their city.

3. Partial Index

Indexes only rows that satisfy a specific condition.

Use Case: Creating an index for active users only.

Project Features

- Created users table.
- Inserted sample records.
- Implemented B-tree index.
- Implemented GIN index using JSONB.
- Implemented Partial index.
- Verified indexes using pg_indexes.
- Analyzed queries using EXPLAIN ANALYZE.

How to Run

1. Open pgAdmin 4.
2. Create a database named "index_types_demo".
3. Open Query Tool.
4. Execute "index_types.sql".
5. Run the verification queries.

Learning Outcome

Learned how different PostgreSQL index types work and how they can improve data retrieval for different use cases.

Author

Thananjai
