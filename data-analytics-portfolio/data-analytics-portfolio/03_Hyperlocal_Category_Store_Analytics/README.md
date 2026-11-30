# Hyperlocal Category & Store Performance Analysis

**Tools:** Power BI (Power Query & DAX) · Microsoft Excel · MySQL

## Objective
Clean and analyze 8,523 retail sales records to evaluate product category demand and compare store performance across **Tier 1, Tier 2 and Tier 3** city locations, with a Power BI Field Parameter to switch metrics on one dashboard.

## Dashboard
![Dashboard overview](images/dashboard_overview.png)

## Key findings
- **Tier 1 locations drive 54% of total revenue** (see SQL query 3 for the Tier 1/2/3 breakdown).
- Category revenue, order volume, average rating and store format/size were compared side by side.

## Data cleaning (Power Query)
- Standardized inconsistent labels (`LF` / `low fat` → `Low Fat`; `reg` → `Regular`).
- Audited column quality and handled 4.2% missing entries.

## Metric definitions
- **Order Volume:** number of transaction records.
- **Average Order Value (AOV):** average `Sales` per record.
- **Revenue Share %:** share of total revenue for the selected tier/format.

## Dynamic metric toggle
A `Select Metric` Field Parameter switches all visuals between Total Revenue, Average Order Value, Order Volume and Average Customer Rating (setup is at the bottom of the DAX file).

## Files
- [`sql/Hyperlocal_Category_Queries.sql`](sql/Hyperlocal_Category_Queries.sql): KPI summary, category ranking, city-tier performance, outlet type/size comparison
- [`powerbi/Hyperlocal_Category_DAX_Measures.dax`](powerbi/Hyperlocal_Category_DAX_Measures.dax): 6 DAX measures + Field Parameter setup
- `images/`: dashboard screenshots

## Data
Source: [add dataset name / link and license]. If any column (e.g. Rating) was added or simulated, state it here.
