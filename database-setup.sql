-- Database Setup Script for Tour Package API
-- Run this script in your PostgreSQL database

-- Create database (run this as superuser)
-- CREATE DATABASE tour_packages_db;

-- Connect to the database
-- \c tour_packages_db;

-- Create user (optional - you can use default postgres user)
-- CREATE USER tour_user WITH PASSWORD 'your_password';
-- GRANT ALL PRIVILEGES ON DATABASE tour_packages_db TO tour_user;

-- The table will be automatically created by Hibernate when the application starts
-- But here's the manual table creation script if needed:

CREATE TABLE IF NOT EXISTS tours (
    id BIGSERIAL PRIMARY KEY,
    image VARCHAR(255) NOT NULL,
    discount_in_percentage VARCHAR(255) NOT NULL,
    title VARCHAR(255) NOT NULL,
    description VARCHAR(1000) NOT NULL,
    duration VARCHAR(255) NOT NULL,
    actual_price VARCHAR(255) NOT NULL,
    discounted_price VARCHAR(255) NOT NULL
);

-- Insert sample data (optional)
INSERT INTO tours (image, discount_in_percentage, title, description, duration, actual_price, discounted_price) 
VALUES (
    'https://images.unsplash.com/photo-1598275277521-1885382d523a',
    '17%',
    'Himalayan Trek Adventure',
    '14-day trek through the Himalayas with experienced guides, breathtaking views, and comfortable accommodations.',
    '14Days/13Nights',
    '$1200',
    '$1000'
);

-- Verify the data
SELECT * FROM tours;
