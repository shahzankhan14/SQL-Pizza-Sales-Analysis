# 🍕 Pizza Sales & Kitchen Operations Analysis (MySQL)

An end-to-end relational SQL case study analyzing **21,350 orders** and **49,574 pizzas** across **358 active sales dates** (Jan–Dec 2015) from the Maven Analytics *Pizza Place Sales* dataset.

📄 **[View Full 14-Slide Case Study Presentation (PDF)]("C:\Users\shahzan\OneDrive\Documents\Data_Analytics\02 Projects\SQL_Projects\Sql_Pizza_sales_Project\Pizza Sales & Kitchen Operations Analysis.pdf")**

---

## 🎯 Business Objective
Evaluate annual sales performance, portion size demand, hourly rush windows, and category-level revenue contribution using **MySQL** to generate evidence-based operational and menu hypotheses.

## 🗄️ Database Schema & Data Quality Audit
The dataset consists of 4 normalized tables linked via Primary and Foreign Keys:
* `orders` (`21,350` rows): `order_id` (PK), `date`, `time`
* `order_details` (`48,620` rows): `order_details_id` (PK), `order_id` (FK), `pizza_id` (FK), `quantity`
* `pizzas` (`96` SKUs): `pizza_id` (PK), `pizza_type_id` (FK), `size` (`S`, `M`, `L`, `XL`, `XXL`), `price`
* `pizza_types` (`32` recipes): `pizza_type_id` (PK), `name`, `category` (`Classic`, `Supreme`, `Veggie`, `Chicken`), `ingredients`

**Data Preparation Notes:**
* Verified `0` NULL values, `0` duplicate keys, and `100%` referential integrity across all 4 tables.
* Handled `Latin-1` character encoding for accented recipe names (e.g., *Jalapeño*) and reconciled bulk CSV ingestion via `LOAD DATA LOCAL INFILE` to match exact source totals (`$817,860.05`).

---

## 📊 Key Verified Findings
* **Overall Scale (Q1, Q2, Q9):** Generated **`$817,860.05`** in gross revenue across **`21,350` orders** (`$38.31` Average Order Value; **`138.47` pizzas/active sales date**).
* **Peak Rush Concentration (Q7):** **`55.0%`** of all orders (`11,719` orders) occur within just 5 peak hours—Lunch (`12:00 PM`: `2,520`; `1:00 PM`: `2,455`) and Dinner (`5:00–7:00 PM`: `6,744`). Only `9` orders occurred before `11:00 AM` all year.
* **Portion Size Skew (Q3 & Q4):** **Large (`L`)** leads order lines (`18,526` lines; `38.1%`) and total units (`18,956` pizzas; `$375,318.70` revenue), whereas **XXL** sold just `28` units (`$1,006.60`) across the entire year (solely *The Greek Pizza* at `$35.95`).
* **Volume vs. Revenue Drivers (Q5, Q6, Q10, Q11):** `Classic` leads unit volume (`14,888` pizzas; `26.91%` revenue share), while `Chicken` recipes sweep the **Top 3 revenue spots** (*The Thai Chicken Pizza* `$43,434.25`, *Barbecue Chicken* `$42,768.00`, *California Chicken* `$41,409.50`).
* **Category Partitioned Ranking (Q13 & Q14):** Using `RANK() OVER (PARTITION BY category)`, identified top flagships and low-revenue outliers such as *The Brie Carre Pizza* (`$11,588.50`) and *The Green Garden Pizza* (`$13,955.75`).

---

## 🛠️ SQL Concepts Demonstrated
* Multi-table `INNER JOIN` operations across a 4-table normalized schema
* Derived subqueries to prevent line-item bias when calculating daily averages (`Q9`)
* Scalar subqueries for category revenue percentage contribution (`Q11`)
* Window functions: `SUM() OVER (ORDER BY date)` for cumulative running totals (`Q12`) and `RANK() OVER (PARTITION BY category ...)` for intra-category top/bottom analysis (`Q13–Q14`)[cite: 24, 33, 35, 36, 37, 38, 39, 40, 41, 43, 44, 46]
