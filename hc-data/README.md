# hc-data

Data engineering area: loads the public dataset into DuckDB and builds governed tables with dbt-core.

```
raw/diabetic_data.csv -> load_raw.py -> raw_encounters -> stg_encounters -> sv_inpatient_admissions (M2)
```

## Get the data (M0-S5)

Download "Diabetes 130-US hospitals for years 1999-2008" from the UCI Machine Learning Repository (the zip contains `diabetic_data.csv` and `IDs_mapping.csv`) and put both files in `hc-data/raw/`. This folder is git-ignored. If UCI is down, search Kaggle for the same dataset name. Open the CSV in a text editor, not Excel.

## Run

```bash
python -m venv .venv && source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r requirements.txt
python load_raw.py
dbt run --profiles-dir .
```

Expected: `load_raw.py` prints a row count of roughly 100k `[verify]`; `dbt run` reports one model; `select count(*) from stg_encounters` returns the same number.

## Troubleshooting

- File not found: run from inside `hc-data`.
- `nullstr` rejected: check the DuckDB docs for your version's CSV options.
- Profile not found: keep `--profiles-dir .`.
- `raw_encounters` missing: rerun `load_raw.py`.
- Column mismatch: compare with the CSV header and fix the SQL.
