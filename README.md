Online Store Relational Database

Student: Kahlan Sultan Mohammed Al-Awzari (GH1057307)

Course: Database & Big Data — Gisma University of Applied Sciences

Lecturer: Dr. Alireza Mahmoud

Overview

This repository contains the MySQL implementation (online_store.sql) for an Online Store relational database tailored to a German e-commerce domain (Berlin, Hamburg, and Clausthal customer addresses, EUR pricing, and DHL/Hermes parcel carriers).

Database Schema (9 Normalized Tables)

customers — Customer profiles and unique login credentials (email, username, full_name)

product_categories — Unique product categories (Electronics, Clothing, Home & Kitchen, Books)

product_catalog — Product details, pricing, stock levels, and category references

product_images — Ordered product gallery URLs

orders — Customer orders, timestamps, totals, and status codes

order_items — Line-item breakdown (order_id, product_id composite PK, quantity, unit price, line total)

payments — Order payment records (1 to 0..1 via UNIQUE constraint on order_id)

shippings — Carrier tracking and delivery statuses (1 to 0..1 via UNIQUE constraint on order_id)

reviews — Customer ratings and written product reviews

Key Features in online_store.sql

Schema & Constraints: Explicit PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE, and DEFAULT constraints.

Sample Data: Realistic seed records across all 9 tables inserted in dependency order.

Indexing: Secondary indexes (idx_product_catalog_name, idx_orders_customer_date) for faster lookups.

Queries: CRUD operations (SELECT, UPDATE, DELETE), inventory stock reduction, shipping status updates, GROUP BY aggregations (COUNT, SUM, AVG), and multi-table JOIN / LEFT JOIN order summaries.

How to Run

Open MySQL Workbench or DBeaver connected to a MySQL server.

Create or select the online_store schema (CREATE DATABASE IF NOT EXISTS online_store; USE online_store;).

Execute online_store.sql from top to bottom.
