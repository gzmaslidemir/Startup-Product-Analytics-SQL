CREATE TABLE Users
(
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100),
    email VARCHAR(100),
    country VARCHAR(50),
    signup_date DATE
); 

CREATE TABLE Features
(
    feature_id INT PRIMARY KEY,
    feature_name VARCHAR(100),
    feature_category VARCHAR(50)
);

CREATE TABLE UserActions
(
    action_id INT PRIMARY KEY,
    user_id INT,
    feature_id INT,
    action_date DATE,

    FOREIGN KEY (user_id)
    REFERENCES Users(user_id),

    FOREIGN KEY (feature_id)
    REFERENCES Features(feature_id)
);

CREATE TABLE Subscriptions
(
    subscription_id INT PRIMARY KEY,
    user_id INT,
    plan_type VARCHAR(50),
    start_date DATE,
    monthly_price DECIMAL(6,2),

    FOREIGN KEY (user_id)
    REFERENCES Users(user_id)
);

CREATE TABLE Feedback
(
    feedback_id INT PRIMARY KEY,
    user_id INT,
    feature_id INT,
    rating INT,
    comment VARCHAR(255),
    feedback_date DATE,

    FOREIGN KEY (user_id)
    REFERENCES Users(user_id),

    FOREIGN KEY (feature_id)
    REFERENCES Features(feature_id)
);
