Скопируй отсюда:

# Advanced E-Commerce Marketplace Analysis

## Project Overview

This project analyzes a Brazilian E-Commerce Marketplace using Python, SQLite, SQL, and Power BI.

The objective is to identify:

* Revenue drivers
* Customer behavior patterns
* Product performance
* Seller performance
* Delivery efficiency
* Customer satisfaction trends

The project follows a complete analytics workflow:

**CSV Data → SQLite Database → SQL Analysis → Power BI Dashboard → Business Recommendations**

---

# Project Structure

```text
ADVANCED-ECOMMERCE-MARKETPLACE-ANALYSIS/

├── assets/
│   ├── customer_dashboard.png
│   ├── overview_dashboard.png
│   └── seller_dashboard.png
│
├── data/
│   ├── category_translation.csv
│   ├── customers.csv
│   ├── geolocation.csv
│   ├── order_items.csv
│   ├── orders.csv
│   ├── payments.csv
│   ├── products.csv
│   ├── reviews.csv
│   └── sellers.csv
│
├── database/
│   └── ecommerce.db
│
├── outputs/
│   └── reports/
│       └── business_insights.md
│
├── powerbi/
│   └── Ecommerce_Marketplace_Analysis.pbix
│
├── scripts/
│   ├── explore_data.py
│   └── load_to_sqlite.py
│
├── sql/
│   └── sales_overview.sql
│
└── README.md
```

---

# Dataset

Dataset: Brazilian E-Commerce Public Dataset by Olist

The dataset contains information about:

* Customers
* Orders
* Products
* Sellers
* Payments
* Reviews
* Delivery performance
* Geographic information

---

# Technologies Used

## Python

Used for:

* Data exploration
* Data validation
* Initial analysis

## SQLite

Used for:

* Data storage
* Relational database design

## SQL

Used for:

* Revenue analysis
* Customer analysis
* Product analysis
* Seller analysis

## Power BI

Used for:

* Dashboard development
* KPI tracking
* Business intelligence reporting

---

# Dashboard Preview

## Marketplace Overview

![Overview Dashboard](assets/overview_dashboard.png)

### KPIs

* Total Revenue
* Total Orders
* Total Customers
* Average Review Score

### Visualizations

* Revenue by Customer State
* Orders by Customer City
* Revenue by Product Category
* Review Score Distribution

---

## Customer Experience & Delivery Analysis

![Customer Dashboard](assets/customer_dashboard.png)

### KPIs

* Late Delivery %
* Average Review Score
* Average Delivery Days
* Total Reviews

### Visualizations

* Review Score by Payment Type
* Orders by Status
* Average Delivery Days by Review Score
* Average Delivery Days by Customer City

---

## Seller Performance Analysis

![Seller Dashboard](assets/seller_dashboard.png)

### KPIs

* Total Sellers
* Total Revenue
* Total Orders
* Average Review Score

### Visualizations

* Top Sellers by Revenue
* Top Sellers by Orders
* Revenue by Seller State
* Top Product Categories by Revenue

---

# Key Findings

## Revenue Analysis

* Total marketplace revenue exceeds 14M.
* Revenue is heavily concentrated in São Paulo (SP).
* A small number of product categories generate a significant share of total revenue.
* Beauty & Health, Watches & Gifts, and Bed, Bath & Table are the highest-performing categories.

---

## Customer Analysis

* Average review score is 4.09/5.
* Most customer reviews are positive.
* The majority of reviews are 5-star ratings.
* Customer satisfaction decreases as delivery times increase.

---

## Delivery Analysis

* Late Delivery Rate is approximately 7.87%.
* Faster deliveries consistently receive better customer reviews.
* Delivery performance is one of the strongest drivers of customer satisfaction.

---

## Seller Analysis

* The marketplace contains approximately 3,000 sellers.
* Top sellers generate significantly more revenue than average sellers.
* Seller activity is concentrated in a small number of regions.

---

# Business Recommendations

## 1. Improve Delivery Performance

* Reduce late deliveries.
* Improve logistics efficiency.
* Monitor delivery KPIs continuously.

Expected Impact:

* Higher customer satisfaction
* Better reviews
* Increased retention

---

## 2. Invest in Top Product Categories

Focus on:

* Beauty & Health
* Watches & Gifts
* Bed, Bath & Table
* Sports & Leisure
* Computers & Accessories

Expected Impact:

* Revenue growth
* Increased order volume

---

## 3. Support High-Performing Sellers

* Create seller incentive programs.
* Provide performance analytics.
* Improve seller retention.

Expected Impact:

* Marketplace growth
* Higher revenue generation

---

## 4. Expand Regional Coverage

* Recruit sellers outside São Paulo.
* Reduce geographic revenue concentration.

Expected Impact:

* Lower business risk
* More balanced growth

---

## 5. Monitor Customer Experience

* Track review trends.
* Investigate negative feedback.
* Create customer satisfaction KPIs.

Expected Impact:

* Improved customer loyalty
* Better long-term performance

---

# Outputs

Detailed business recommendations are available in:

```text
outputs/reports/business_insights.md
```

---

# Future Improvements

Planned Version 2:

* AI-Powered Recommendation Engine
* Automated Insight Generation
* OpenAI API Integration
* Natural Language Business Reports
* Decision Support Assistant

---

# Conclusion

This project demonstrates an end-to-end analytics workflow using Python, SQLite, SQL, and Power BI.

The analysis identifies key revenue drivers, customer satisfaction factors, seller performance trends, and delivery bottlenecks while providing actionable business recommendations for marketplace growth.

---

# Author

Grigor Hovhannisyan


Skills:

* Python
* SQL
* SQLite
* Power BI
* Data Analytics
* Business Intelligence
* AI Systems
* Automation
