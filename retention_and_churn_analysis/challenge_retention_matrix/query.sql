-- Write a SQL query to generate a cohort retention matrix.
-- For each signup cohort (based on users.signup_date),
-- calculate the number of distinct users who logged in during each week after their signup date.
-- Output columns: cohort_start, week_number, retained_users
-- cohort_start: the signup_date of the cohort
-- week_number: number of weeks since signup (0 = signup week)
-- retained_users: count of distinct users active in that week

-- Your query here
SELECT
    u.signup_date AS cohort_start,
    FLOOR(EXTRACT(EPOCH FROM(l.login_date::timestamp - u.signup_date::timestamp))/(7*24*60*60)) AS week_number,
    COUNT(DISTINCT l.user_id) AS retained_users
FROM users u
JOIN logins l ON u.user_id = l.user_id AND l.login_date >= u.signup_date
GROUP BY cohort_start, week_number
ORDER BY cohort_start, week_number;