# Saved V2 results

These files come from the original evaluation in `FINAL-MODEL-KHOTA` at commit `9a075a34d7c24665854813e73aaa8cd08569082a`. The team selected the detection threshold (0.15) and High-severity threshold (0.29) on validation. The Riyadh test split was evaluated at multiple development milestones.

| Release 1 report | Saved evidence |
| --- | --- |
| Tables 16 and 20 — detection and end-to-end results | [V2 validation](val_metrics_v2.json), [V2 test](test_metrics_v2.json), [archived V1 test comparison](https://github.com/halaalduh/FINAL-MODEL-KHOTA/blob/9a075a34d7c24665854813e73aaa8cd08569082a/archive/v1/results/test_metrics_v1.json) |
| Table 17 — detection by split | [Training](detection_report_train.json), [validation](detection_report_val.json), [test](detection_report_test.json) |
| Table 18 — severity on labelled defects and majority baseline | [Validation metrics](val_metrics_v2.json) and [test metrics](test_metrics_v2.json), including confusion matrices and majority baselines |
| Table 19 — High-severity threshold search | [Validation threshold tables](threshold_tables_val.json) |
| Appendix F, Tables F.1 and F.2 — validation runs and model selection | [Detector runs](val_runs_detector.csv), [classifier runs](val_runs_classifier.csv), [severity model and ensemble comparisons](val_severity_selection.csv) |

Appendix F of the Release 1 technical report documents the detector ensemble comparison (Table F.3), the comparison of retained and retrained ensembles (Table F.4), and the additional approaches explored during development (Table F.5).

The [plots](plots/) show precision–recall curves and confusion matrices. The [CPU](benchmark_v2_cpu.json) and [CUDA](benchmark_v2_cuda.json) benchmarks report inference time and process memory.

This folder contains aggregate metrics, plots, run comparisons and benchmarks. Per-image examples, per-box predictions and Riyadh photographs are kept out of the GP1 results folder under the report’s Data Privacy and Consent section.
