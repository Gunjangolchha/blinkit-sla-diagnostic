# Regional Operations Review — Blinkit SLA Diagnostic

**Audience:** Regional Operations Director and city operations leads  
**Timeline:** Proposed review 4 Dec 2026; follow-up 11 Dec 2026  
**Data:** Simulated data, 5 Oct–1 Nov 2026; Part B SQL exports and Part C workbook. 5,616 delivered; 384 cancelled orders excluded.

## Headline
Overall sub-10-minute compliance was **79.01%**, **0.99 percentage points below** the 80% target. Last-seven-day compliance was **76.14%**, versus **80.97%** in the first seven days.

## Decision required
The Regional Operations Director should approve focused reviews and limited operational trials in the weakest cluster-hour cells, measured against the 80% cell-level target.

## What we found
- Whitefield - Lunch: **42.63%** (251 delivered), versus the **80% target**.
- Andheri - Evening: **48.49%** (332 delivered), versus the **80% target**.
- Koramangala - Evening: **59.54%** (304 delivered), versus the **80% target**.
- Daily compliance: **76.50%** on 5 Oct, **73.91%** on 1 Nov; low **72.86%** on 31 Oct. Daily rates are noisy (about 200 delivered orders/day).
- Fruits & Vegetables: **62.40%**, versus the **80% target**; the other four categories range from **81.63% to 84.74%**.

## Evidence
`cluster_band_cells.csv`; `daily_compliance.csv`; `category_compliance.csv`; `kpi_summary.csv`; `02_aggregation_joins.sql`; `04_trend.sql`; `analysis_workbook.xlsx`.

## Recommendation
- **Review** rider coverage, handoff and dispatch in Whitefield - Lunch and Andheri - Evening; cause unknown.
- **Trial** a time-limited coverage/dispatch adjustment in Koramangala - Evening; compare with its **59.54% baseline** and the **80% target**.
- **Investigate** Fruits & Vegetables separately; its **62.40%** is below the **80% target**, but cause unknown.
- **Track** all 24 cluster-hour cells weekly against the **80% target**, with delivered-order counts.

## Next steps
- Regional Operations Director: approve scope by **4 Dec 2026**.
- Whitefield/Andheri managers and rider-fleet lead: complete review by **8 Dec 2026**.
- Koramangala manager and category lead: submit trial/review proposals by **9 Dec 2026**.
- Data analyst: refresh the same KPI and report results by **11 Dec 2026**.

## Limitations
The simulated dataset covers four weeks. Daily rates use about 200 orders and fluctuate. Traffic, weather, staffing, picking delays and promotion exposure are absent; cause unknown. KPI uses delivered orders and `delivery_minutes <= 10`. Category comparisons are not causal.
