-- ============================================
-- PROJECT: POSTGRESQL INDEX TYPES
-- B-TREE, GIN AND PARTIAL INDEX
-- ============================================

-- 1. CREATE TABLE

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(150),
    age INT,
    status VARCHAR(20),
    details JSONB
);


-- 2. INSERT SAMPLE DATA

INSERT INTO users (name, email, age, status, details)
VALUES
('Arun', 'arun@gmail.com', 22, 'active',
 '{"city":"Chennai","skills":["Python","SQL"]}'),

('Bala', 'bala@gmail.com', 25, 'inactive',
 '{"city":"Salem","skills":["Java","SQL"]}'),

('Cathy', 'cathy@gmail.com', 21, 'active',
 '{"city":"Coimbatore","skills":["Python","Java"]}'),

('David', 'david@gmail.com', 28, 'active',
 '{"city":"Chennai","skills":["PostgreSQL","SQL"]}'),

('Ezhil', 'ezhil@gmail.com', 24, 'inactive',
 '{"city":"Madurai","skills":["Python","C"]}'),

('Farhan', 'farhan@gmail.com', 23, 'active',
 '{"city":"Salem","skills":["Java","SQL"]}');


-- 3. B-TREE INDEX
-- Use Case: Search users by email

CREATE INDEX idx_users_email
ON users USING BTREE (email);

-- Test B-tree

SELECT *
FROM users
WHERE email = 'arun@gmail.com';


-- 4. GIN INDEX
-- Use Case: Search JSONB data

CREATE INDEX idx_users_details
ON users USING GIN (details);

-- Test GIN

SELECT *
FROM users
WHERE details @> '{"city":"Chennai"}';


-- 5. PARTIAL INDEX
-- Use Case: Index only active users

CREATE INDEX idx_active_users
ON users (name)
WHERE status = 'active';

-- Test Partial Index

SELECT *
FROM users
WHERE status = 'active'
AND name = 'Arun';


-- 6. DISPLAY ALL INDEXES

SELECT
    indexname,
    indexdef
FROM pg_indexes
WHERE tablename = 'users';


-- 7. DISPLAY TABLE DATA

SELECT * FROM users;


-- 8. QUERY PERFORMANCE ANALYSIS

EXPLAIN ANALYZE
SELECT *
FROM users
WHERE email = 'arun@gmail.com';

EXPLAIN ANALYZE
SELECT *
FROM users
WHERE details @> '{"city":"Chennai"}';

EXPLAIN ANALYZE
SELECT *
FROM users
WHERE status = 'active'
AND name = 'Arun';


-- ============================================
-- PROJECT COMPLETED
-- ============================================