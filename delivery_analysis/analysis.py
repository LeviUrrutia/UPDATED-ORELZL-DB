import pandas as pd

# Load transaction data
df = pd.read_csv("final_transaction(transaction).csv")

# Convert date column
df["transaction_date"] = pd.to_datetime(df["transaction_date"])

# Extract month
df["month"] = df["transaction_date"].dt.to_period("M")

# -------------------------
# 1. Split net_product_cost
# -------------------------
df["delivery_sales"] = df.apply(
    lambda row: row["net_product_cost"] if row["transaction_type"].lower() == "deliver" else 0,
    axis=1
)

df["supply_cost"] = df.apply(
    lambda row: row["net_product_cost"] if row["transaction_type"].lower() in ["collection", "pickup"] else 0,
    axis=1
)

# -------------------------
# 2. Compute revenue for delivery transactions
# -------------------------
df["revenue"] = df["delivery_sales"] - df["supply_cost"] - df["expenditures"]

# Filter only deliveries (for monthly revenue)
deliveries = df[df["transaction_type"].str.lower() == "deliver"]

monthly_revenue = deliveries.groupby("month")["revenue"].sum()

print(monthly_revenue)
