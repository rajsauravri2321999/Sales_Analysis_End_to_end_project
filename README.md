# Sales Analysis: MySQL + Power BI

End-to-end sales analytics project: raw CSVs → data-quality checks and modelling in **MySQL** → business analysis in SQL → interactive **Power BI** dashboard and a manager-ready summary.

> **Note:** The dataset is synthetic (generated with a fixed seed, see `python/generate_data.py`). The goal of the project is the workflow and the analytical method, not conclusions about a real business.

## Business questions answered

- Which categories and products drive revenue and which drive profit?
- Is there seasonality, and is a peak driven by order volume or by big-ticket items?
- How do regions and customer segments compare, per customer and in total?
- Are returns a category-specific problem?
- How concentrated is revenue among top customers?
- Do discounts increase volume enough to justify the lost margin?
- Which valuable customers are going quiet (RFM segmentation)?

## Tech stack

MySQL 8 (SQL, window functions, CTEs, views) · Power BI Desktop (DAX, data modelling) · Python (pandas, NumPy) for dataset generation

## Data model

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--|{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : "sold as"
    CUSTOMERS { int customer_id PK
                string customer_name
                string segment
                string city
                string region
                date signup_date }
    PRODUCTS { int product_id PK
               string product_name
               string category
               decimal unit_price
               decimal unit_cost }
    ORDERS { int order_id PK
             int customer_id FK
             date order_date
             string ship_mode
             string payment_method
             string order_status }
    ORDER_ITEMS { int order_item_id PK
                  int order_id FK
                  int product_id FK
                  int quantity
                  decimal discount_pct }
```

| Table | Rows |
|---|---|
| customers | 200 |
| products | 20 |
| orders | 3,000 |
| order_items | 5,206 |

Orders span January 2024 to November 2025.

## Workflow

1. **Import** the four CSVs into MySQL as-is.
2. **Validate** (`sql/01`): row counts, duplicate IDs, nulls, orphan records, text consistency, impossible values.
3. **Model** (`sql/02`): convert data types, add primary and foreign keys.
4. **Prepare** (`sql/03`): build the `sales_detail` view, one row per order item, with revenue, cost and profit calculated in one place.
5. **Analyse** (`sql/04`): eight business questions.
6. **Segment** (`sql/05`): RFM customer groups in the `customer_rfm` view.
7. **Visualise:** three-page Power BI dashboard.

**Metric definitions:** Revenue = quantity × unit price × (1 − discount %). Profit = revenue − quantity × unit cost. Revenue figures use delivered orders only.

## Key findings

- **Electronics leads revenue; Accessories leads margin.** The two answer different questions.
- **Festive peak:** revenue peaks in October and November 2024.
- **Returns are evenly spread** across categories by count. A higher revenue-weighted rate for Electronics reflects item value, not a quality problem.
- **Moderate customer concentration:** the top 10 customers (5% of the base) bring in about 15% of revenue.
- **Discounts do not pay for themselves:** quantity per item stays flat (1.72 to 1.78) while margin falls from 33.85% to 15.61% between 0% and 20% discounts.
- **At Risk customers:** 33.5% of customers hold 44.2% of revenue and have averaged 81 days since their last order. Five of the top 10 spenders are in this group.

Full write-up: [`docs/manager_summary.md`](docs/manager_summary.md)

## Dashboard

| Page | Contents |
|---|---|
| Executive Overview | KPI cards, monthly trend by year, revenue by region, category revenue and margin, slicers |
| Products and Discounts | Top 5 products, margin by discount level, discount table |
| Customers | RFM group size and revenue share, At Risk customer list |

Add your screenshots to the `dashboard/` folder and link them here:

```
![Executive Overview](dashboard/page1_overview.png)
![Products and Discounts](dashboard/page2_products_discounts.png)
![Customers](dashboard/page3_customers.png)
```

## Repository structure

```
sales-analysis-project/
├── data/            # four CSV files
├── sql/             # 01 checks, 02 types and keys, 03 view, 04 analysis, 05 RFM
├── python/          # generate_data.py (reproduces the CSVs exactly, seed 42)
├── dashboard/       # Power BI screenshots (and .pbix if you wish)
├── docs/            # manager_summary.md
└── README.md
```

## How to reproduce

1. Create a database named `Sales Analysis` in MySQL.
2. Import the CSVs from `data/` (for example with MySQL Workbench's Table Data Import Wizard).
3. Run the scripts in `sql/` in numeric order.
4. In Power BI Desktop, connect to MySQL (this needs MySQL Connector/NET 8.0.x) and load the `sales_detail` and `customer_rfm` views.
5. Optional: regenerate the data with `cd python && python generate_data.py`.

## Limitations

- Synthetic data: relationships such as discount versus quantity or return rate by category were not built into the data, so findings reflect the method more than real behaviour.
- November 2025 is incomplete.
- RFM groups are quartile based, so they are relative rather than absolute measures of churn.

## Author

Saurav · Junior Data Analyst · *add your LinkedIn link here*
