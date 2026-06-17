-- View all users
SELECT * FROM Users;

-- View all features
SELECT * FROM Features;

-- View all user actions
SELECT * FROM UserActions;

-- View all subscriptions
SELECT * FROM Subscriptions;

-- View all feedback
SELECT * FROM Feedback;

-- Most used features
SELECT feature_name,
       COUNT(*) AS TotalUsage
FROM Features
JOIN UserActions
ON Features.feature_id = UserActions.feature_id
GROUP BY feature_name
ORDER BY TotalUsage DESC;

-- Average rating
SELECT AVG(CAST(rating AS DECIMAL(4,2))) AS AverageRating
FROM Feedback;

-- Average rating by feature
SELECT feature_name,
       AVG(CAST(rating AS DECIMAL(4,2))) AS AverageRating
FROM Features
JOIN Feedback
ON Features.feature_id = Feedback.feature_id
GROUP BY feature_name
ORDER BY AverageRating DESC;

-- Activity by subscription plan
SELECT plan_type,
       COUNT(action_id) AS TotalActions
FROM Subscriptions
JOIN Users
ON Subscriptions.user_id = Users.user_id
JOIN UserActions
ON Users.user_id = UserActions.user_id
GROUP BY plan_type
ORDER BY TotalActions DESC;

-- Product performance report
SELECT feature_name,
       COUNT(DISTINCT UserActions.action_id) AS TotalUsage,
       AVG(CAST(rating AS DECIMAL(4,2))) AS AverageRating
FROM Features
LEFT JOIN UserActions
ON Features.feature_id = UserActions.feature_id
LEFT JOIN Feedback
ON Features.feature_id = Feedback.feature_id
GROUP BY feature_name
ORDER BY AverageRating DESC;
