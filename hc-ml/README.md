# hc-ml

ML area (built in M3): trains one tree-based model for Prolonged Length of Stay, batch-scores every encounter, computes TreeSHAP, and writes `inference_results` and `inference_shap` into `warehouse/hc.duckdb`.

Not started yet. Rules to follow when it is built:

- Predict at admission: use only features known at admission `[ASSUMPTION A7]`.
- `time_in_hospital` defines the label and must never be a feature. Exclude in-stay lab and medication columns. Drop identifiers.
- Check class balance first and report AUC, not only accuracy.
- Tree-based models only, so TreeSHAP applies.
