"""M1 skeleton: prove CSV -> DuckDB -> dbt -> Streamlit works.

Run from the hc-chat folder:  streamlit run app.py
"""
from pathlib import Path

import duckdb
import streamlit as st

DB_PATH = Path(__file__).resolve().parent.parent / "warehouse" / "hc.duckdb"

st.title("Healthcare ML Demo")
st.warning("Demo with public data. Not for clinical use.")

if not DB_PATH.exists():
    st.error("Database not found. Run load_raw.py and dbt run in hc-data first.")
    st.stop()

try:
    # Read-only connection so the app can never modify data
    con = duckdb.connect(str(DB_PATH), read_only=True)
    n = con.execute("SELECT COUNT(*) FROM stg_encounters").fetchone()[0]
    con.close()
except duckdb.Error as exc:
    st.error(f"Could not read stg_encounters: {exc}")
    st.stop()

st.metric("Encounters in staging", n)
