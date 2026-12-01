# Documented Summary: Software Engineer Onboarding Chat

## 1. Overview
The chat has three stages:
1. **Generic prompt creation.** The user asked for a reusable prompt for a new software engineer who receives messy, possibly wrong requirements (files, text, images, diagrams) and must build an end-to-end product. The result was a nine-rule, nine-phase prompt (intake, product brief, requirement audit, questions gate, scope freeze, design, build plan, testing, deployment).
2. **Applying it to two attached files** (a Product Design Document PDF and a Healthcare ML Architecture .md). The assistant produced Phases 0-3 and stopped at a questions gate with 9 blockers.
3. **User replied "proceed with assumptions"**, with zero budget, a 2-week deadline, public data, and no prior tech experience. The assistant produced a reality check, scope freeze, design, and a detailed M0-M1 build plan.

## 2. The Generic Prompt (key design)
- **Rules:** tag claims as FACT / INFERENCE / ASSUMPTION / UNKNOWN; no invention; treat requirements as possibly wrong; explain terms for beginners; every step has action, expected result, verification and failure handling; describe diagrams literally first; stop at gates; prefer the simplest solution; give estimate ranges.
- **Phases:** 0 Intake, 1 Product brief, 2 Audit, 3 Questions (Gate 1), 4 Scope freeze (Gate 2), 5 Design (Gate 3), 6 Build plan, 7 Testing, 8 Deployment.
- **Outputs:** status header on each reply, "What I need from you next", Decision Log, Assumption Register, impact analysis for changed requirements.
- **Tips:** run Phases 0-3 in one chat; start a new chat for Phase 5 onward with the approved artifacts; verify commands and versions in official docs.

## 3. Product Understanding (from the two files)
A platform where users chat in plain English with healthcare data and see ML predictions with SHAP explanations. Epic EHR data sits in Snowflake. dbt and semantic views hold the business logic. Batch ML scoring runs ahead of time. A Gemini-powered chat app may touch only governed, aggregated or anonymized data. Streamlit and Cloud Run host the app, within the GCP free tier, and three repos separate data, ML, and chat.

## 4. Audit Findings
| ID | Contradiction |
|---|---|
| C1 | Free tier vs Spark/Ray/GPU/billion-row scale |
| C2 | "No row-level data to LLM" vs per-patient prompt to Gemini |
| C3 | MCP to semantic views vs Cloud Run backend on results table |
| C4 | Different use-case lists in the two documents |
| C5 | Snowflake/dbt Cloud vs "Snowflake/BigQuery", plain dbt |
| C6 | TreeSHAP only for tree models vs NLP/survival pipelines |
| C7 | Kaggle test said to validate multi-repo structure (a load test measures performance) |
| C8 | Nightly batch vs time-critical sepsis/ED surge |
| C9 | "Stateless" Cloud Run and 10,000 concurrency vs Streamlit session state |

**Gaps:** data access detail, dictionary/samples, label definitions, success metrics, auth/audit, training environment, metric hierarchy, intended use, team/deadline.
**Vague terms flagged:** zero-to-low-cost, billion-row, instantly, enterprise-grade, anonymized, aggregated, scalable, scheduling optimizations, hierarchical metric evaluation.
**Risky items:** patient-level text to an external LLM, confident but wrong LLM clinical text, scheduling as an optimization problem rather than prediction, NSCLC survival and censoring, free-tier exhaustion, slow OFFSET pagination, regulatory exposure for decision support.

## 5. Questions
24 prioritized questions. Q1-Q9 are blockers: use-case list, MVP use case, Epic data form and PHI, data dictionary, label definitions, chat pattern, Spark need, patient-level data to Gemini, and compliance process. Q10-Q24 cover intended use, warehouse, training location, latency, scheduling, SHAP scope, metric hierarchy, auth, budget, deadline, success criteria, Kaggle data, volumes, MCP, and repo naming. A ready-to-send stakeholder message was included.

## 6. User's Answers
Proceed with assumptions; free tier and zero budget; 2-week deadline; use Kaggle or other free data; new to all the technology.

## 7. Decisions and Assumptions
**Decisions:** D1 proceed on assumptions; D2 DuckDB + dbt-core replace Snowflake + dbt Cloud; D3 Prolonged Length of Stay first.
**Assumptions A1-A11:** public de-identified data only; PDF authoritative; batch acceptable; no LLM-written SQL; LLM sees only aggregates; demo/portfolio banner; prediction at admission; prolonged = 7+ days; verify Gemini free tier; verify free hosting; laptop with Python/Git/GitHub.

## 8. MVP Scope and Design
- **Substitutions:** DuckDB for Snowflake; dbt-core for dbt Cloud; one Python script for Spark; UCI Diabetes 130-US hospitals (~100k stays) for Kaggle billion-row data; plain Python tool functions for MCP (stretch later); local run first, deploy as stretch.
- **Pipeline:** CSV -> DuckDB raw_encounters -> dbt stg_encounters -> sv_inpatient_admissions -> train.py/score.py -> inference_results and inference_shap -> tool functions + Gemini -> Streamlit.
- **Stack:** Python, DuckDB, dbt-duckdb, scikit-learn with XGBoost/LightGBM, shap TreeExplainer, Streamlit, Gemini API.
- **Tool functions:** get_kpi, drill_down, get_explanation, with allow-listed metrics and columns, parameterized SQL, and suppression of groups under 10.
- **Leakage warning:** time_in_hospital defines the label, so it is never a feature. In-stay lab and medication columns are excluded, and identifiers are dropped.
- **User stories US1-US6:** governed mart, stored predictions, plain-English KPI, drill-down, per-encounter explanation, restricted LLM.
- **Out of scope:** other use cases, Snowflake, Spark, MCP server, SSO, real PHI.

## 9. Build Plan
| Days | Milestone | Outcome |
|---|---|---|
| 1-2 | M0 Setup | Tools installed, three repos |
| 2-3 | M1 Skeleton | CSV -> DuckDB -> dbt -> Streamlit shows a count |
| 4-5 | M2 Data layer | Semantic mart with tests |
| 6-8 | M3 ML + SHAP | Model and results tables |
| 9-11 | M4 Chat | Full local demo |
| 12 | M5 Hardening | Guardrails, errors, tests |
| 13-14 | M6 Docs/demo | READMEs, demo script, optional deploy |

**M0 steps:** install Python/Git/VS Code; create GitHub and Gemini accounts; create hc-data, hc-ml, hc-chat and a shared warehouse folder; branching rule and .gitignore; download the dataset.
**M1 steps:** venv with dbt-duckdb and duckdb; load_raw.py (nullstr='?'); minimal dbt project run with --profiles-dir .; Streamlit hello app on a read-only DuckDB connection. Success means matching row counts (about 100k) across all three checks and a first commit in each repo.

## 10. Top Risks and Mitigations
Scope too large for 2 weeks (one use case, feature freeze Day 11); environment setup delays (exact steps, paste errors); Gemini free-tier changes (caching, no-LLM fallback); weak model after leakage removal (report honestly); class imbalance (use AUC); beginner overwhelm (finish milestones in order).

## 11. Open Items at End of Chat
The assistant asked for: the user's OS, the three row counts after M1, exact error text on failures, and any objection to D2, D3, or the 7-day cutoff. M2-M6 will be detailed after "M1 done".
