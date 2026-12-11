-- Write your code here
SELECT
    u.ab_group,
    AVG(e.value) AS avg_purchase_value
FROM users u
JOIN events e ON u.user_id = e.user_id
WHERE event_type = 'purchase'
GROUP BY ab_group;