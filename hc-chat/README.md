# hc-chat

Chat and dashboard area: a Streamlit app that answers questions through three approved tool functions and an LLM that only sees aggregated results.

Current state (M1): a hello app that shows the staging row count, with a "not for clinical use" banner and a read-only database connection.

Planned (M4): `get_kpi`, `drill_down`, `get_explanation`, chat box, drill-down view, SHAP explanation panel. See the root README for the design and guardrails.

## Run

```bash
python -m venv .venv && source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r requirements.txt
streamlit run app.py
```

Requires that `hc-data` has been run first. If you see "database locked", close other Python sessions using the file.
