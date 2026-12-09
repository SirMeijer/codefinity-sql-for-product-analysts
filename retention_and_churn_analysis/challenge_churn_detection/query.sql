-- Write a SQL query to list all user IDs from the users table who have not logged in during the last 30 days (relative to the current date).
-- Return a single column named user_id with the IDs of these churned users.

-- Your query here
SELECT
    u.user_id
FROM users u
JOIN logins l ON u.user_id = l.user_id
GROUP BY u.user_id
HAVING MAX(l.login_date) < CURRENT_DATE - INTERVAL '30 days' OR MAX(l.login_date) IS NULL;