"""
Loads the cleaned sales dataset into MySQL.
Run create_tables.sql first, then run this script to populate it.
Update the DB_* values below with your own MySQL credentials.
"""

import pandas as pd
from sqlalchemy import create_engine

DB_USER = "root"
DB_PASSWORD = "your_password"
DB_HOST = "localhost"
DB_PORT = 3306
DB_NAME = "sales_analytics"

df = pd.read_csv("data/superstore_sales.csv")
df.columns = (
    df.columns.str.strip().str.lower()
    .str.replace(" ", "_").str.replace("-", "_")
)
df["order_date"] = pd.to_datetime(df["order_date"])
df["ship_date"] = pd.to_datetime(df["ship_date"])
df["days_to_ship"] = (df["ship_date"] - df["order_date"]).dt.days

engine = create_engine(f"mysql+pymysql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}")
df.to_sql("sales", con=engine, if_exists="replace", index=False)

print(f"Loaded {len(df)} rows into sales table.")
