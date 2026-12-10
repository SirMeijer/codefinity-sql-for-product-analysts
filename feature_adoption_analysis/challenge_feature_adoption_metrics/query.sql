-- Write a query to find the first time each user used each feature
-- Show user_id, feature_name, and first_use_date
SELECT user_id,
    feature_name,
    MIN(event_date) AS first_use_date
FROM feature_events
GROUP BY user_id, feature_name