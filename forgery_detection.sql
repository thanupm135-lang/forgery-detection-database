-- Create Database
CREATE DATABASE forgery_detection;

-- Use Database
USE forgery_detection;

-- Users Table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100),
    password VARCHAR(100)
);

-- Documents Table
CREATE TABLE documents (
    document_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    file_name VARCHAR(255),
    upload_date DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Analysis Results Table
CREATE TABLE analysis_results (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    document_id INT,
    forgery_status VARCHAR(20),
    confidence_score FLOAT,
    analysis_date DATETIME,
    FOREIGN KEY (document_id) REFERENCES documents(document_id)
);

-- View Users Data
SELECT * FROM users;

-- View Documents Data
SELECT * FROM documents;

-- View Analysis Results Data
SELECT * FROM analysis_results;

-- Complete Verification Details
SELECT
u.username,
d.file_name,
a.forgery_status,
a.confidence_score
FROM users u
JOIN documents d ON u.user_id = d.user_id
JOIN analysis_results a ON d.document_id = a.document_id;