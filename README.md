# 🚖 Ola Booking Analysis

An end-to-end ride-hailing and booking analytics project built across Excel, SQL, PowerPoint KPI/DAX documentation, and Power BI on a 100,000-row booking dataset. This repository is structured for **direct folder uploads** to GitHub without wrapping files inside a `.zip` archive.

## 📂 Repository Structure

```text
├── Assets/
│   └── Workbook1.xlsx
├── Dashboard/
│   └── Ola_Booking_Analysis.pbix
├── Data/
│   └── Bookings-100000-Rows (1).xlsx
├── KPI/
│   └── Ola_KPI_DAX_Analysis.pptx
└── SQL Codes/
    └── Ola_SQL_Queries.sql
```

## 1. End-to-End Analytics Workflow

This project organizes a booking analytics workflow into five modular folders so each stage can be inspected, maintained, and updated independently:

| Stage / Folder | File | Summary of Work |
| :--- | :--- | :--- |
| **Data Ingestion** (`Data/`) | `Bookings-100000-Rows (1).xlsx` | Loaded and stored the primary dataset containing 100,000 booking records. |
| **Supporting Assets** (`Assets/`) | `Workbook1.xlsx` | Maintained supplementary spreadsheet calculations, lookups, or reference tables. |
| **SQL Exploration** (`SQL Codes/`) | `Ola_SQL_Queries.sql` | Authored SQL queries for filtering, aggregating, and validating booking metrics. |
| **KPI & DAX Design** (`KPI/`) | `Ola_KPI_DAX_Analysis.pptx` | Documented business KPIs, metric definitions, and Power BI DAX formulas. |
| **BI Visualization** (`Dashboard/`) | `Ola_Booking_Analysis.pbix` | Built the interactive Power BI report and underlying data model. |

## 2. KPIs & DAX Measures

Full metric definitions and DAX expressions are documented in `KPI/Ola_KPI_DAX_Analysis.pptx`. The core metrics tracked across the analysis include:

* **Volume & Fulfillment KPIs**
  * **Total Bookings:** Overall count of booking records across the 100,000-row dataset.
  * **Completed vs. Cancelled / Incomplete Rate:** Share of bookings successfully completed versus cancelled by rider/driver or left incomplete.
* **Revenue & Pricing KPIs**
  * **Gross Booking Value / Total Fare:** Cumulative booking value or fare revenue generated across completed rides.
  * **Average Fare / Value per Booking:** Mean revenue generated per booking or completed trip.
* **Operational & Segmentation KPIs**
  * **Trend & Time-Based Metrics:** Booking volume and revenue movement over time (daily, weekly, monthly, or peak vs. off-peak windows).
  * **Category / Segment Breakdown:** Performance split by vehicle category, payment mode, location, or customer/driver segment.

## 3. SQL Codes

SQL queries used for data profiling, extraction, and aggregation live in `SQL Codes/Ola_SQL_Queries.sql`. Key analytical operations include:

* **Dataset Health & Completeness:** Row counts, null/missing value checks, and duplicate booking ID checks on the 100,000-row table.
* **Booking Status & Outcome Breakdown:** Aggregating booking counts and percentages across completed, cancelled, and other statuses.
* **Revenue & Trend Aggregations:** Grouping fare/value totals and averages by time period, vehicle type, or booking status.
* **Top Performers & Outlier Checks:** Identifying highest-volume segments, high-value bookings, or cancellation hotspots.

## 4. Dashboard Representation

The interactive report is stored in `Dashboard/Ola_Booking_Analysis.pbix` and built for **Power BI Desktop**:

* **Executive Overview:** High-level KPI cards summarizing total bookings, completion/cancellation rates, and revenue/fare metrics.
* **Trend & Breakdown Visuals:** Time-series charts tracking booking/revenue trends paired with bar, column, or matrix visuals comparing categories, statuses, and segments.
* **Interactive Filtering:** Slicers and cross-filtering across date ranges, booking statuses, and operational dimensions to drill down into specific slices of the 100,000 bookings.

## 5. Key Insights & Takeaways

Analyzing 100,000 booking records across SQL, Excel, DAX, and Power BI transforms raw operational logs into actionable business takeaways:

* **Where Demand & Revenue Concentrate:** Pinpoint which time periods, vehicle types, or segments drive the largest share of bookings and revenue.
* **Where Bookings Drop Off:** Highlight cancellation and non-completion patterns to identify friction points in booking fulfillment.
* **Pricing & Operational Consistency:** Compare average values and volumes across segments to spot anomalies, seasonality, or capacity imbalances.
* **End-to-End Reproducibility:** Keeping raw data (`Data/`), SQL logic (`SQL Codes/`), KPI/DAX rules (`KPI/`), helper sheets (`Assets/`), and the report (`Dashboard/`) separated makes the workflow easy to audit, refresh, and present.

