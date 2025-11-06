# 📌 Flipkart E-Commerce Sales Analysis (SQL Project)

This project focuses on analyzing Flipkart customer orders and sales using SQL.  
All tasks and features below are based **exactly on the SQL code written in this project**.

---

## ✅ Project Objectives
✔ Store customer & order data  
✔ Analyze sales, revenue & order trends  
✔ Generate customer behavior insights  
✔ Perform SQL operations used in real-time analytics

---

## 🏗 Database & Table Structure

### Tables Created:
- **customers**
- **orders** → Renamed to **flipkart_orders**

### Columns Added & Modified:
- Added: `age_group`, `delivery_rating`, `Amounts`
- Renamed: `amount` ➝ `total_amount`
- Foreign Key applied on `customer_id`

---

## 📥 Data Inserted
✔ Sample Customer Data  
✔ Sample Orders across:
- Multiple product categories
- Different payment methods
- Various states in India
- Mixed statuses (Delivered, Cancelled, Returned)

---

## 🧮 SQL Analysis Performed

| Category | What Was Done |
|---|---|
| Basic Queries | `SELECT *`, filtering by state, month |
| Aggregate Functions | SUM, AVG, MIN, MAX of sales |
| Distinct Values | Categories, customer locations |
| Conditional Filtering | Orders with high or low amount |
| Sorting | Highest/lowest sales results |
| Group By Analysis | By category, state, gender |
| Joins | Linking customers → orders |
| Advanced Reports | Top customers, revenue contribution |

---

## ⚙️ Advanced SQL Features Used

| Feature | Status |
|---|:---:|
| JOIN (Inner Join) | ✅ |
| GROUP BY + HAVING | ✅ |
| Subqueries | ✅ |
| Stored Procedures | ✅ |
| Triggers | ✅ |
| Indexing | ✅ |
| Views | ✅ |
| ALTER / DROP / RENAME | ✅ |

---

## 📊 Insights Generated

✔ Total Sales & Highest/Lowest Order Value  
✔ State-wise revenue performance  
✔ Gender-wise spending habits  
✔ Best revenue-generating product category  
✔ Customer-level revenue contribution  

---

## 🔧 Tools Used
- SQL (MySQL)
- MySQL Workbench 

---

## 📂 Project Files
| File | Description |
|------|-------------|
| `flipkart_project.sql` | Full SQL code used for the analysis |
| `README.md` | Project Documentation (this file) |

---

## 🎯 Outcome
This project showcases end-to-end **SQL-based data analysis**,  
including **data modeling, cleaning, querying, triggers, stored procedures, and reporting** — just like a real industry Flipkart analytics use-case.

---

📌 Feel free to ⭐ Star this repository if you found it helpful!
