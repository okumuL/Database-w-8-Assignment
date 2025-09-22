# Database-w-8-Assignment
README - E-commerce MySQL Database Assignment

What this package contains
--------------------------
1. ecommerce_schema.sql
   - Full CREATE DATABASE and CREATE TABLE statements for a small but complete e-commerce relational schema.
   - Indexes, a convenient view (view_order_summary), and a small seed dataset for initial testing.

Schema highlights
-----------------
- Users with a one-to-one user_profiles table.
- Addresses (one-to-many per user).
- Products (many products per user).
- Orders, order_items, payments, and shipments — typical order lifecycle tables.
- Referential integrity enforced with FOREIGN KEY constraints.
- useful examples to practice inserting data into the tables.
