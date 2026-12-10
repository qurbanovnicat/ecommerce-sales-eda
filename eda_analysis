import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# Set visual style
sns.set_theme(style="whitegrid", palette="muted")
plt.rcParams["figure.dpi"] = 150

# 1. Load & Clean Data
df = pd.read_csv("ecommerce_sales.csv")
df["Order_Date"] = pd.to_datetime(df["Order_Date"])
df["Month"] = df["Order_Date"].dt.to_period("M").astype(str)
df["Profit_Margin_%"] = (df["Profit"] / df["Revenue"]) * 100

# Remove any potential duplicates or missing values
df = df.drop_duplicates().dropna()

# 2. Executive KPI Summary
total_revenue = df["Revenue"].sum()
total_profit = df["Profit"].sum()
overall_margin = (total_profit / total_revenue) * 100
total_orders = len(df)
loss_orders_pct = (df["Profit"] < 0).mean() * 100

print("=== EXECUTIVE KPI SUMMARY ===")
print(f"Total Orders:        {total_orders:,}")
print(f"Total Revenue:       ${total_revenue:,.2f}")
print(f"Total Profit:        ${total_profit:,.2f}")
print(f"Profit Margin:       {overall_margin:.2f}%")
print(f"Unprofitable Orders: {loss_orders_pct:.1f}%\n")

# 3. Chart 1: Monthly Revenue & Profit Trend
monthly = df.groupby("Month")[["Revenue", "Profit"]].sum().reset_index()

fig, ax = plt.subplots(figsize=(10, 5))
ax.plot(monthly["Month"], monthly["Revenue"], marker="o", linewidth=2.5, color="#1f4e79", label="Revenue ($)")
ax.plot(monthly["Month"], monthly["Profit"], marker="s", linewidth=2.5, color="#2e8b57", label="Profit ($)")
ax.fill_between(monthly["Month"], monthly["Revenue"], alpha=0.08, color="#1f4e79")
ax.set_title("Monthly Revenue & Profit Trend (2025)", fontsize=14, fontweight="bold", pad=12)
ax.set_xlabel("Month", fontsize=11)
ax.set_ylabel("Amount ($)", fontsize=11)
plt.xticks(rotation=45)
ax.legend()
plt.tight_layout()
plt.savefig("1_monthly_revenue_trend.png")
plt.close()

# 4. Chart 2: Revenue vs. Profit by Category
cat_summary = df.groupby("Category")[["Revenue", "Profit"]].sum().sort_values("Revenue", ascending=False).reset_index()
cat_melted = cat_summary.melt(id_vars="Category", value_vars=["Revenue", "Profit"], var_name="Metric", value_name="Amount")

fig, ax = plt.subplots(figsize=(9, 5))
sns.barplot(data=cat_melted, x="Category", y="Amount", hue="Metric", palette=["#2c5f8a", "#3ca374"], ax=ax)
ax.set_title("Total Revenue vs. Profit by Product Category", fontsize=14, fontweight="bold", pad=12)
ax.set_xlabel("Category", fontsize=11)
ax.set_ylabel("Amount ($)", fontsize=11)
for container in ax.containers:
    ax.bar_label(container, fmt="$%.0f", padding=3, fontsize=9)
plt.tight_layout()
plt.savefig("2_category_revenue_profit.png")
plt.close()

# 5. Chart 3: Impact of Discounts on Average Profit
disc_summary = df.groupby("Discount")["Profit"].mean().reset_index()
disc_summary["Discount_Label"] = (disc_summary["Discount"] * 100).astype(int).astype(str) + "%"
colors = ["#2e8b57" if val >= 0 else "#c0392b" for val in disc_summary["Profit"]]

fig, ax = plt.subplots(figsize=(9, 5))
bars = ax.bar(disc_summary["Discount_Label"], disc_summary["Profit"], color=colors, width=0.6)
ax.axhline(0, color="black", linewidth=1, linestyle="--")
ax.set_title("Average Profit per Order by Discount Level", fontsize=14, fontweight="bold", pad=12)
ax.set_xlabel("Discount Rate", fontsize=11)
ax.set_ylabel("Average Profit per Order ($)", fontsize=11)
ax.bar_label(bars, fmt="$%.1f", padding=4, fontsize=9)
plt.tight_layout()
plt.savefig("3_discount_profit_impact.png")
plt.close()

print("Charts saved successfully!")
