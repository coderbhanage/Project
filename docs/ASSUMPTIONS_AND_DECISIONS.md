# Decision Log and Assumption Register

## Decisions

| ID | Decision | Status |
|---|---|---|
| D1 | Proceed on assumptions; 2 weeks; zero budget; public data | Approved by user |
| D2 | DuckDB + dbt-core replace Snowflake + dbt Cloud for the MVP | Proposed, no objection recorded |
| D3 | Prolonged Length of Stay is the first use case; readmission is a stretch | Proposed, no objection recorded |
| D4 | One repo with `hc-data`, `hc-ml`, `hc-chat`, `warehouse`, `docs` folders instead of three GitHub repos | Proposed |

## Assumptions

| ID | Assumption | Risk | Status |
|---|---|---|---|
| A1 | Public de-identified data only; no real PHI | Low | Active |
| A2 | The PDF is authoritative on tools and use cases | Medium | Active |
| A3 | Batch scoring is acceptable | Low for MVP | Active |
| A4 | Chat uses approved functions and Gemini; no LLM-written SQL | Low | Active |
| A5 | LLM receives only aggregated or de-identified numbers | Low | Active |
| A6 | Demo/portfolio use, with an on-screen "not for clinical use" banner | Low | Active |
| A7 | Prediction is made at admission, so only admission-time features | Medium | Active |
| A8 | "Prolonged" means 7 or more days; class balance checked in M2 | Medium | Active |
| A9 | Gemini API has a usable free tier | Medium | Verify |
| A10 | A free host is enough for a demo | Medium | Verify |
| A11 | Laptop can install Python and Git; GitHub account exists | Low | Confirm |

## Contradictions found in the source documents

C1 free tier vs Spark/Ray/GPU/billion rows; C2 "no row-level data to LLM" vs per-patient Gemini prompt; C3 MCP vs Cloud Run backend; C4 different use-case lists; C5 Snowflake/dbt Cloud vs Snowflake-or-BigQuery; C6 TreeSHAP vs NLP/survival models; C7 Kaggle test vs multi-repo claim; C8 nightly batch vs time-critical sepsis/ED surge; C9 stateless Cloud Run and 10,000 concurrency vs Streamlit session state. Full detail is in `Chat_Summary_Documented.md`.
