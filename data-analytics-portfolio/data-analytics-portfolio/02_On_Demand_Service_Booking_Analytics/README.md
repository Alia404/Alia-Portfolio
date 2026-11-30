# On-Demand Service Booking & Cancellation Analysis

**Tools:** MySQL · Microsoft Excel · Power BI

## Objective
Analyze 99,000+ on-demand service booking records to find why requests go unfulfilled, split cancellations by who initiated them, and compare payment methods and service ratings across categories.

## Dashboard
![Dashboard overview](images/dashboard_overview.png)

## Key findings
- **Cancellation RCA:** 60% of drop-offs came from customer-initiated cancellations; 40% came from the partner side (partner unavailability, vehicle/personal issues, pickup mismatches).
- **Payments:** UPI vs cash split of 68% / 32%; net realized revenue is calculated on completed bookings only.
- **Categories:** 4 service categories were flagged as low-fulfilment.
- **Quality:** customer and partner ratings were compared per service category.

## Approach
1. Loaded `Service_Bookings_Data.csv` into MySQL (table `bookings`).
2. Wrote 8 SQL views (`CREATE VIEW`) for completed bookings, cancellations, top repeat customers, payment split, category ratings and a share-% breakdown of booking outcomes (aggregates, GROUP BY, subquery).
3. Built DAX measures (Fulfillment Rate %, Cancellation Rate %, Net Realized Revenue, average ratings) and an interactive Power BI dashboard.

## Files
- [`sql/Service_Bookings_Queries.sql`](sql/Service_Bookings_Queries.sql): 8 MySQL views
- [`powerbi/Service_Bookings_DAX_Measures.dax`](powerbi/Service_Bookings_DAX_Measures.dax): Power BI measures
- `images/`: dashboard screenshots

## Data
Source: [add dataset name / Kaggle link and license]. Original column names (e.g. `Ride_Distance`, `Driver_Ratings`) are kept as in the source dataset; "driver" means service partner in this analysis.
