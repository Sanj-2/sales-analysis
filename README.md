# Regional Sales Analysis — Python, SQL & Power BI

An end-to-end sales analytics project: cleaning and exploring 8,399 orders in Python, loading the data into MySQL, answering business questions with SQL, and visualizing results in an interactive Power BI dashboard.

## Project Workflow

1. **Python (EDA & Cleaning)** — `Sales_Analysis_EDA.ipynb`
2. **MySQL (Data Storage)** — `create_tables.sql`, `load_data.py`
3. **SQL (Business Analysis)** — `business_queries.sql`
4. **Power BI (Dashboard)** — connects directly to the MySQL table

## Dataset

Regional sales dataset — 8,399 orders across regions, product categories, customer segments, and ship modes, including sales, profit, discount, and shipping cost. Available as both `data/superstore_sales.csv` and `data/superstore_sales.xlsx`.

## Setup

### 1. Install requirements

```bash
pip install -r requirements.txt
```

### 2. Install MySQL (if not already installed)

Download MySQL Community Server from [mysql.com](https://dev.mysql.com/downloads/mysql/), or use MySQL Workbench for a GUI.

### 3. Create the database and table

```bash
mysql -u root -p < create_tables.sql
```

### 4. Load the data

Open `Sales_Analysis_EDA.ipynb` and run all cells (cleans the data and loads it into MySQL), **or** run the standalone script:

```bash
python load_data.py
```

Update `DB_USER` / `DB_PASSWORD` in whichever one you use to match your MySQL setup.

### 5. Run the SQL business questions

Open `business_queries.sql` in MySQL Workbench — answers questions like:
- Which regions and product categories are actually profitable (not just high-selling)?
- Does higher discount correlate with profit loss?
- Which customer segment has the highest average order value?
- Which high-priority orders are shipping slower than average (a service-risk signal)?

### 6. Build the Power BI Dashboard

1. Open Power BI Desktop → **Get Data** → **MySQL database**
2. Server: `localhost:3306`, Database: `sales_analytics`
3. Select the `sales` table → Load
4. Suggested visuals:
   - Card: total sales, total profit, overall margin %
   - Map or bar chart: sales by region
   - Bar chart: profit margin by product category (highlight negative-margin categories)
   - Line chart: monthly sales trend
   - Scatter plot: discount vs profit
   - Table: top 10 customers by sales
5. Save as `sales_dashboard.pbix`

## Tech Stack

- **Python** (pandas, matplotlib, seaborn) — data cleaning & EDA
- **MySQL** — data storage
- **SQL** — business question queries
- **Power BI** — interactive dashboard
- **Excel** — dataset also provided in `.xlsx` format

## Key Findings

- Some product categories generate meaningful sales volume but a **negative profit margin** — a real business risk that a pure "top-line sales" view would miss.
- Discount level shows a visible relationship with profit — heavier discounting bands trend toward lower average profit per order.

## Project Structure

```
sales-analysis/
├── data/
│   ├── superstore_sales.csv
│   └── superstore_sales.xlsx
├── Sales_Analysis_EDA.ipynb     # Python EDA + MySQL load
├── create_tables.sql            # MySQL schema
├── load_data.py                 # standalone data loader
├── business_queries.sql         # SQL business questions
├── requirements.txt
└── README.md
```
