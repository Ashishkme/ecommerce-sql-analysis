# 🛒 E-Commerce Data Analysis using SQL

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-18-blue?logo=postgresql)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)
![Dataset](https://img.shields.io/badge/Dataset-550K%2B%20rows-orange)

## 📌 Project Overview
End-to-end SQL analysis of a real Brazilian e-commerce platform (Olist) with 550,000+ records across 8 tables. This project simulates real-world business analysis — answering critical questions about revenue, customers, delivery, and product performance.

---

## 🎯 Business Questions Answered

| # | Question | Key Finding |
|---|----------|-------------|
| 1 | What is the total revenue? | **R$ 13.5 Million** across 112,650 orders |
| 2 | Which product categories earn most? | **Health & Beauty** leads with R$1.25M |
| 3 | How has revenue grown over time? | Business grew **3000x** in 12 months |
| 4 | Who are the top customers? | VIP customers identified by city & state |
| 5 | How reliable is delivery? | **91.89%** on-time delivery rate |
| 6 | Which categories have best reviews? | **CDs/DVDs** rated highest at 4.64/5 |
| 7 | Who are the top sellers? | Top sellers concentrated in **São Paulo** |
| 8 | How do customers pay? | **Credit card** dominates at 74% |
| 9 | Where are customers located? | **São Paulo** has 42% of all customers |
| 10 | Do customers come back? | **96.88%** are one-time buyers — retention opportunity! |

---

## 🗂️ Dataset
- **Source:** [Brazilian E-Commerce Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Size:** 550,000+ rows across 8 tables
- **Period:** 2016 – 2018

### Tables Used:
```
customers       → 99,442 rows
orders          → 99,442 rows
order_items     → 112,651 rows
products        → 32,952 rows
sellers         →  3,096 rows
payments        → 103,887 rows
reviews         →  99,225 rows
category_translation → 72 rows
```

---

## 🛠️ Tools & Technologies
- **Database:** PostgreSQL 18
- **IDE:** pgAdmin 4
- **Language:** SQL

---

## 💡 SQL Concepts Used
- `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, `LIMIT`
- `JOIN` (connecting up to 5 tables)
- Aggregate functions: `SUM()`, `AVG()`, `COUNT()`, `ROUND()`
- `CASE WHEN` statements (conditional logic)
- Subqueries (queries inside queries)
- Window functions: `OVER()`
- `DATE_TRUNC()` for time-series analysis
- `COUNT(DISTINCT ...)` for unique value counting

---

## 📊 Key Insights & Business Recommendations

1. **Revenue Opportunity:** Health & Beauty and Watches/Gifts are top earners — invest more in these categories
2. **Customer Retention Crisis:** 97% of customers never return — implement loyalty programs and email marketing
3. **Geographic Focus:** São Paulo accounts for 42% of customers — prioritize logistics and marketing there
4. **Payment Strategy:** 74% use credit card — ensure seamless credit card experience and offer EMI options
5. **Delivery Excellence:** 92% on-time rate is strong — maintain this as a competitive advantage

---

## 🚀 How to Run This Project

1. Install [PostgreSQL](https://www.postgresql.org/download/) and pgAdmin
2. Download the dataset from [Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
3. Create a database called `ecommerce_db` in pgAdmin
4. Run the `CREATE TABLE` statements from `ecommerce_analysis.sql`
5. Import each CSV file into the corresponding table via pgAdmin Import tool
6. Run each query and explore the insights!

---

## 📁 Project Structure
```
ecommerce-sql-analysis/
│
├── ecommerce_analysis.sql   # All 10 queries with comments
└── README.md                # Project documentation
```

---

## 👤 Author
**Ashish Kumar**  
Data Analyst | Python • SQL • Power BI  
[LinkedIn](your-linkedin-url) | [Portfolio](your-portfolio-url)
