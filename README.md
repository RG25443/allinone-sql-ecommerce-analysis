# Allinone — E-Commerce Sales & Operations SQL Analysis

An end-to-end relational database and SQL data analysis project built in **MySQL** using a sample e-commerce dataset (`allinone`). This project models customer signups, product inventory, orders, order line items, and payments to answer 12 business questions across sales, customer behavior, inventory, and payment tracking.

---

## Database Schema (5 Tables)

| Table Name | Description | Key Columns |
| :--- | :--- | :--- |
| `customers` | Customer profile and signup details | `customer_id` (PK), `name`, `email`, `city`, `signup_date` |
| `products` | Product catalog, pricing, and stock levels | `product_id` (PK), `product_name`, `category`, `price`, `stock` |
| `orders` | Customer order headers and fulfillment status | `order_id` (PK), `customer_id` (FK), `order_date`, `order_status` |
| `order_items` | Individual products and quantities per order | `order_item_id` (PK), `order_id` (FK), `product_id` (FK), `quantity` |
| `payments` | Payment mode, amount, and transaction date | `payment_id` (PK), `order_id` (FK), `payment_mode`, `amount`, `payment_date` |

---

## Project Files

1. `01_tables.sql` — Creates the `allinone` database and all 5 normalized tables with primary and foreign keys.
2. `02_insert_data.sql` — Populates the tables with sample records (20 customers, 20 products, 20 orders, 22 order items, 15 payments).
3. `03_analysis_queries.sql` — Contains 12 commented SQL queries answering business questions across orders, revenue, customers, and inventory.

---

## Business Questions Covered (12 Queries)

1. **Order Status Breakdown:** Counts `Delivered`, `Cancelled`, and `Pending` orders using `GROUP BY`.
2. **Payment Mode Revenue:** Sums total money collected across `UPI`, `Credit Card`, and `Debit Card`.
3. **Customer Count by City:** Identifies cities with the highest customer signups.
4. **Customer Orders List:** Joins `customers` and `orders` to display order history by date.
5. **Delivered Product Performance:** Calculates total units sold and revenue per product for `Delivered` orders only.
6. **Order Payment Status Audit:** Uses `LEFT JOIN`, `COALESCE`, and `CASE WHEN` to label every order as `Paid` or `Unpaid` and replace missing amounts with `0`.
7. **Top Spending Customers & Tiers:** Joins `customers`, `orders`, and `payments` to rank customers by total spend and segment them into `High Value (>= 2000)` vs. `Standard`.
8. **Low Stock Alert:** Filters products with stock below `100` units to flag restocking needs.
9. **Category Revenue Comparison:** Compares delivered revenue across `Clothing`, `Accessories`, and `Stationery`.
10. **Multi-Item Orders:** Uses `HAVING` to identify orders with more than 1 item purchased.
11. **Customers With No Orders Yet:** Uses `LEFT JOIN ... WHERE IS NULL` to find signed-up customers who have not ordered yet.
12. **Average Payment by Mode:** Calculates transaction count, total amount, and average payment (`AVG`) per payment method.

---

## Key Insights Found

- **Order Fulfillment:** Out of **20** total orders, **15 (75%)** were `Delivered`, **3 (15%)** were `Cancelled`, and **2 (10%)** remain `Pending`.
- **Payment Trends:** **UPI** generated the highest total revenue and transaction volume compared to Credit Card and Debit Card.
- **Customer Distribution:** **Delhi** leads in customer count across the 20 registered users.
- **Top Product & Category:** **Python Hoodie** is the top revenue-generating product among delivered orders, with **Clothing** leading category revenue.
- **Payment & Stock Audit:** All 15 `Delivered` orders are `Paid`, while all 5 `Cancelled` and `Pending` orders are flagged as `Unpaid`; multiple products in `Clothing` and `Accessories` have stock under `100` units and require restocking.

---

## SQL Concepts Used
- `SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY`
- Aggregate functions (`COUNT`, `SUM`, `AVG`, `ROUND`)
- Multi-table `INNER JOIN` and `LEFT JOIN`
- Conditional logic and null handling (`CASE WHEN`, `COALESCE`, `IS NULL`)

---

## How to Run This Project
1. Open **MySQL Workbench** (or any MySQL client).
2. Run `01_tables.sql` to create the database and tables.
3. Run `02_insert_data.sql` to insert the sample data.
4. Run `03_analysis_queries.sql` to execute all 12 analysis queries.
