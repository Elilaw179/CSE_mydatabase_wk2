-- rebuild.sql

-- Drop old tables
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS classification CASCADE;
DROP TABLE IF EXISTS account CASCADE;

-- Create custom type
CREATE TYPE account_type AS ENUM ('Client', 'Admin');

-- Create tables
CREATE TABLE classification (
    classification_id SERIAL PRIMARY KEY,
    classification_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE inventory (
    inv_id SERIAL PRIMARY KEY,
    inv_make VARCHAR(50) NOT NULL,
    inv_model VARCHAR(50) NOT NULL,
    inv_description TEXT,
    inv_image VARCHAR(100),
    inv_thumbnail VARCHAR(100),
    classification_id INT REFERENCES classification(classification_id)
);

CREATE TABLE account (
    account_id SERIAL PRIMARY KEY,
    account_firstname VARCHAR(50) NOT NULL,
    account_lastname VARCHAR(50) NOT NULL,
    account_email VARCHAR(100) UNIQUE NOT NULL,
    account_password VARCHAR(100) NOT NULL,
    account_type account_type DEFAULT 'Client'
);

-- Insert sample data
INSERT INTO classification (classification_name) VALUES
('SUV'), ('Sport'), ('Sedan'), ('Truck');

INSERT INTO inventory (inv_make, inv_model, inv_description, inv_image, inv_thumbnail, classification_id)
VALUES
('GM', 'Hummer', 'A tough vehicle with small interiors', '/images/hummer.jpg', '/images/hummer-tn.jpg', 1),
('Ford', 'Mustang', 'A fast sport car', '/images/mustang.jpg', '/images/mustang-tn.jpg', 2),
('Chevy', 'Camaro', 'A sleek sport car', '/images/camaro.jpg', '/images/camaro-tn.jpg', 2);

INSERT INTO account (account_firstname, account_lastname, account_email, account_password)
VALUES
('Bruce', 'Wayne', 'bruce@wayneenterprises.com', 'IAmBatman');

-- ✅ Update #4: Fix description for GM Hummer
UPDATE inventory
SET inv_description = REPLACE(inv_description, 'small interiors', 'a huge interior')
WHERE inv_make = 'GM' AND inv_model = 'Hummer';

-- ✅ Update #6: Correct image and thumbnail paths (clean version)
UPDATE inventory
SET inv_image = '/images/vehicles/' || substring(inv_image from '[^/]+$'),
    inv_thumbnail = '/images/vehicles/' || substring(inv_thumbnail from '[^/]+$');
