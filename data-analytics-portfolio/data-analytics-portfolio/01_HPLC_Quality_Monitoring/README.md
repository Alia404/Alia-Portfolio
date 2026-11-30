# HPLC Quality Monitoring & Exception Analysis Dashboard

**Tools:** Microsoft Power BI, DAX, Excel, SQL (SQLite)
**Project type:** Independent portfolio project using fully synthetic data

> **Data notice:** All records here are synthetic demonstration data. They are not Sun Pharma data, are not from an actual internship experiment, and must not be used for pharmaceutical quality decisions. All limits are illustrative rules created only to demonstrate data analysis.

## Overview
A simple end-to-end reporting workflow: organize run-level records, calculate quality-monitoring KPIs, compare peptide and batch groups, flag records for review, and present results in an interactive Power BI report.

**Questions explored**
- What share of runs are marked `PASS` or `REVIEW`?
- How do statuses compare across peptide types and batches?
- Which illustrative checks flag the most records?
- Which records should a reviewer look at first?

## Dashboard
![Quality overview](assets/quality_overview.png)
![Exception investigation](assets/exception_investigation.png)

## Demo results

| Metric | Result |
|---|---:|
| Total records | 75 |
| PASS / REVIEW | 65 / 10 |
| PASS rate | 86.67% |
| REVIEW rate | 13.33% |
| Average recovery | 100.79 |
| Peptide types / batches | 5 / 25 |

| Illustrative rule | Flagged records |
|---|---:|
| Recovery below 95 or above 105 | 3 |
| Absolute RT shift above 0.30 min | 1 |
| Tailing factor above 1.80 | 3 |
| Theoretical plates below 2000 | 1 |
| Resolution below 1.50 | 2 |

Rule counts can overlap, so do not add them to get the number of distinct review records. `Recovery_pct` is stored as a number (e.g. `99.75`), so format average recovery as a number, not a percentage.

## Project structure
```text
01_HPLC_Quality_Monitoring/
├── README.md
├── data/hplc_demo_data.csv
├── sql/
│   ├── 01_create_table.sql
│   └── 02_analysis_queries.sql
├── powerbi/
│   ├── HPLC_DAX_Measures.dax
│   └── HPLC_Theme.json
├── docs/POWER_BI_SETUP.md
└── assets/            (dashboard screenshots)
```

## How to use
1. **Explore the data:** open `data/hplc_demo_data.csv` in Excel or Power BI.
2. **Power BI:** follow [`docs/POWER_BI_SETUP.md`](docs/POWER_BI_SETUP.md) (table name `hplc_demo_data`).
3. **SQL:** import the CSV into DB Browser for SQLite as `hplc_runs`, then run [`sql/02_analysis_queries.sql`](sql/02_analysis_queries.sql). Query 8 re-derives the status from the five rules and compares it with the labelled `Run_Status`.

## Method and limitations
- Thresholds are demonstration rules only, not validated method specifications or product-release criteria.
- A `REVIEW` label is a prompt for investigation, not a conclusion about quality or root cause.
- The project's relevance to operations and category work is the transferable process: define KPIs, segment performance, locate exceptions and structure follow-up.
- No Python or machine-learning workflow is used.
