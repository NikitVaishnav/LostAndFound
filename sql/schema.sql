-- Lost and Found College Portal - Database Setup
-- Run this in MySQL

CREATE DATABASE IF NOT EXISTS lost_found_db;
USE lost_found_db;

-- Users table (students/staff)
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    roll_no VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Items table
CREATE TABLE IF NOT EXISTS items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    category VARCHAR(50),          -- e.g. Electronics, Stationery, ID Card, Keys, Bag, Other
    status ENUM('lost', 'found') NOT NULL,
    location VARCHAR(150),          -- where lost/found
    contact_email VARCHAR(100),
    posted_by INT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_claimed BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (posted_by) REFERENCES users(id) ON DELETE SET NULL
);

-- Sample data
INSERT INTO users (name, email, password, roll_no) VALUES
('Admin User', 'admin@college.edu', 'admin123', 'ADMIN'),
('Rahul Sharma', 'rahul@college.edu', 'pass123', 'CS2021001'),
('Priya Singh', 'priya@college.edu', 'pass123', 'EC2021042');

INSERT INTO items (title, description, category, status, location, contact_email, posted_by) VALUES
('Blue Water Bottle', 'Nalgene blue bottle with sticker on cap', 'Other', 'lost', 'Library - 2nd Floor', 'rahul@college.edu', 2),
('Student ID Card', 'ID card of Amit Kumar, CSE branch', 'ID Card', 'found', 'Canteen', 'priya@college.edu', 3),
('Black Earphones', 'JBL wired earphones in black case', 'Electronics', 'found', 'Lecture Hall 3', 'admin@college.edu', 1),
('Scientific Calculator', 'Casio FX-991 with name label inside', 'Stationery', 'lost', 'Lab Block', 'rahul@college.edu', 2);
