"""Load the raw UCI CSV into the shared DuckDB file (M1-S2).

Run from the hc-data folder:  python load_raw.py
"""
from pathlib import Path

import duckdb

HERE = Path(__file__).resolve().parent
CSV_PATH = HERE / "raw" / "diabetic_data.csv"
DB_PATH = HERE.parent / "warehouse" / "hc.duckdb"

if not CSV_PATH.exists():
    raise SystemExit(
        f"Missing {CSV_PATH}. Download diabetic_data.csv from the UCI repository "
        "(see hc-data/README.md) and place it in hc-data/raw/."
    )

DB_PATH.parent.mkdir(parents=True, exist_ok=True)

# Open (or create) the database file shared by all three folders
con = duckdb.connect(str(DB_PATH))

# The dataset uses "?" for missing values. If your DuckDB version rejects
# nullstr, check the read_csv options in the DuckDB docs.
con.execute(
    """
    CREATE OR REPLACE TABLE raw_encounters AS
    SELECT * FROM read_csv_auto(?, nullstr='?')
    """,
    [str(CSV_PATH)],
)

print("raw_encounters rows:", con.execute("SELECT COUNT(*) FROM raw_encounters").fetchone()[0])
con.close()
