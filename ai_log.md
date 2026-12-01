# AI-Assisted Drafting and Validation Log

## (i) Exact prompt used

**Task:** Draft a concise decision report and dashboard/story specification for the Blinkit Delivery SLA Diagnostic using only the verified figures supplied below. Do writing and organization only; do not calculate or recompute any metric.

**Context:** This is a simulated exercise covering 5 Oct–1 Nov 2026. The audience is the Regional Operations Director. KPI definition: delivered orders with `delivery_minutes <= 10` divided by all delivered orders. Target is 80%. Verified figures: 5,616 delivered orders; 384 cancelled orders excluded; overall 79.01%; first 7 days 80.97%; last 7 days 76.14%; first daily value 76.50% on 5 Oct; last daily value 73.91% on 1 Nov; lowest daily value 72.86% on 31 Oct; lowest cells Whitefield - Lunch 42.63% (251 delivered), Andheri - Evening 48.49% (332 delivered), Koramangala - Evening 59.54% (304 delivered); next two cells Powai - Evening 74.26% and Powai - Lunch 77.87%; categories: Fruits & Vegetables 62.40%, Household 81.63%, Snacks & Beverages 83.56%, Personal Care 84.57%, Dairy & Bread 84.74%.

**Constraints:** Do not invent causes. Use “cause unknown” where the data cannot establish a cause. Name the benchmark for every comparison. State that daily percentages are noisy at about 200 delivered orders per day. Use at least three verb-led recommendations tied to named cells/categories. Keep the report under 350 words and include all required labelled sections. Do not claim Tableau has been built or published. Use a proposed review schedule and label it as proposed.

**Format:** Produce `docs/dashboard_spec.md`, `docs/one_page_report.md` (maximum 350 words) and `ai_log.md`. The dashboard specification must list each worksheet's source, Columns and Rows shelves, Marks settings, filters/sort, annotations and displayed values; dashboard size/layout/filter reach/actions; parameter; and five numbered story captions with views and annotation text.

## (ii) First-draft issues reviewed and prompt changes

This log records the quality-control issues identified during drafting and the constraints used to correct them; it does not claim that an earlier external AI draft or independent model run was performed.

1. **Unsupported cause:** An early wording linked weak cells to rider availability and dispatch queues as though those were proven causes. **Correction/prompt change:** “Do not state operational causes as findings. Present staffing, handoff and dispatch only as items to investigate; write ‘cause unknown’ because the dataset contains no causal fields.”
2. **Vague comparison:** “Performance deteriorated” did not identify the comparison period or benchmark. **Correction/prompt change:** “State the exact comparison: last 7 days 76.14% versus first 7 days 80.97%, and identify the 80% target wherever it is used.”
3. **Unsupported recommendation:** A broad suggestion to reduce promotions was not directly supported by the exports. **Correction/prompt change:** “Tie each recommendation to a measured cell or category; frame it as a review or limited trial, not a proven fix.”
4. **Overclaim about implementation:** Wording could imply that the Tableau dashboard was already live. **Correction/prompt change:** “Describe Tableau as a build specification only unless actual authoring and testing have been completed.”

## (iii) Validation note

- **Title:** Blinkit Delivery SLA Diagnostic — Part D report and dashboard specification.
- **Sources:** `daily_compliance.csv`, `cluster_band_cells.csv`, `category_compliance.csv`, `kpi_summary.csv`, `analysis_workbook.xlsx`, `02_aggregation_joins.sql`, `04_trend.sql`, and assignment requirements.
- **AI usage:** Used an AI assistant for drafting, structuring and wording; not for recomputing supplied metrics.
- **Manual checks actually performed:** Checked the supplied CSV exports and existing project files; matched the daily first/last/lowest values, three lowest cell values, category values, and KPI summary against the assignment checkpoints; confirmed the delivered-only KPI boundary (`<= 10`) in the project requirements.
- **Changes made:** Replaced causal claims with investigation language and “cause unknown”; added named benchmarks; added daily-volume noise limitation; tied actions to measured cells/categories; labelled the review schedule as proposed; stated that Tableau authoring remains to be completed.
- **Analysis limits:** Simulated four-week dataset; no causal fields for traffic, weather, staffing, picking/packing or promotions; daily rates have limited volumes; category comparisons are descriptive, not causal; dashboard specification values do not prove that a Tableau workbook has been built or published.
