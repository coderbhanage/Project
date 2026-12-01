# Build Plan

Step format: Goal, Prerequisites, Do this, Expected result, Verify, If it fails, Time, Done when. Times are estimates. Verify package names, versions and options in each tool's official docs.

## M0: Environment setup (Days 1-2)

| Step | Action | Verify |
|---|---|---|
| M0-S1 | Install Python 3.x, Git and VS Code (tick "Add to PATH" on Windows) | `python --version` and `git --version` print versions (try `py --version` on Windows) |
| M0-S2 | Create a GitHub account and a Google AI Studio / Gemini API key; check current free-tier terms and data-use policy; do not put the key in any file yet | You can log in and see a key |
| M0-S3 | Clone this repo; the folders `hc-data`, `hc-ml`, `hc-chat`, `warehouse` already exist | `git status` says "On branch main" |
| M0-S4 | Work on branches named `feature/<topic>`; merge to `main` when a milestone's "Done when" is met; `.gitignore` is already in place | `git status` does not list `.venv` |
| M0-S5 | Download the UCI dataset into `hc-data/raw/` | `diabetic_data.csv` has roughly 100k rows (`wc -l`) `[verify]` |

## M1: Hello-world skeleton (Days 2-3)

| Step | Action | Verify |
|---|---|---|
| M1-S1 | In `hc-data`: create a venv, `pip install -r requirements.txt` | `dbt --version` lists a duckdb adapter |
| M1-S2 | `python load_raw.py` | Prints a row count near 100k; `warehouse/hc.duckdb` exists |
| M1-S3 | `dbt run --profiles-dir .` | One model succeeds; `stg_encounters` count equals the raw count |
| M1-S4 | In `hc-chat`: venv, install, `streamlit run app.py` | Browser shows the banner and the same count |

**Demo script:** run `load_raw.py`, `dbt run --profiles-dir .`, `streamlit run app.py`, and show the count on screen.
**Definition of done:** all four steps verified; the three counts match; work committed and pushed.

## M2 to M6 (outline only; detailed after M1 is confirmed)

- **M2 Data layer (Days 4-5):** `sv_inpatient_admissions` mart, dbt tests, class-balance check for the 7-day cutoff.
- **M3 ML + SHAP (Days 6-8):** admission-time features only, tree model, AUC, batch scoring, top-5 SHAP per encounter.
- **M4 Chat (Days 9-11):** tool functions, allow-lists, small-group suppression, Gemini phrasing with template fallback, drill-down and explanation screens.
- **M5 Hardening (Day 12):** input validation, error states, tests for the guardrails.
- **M6 Docs and demo (Days 13-14):** READMEs, demo script, optional free deployment.
