-- Optional SQLite table schema.
-- If you import data/hplc_demo_data.csv through DB Browser for SQLite,
-- name the imported table hplc_runs and you can skip this file.

CREATE TABLE IF NOT EXISTS hplc_runs (
    Sample_ID TEXT PRIMARY KEY,
    Peptide TEXT NOT NULL,
    Batch_ID TEXT NOT NULL,
    Replicate INTEGER,
    Nominal_Concentration_mg_mL REAL,
    Measured_Concentration_mg_mL REAL,
    Peak_Area_mAU_s REAL,
    Retention_Time_min REAL,
    Target_RT_min REAL,
    Tailing_Factor REAL,
    Theoretical_Plates INTEGER,
    Resolution REAL,
    Recovery_pct REAL,
    RT_Shift_min REAL,
    Run_Status TEXT,
    Source_Label TEXT
);

-- This schema creates the empty table only. Import the CSV using DB Browser's
-- File > Import > Table from CSV file workflow, or use your preferred CSV importer.
