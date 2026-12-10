# 🛒 E-Commerce Sales Exploratory Data Analysis (EDA)

An end-to-end Exploratory Data Analysis (EDA) of **1,500 e-commerce transactions** across 2025, uncovering seasonal revenue trends, category profitability, and the impact of discounting strategies on margins.

---

## 📊 Executive KPI Summary

| Metric | Value |
| :--- | :--- |
| **Total Orders** | 1,500 |
| **Total Revenue** | $921,796.78 |
| **Total Profit** | $177,695.35 |
| **Overall Profit Margin** | 19.28% |
| **Unprofitable Orders** | 4.2% |

---

## 📈 Key Visualizations & Insights

### 1. Monthly Revenue & Profit Trend
Sales peak significantly in **Q4 (November–December)** due to holiday demand, while experiencing a seasonal dip during the summer months (**June–July**).

![Monthly Revenue Trend](1_monthly_revenue_trend.png)

### 2. Revenue vs. Profit by Product Category
**Electronics** drives the highest total revenue ($538K+), but **Fashion** and **Home & Office** deliver stronger relative profit margins.

![Category Revenue and Profit](2_category_revenue_profit.png)

### 3. Impact of Discounts on Average Profit
Discounts up to **20%** remain profitable on average. However, discounts of **30% and 40%** consistently result in negative profit per order, directly driving the 4.2% unprofitable order rate.

![Discount Profit Impact](3_discount_profit_impact.png)

---

## 🛠️ Tech Stack & Project Structure

* **Language:** Python 3
* **Libraries:** `pandas`, `matplotlib`, `seaborn`
* **Files:**
  * `ecommerce_sales.csv` — Dataset containing 1,500 transaction records
  * `eda_analysis.py` — Data cleaning, KPI calculation, and visualization script
  * `1_monthly_revenue_trend.png`, `2_category_revenue_profit.png`, `3_discount_profit_impact.png` — Generated visual charts

---

## 🚀 How to Run

```bash
pip install pandas matplotlib seaborn
python eda_analysis.py
