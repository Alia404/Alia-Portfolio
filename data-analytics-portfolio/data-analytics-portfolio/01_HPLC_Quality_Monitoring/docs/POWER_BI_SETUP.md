# Power BI setup notes

## Import the synthetic CSV

1. Open Power BI Desktop and select **Get data > Text/CSV**.
2. Select `data/hplc_demo_data.csv`.
3. Select **Load** (or **Transform Data** first if you want to review data types).
4. In the Fields/Data pane, rename the imported table to `hplc_demo_data` if Power BI used a different name. The DAX file expects this exact table name.
5. Check that the numeric columns are numeric: concentration, peak area, retention time, tailing factor, theoretical plates, resolution, recovery, and RT shift.

## Create the measures

Open `powerbi/HPLC_DAX_Measures.dax` and create the measures one at a time using **Modeling > New measure**. Copy each formula only, not the explanatory comments or the next measure heading. For the `Exception Criteria` block, use **Modeling > New table**. For the optional flags, use **Modeling > New column**.

## Apply the theme

In Power BI Desktop, go to **View > Themes > Browse for themes** (label may differ by version) and select `powerbi/HPLC_Theme.json`.

## Recommended report pages

### Page 1 — Quality Overview

- Card: `Total Runs`
- Card: `Pass Rate` (format as Percentage)
- Card: `Review Runs`
- Card: `Average Recovery` (numeric format, not percentage format)
- Clustered bar/column chart: Peptide on axis; `Pass Runs` and `Review Runs` as values
- Bar chart: `Exception Criteria[Criterion]` as axis; `Flagged Runs by Criterion` as value
- Slicers: `Peptide` and `Batch_ID`

### Page 2 — Exception Investigation

- Slicers: `Run_Status`, `Peptide`, and `Batch_ID`
- Table fields: `Sample_ID`, `Peptide`, `Batch_ID`, `Recovery_pct`, `RT_Shift_min`, `Tailing_Factor`, `Theoretical_Plates`, `Resolution`, `Run_Status`, the five flag columns, and `Review Action Prompt`
- Use a page or visual filter on `Run_Status = REVIEW` when showing only records labelled for review.

## Sanity checks

With the unfiltered provided demo data, the expected results include 75 total records, 65 PASS records, 10 REVIEW records, a pass rate of 86.67%, average recovery of 100.79, 5 peptide labels and 25 batch labels. Your slicers should change measures when selected.

The data and rule thresholds are synthetic and illustrative only. Do not use them for actual product release or compliance decisions.
