CREATE DATABASE RealEstate_db;
USE RealEstate_db;


CREATE TABLE School_District (
    district_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    county VARCHAR(100)
);

CREATE TABLE Property (
    property_id INT AUTO_INCREMENT PRIMARY KEY,
    street_address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(50),
    zip_code VARCHAR(20),
    property_type VARCHAR(50),
    bedrooms INT,
    bathrooms DECIMAL(3,1),
    sq_ft INT,
    year_built INT,
    has_pool BOOLEAN,
    image LONGBLOB,
    district_id INT,
    FOREIGN KEY (district_id) REFERENCES School_District(district_id)
);

CREATE TABLE Agent (
    agent_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    license_no VARCHAR(50),
    hire_date DATE
);

CREATE TABLE Seller (
    seller_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    address VARCHAR(255)
);

CREATE TABLE Buyer (
    buyer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    preferred_city VARCHAR(100),
    max_budget DECIMAL(12,2),
    min_bedrooms INT
);

CREATE TABLE Listing (
    listing_id INT AUTO_INCREMENT PRIMARY KEY,
    list_price DECIMAL(12,2) NOT NULL,
    list_date DATE NOT NULL,
    status ENUM('Available', 'Sold') DEFAULT 'Available',
    property_id INT NOT NULL,
    seller_id INT NOT NULL,
    agent_id INT NOT NULL,
    FOREIGN KEY (property_id) REFERENCES Property(property_id),
    FOREIGN KEY (seller_id) REFERENCES Seller(seller_id),
    FOREIGN KEY (agent_id) REFERENCES Agent(agent_id)
);

CREATE TABLE Sale (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    sale_price DECIMAL(12,2) NOT NULL,
    sale_date DATE NOT NULL,
    listing_id INT UNIQUE NOT NULL,
    buyer_id INT NOT NULL,
    selling_agent_id INT NOT NULL,
    buyer_agent_id INT,
    FOREIGN KEY (listing_id) REFERENCES Listing(listing_id),
    FOREIGN KEY (buyer_id) REFERENCES Buyer(buyer_id),
    FOREIGN KEY (selling_agent_id) REFERENCES Agent(agent_id),
    FOREIGN KEY (buyer_agent_id) REFERENCES Agent(agent_id)
);


INSERT INTO School_District (name, county) VALUES 
('Bethlehem Area', 'Northampton'),
('Parkland', 'Lehigh'),
('Southern Lehigh', 'Lehigh');

INSERT INTO Agent (name, phone, email, license_no, hire_date) VALUES 
('Alice Realtor', '555-1001', 'alice@office.com', 'LIC100', '2001-05-12'),
('Bob Broker', '555-1002', 'bob@office.com', 'LIC101', '2002-08-20'),
('Charlie Closer', '555-1003', 'charlie@office.com', 'LIC102', '2003-11-05');

INSERT INTO Seller (name, phone, email, address) VALUES 
('Sarah Seller', '555-2001', 'sarah@mail.com', '100 Seller Ave'),
('Steve Smith', '555-2002', 'steve@mail.com', '200 Smith Rd');

INSERT INTO Buyer (name, phone, email, preferred_city, max_budget, min_bedrooms) VALUES 
('Bill Buyer', '555-3001', 'bill@mail.com', 'Bethlehem', 300000.00, 3),
('Betty Barnes', '555-3002', 'betty@mail.com', 'Allentown', 500000.00, 4);


INSERT INTO Property (street_address, city, state, zip_code, property_type, bedrooms, bathrooms, sq_ft, year_built, has_pool, image, district_id) VALUES 
('123 Main St', 'Bethlehem', 'PA', '18018', 'Single Family', 3, 2.0, 1500, 1995, FALSE, NULL, 1),
('456 Oak Ln', 'Bethlehem', 'PA', '18017', 'Single Family', 4, 2.5, 2200, 2000, TRUE, NULL, 1),
('789 Pine Dr', 'Allentown', 'PA', '18104', 'Single Family', 4, 3.0, 2600, 2010, FALSE, NULL, 2),
('101 Mansion Ct', 'Center Valley', 'PA', '18034', 'Estate', 6, 5.0, 6500, 2020, TRUE, '89504E470D0A1A0A', 3),
('202 Suburbia Rd', 'Allentown', 'PA', '18104', 'Single Family', 5, 3.5, 3200, 2005, FALSE, NULL, 2);


INSERT INTO Listing (list_price, list_date, status, property_id, seller_id, agent_id) VALUES 
(225000.00, '2004-01-15', 'Available', 1, 1, 1),
(260000.00, '2004-02-10', 'Available', 2, 1, 2),
(350000.00, '2004-03-01', 'Available', 3, 2, 3), 
(2500000.00, '2003-11-20', 'Available', 4, 2, 1),
(420000.00, '2004-01-05', 'Sold', 5, 1, 2);


INSERT INTO Sale (sale_price, sale_date, listing_id, buyer_id, selling_agent_id, buyer_agent_id) VALUES 
(400000.00, '2004-04-15', 5, 1, 2, 3);