-- Write an SQL query to return the user_id and name of users who have had 
--     at least one session in the last 3 days (2024-06-01 to 2024-06-03 inclusive).
-- Join the users and sessions tables as needed, and filter by session_start.
-- Do not include duplicate users in the result.
SELECT DISTINCT
    u.user_id,
    u.name
FROM users u
JOIN sessions s ON u.user_id = s.user_id
WHERE s.session_start >= DATE '2024-06-01' AND s.session_start < DATE '2024-06-04';