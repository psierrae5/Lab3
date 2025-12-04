CREATE DATABASE customer_analysis;
CREATE TABLE clients(
client_id SERIAL PRIMARY KEY,
client_name VARCHAR(100), 
industry VARCHAR(100), 
contact_info VARCHAR(255) 
);
CREATE TABLE interactions(
interaction_id SERIAL PRIMARY KEY,
client_id INTEGER REFERENCES clients(client_id),
date DATE, 
interaction_type VARCHAR(100) 
);
CREATE TABLE sales(
sale_id SERIAL PRIMARY KEY,
client_id INTEGER REFERENCES clients(client_id),
sale_amount DECIMAL(10,2),
sale_date DATE

);
