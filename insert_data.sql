INSERT INTO Users
VALUES
(1, 'Emma Brown', 'emma@example.com', 'USA', '2026-01-10'),
(2, 'Liam Smith', 'liam@example.com', 'Canada', '2026-01-15'),
(3, 'Sophia Lee', 'sophia@example.com', 'UK', '2026-02-01'),
(4, 'Noah Wilson', 'noah@example.com', 'USA', '2026-02-10');

INSERT INTO Features 
VALUES
(1, 'AI Assistant', 'AI'),
(2, 'Dashboard', 'Analytics'),
(3, 'Export Tool', 'Reporting'),
(4, 'Notifications', 'Communication');

INSERT INTO UserActions
VALUES
(1, 1, 1, '2026-06-01'),
(2, 1, 2, '2026-06-01'),
(3, 2, 1, '2026-06-02'),
(4, 2, 2, '2026-06-02'),
(5, 3, 1, '2026-06-03'),
(6, 4, 3, '2026-06-04');

INSERT INTO Subscriptions
VALUES
(1, 1, 'Premium', '2026-01-10', 19.99),
(2, 2, 'Free', '2026-01-15', 0.00),
(3, 3, 'Premium', '2026-02-01', 19.99),
(4, 4, 'Pro', '2026-02-10', 49.99);

INSERT INTO Feedback
VALUES
(1, 1, 1, 5, 'Very useful AI feature', '2026-06-05'),
(2, 2, 2, 4, 'Dashboard is easy to use', '2026-06-06'),
(3, 3, 1, 5, 'AI Assistant saves time', '2026-06-07'),
(4, 4, 3, 3, 'Export tool needs improvement', '2026-06-08');
